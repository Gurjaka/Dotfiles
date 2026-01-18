## Guide on "how to use Qtile's flake in your nixos configuration."

Even though [Qtile's documentation]((https://docs.qtile.org/en/stable/manual/install/nixos.html#flake)) already demonstrates how one could use the it's flake
it might be too much for someone just starting out with `nix flakes`.

I'll try to touch important details, while also focusing on Qtile.

## Enabling `nix flakes`

Nix flakes are flagged as experimental features (been like that for years, but people have adopted it and almost everyone uses it).
In order to enable flakes you are going to have to add following to your `configuration.nix` file:

> Note: usually in `/etc/nixos/configuration.nix`
```nix
  nix.settings.experimental-features = [ "nix-command" "flakes"];
```

And then you are going to rebuild your system.

## Creating flake that provides qtile-flake

I've drafted a flake template with comments explaining why we do X.

```nix
{
  description = "Basic NixOS Flake - Starter Template";

  inputs = {
    # The primary source of packages. Using nixos-unstable for the latest hardware/desktop support.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    # Qtile Flake: We pull this directly from the source to get specific features or PRs.
    qtile-flake = {
      # To test a specific PR or fork, replace the URL.
      # Example for richcarni's pointer constraints branch:
      # url = "github:richcarni/qtile/wl-pointer-constraints-focus";
      url = "github:qtile/qtile";

      # This line ensures Qtile uses the SAME nixpkgs version as the rest of your system.
      # This prevents downloading two different versions of the same dependencies.
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    qtile-flake,
    ...
  } @ inputs: {
    # Define your machine's configuration.
    # The name 'nixos' here is your hostname. You target this with:
    # `sudo nixos-rebuild switch --flake /path/to/flake#nixos`
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      # 'specialArgs' passes our inputs (like qtile-flake) into our configuration files.
      # This allows you to use 'qtile-flake' inside your configuration.nix or home.nix.
      specialArgs = {inherit inputs qtile-flake;};

      modules = [
        ./configuration.nix # The main system config file
      ];
    };
  };
}
```

## Using Qtile package provided by flake

Assuming you already have Qtile enabled, go to a file where you have Qtile module enabled.

Example:
```nix
{
  services.xserver.windowManager.qtile = {
    enable = true;
  };
}
```

This is a standard way to enable Qtile on nixos, but we want to use flake right?
> Qtile's flake exposes a package that contains upstream Qtile (source version).

So in order to update the module, and finally use it we need to use `package` option:
```nix
{qtile-flake, pkgs, ...}: {
  services.xserver.windowManager.qtile = {
    enable = true;

    # By setting package option, we tell the nixos module 
    # to use our specified package instead of default `pkgs.python3Packages.qtile`
    package = qtile-flake.packages.${pkgs.stdenv.hostPlatform.system}.default;

    # Breakdown of what we just did:
    # qtile-flake.packages.${pkgs.stdenv.hostPlatform.system}.default;
    # `qtile-flake` here is local variable that holds the value of flake
    # `qtile-flake.packages` flakes have exposed vairable `packages` that hold all the package derivations
    # `${pkgs.stdenv.hostPlatform.system}` this is interesting, because this is a package, that holds the value of system architecture
    # so by specifying following, we tell nix to use package defined for "our" system arch
    # and finally `default` holds the default package exposed by flake.
  };
}
```

## For Qtile-Extras users!

If you are using [Qtile-Extras](https://github.com/elParaguayo/qtile-extras) you might get some conflicts.
To avoid that, you might want to use upstream Qtile-Extras as well.

Back to our `flake.nix`:
```nix
...
  inputs = {
    # The primary source of packages. Using nixos-unstable for the latest hardware/desktop support.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    # Qtile Flake: We pull this directly from the source to get specific features or PRs.
    qtile-flake = {
      # To test a specific PR or fork, replace the URL.
      # Example for richcarni's pointer constraints branch:
      # url = "github:richcarni/qtile/wl-pointer-constraints-focus";
      url = "github:qtile/qtile";

      # This line ensures Qtile uses the SAME nixpkgs version as the rest of your system.
      # This prevents downloading two different versions of the same dependencies.
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Qtile-Extras Flake: even though Qtile-Extras currently doesn't have a flake in it's repo
    # by settings `flake = false` flag, we tell nix: "This repository doesn't have flake, but still fetch the source"
    # this lets us use the latest source code from GitHub even if the author hasn't officially packaged it for Nix yet
    qtile-extras-flake = {
      url = "github:elparaguayo/qtile-extras";
      flake = false;
    };
  };

...
```

Getting back to our Qtile modules, we already specified Qtile package, but what about Qtile-Extras?
```nix
{inputs, qtile-flake, pkgs, ...}:
# As you might have noticed, we added inputs in file imports, 
# that's because we didn't specify `qtile-extras-flake` in `specialArgs` and we need some way to acces it

# For the sake of trying to keep the file clean, let's introduce variable for override Qtile-Extras
# This saves us all the trouble and mess that overriding a package inside a list provides

# `let` statement tells nix compiler: "I am defining some variables that should be used inside X"
# `in` statement specifies the `X`, where the definitions should be used
let 
  # Here we are just creating a variable called `qtile-extras-flake` which holds the value of overriden `qtile-extras` package
  qtile-extras-flake = pkgs.python3Packages.qtile-extras.overridePythonAttrs (oldAttrs: {
    src = inputs.qtile-extras-flake.outPath;

    # Sometimes tests break, or take really long while they barely affect your Qtile experience
    # I personally choose to disable the checking phase, but you can safely remove the line below
    doCheck = false;

    # As of now, patches specified in upstream nixpkgs break Qtile-Extras if built from src
    # By overriding `patches` we are removing all the patches specified in the package derivation
    patches = [];
  });
in {
  services.xserver.windowManager.qtile = {
    enable = true;

    # By setting package option, we tell the nixos module 
    # to use our specified package instead of default `pkgs.python3Packages.qtile`
    package = qtile-flake.packages.${pkgs.stdenv.hostPlatform.system}.default;

    # Breakdown of what we just did:
    # qtile-flake.packages.${pkgs.stdenv.hostPlatform.system}.default;
    # `qtile-flake` here is local variable that holds the value of flake
    # `qtile-flake.packages` flakes have exposed vairable `packages` that hold all the package derivations
    # `${pkgs.stdenv.hostPlatform.system}` this is interesting, because this is a package, that holds the value of system architecture
    # so by specifying following, we tell nix to use package defined for "our" system arch
    # and finally `default` holds the default package exposed by flake.

    # This line tells nix to install Qtile with following packages injected
    # You can view source of this at: https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/x11/window-managers/qtile.nix
    extraPackages = ps: [qtile-extras-flake];

    # While you can use other packages like `pkgs.python3Packages.qtile-bonsai` as well
    # In this guide we will j ust use our `qtile-extras-flake` variable
    # Same principle applies for other packages, and you can use Qtile Extras as an example
  };
}
```

## Rebuild and check

After doing all the steps above, we get to finally rebuild nixos.
In order to rebuild using flake we need to specify flake flag: `sudo nixos-rebuild switch --flake /path/to/flake#HOSTNAME`

After rebuilding and restarting Qtile's session, you can run `qtile --version` just to make sure you did everything correctly.
This is how it should look after successfully installing Qtile with flake:
```bash
qtile --version
0.34.1+d005851.flake
```

> Note: `+XXXXXXX` represents `shortRev`

## Helpful books/docs

[Nixos & Flakes Book *by Ryan Yin*](https://nixos-and-flakes.thiscute.world/introduction/)

[*Fernando (viper)'s* Nix Lectures](https://ayats.org/blog/nix-tuto-1)

> Note: best way to learn *nix* is to read other people's config files, and source codes (nix-community, nixpkgs, etc.)

## References

[My Dotfiles](https://codeberg.org/Gurjaka/Dotfiles)

[Vimjoyer's video *Ultimate NixOS Guide | Flakes | Home-manager *](https://www.youtube.com/watch?v=a67Sv4Mbxmc)
