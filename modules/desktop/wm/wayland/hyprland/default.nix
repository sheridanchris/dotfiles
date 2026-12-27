{
  pkgs,
  inputs,
  username,
  ...
}: let
  hyprlandPkg = inputs.hyprnix.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
  portalPkg = inputs.hyprnix.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
in {
  # TODO: stylix
  programs.hyprland = {
    enable = true;
    package = hyprlandPkg;
    portalPackage = portalPkg;
  };

  services.gnome.gnome-keyring.enable = true;

  services.greetd = {
    enable = true;
    settings = let
      session = {
        command = "${hyprlandPkg}/bin/start-hyprland";
        user = username;
      };
    in {
      initial_session = session;
      default_session = session;
    };
  };

  home-manager.users.${username} = {
    xdg.configFile."hypr/plugins/split-monitor-workspaces".source = inputs.split-monitor-workspaces;

    wayland.windowManager.hyprland = {
      enable = true;
      package = null;
      portalPackage = null;
      xwayland.enable = true;
      configType = "lua";
      systemd.variables = ["--all"];
      extraConfig = ''
        package.path = package.path .. ";${inputs.split-monitor-workspaces}/lua/?.lua;"
      '';
      extraLuaFiles."00-common" = ./hyprland.lua;
    };
    programs.hyprshot = {
      enable = true;
      saveLocation = "$HOME/Pictures/Screenshots";
    };
    programs.waybar = {
      enable = true;
      systemd.enable = true;

      settings.mainBar = {
        layer = "top";
        position = "top";
        height = 38;
        spacing = 0;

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
            format = {
              months = "<span color='#cba6f7'><b>{}</b></span>";
              weekdays = "<span color='#89b4fa'>{}</span>";
              today = "<span color='#f5c2e7'><b><u>{}</u></b></span>";
            };
          };
        };

        cpu = {
          interval = 3;
          format = "<span foreground='#89b4fa'>󰻠</span>  {usage}%";
          tooltip = true;

          states = {
            warning = 70;
            critical = 90;
          };
        };

        memory = {
          interval = 5;
          format = "<span foreground='#cba6f7'>󰍛</span>  {percentage}%";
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

          tooltip-format-wifi = "{essid} · {signalStrength}%";
          tooltip-format-disconnected = "Disconnected";
        };

        wireplumber = {
          format = "<span foreground='#f5c2e7'>{icon}</span>  {volume}%";
          format-muted = "󰖁";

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

      style = ''
        /* Catppuccin Mocha */

        @define-color rosewater #f5e0dc;
        @define-color flamingo  #f2cdcd;
        @define-color pink      #f5c2e7;
        @define-color mauve     #cba6f7;
        @define-color red       #f38ba8;
        @define-color peach     #fab387;
        @define-color yellow    #f9e2af;
        @define-color green     #a6e3a1;
        @define-color teal      #94e2d5;
        @define-color blue      #89b4fa;
        @define-color lavender  #b4befe;

        @define-color text      #cdd6f4;
        @define-color subtext   #bac2de;
        @define-color overlay   #6c7086;
        @define-color surface2  #585b70;
        @define-color surface1  #45475a;
        @define-color surface0  #313244;
        @define-color base      #1e1e2e;
        @define-color mantle    #181825;
        @define-color crust     #11111b;

        * {
          font-family: "JetBrainsMono Nerd Font";
          font-size: 13px;
          font-weight: 500;
          min-height: 0;
          border: none;
          border-radius: 0;
        }

        window#waybar {
          background: transparent;
          color: @text;
        }

        /* Floating islands */

        .modules-left,
        .modules-center,
        .modules-right {
          background: @base;
          border: 1px solid @surface0;
          border-radius: 12px;
          padding: 2px 6px;
        }

        /* Workspaces */

        #workspaces {
          padding: 0 3px;
        }

        #workspaces button {
          color: @subtext;
          background: transparent;
          font-size: 11px;
          padding: 0 6px;
          margin: 4px 1px;
          border-radius: 8px;
          box-shadow: none;
          text-shadow: none;
          transition: all 200ms ease;
        }

        #workspaces button.empty {
          color: @surface1;
        }

        #workspaces button.active {
          color: @mauve;
          background: @surface0;
          padding: 0 12px;
        }

        #workspaces button.urgent {
          color: @red;
        }

        #workspaces button:hover {
          color: @lavender;
          background: @surface0;
          box-shadow: none;
        }

        /* Clock */

        #clock {
          color: @text;
          padding: 0 12px;
        }

        /* System modules */

        #cpu,
        #memory,
        #network,
        #wireplumber {
          padding: 0 10px;
          margin: 3px 0;
          border-radius: 7px;
          color: @text;
          transition: background 150ms ease;
        }

        #network {
          color: @green;
          font-size: 15px;
        }

        #network.disconnected,
        #wireplumber.muted {
          color: @overlay;
        }

        #cpu.warning,
        #memory.warning {
          color: @peach;
        }

        #cpu.critical,
        #memory.critical {
          color: @red;
        }

        #cpu:hover,
        #memory:hover,
        #network:hover,
        #wireplumber:hover {
          background: @surface0;
        }

        /* Tooltips */

        tooltip {
          background: @mantle;
          border: 1px solid @surface1;
          border-radius: 10px;
        }

        tooltip label {
          color: @text;
          padding: 8px;
        }
      '';
    };
  };
}
