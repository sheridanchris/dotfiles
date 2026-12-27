{
  pkgs,
  config,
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

        height = 38;
        spacing = 0;
        fixed-center = true;

        margin-top = 8;
        margin-bottom = 0;
        margin-left = 12;
        margin-right = 12;

        modules-left = [
          "hyprland/workspaces"
        ];

        modules-center = [
          "clock"
        ];

        modules-right = [
          "cpu"
          "memory"
          "network"
          "wireplumber"
        ];

        "hyprland/workspaces" = {
          format = "{icon}";
          on-click = "activate";
          sort-by-number = true;

          format-icons = {
            active = "●";
            default = "●";
            empty = "●";
            urgent = "●";
          };

          persistent-workspaces = {
            "*" = 5;
          };
        };

        clock = {
          interval = 60;
          format = "󰃭  {:%a, %b %d · %I:%M %p}";
          tooltip-format = "<tt>{calendar}</tt>";

          calendar = {
            mode = "month";
            weeks-pos = "right";

            format = {
              months = "<b>{}</b>";
              weekdays = "<b>{}</b>";
              today = "<b><u>{}</u></b>";
            };
          };
        };

        cpu = {
          interval = 3;
          format = "󰻠  {usage}%";
          tooltip = true;

          states = {
            warning = 70;
            critical = 90;
          };
        };

        memory = {
          interval = 5;
          format = "󰍛  {percentage}%";
          tooltip-format = "{used:0.1f} / {total:0.1f} GiB";

          states = {
            warning = 75;
            critical = 90;
          };
        };

        network = {
          interval = 5;

          format-ethernet = "󰈀";
          format-wifi = "{icon}";
          format-disconnected = "󰖪";
          format-linked = "󰈂";

          format-icons = [
            "󰤯"
            "󰤟"
            "󰤢"
            "󰤥"
            "󰤨"
          ];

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
          format = "{icon}  {volume}%";
          format-muted = "󰖁  Muted";

          format-icons = [
            "󰕿"
            "󰖀"
            "󰕾"
          ];

          scroll-step = 5;
          max-volume = 100;

          on-click = "${pkgs.pavucontrol}/bin/pavucontrol";
          on-click-right = "${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        };
      };

      style = lib.mkAfter ''
        * {
          min-height: 0;
          border: none;
          box-shadow: none;
          text-shadow: none;
          font-size: 12px;
        }

        window#waybar {
          background: transparent;
          color: @base05;
          border: none;
        }

        window#waybar.hidden {
          opacity: 0;
        }

        .modules-left,
        .modules-center,
        .modules-right {
          background: @base00;
          border: 1px solid @base02;
          border-radius: 12px;
          padding: 2px 6px;
        }

        #workspaces {
          background: transparent;
          border: none;
          margin: 0;
          padding: 0 3px;
        }

        #workspaces button {
          background: transparent;
          color: @base05;

          padding: 0 6px;
          margin: 4px 1px;

          border: none;
          border-radius: 8px;

          box-shadow: none;
          text-shadow: none;

          transition: all 180ms ease;
        }

        #workspaces button.empty {
          background: transparent;
          color: @base03;
        }

        #workspaces button.active {
          background: @base02;
          color: @base0E;
          padding: 0 12px;
        }

        #workspaces button.urgent {
          background: transparent;
          color: @base08;
        }

        #workspaces button:hover {
          background: @base02;
          color: @base0E;
          box-shadow: none;
          text-shadow: none;
        }

        #clock {
          background: transparent;
          color: @base05;

          padding: 0 12px;
          margin: 0;

          border: none;
          border-radius: 8px;
        }

        #cpu,
        #memory,
        #network,
        #wireplumber {
          background: transparent;

          padding: 0 10px;
          margin: 3px 0;

          border: none;
          border-radius: 7px;

          transition: background 150ms ease;
        }

        #cpu {
          color: @base0D;
        }

        #memory {
          color: @base0E;
        }

        #network {
          color: @base0B;
        }

        #wireplumber {
          color: @base0C;
        }

        #clock:hover,
        #cpu:hover,
        #memory:hover,
        #network:hover,
        #wireplumber:hover {
          background: @base02;
        }

        #network.disconnected,
        #wireplumber.muted {
          color: @base04;
        }

        #cpu.warning,
        #memory.warning,
        #network.linked {
          color: @base09;
        }

        #cpu.critical,
        #memory.critical {
          color: @base08;
        }

        tooltip {
          background: @base00;
          color: @base05;

          border: 1px solid @base02;
          border-radius: 10px;
        }

        tooltip label {
          color: @base05;
          padding: 8px;
        }
      '';
    };
  };
}
