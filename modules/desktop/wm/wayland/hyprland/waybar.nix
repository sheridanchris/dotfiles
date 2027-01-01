{
  pkgs,
  lib,
  username,
  ...
}: {
  home-manager.users.${username} = {
    stylix.targets.waybar = {
      enable = true;
      addCss = false;
    };

    programs.waybar = {
      enable = true;
      systemd.enable = true;

      settings.mainBar = {
        layer = "top";
        position = "top";
        height = 22;
        spacing = 0;
        fixed-center = true;

        modules-left = [
          "custom/launcher"
          "hyprland/workspaces"
          "hyprland/window"
        ];

        modules-center = [
          "clock"
        ];

        modules-right = [
          "cpu"
          "memory"
          "network"
          "custom/mullvad"
          "wireplumber"
        ];

        "custom/launcher" = {
          format = "::";
          tooltip = false;
          on-click = "${pkgs.fuzzel}/bin/fuzzel";
        };

        "custom/mullvad" = {
          exec = "${pkgs.writeShellScript "mullvad-status" ''
            case "$(LC_ALL=C ${pkgs.mullvad}/bin/mullvad status 2>/dev/null)" in
              Connected*)
                echo '{"text":"up","class":"connected"}'
                ;;
              Disconnected*)
                echo '{"text":"down","class":"disconnected"}'
                ;;
              Connecting*|Disconnecting*)
                echo '{"text":"wait","class":"connecting"}'
                ;;
              *)
                echo '{"text":"err","class":"error"}'
                ;;
            esac
          ''}";

          return-type = "json";
          interval = 3;
          format = "vpn:{}";
          on-click = "${pkgs.mullvad}/bin/mullvad connect";
          on-click-right = "${pkgs.mullvad}/bin/mullvad disconnect";
        };

        "hyprland/workspaces" = {
          format = "{icon}";
          on-click = "activate";
          sort-by-number = true;
          all-outputs = false;

          format-icons = builtins.listToAttrs (
            builtins.genList (i: {
              name = toString (i + 1);
              value = toString (lib.mod i 5 + 1);
            })
            30
          );

          persistent-workspaces."*" = 5;
        };

        "hyprland/window" = {
          format = "—  {}";
          max-length = 40;
          separate-outputs = true;

          rewrite."^$" = "desktop";
        };

        clock = {
          interval = 60;
          format = "{:%d %b %I:%M %p}";
          tooltip-format = "<tt>{calendar}</tt>";

          calendar = {
            mode = "month";
            weeks-pos = "right";
            format.today = "<b><u>{}</u></b>";
          };
        };

        cpu = {
          interval = 3;
          format = "cpu:{usage:02}%";
          on-click = "alacritty --command btop";

          states = {
            warning = 70;
            critical = 90;
          };
        };

        memory = {
          interval = 5;
          format = "mem:{percentage:02}%";
          tooltip-format = "{used:0.1f} / {total:0.1f} GiB";
          on-click = "alacritty --command btop";

          states = {
            warning = 75;
            critical = 90;
          };
        };

        network = {
          interval = 5;

          format-ethernet = "net:up";
          format-wifi = "net:up";
          format-disconnected = "net:down";
          format-linked = "net:link";

          on-click = "alacritty --command nmtui";

          tooltip-format-ethernet = ''
            {ifname} · {ipaddr}
            ↓ {bandwidthDownBytes}
            ↑ {bandwidthUpBytes}
          '';

          tooltip-format-wifi = ''
            {essid} · {signalStrength}%
            {ipaddr}
            ↓ {bandwidthDownBytes}
            ↑ {bandwidthUpBytes}
          '';

          tooltip-format-disconnected = "Disconnected";
          tooltip-format-linked = "Connected without IP";
        };

        wireplumber = {
          format = "vol:{volume}%";
          format-muted = "vol:mute";

          scroll-step = 5;
          max-volume = 100;

          on-click = "${pkgs.pavucontrol}/bin/pavucontrol";
          on-click-right = "${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        };
      };

      style = lib.mkAfter ''
        * {
          font-family: "JetBrainsMono Nerd Font", monospace;
          font-size: 11px;
          font-weight: 400;

          min-height: 0;
          margin: 0;
          padding: 0;

          background: transparent;
          border: none;
          border-radius: 0;
          box-shadow: none;
          text-shadow: none;
        }

        window#waybar {
          background: @base00;
          color: @base05;
        }

        .modules-left {
          padding-left: 8px;
        }

        .modules-right {
          padding-right: 8px;
        }

        #custom-launcher {
          color: @base0D;
          font-weight: 700;
          padding-right: 10px;
        }

        /* Workspaces */

        #workspaces button {
          color: @base05;
          min-width: 18px;
          padding: 0 2px;
        }

        #workspaces button.empty {
          color: @base03;
        }

        #workspaces button.active,
        #workspaces button.focused {
          color: @base0D;
          font-weight: 700;
        }

        #workspaces button.urgent {
          color: @base08;
        }

        #window {
          color: @base04;
          padding-left: 10px;
        }

        #clock {
          color: @base05;
        }

        #cpu,
        #memory,
        #network,
        #wireplumber {
          padding: 0 6px;
        }

        #cpu         { color: @base0D; }
        #memory      { color: @base0E; }
        #network     { color: @base0B; }
        #wireplumber { color: @base0C; }

        #cpu.warning,
        #memory.warning,
        #network.linked {
          color: @base09;
        }

        #cpu.critical,
        #memory.critical,
        #network.disconnected {
          color: @base08;
        }

        #wireplumber.muted {
          color: @base03;
        }

        #custom-launcher:hover,
        #workspaces button:hover,
        #cpu:hover,
        #memory:hover,
        #network:hover,
        #wireplumber:hover {
          color: @base06;
        }

        tooltip {
          background: @base00;
          border: 1px solid @base02;
        }

        tooltip label {
          color: @base05;
          padding: 6px;
        }

        #custom-mullvad {
          padding: 0 6px;
          background: transparent;
        }

        #custom-mullvad.connected {
          color: #a3be8c;
        }

        #custom-mullvad.disconnected,
        #custom-mullvad.error {
          color: #bf616a;
        }

        #custom-mullvad.connecting {
          color: #ebcb8b;
        }
      '';
    };
  };
}
