{
  inputs,
  lib,
  pkgs,
  config,
  ...
}: let
  dataPath = "/data";
  voiceBase = "https://huggingface.co/rhasspy/piper-voices/resolve/main/de/de_DE/thorsten/medium";
  voice = pkgs.linkFarm "piper-voice-thorsten" [
    {
      name = "de_DE-thorsten-medium.onnx";
      path = pkgs.fetchurl {
        url = "${voiceBase}/de_DE-thorsten-medium.onnx";
        hash = "sha256-fmR2LY5RGLtXjy7qYgfho1qODDBZUBC2ZvmD/Ie7eBk=";
      };
    }
    {
      name = "de_DE-thorsten-medium.onnx.json";
      path = pkgs.fetchurl {
        url = "${voiceBase}/de_DE-thorsten-medium.onnx.json";
        hash = "sha256-l0re55BTOtsnOhrIj0kCfSobjw8s9JBZVKR5HnkmToU=";
      };
    }
  ];
in {
  imports = [
    ./hardware-configuration.nix
    inputs.agenix.nixosModules.default
  ];

  time.timeZone = "Asia/Tbilisi";
  i18n.defaultLocale = "en_US.UTF-8";

  networking = {
    hostName = "griggs";
    networkmanager = {
      enable = true;
      insertNameservers = config.networking.nameservers;
    };
    nameservers = ["1.1.1.1" "1.0.0.1"];
    enableIPv6 = false;

    resolvconf.enable = true;

    firewall = {
      enable = true;
      trustedInterfaces = ["tailscale0"];
      allowedTCPPorts = [22 80 443 3000 2283 8080 8082 4533 2222];
    };
  };

  users.users = {
    gurami = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
        "networkmanager"
      ];

      shell = pkgs.fish;
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDQv3Cpjg+r2Bkipu7Heu+qIhiMiSBFn10qpNJcST+iW esartia.gurika@gmail.com"
      ];
    };
  };

  zramSwap = {
    enable = true;
    algorithm = "zstd";
  };

  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 8192;
    }
  ];

  virtualisation = {
    containers.enable = true;

    podman = {
      enable = true;
      dockerCompat = true;
      defaultNetwork.settings.dns = ["1.1.1.1" "8.8.8.8"];
    };
  };

  services = {
    tailscale = {
      enable = true;
      extraSetFlags = [
        "--accept-dns=false"
      ];
    };

    thermald.enable = true;

    logind.settings.Login = {
      HandlePowerKey = "ignore";
      HandleLidSwitch = "ignore";
      HandleLidSwitchExternalPower = "ignore";
    };

    openssh.settings.PasswordAuthentication = lib.mkForce false;
    displayManager.ly.enable = lib.mkForce false;

    postgresql.enable = true;

    # static-web-server = {
    #   enable = true;
    #   listen = "127.0.0.1:8081";
    #   root = "/data/website";
    #   configuration = {
    #     general = {
    #       directory-listing = false;
    #     };
    #   };
    # };

    homepage-dashboard = {
      enable = true;
      listenPort = 8082;

      allowedHosts = "dash.gurjaka.dev";
      settings = {
        title = "Gurjaka's Homelab";
        subtitle = "Griggs Server";
        theme = "dark";
        color = "slate";
        showStats = true;
        background = {
          image = "https://codeberg.org/juna-lab/Nord-Wallpapers/raw/branch/main/wallpapers/mima-nord.png";
          blur = "sm";
          saturate = 100;
          brightness = 75;
          opacity = 60;
        };
        layout = {
          "Infrastructure & Git" = {
            style = "grid";
            columns = 2;
          };
          "Media & Photos" = {
            style = "grid";
            columns = 2;
          };
          "Personal Network" = {
            style = "row";
            columns = 1;
          };
          "Active Projects" = {
            style = "row";
            columns = 2;
          };
        };
      };

      widgets = [
        {
          resources = {
            cpu = true;
            memory = true;
            uptime = true;
            disk = "/";
          };
        }
      ];

      services = [
        {
          "Personal Network" = [
            {
              "Main Portfolio" = {
                icon = "https://git.gurjaka.dev/Gurjaka/gurjaka.dev/raw/branch/main/assets/big-hat.svg";
                href = "https://gurjaka.dev";
                description = "My production personal portfolio & resume site";
                ping = "https://gurjaka.dev";
              };
            }
          ];
        }
        {
          "Infrastructure & Git" = [
            {
              "Forgejo" = {
                icon = "forgejo.svg";
                href = "https://git.gurjaka.dev";
                description = "Self-hosted Git Repository & Actions";
                container = "forgejo";
                ping = "https://git.gurjaka.dev";
              };
            }
            {
              "Dotfiles" = {
                icon = "nixos.svg";
                href = "https://dotfiles.gurjaka.dev";
                description = "NixOS Flake Configurations";
                ping = "https://dotfiles.gurjaka.dev";
              };
            }
          ];
        }
        {
          "Media & Photos" = [
            {
              "Immich" = {
                icon = "immich.svg";
                href = "https://photos.gurjaka.dev";
                description = "Self-hosted Photo Backup";
                ping = "https://photos.gurjaka.dev";
              };
            }
          ];
        }
        {
          "Active Projects" = [
            {
              "Koli" = {
                icon = "https://codeberg.org/Gurjaka/koli/raw/branch/main/assets/koli.svg";
                href = "https://codeberg.org/Gurjaka/koli/src/branch/main";
                description = "A minimal, fast terminal emulator written in Zig, talking directly to the Wayland protocol via libwayland.";
                ping = "https://codeberg.org/Gurjaka/koli/src/branch/main";
              };
            }
            {
              "Kabra" = {
                icon = "https://codeberg.org/Gurjaka/kabra/raw/branch/main/assets/kabra.svg";
                href = "https://kabra.gurjaka.dev";
                description = "Lightweight markdown to static site generator written in Zig";
                ping = "https://kabra.gurjaka.dev";
              };
            }
            {
              "Juna" = {
                icon = "https://codeberg.org/juna-lab/juna/raw/branch/main/assets/juna.svg";
                href = "https://juna.gurjaka.dev";
                description = "A declarative, modular, and extensible theming library for Home Manager";
                ping = "https://juna.gurjaka.dev";
              };
            }
          ];
        }
      ];

      bookmarks = [
        {
          "Developer Tools" = [
            {
              GitHub = [
                {
                  icon = "github.svg";

                  href = "https://github.com";
                }
              ];
            }

            {
              Codeberg = [
                {
                  icon = "codeberg.svg";

                  href = "https://codeberg.org";
                }
              ];
            }

            {
              "NixOS Search" = [
                {
                  icon = "nixos.svg";

                  href = "https://search.nixos.org";
                }
              ];
            }

            {
              "Tailscale Admin" = [
                {
                  icon = "tailscale.svg";

                  href = "https://login.tailscale.com/admin/machines";
                }
              ];
            }
            {
              "Gemini" = [
                {
                  icon = "si-googlegemini";
                  href = "https://gemini.google.com";
                }
              ];
            }
            {
              "Claude" = [
                {
                  icon = "si-anthropic";
                  href = "https://claude.ai";
                }
              ];
            }
          ];
        }
      ];
    };

    forgejo-runner.instances.default = {
      enable = true;

      settings = {
        runner.labels = ["native:host"];

        server.connections.griggs-runner = {
          url = "http://127.0.0.1:3000";
          uuid = "a12bce98-68c2-4437-b012-99f8add5f41e";
        };
      };

      secrets.server.connections.griggs-runner.token_url =
        config.age.secrets.forgejo-runner.path;

      hostPackages = with pkgs; [
        bash
        coreutils
        curl
        gawk
        gnused
        nodejs
        wget
        nix
      ];
    };

    nginx = let
      srv = config.services.forgejo.settings.server;
    in {
      enable = true;
      virtualHosts = {
        "gurjaka.dev".root = "/data/website";
        ${srv.DOMAIN} = {
          extraConfig = ''
            client_max_body_size 512M;
          '';
          locations."/".proxyPass = "http://localhost:${toString srv.HTTP_PORT}";
        };
        "dotfiles.gurjaka.dev".root = "/data/dotfiles-web";
        "kabra.gurjaka.dev".root = "/data/kabra-web";
        "vt-notes.gurjaka.dev".root = "/data/vt-notes";
        "nati.gurjaka.dev".root = "/data/nati-web";
        "dash.gurjaka.dev" = {
          locations."/".proxyPass = "http://127.0.0.1:8082";
        };
        "photos.gurjaka.dev" = {
          locations."/".proxyPass = "http://localhost:2283";
        };
      };
    };

    forgejo = {
      enable = true;
      database.type = "postgres";
      stateDir = "${dataPath}/forgejo";

      settings = {
        server = {
          DOMAIN = "git.gurjaka.dev";
          HTTP_ADDR = "0.0.0.0";
          HTTP_PORT = 3000;
          ROOT_URL = "https://git.gurjaka.dev";
          SSH_PORT = 2222;
          START_SSH_SERVER = true;
        };
        actions = {
          ENABLED = true;
          DEFAULT_ACTIONS_URL = "github";
        };
        service.DISABLE_REGISTRATION = true;
        ui = {
          DEFAULT_THEME = "nord";
          THEMES = "forgejo-auto,forgejo-light,forgejo-dark,nord";
        };
      };
    };

    cloudflared = {
      enable = true;
      tunnels = {
        "a7ba0275-f276-43f2-9f27-45dfc881ad05" = {
          credentialsFile = config.age.secrets.cloudflare-tunnel.path;
          protocol = "quic";
          edgeIPVersion = "4";

          ingress = {
            "dash.gurjaka.dev" = "http://localhost:8082";
            "git.gurjaka.dev" = "http://localhost:3000";
            "gurjaka.dev" = "http://localhost:80";
            "www.gurjaka.dev" = "http://localhost:80";
            "dotfiles.gurjaka.dev" = "http://localhost:80";
            "kabra.gurjaka.dev" = "http://localhost:80";
            "vt-notes.gurjaka.dev" = "http://localhost:80";
            "nati.gurjaka.dev" = "http://localhost:80";
            "photos.gurjaka.dev" = "http://localhost:2283";
            "devoc.gurjaka.dev" = "http://localhost:8083";
          };

          default = "http_status:404";
        };
      };
    };

    filebrowser = {
      enable = false;
      settings = {
        root = "${dataPath}/vault";
        port = 8080;
        address = "0.0.0.0";
      };
    };

    navidrome = {
      enable = false;
      settings = {
        MusicFolder = "${dataPath}/media/music";
        Address = "0.0.0.0";
        Port = 4533;
        ScanSchedule = "@every 1m";
      };
    };

    immich = {
      enable = true;
      port = 2283;
      host = "0.0.0.0";
      mediaLocation = "${dataPath}/media/gallery";
      accelerationDevices = ["/dev/dri/renderD128"];
    };
  };

  systemd.tmpfiles.rules = [
    "d '${config.services.forgejo.customDir}/public' - forgejo forgejo - -"
    "d '${config.services.forgejo.customDir}/public/assets' - forgejo forgejo - -"
    "d '${config.services.forgejo.customDir}/public/assets/css' - forgejo forgejo - -"
    "L+ '${config.services.forgejo.customDir}/public/assets/css/theme-nord.css' - forgejo forgejo - ${
      ./theme-nord.css
    }"
    "L+ '${config.services.forgejo.customDir}/public/assets/css/background.png' - forgejo forgejo - ${
      ./background.png
    }"
  ];

  systemd.paths.devoc-restart = {
    wantedBy = ["multi-user.target"];
    pathConfig.PathChanged = "/data/devoc/.deployed";
  };

  systemd = {
    user = {
      services = {
        qtile-rebase = let
          tg = pkgs.writeShellApplication {
            name = "tg";
            runtimeInputs = [pkgs.curl];
            text = ''
              token=$(<${config.age.secrets.tg-token-rebase.path})
              chat=$(<${config.age.secrets.tg-chat-rebase.path})

              if [ $# -gt 0 ]; then
                msg="$*"
              else
                msg=$(cat)
              fi

              curl -s -X POST "https://api.telegram.org/bot$token/sendMessage" \
                --data-urlencode "chat_id=$chat" \
                --data-urlencode "text=$msg" \
                -o /dev/null
            '';
          };

          rebase = pkgs.writeShellApplication {
            name = "qtile-rebase";
            runtimeInputs = [pkgs.git pkgs.openssh tg];
            text = ''
              branch=animations-wlroots

              workdir=$(mktemp -d)
              trap 'rm -rf "$workdir"' EXIT
              cd "$workdir"

              git clone ssh://git@codeberg.org/Gurjaka/qtile.git || {
                tg "qtile rebase: clone failed"; exit 1
              }
              cd qtile

              git checkout "$branch" || {
                tg "$branch branch can not be found"; exit 1
              }

              git remote add upstream https://github.com/qtile/qtile.git

              git pull --rebase upstream master || {
                tg "rebase of $branch onto upstream/master failed"; exit 1
              }

              git push --force-with-lease origin "$branch" || {
                tg "push of $branch failed"; exit 1
              }

              tg "$branch rebased and pushed"
            '';
          };
        in {
          description = "Rebase our fork of qtile with animations branch";
          serviceConfig = {
            Type = "oneshot";
            ExecStart = "${rebase}/bin/qtile-rebase";
          };
        };
      };
      timers.qtile-rebase = {
        description = "Run daily-job every day";
        wantedBy = ["timers.target"];
        timerConfig = {
          OnCalendar = "daily";
          Persistent = true;
          RandomizedDelaySec = "5m";
        };
      };
    };
    services = {
      devoc = {
        wantedBy = ["multi-user.target"];
        after = ["network-online.target"];
        wants = ["network-online.target"];
        unitConfig.ConditionPathExists = "/data/devoc/server.js";
        path = [pkgs.piper-tts];
        environment = {
          HOST = "127.0.0.1";
          PORT = "8083";
          GEMINI_MODEL = "gemini-3.5-flash-lite";
          PIPER_MODEL = "${voice}/de_DE-thorsten-medium.onnx";
          TTS_CACHE_DIR = "/var/cache/devoc";
        };
        serviceConfig = {
          ExecStart = "${pkgs.nodejs}/bin/node /data/devoc/server.js";
          EnvironmentFile = config.age.secrets.devoc-env.path;
          DynamicUser = true;
          CacheDirectory = "devoc";
          Restart = "on-failure";
          NoNewPrivileges = true;
          ProtectSystem = "strict";
          ProtectHome = true;
          PrivateTmp = true;
        };
      };

      devoc-restart = {
        serviceConfig.Type = "oneshot";
        script = "${config.systemd.package}/bin/systemctl try-restart devoc.service";
      };

      cloudflared-dns-routes = {
        description = "Setup Cloudflare Tunnel DNS Routes Dynamically";
        after = ["network-online.target" "cloudflared.service"];
        wants = ["network-online.target"];
        requires = ["network-online.target"];
        wantedBy = ["multi-user.target"];

        serviceConfig = {
          Type = "oneshot";
          RemainAfterExit = true;

          Environment = [
            "TUNNEL_ORIGIN_CERT=${config.age.secrets.cert-pem.path}"
          ];

          ExecStart = let
            cf = "${pkgs.cloudflared}/bin/cloudflared";
            tunnelUUID = "a7ba0275-f276-43f2-9f27-45dfc881ad05";
            domains = builtins.attrNames config.services.cloudflared.tunnels."${tunnelUUID}".ingress;
            domainList = builtins.concatStringsSep " " domains;
          in
            "${pkgs.bash}/bin/bash -c "
            + builtins.toJSON ''
              echo "Waiting up to 10 seconds for stable route connectivity..."
              for i in {1..10}; do
                if ping -c 1 -w 1 1.1.1.1 &>/dev/null; then break; fi
                sleep 1
              done

              for domain in ${domainList}; do
                echo "Routing $domain..."
                ${cf} tunnel route dns ${tunnelUUID} "$domain" || true
              done
            '';
        };
      };

      forgejo-runner-default.serviceConfig = {
        PrivateNetwork = false;
        RestrictAddressFamilies = ["AF_INET" "AF_INET6" "AF_UNIX" "AF_NETLINK"];

        CapabilityBoundingSet = ["CAP_NET_RAW" "CAP_NET_BIND_SERVICE"];
        ProtectSystem = "no";
        ProtectHome = "false";
        PrivateTmp = false;
        UMask = "0022";
      };

      forgejo-runner-default.serviceConfig.ReadWritePaths = ["/data"];

      forgejo.preStart = let
        adminCmd = "${lib.getExe config.services.forgejo.package} admin user";
        user = "Gurjaka";
        passwd = config.age.secrets.forgejo.path;
      in ''
        ${adminCmd} create --admin --username ${user} --password "$(cat ${passwd})" --email "griggs@localhost" || true
      '';
    };
  };

  powerManagement.cpuFreqGovernor = "performance";

  nixpkgs.config.allowUnfree = true;

  environment = {
    pathsToLink = ["/share/bash-completion"];

    systemPackages = with pkgs; [
      inputs.agenix.packages.${pkgs.stdenv.hostPlatform.system}.default
      git
      killall
      eza
      fzf
    ];
  };

  system.stateVersion = "26.05";
}
