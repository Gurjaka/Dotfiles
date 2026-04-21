{
  flake.nixosModules.sound = {
    security.pam.loginLimits = [
      {
        domain = "@audio";
        type = "-";
        item = "rtprio";
        value = "99";
      }
      {
        domain = "@audio";
        type = "-";
        item = "memlock";
        value = "unlimited";
      }
      {
        domain = "@audio";
        type = "-";
        item = "nice";
        value = "-20";
      }
    ];

    services.pipewire = {
      enable = true;

      extraConfig.pipewire-pulse = {
        "99-pulse-custom" = {
          pulse.properties = {
            "pulse.min.req" = "512/48000";
            "pulse.default.req" = "512/48000";
            "pulse.min.frag" = "512/48000";
            "pulse.default.frag" = "512/48000";
            "pulse.default.tlength" = "1024/48000";
            "pulse.default.volume" = 0.4;
            "pulse.volume.limit" = 1.0;
          };
        };
      };

      extraConfig.pipewire = {
        "10-clock-rate" = {
          context.properties = {
            "default.clock.rate" = 48000;
            "default.clock.allowed-rates" = [44100 48000 88200 96000 176400 192000];
            "default.clock.force-rate" = 0;
          };
        };

        "11-mix-settings" = {
          stream.properties = {
            "channelmix.upmix" = false;
            "channelmix.downmix" = false;
            "channelmix.normalize" = false;
            "channelmix.mix-lfe" = false;
          };
        };

        "12-buffer-quality" = {
          context.properties = {
            # Single consistent quantum — pick 512 for lower latency, 1024 for stability
            "default.clock.quantum" = 512;
            "default.clock.min-quantum" = 512;
            "default.clock.max-quantum" = 1024;
            "clock.power-of-two-quantum" = true;
          };
        };

        "13-quality" = {
          stream.properties = {
            "resample.quality" = 13;
            "convert.mix.bitdepth" = 32;
            "convert.dither.method" = "triangular-hf";
            "node.pause-on-idle" = false;
            "node.latency" = "512/48000";
            "audio.format" = "S32LE";
            "audio.position" = "FL,FR";
            "audio.rate" = 48000;
            "audio.channels" = 2;
          };
        };

        "14-rt" = {
          context.modules = [
            {
              name = "libpipewire-module-rt";
              args = {
                "nice.level" = -15;
                "rt.prio" = 88;
                "rt.time.soft" = 200000;
                "rt.time.hard" = 400000;
              };
              flags = ["ifexists" "nofail"];
            }
          ];
        };
      };

      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      jack.enable = true;

      wireplumber.extraConfig = {
        alsa-monitor = {
          properties = {
            "alsa.use-acp" = false;
            "alsa.midi" = false;
            "api.alsa.period-size" = 512;
            "api.alsa.period-num" = 2;
            "api.alsa.headroom" = 0;
            "api.alsa.disable-mmap" = false;
            "api.alsa.use-chmap" = false;
          };
        };
      };
    };

    boot.kernel.sysctl = {
      "vm.swappiness" = 1;
      "kernel.sched_rt_runtime_us" = 950000;
      "kernel.sched_rt_period_us" = 1000000;
    };
  };
}
