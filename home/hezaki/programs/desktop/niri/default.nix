{
  inputs,
  pkgs,
  config,
  ...
}:
{
  imports = with inputs; [
    niri.homeModules.niri
    niri.homeModules.stylix
  ];

  nixpkgs.overlays = [ inputs.niri.overlays.niri ];

  home.packages =
    with pkgs;
    with inputs;
    [
      udiskie
      wl-clipboard
      wl-freeze
      hyprpicker
      gpu-screen-recorder
      gpu-screen-recorder-gtk
    ];

  programs.niri = {
    enable = true;
    package = pkgs.niri-unstable;

    config =
      with config.lib.stylix.colors; # kdl
      ''
        spawn-at-startup "xwayland-satellite"
        spawn-at-startup "wl-paste" "--watch" "cliphist" "store";
        spawn-at-startup "udiskie"
        spawn-sh-at-startup "Throne -tray"
        spawn-sh-at-startup "tmux new-session -d -s main $SHELL"

        environment {
          DISPLAY ":0"
          QT_QPA_PLATFORMTHEME "xdgdesktopportal"
          GDK_SCALE "1"
          GDK_DPI_SCALE "1.05"
          ELECTRON_FORCE_DEVICE_SCALE_FACTOR "1.05"
        }

        input {
          workspace-auto-back-and-forth
          warp-mouse-to-focus
          focus-follows-mouse max-scroll-amount="0%"

          keyboard {
            repeat-delay 500
            repeat-rate 50

            xkb {
              layout "us,ru"
              options "grp:caps_toggle,compose:ralt"
            }
          }

          touchpad {
            tap
            scroll-factor 0.2
            accel-speed 0.5
          }

          mouse {
            accel-speed -0.89
            accel-profile "flat"
            scroll-method "no-scroll"
          }

          trackpoint {
            accel-speed 0.6
            accel-profile "adaptive"
          }
        }

        gestures {
          dnd-edge-view-scroll {
            trigger-width 10
            delay-ms 50
            max-speed 1500
          }

          dnd-edge-workspace-switch {
            trigger-height 50
            delay-ms 50
            max-speed 1500
          }
        }

        screenshot-path "~/Pictures/Screenshot %Y-%m-%d %H-%M-%S.png"
        prefer-no-csd

        layer-rule {
          match namespace="^noctalia-backdrop"
          place-within-backdrop true
        }

        layer-rule {
          match namespace="^noctalia-(notification-[^\"]+||osd)$"
          // match namespace="^noctalia-(notification-[^\"]+||panel|attached-panel|osd)$"

          background-effect {
            xray false
            blur true
          }
        }

        output "DP-2" {
          mode "3440x1440@120"
          scale 1.0

          layout { 
            default-column-width { proportion 0.5; }

            struts {
              bottom 4
              top 4
              left 40
              right 40
            }
          }
        }

        output "eDP-1" {
          mode "1920x1080@60"
          scale 1.0

          layout {
            default-column-width { proportion 0.8; }

            struts {
              bottom 7
              top 7
              left 40
              right 40
            }
          }
        }

        cursor {
          hide-after-inactive-ms 1000
        }

        overview {
          zoom 0.7
          backdrop-color "#${base00}"

          workspace-shadow {
            on
          }
        }

        recent-windows {
          debounce-ms 750
          open-delay-ms 150

          highlight {
            active-color "#${base01}"
            urgent-color "#${base08}"
            padding 10
            corner-radius 20
          }

          previews {
            max-height 480
            max-scale 0.5
          }

          binds {
            Mod+Tab         { next-window; }
            Mod+Shift+Tab   { previous-window; }
            Mod+grave       { next-window     filter="app-id"; }
            Mod+Shift+grave { previous-window filter="app-id"; }
          }
        }

        hotkey-overlay {
          skip-at-startup
        }

        layout {
          gaps 12
          always-center-single-column
          center-focused-column "never"
          background-color "#${base00}"
          default-column-display "normal"
          default-column-width { proportion 1.0; }

          preset-column-widths {
            proportion 0.4
            proportion 0.5
            proportion 0.6
            proportion 0.8
            proportion 0.9
          }

          preset-window-heights {
            proportion 0.3
            proportion 0.4
            proportion 0.5
            proportion 0.6
            proportion 0.7
            proportion 1.0
          }

          shadow {
            on
            softness 30
            spread 5
            offset x=0 y=8
            color "#000000A0"
          }

          focus-ring { 
            off
          }

          border {
            on
            width 1.5
            active-color "#${base01}"
            inactive-color "#${base01}"
            urgent-color "#${base08}"
          }
        }

        animations {
          slowdown 1.0
          window-open {
            duration-ms 400
            curve "cubic-bezier" 0.05 0.9 0.1 1.0
            custom-shader r"
              vec4 open_color(vec3 coords_geo, vec3 size_geo) {
                float p = niri_clamped_progress;
                float y_offset = mix(0.15, 0.0, p);
                float scale = mix(0.85, 1.0, p);
                vec2 uv = coords_geo.xy;
                vec2 centered = uv - 0.5;
                centered.y -= y_offset;
                centered /= scale;
                vec2 tex_uv = centered + 0.5;
                vec3 coords_tex = niri_geo_to_tex * vec3(tex_uv, coords_geo.z);
                vec4 oColor = texture2D(niri_tex, coords_tex.st);
                float corner_radius = 12.0;
                vec2 pixel_pos = centered * size_geo.xy;
                vec2 box_size = size_geo.xy * 0.5;
                float radius = min(corner_radius, min(box_size.x, box_size.y));
                vec2 q = abs(pixel_pos) - box_size + vec2(radius);
                float dist = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - radius;
                float mask = 1.0 - smoothstep(-0.5, 0.5, dist);
                float alpha = clamp(p * 2.0, 0.0, 1.0);
                return oColor * mask * alpha;
              }
            "
          }

          window-close {
            duration-ms 400
            curve "cubic-bezier" 0.05 0.9 0.1 1.0
            custom-shader r"
              vec4 close_color(vec3 coords_geo, vec3 size_geo) {
                  float p = 1.0 - niri_clamped_progress;
                  float y_offset = mix(0.15, 0.0, p);
                  float scale = mix(0.85, 1.0, p);
                  vec2 uv = coords_geo.xy;
                  vec2 centered = uv - 0.5;
                  centered.y -= y_offset;
                  centered /= scale;
                  vec2 tex_uv = centered + 0.5;
                  vec3 coords_tex = niri_geo_to_tex * vec3(tex_uv, coords_geo.z);
                  vec4 oColor = texture2D(niri_tex, coords_tex.st);
                  float corner_radius = 12.0;
                  vec2 pixel_pos = centered * size_geo.xy;
                  vec2 box_size = size_geo.xy * 0.5;
                  float radius = min(corner_radius, min(box_size.x, box_size.y));
                  vec2 q = abs(pixel_pos) - box_size + vec2(radius);
                  float dist = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - radius;
                  float mask = 1.0 - smoothstep(-0.5, 0.5, dist);
                  float alpha = clamp(p * 2.0, 0.0, 1.0);
                  return oColor * mask * alpha;
              }
            "
          }

          window-resize {
            duration-ms 400
            curve "cubic-bezier" 0.05 0.9 0.1 1.0
          }

          workspace-switch {
            duration-ms 400
            curve "cubic-bezier" 0.05 0.9 0.1 1.0
          }

          horizontal-view-movement {
            duration-ms 400
            curve "cubic-bezier" 0.05 0.9 0.1 1.0
          }

          window-movement {
            duration-ms 400
            curve "cubic-bezier" 0.05 0.9 0.1 1.0
          }

          config-notification-open-close {
            duration-ms 350
            curve "cubic-bezier" 0.05 0.9 0.1 1.0
          }

          exit-confirmation-open-close {
            duration-ms 300
            curve "ease-out-quad"
          }

          screenshot-ui-open {
            duration-ms 300
            curve "cubic-bezier" 0.05 0.9 0.1 1.0
          }

          overview-open-close {
            duration-ms 400
            curve "cubic-bezier" 0.05 0.9 0.1 1.0
          }

          recent-windows-close {
            duration-ms 400
            curve "cubic-bezier" 0.05 0.9 0.1 1.0
          }
        }

        workspace "1" {
          open-on-output "DP-2"
        }

        workspace "2" {
          open-on-output "DP-2"
        }

        workspace "3" {
          open-on-output "DP-2"
        }

        window-rule {
          open-focused true
          geometry-corner-radius 20
          clip-to-geometry true
          draw-border-with-background false
          tiled-state true

          background-effect {
            xray false
            blur false
          }
        }

        window-rule {
          match app-id=r#"Little Zen"#
          open-on-workspace "0"
          default-column-width { fixed 1237; }
          default-window-height { fixed 338; }
        }

        window-rule {
          match app-id=r#"^org\.keepassxc\.KeePassXC$"#
          block-out-from "screencast" kind="fill"
        }

        window-rule {
          match app-id="^notifications$"
          block-out-from "screencast" kind="hide"
        }

        window-rule {
          match app-id="Throne"
          default-column-width { proportion 0.4; }
        }

        window-rule {
          match app-id="Nautilus"
          match app-id="zen-twilight"

          popups {
            geometry-corner-radius 20
          }
        }

        window-rule {
          match app-id="mpv"
          variable-refresh-rate true
          open-maximized true
        }

        window-rule { 
          match app-id="zen-twilight"
          open-on-workspace "1"
          default-column-width { proportion 0.8; }
          open-focused false
        }

        window-rule {
          match app-id="zen-twilight" title=r#"Little Zen"#
          open-floating true
        }

        window-rule { 
          match app-id="com.github.th_ch.youtube_music"
          open-on-workspace "1"
        }

        window-rule {
          match app-id="zen-twilight$" title="^Picture-in-Picture$"
          open-floating true
          default-column-width { fixed 600; }
          default-window-height { fixed 338; }
          default-floating-position x=16 y=50 relative-to="bottom-left"
        }

        window-rule {
          match app-id=".scrcpy-wrapped" title="^LE2100$"
          default-column-width { fixed 530; }
          default-window-height { fixed 1176; }
        }

        window-rule { 
          match app-id="equibop"
          open-focused false
          open-on-workspace "2"
        }

        window-rule { 
          match app-id="com.ayugram.desktop"
          open-focused false
          open-on-workspace "2"
        }


        window-rule {
          match app-id="com.ayugram.desktop" title="Media viewer"
          open-focused true
        }

        window-rule { 
          match app-id="Badlion Client"
          match app-id="org.prismlauncher.PrismLauncher"
          match app-id="libreoffice-writer"
          match app-id="net.lutris.Lutris"
          open-on-workspace "3"
        }

        window-rule {
          match app-id="steam"
          open-focused false
          open-on-workspace "3"
        }

        window-rule {
          match app-id="steam" title="^Friends List$"
          default-column-width { proportion 0.3; }
        }

        window-rule {
          match app-id="steam" title=r#"^notificationtoasts_\d+_desktop$"#
          default-floating-position x=10 y=10 relative-to="bottom-right"
          open-focused false
        }

        window-rule {
          match app-id="steam_app_1284210"

          border {
              off
          }

          shadow {
              off
          }
        }

        window-rule { 
          match app-id="music"
          open-focused false
          open-on-workspace "1"
        }

        window-rule { 
          match app-id="com.github.wwmm.easyeffects"
          match app-id="io.github.seadve.Mousai"
        }

        debug {
          honor-xdg-activation-with-invalid-serial
        }

        binds {
          Mod {
            release { toggle-overview; }
          }

          Mod+Shift+Slash { show-hotkey-overlay; }

          Mod+Return { spawn-sh "rio -e tmux attach -t main"; }

          XF86AudioRaiseVolume allow-when-locked=true { spawn "wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "0.03+"; }
          XF86AudioLowerVolume allow-when-locked=true { spawn "wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "0.03-"; }
          Mod+XF86AudioRaiseVolume allow-when-locked=true { spawn "wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "0.10+"; }
          Mod+XF86AudioLowerVolume allow-when-locked=true { spawn "wpctl" "set-volume" "@DEFAULT_AUDIO_SINK@" "0.10-"; }
          XF86AudioMute        allow-when-locked=true { spawn "wpctl" "set-mute" "@DEFAULT_AUDIO_SINK@" "toggle"; }
          XF86AudioMicMute     allow-when-locked=true { spawn "wpctl" "set-mute" "@DEFAULT_AUDIO_SOURCE@" "toggle"; }

          Mod+TouchpadScrollDown allow-when-locked=true { spawn-sh "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.03+"; }
          Mod+TouchpadScrollUp  allow-when-locked=true { spawn-sh "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.03-"; }

          Mod+Minus allow-when-locked=true { spawn-sh "noctalia msg brightness-down"; }
          Mod+Equal allow-when-locked=true { spawn-sh "noctalia msg brightness-up"; }

          Mod+P { spawn-sh "hyprpicker -an"; }

          Mod+W { close-window; }
          Mod+S { toggle-window-floating; }
          Mod+Shift+S { switch-focus-between-floating-and-tiling; }
          Mod+A { center-visible-columns; }

          Mod+Left  { focus-column-left; }
          Mod+Down  { focus-window-down; }
          Mod+Up    { focus-window-up; }
          Mod+Right { focus-column-right; }
          Mod+H     { focus-column-left; }
          Mod+J     { focus-window-down; }
          Mod+K     { focus-window-up; }
          Mod+L     { focus-column-right; }

          Mod+Ctrl+H     { consume-or-expel-window-left; }
          Mod+Ctrl+J     { focus-monitor-down; }
          Mod+Ctrl+K     { focus-monitor-up; }
          Mod+Ctrl+L     { consume-or-expel-window-right; }

          Mod+Shift+Ctrl+H     { move-column-to-monitor-left; }
          Mod+Shift+Ctrl+J     { move-column-to-monitor-down; }
          Mod+Shift+Ctrl+K     { move-column-to-monitor-up; }
          Mod+Shift+Ctrl+L     { move-column-to-monitor-right; }

          Mod+WheelScrollDown      cooldown-ms=150 { focus-workspace-down; }
          Mod+WheelScrollUp        cooldown-ms=150 { focus-workspace-up; }
          Mod+Ctrl+WheelScrollDown cooldown-ms=150 { move-column-to-workspace-down; }
          Mod+Ctrl+WheelScrollUp   cooldown-ms=150 { move-column-to-workspace-up; }

          Mod+Shift+H { move-column-left; }
          Mod+Shift+J { move-window-down; }
          Mod+Shift+K { move-window-up; }
          Mod+Shift+L { move-column-right; }

          Mod+1 { focus-workspace 1; }
          Mod+2 { focus-workspace 2; }
          Mod+3 { focus-workspace 3; }

          Mod+Shift+1 { move-column-to-workspace 1; }
          Mod+Shift+2 { move-column-to-workspace 2; }
          Mod+Shift+3 { move-column-to-workspace 3; }

          Mod+R { switch-preset-column-width; }
          Mod+Shift+R { switch-preset-window-height; }
          Mod+Ctrl+R { reset-window-height; }
          Mod+M { maximize-column; }
          Mod+Shift+M { expand-column-to-available-width; }
          Mod+F { fullscreen-window; }
          Mod+Shift+F { toggle-windowed-fullscreen; }

          Print { screenshot-screen; }
          Mod+Print  { screenshot; }
          Ctrl+Print { screenshot-window; }
          Mod+Ctrl+Print { spawn-sh "noctalia msg screenshot-annotate"; }

          Mod+Ctrl+Shift+S { spawn-sh "scrcpy --max-fps=120 --print-fps -KMSw"; }

          Mod+Ctrl+P {
            spawn-sh "wl-freeze -c 'niri msg --json focused-window | jq \".pid\"'"
          }

          Mod+Ctrl+MouseLeft {
            spawn-sh "noctalia msg annotate";
          }

          F12 { spawn-sh "noctalia msg session lock"; }
          Mod+Shift+Backslash { spawn-sh "noctalia msg panel-toggle session"; }
          Mod+Shift+Backspace { spawn-sh "noctalia msg notification-dnd-toggle"; }
          Mod+Backspace { spawn-sh "noctalia msg panel-toggle control-center notifications"; }
          Mod+Shift+D { spawn-sh "noctalia msg panel-toggle clipboard"; }
          Mod+Ctrl+N { spawn-sh "noctalia msg nightlight-toggle"; }
        }
      '';
  };
}
