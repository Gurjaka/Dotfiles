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
        allowedTCPPorts = [22 80 443 3000 2283 8080 4533 2222 ];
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
      forgejo = {
        enable = true;
        database.type = "postgres";
        stateDir = "${dataPath}/forgejo";

        settings = {
          server = {
            DOMAIN = "griggs";
            HTTP_ADDR = "0.0.0.0";
            HTTP_PORT = 3000;
            ROOT_URL = "http://griggs:3000/";
            SSH_PORT = 2222;
            START_SSH_SERVER = true;
          };
          service.DISABLE_REGISTRATION = true;
          ui.DEFAULT_THEME = "Forgejo dark";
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

    systemd.services = {
      forgejo.preStart = let
        adminCmd = "${lib.getExe config.services.forgejo.package} admin user";
        user = "Gurjaka";
        passwd = config.age.secrets.forgejo.path;
      in ''
        ${adminCmd} create --admin --username ${user} --password "$(cat ${passwd})" --email "griggs@localhost" || true
      '';
      filebrowser.preStart = let
        fb = "${lib.getExe config.services.filebrowser.package}";
        db = "${config.services.filebrowser.settings.database}";
        user = "Gurjaka";
        passwd = config.age.secrets.filebrowser.path;
      in ''
        if [ ! -f "${db}" ]; then
          ${fb} config init --database "${db}"
        fi

        if ! ${fb} users ls --database "${db}" | grep -q "${user}"; then
          ${fb} users add "${user}" "$(cat ${passwd})" --perm.admin --database "${db}"
          echo "Admin user ${user} created."
        else
          echo "Admin user ${user} already exists, skipping."
        fi
      '';
      asklaw-feedback-analysis = {
        description = "Weekly Asklaw feedback analysis";
        path = with pkgs; [git nix];

        script = ''
          set -euo pipefail

          cd ${dataPath}/vault/AskLaw

          ${pkgs.nix}/bin/nix develop --command bash -c '
            python backend/cli/exportSupabase.py

            python backend/cli/feedback.py -f > data/feedback.txt

            python backend/cli/analyze_feedback.py \
              --feedback data/feedback.txt \
              --state processed_ids.json
          '
        '';

        serviceConfig = {
          Type = "oneshot";
          User = "gurami";
          WorkingDirectory = "${dataPath}/vault/AskLaw";
          EnvironmentFile = "${dataPath}/vault/AskLaw/.env";
        };
      };
    };

    systemd.timers.asklaw-feedback-analysis = {
      description = "Timer for weekly Asklaw feedback analysis";
      wantedBy = ["timers.target"];
      timerConfig = {
        OnCalendar = "Thu 18:00:00";
        Persistent = true;
      };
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
