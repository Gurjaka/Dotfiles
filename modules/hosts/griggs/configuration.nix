{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.griggs = {
    lib,
    pkgs,
    config,
    ...
  }: let
    dataPath = "/data";
  in {
    imports = [
      self.nixosModules.griggs-hardware
      inputs.agenix.nixosModules.default
    ];

    time.timeZone = "Asia/Tbilisi";
    i18n.defaultLocale = "en_US.UTF-8";

    networking = {
      hostName = "griggs";
      networkmanager.enable = true;
      firewall = {
        enable = true;
        trustedInterfaces = ["tailscale0"];
        allowedTCPPorts = [22 80 443 3000 2283 8080 4533 2222];
      };
    };

    users.users = {
      gurami = {
        isNormalUser = true;
        extraGroups = [
          "wheel"
          "networkmanager"
        ];

        shell = pkgs.bash;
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

    security.acme.acceptTerms = true;

    services = {
      tailscale.enable = true;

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

      gitea-actions-runner = {
        package = pkgs.forgejo-runner;
        instances.default = {
          enable = true;
          name = "griggs-runner";
          url = "http://127.0.0.1:3000";
          tokenFile = config.age.secrets.forgejo-runner.path;
          labels = [
            "native:host"
          ];
          settings.container.network = "host";

          hostPackages = with pkgs; [
            bash
            coreutils
            curl
            gawk
            gitMinimal
            gnused
            nodejs
            wget
            nix
          ];
        };
      };

      nginx = let
        srv = config.services.forgejo.settings.server;
      in {
        enable = true;
        virtualHosts = {
          "gurjaka.dev".root = "/data/website";
          ${srv.DOMAIN} = {
            forceSSL = true;
            enableACME = true;
            extraConfig = ''
              client_max_body_size 512M;
            '';
            locations."/".proxyPass = "http://localhost:${toString srv.HTTP_PORT}";
          };
          "dotfiles.gurjaka.dev".root = "/data/dotfiles-web";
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
          "8746835b-2020-4a00-939b-490ded218825" = {
            credentialsFile = config.age.secrets.cloudflare-tunnel.path;

            ingress = {
              "git.gurjaka.dev" = "http://localhost:3000";
              "gurjaka.dev" = "http://localhost:80";
              "www.gurjaka.dev" = "http://localhost:80";
              "dotfiles.gurjaka.dev" = "http://localhost:80";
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

    systemd.services = {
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

          # We use a double-single-quote (''') Nix multiline block to write completely clean bash code.
          # No more escaping backslashes needed!
          ExecStart = let
            cf = "${pkgs.cloudflared}/bin/cloudflared";
            tunnelUUID = "8746835b-2020-4a00-939b-490ded218825";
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

      gitea-runner-default.serviceConfig = {
        PrivateNetwork = false;
        RestrictAddressFamilies = ["AF_INET" "AF_INET6" "AF_UNIX" "AF_NETLINK"];

        # Add these lines to lift strict systemd execution sandboxing
        CapabilityBoundingSet = ["CAP_NET_RAW" "CAP_NET_BIND_SERVICE"];
        ProtectSystem = "unprotected";
        ProtectHome = "false";
        PrivateTmp = false;
      };
      "cloudflared-tunnel-8746835b-2020-4a00-939b-490ded218825".environment.TUNNEL_TRANSPORT_PROTOCOL = "http2";

      gitea-runner-default.serviceConfig.ReadWritePaths = [
        "/data/website"
      ];

      forgejo.preStart = let
        adminCmd = "${lib.getExe config.services.forgejo.package} admin user";
        user = "Gurjaka";
        passwd = config.age.secrets.forgejo.path;
      in ''
        ${adminCmd} create --admin --username ${user} --password "$(cat ${passwd})" --email "griggs@localhost" || true
      '';
      # filebrowser.preStart = let
      #   fb = "${lib.getExe config.services.filebrowser.package}";
      #   db = "${config.services.filebrowser.settings.database}";
      #   user = "Gurjaka";
      #   passwd = config.age.secrets.filebrowser.path;
      # in ''
      #   if [ ! -f "${db}" ]; then
      #     ${fb} config init --database "${db}"
      #   fi
      #
      #   if ! ${fb} users ls --database "${db}" | grep -q "${user}"; then
      #     ${fb} users add "${user}" "$(cat ${passwd})" --perm.admin --database "${db}"
      #     echo "Admin user ${user} created."
      #   else
      #     echo "Admin user ${user} already exists, skipping."
      #   fi
      # '';
    };

    powerManagement.cpuFreqGovernor = "performance";

    nixpkgs.config.allowUnfree = true;

    environment = {
      pathsToLink = ["/share/bash-completion"];

      systemPackages = with pkgs; [
        inputs.agenix.packages."${system}".default
        neovim
        git
        killall
      ];
    };

    system.stateVersion = "26.05";
  };
}
