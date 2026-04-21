{
  flake.homeModules.vivaldi = {
    lib,
    config,
    homePath,
    ...
  }: {
    programs.vivaldi = {
      enable = true;
      extensions = let
        id = {
          dark-reader = "eimadpbcbfnmbkopoojfekhnkhdbieeh";
          privacy-badger = "pkehgijcmpdhfbdbbnkijodmdjhbjlgp";
          vimuim = "dbepggeogbaibhgnhhndojpepiihcmeb";
          duckduckgo-privacy-essentials = "bkdgflcldnnnapblkhphbgpggdiikppg";
          bitwarden = "nngceckbapebfimnlniiiahkandclblb";
          material-icons-for-github = "bggfcpfjbdkhfhfmkjpbhnkhnpjjeomc";
          ublock-origin-lite = "ddkjiahejlhfcafbddmgiahcphecmpfh";
        };
      in
        builtins.attrValues (builtins.mapAttrs (n: v: {id = v;}) id);
    };
    home.activation = lib.mkIf config.programs.vivaldi.enable {
      OverrideVivaldiPrefs = lib.hm.dag.entryBefore ["checkLinkTargets"] ''
        export prefs=${homePath}/.config/vivaldi/Default/Preferences
        if [ -e "$prefs" ]; then
        	rm -f "$prefs"
        	echo "${builtins.readFile ./Preferences}" > "$prefs"
        fi
      '';
    };
  };
}
