{ inputs, ... }:

{
  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
  };

  home.file.".local/state/noctalia/settings.toml" = {
    force = true;

    text = # toml
      ''
        config_version = 20

        [accessibility]
        ui_scale = 1.2000000104308128

        [audio]
        colorize_icons = true
        enable_sounds = true
        sound_volume = 0.24999999441206455
        spectrum_frame_rate = 30

        [backdrop]
        enabled = true
        tint_intensity = 0.3499999921768904

        [bar.default]
        border = "surface_container"
        capsule_thickness = 0.699999988079071
        contact_shadow = true
        end = [ "tray", "media", "keyboard_layout", "group:g1", "notifications" ]
        margin_ends = 0
        padding = 16
        position = "left"
        radius = 0
        radius_bottom_right = 0
        radius_top_right = 0
        scale = 1.2000000104308128
        start = [ "control-center", "workspaces", "active_window" ]
        thickness = 40

            [bar.default.dead_zone]
            click_through = true

            [bar.default.monitor.eDP-1]
            end = [ "tray", "media", "keyboard_layout", "group:g1", "notifications" ]
            margin_edge = 0
            margin_ends = 0
            padding = 10
            radius = 0
            radius_bottom_right = 0
            radius_top_right = 0

            [[bar.default.capsule_group]]
            accordion = false
            accordion_direction = "end"
            border_width = 1.0
            enabled = true
            fill = "surface_container"
            id = "g1"
            members = [ "output_volume", "input_volume", "bluetooth", "network", "battery" ]
            opacity = 1.0
            padding = 6.0

        [bluetooth]
        connect_when_enabled = true
        connection_notifications = true

        [brightness]
        enable_ddcutil = true
        sync_all_monitors = true

        [calendar]
        enabled = true

        [control_center]
        show_session_button = false
        show_shortcut_labels = false
        sidebar_section = "none"

            [control_center.calendar]
            show_events_card = false

        [desktop_widgets]
        schema_version = 2
        widget_order = [ "desktop-widget-0000000000000001", "desktop-widget-0000000000000002" ]

            [desktop_widgets.grid]
            cell_size = 16
            major_interval = 4
            visible = true

            [desktop_widgets.widget.desktop-widget-0000000000000001]
            box_height = 0.0
            box_width = 0.0
            cx = 960.0
            cy = 540.0
            output = "eDP-1"
            placement_height = 1080.0
            placement_width = 1920.0
            rotation = 0.0
            type = "noctalia/lyrics:desktop"

                [desktop_widgets.widget.desktop-widget-0000000000000001.settings]
                background = false
                hide_when_idle = true
                hide_when_no_media = true

            [desktop_widgets.widget.desktop-widget-0000000000000002]
            box_height = 160.0
            box_width = 400.0
            cx = 1720.0
            cy = 720.0
            output = "DP-2"
            placement_height = 1440.0
            placement_width = 3440.0
            rotation = 0.0
            type = "label"

                [desktop_widgets.widget.desktop-widget-0000000000000002.settings]
                background = false
                color = "hover"
                font_family = "JetBrains Mono"
                opacity = 1.0
                title = "Socialisme ou Barbarie"

        [dock]
        background_opacity = 0.9999999776482582
        border = "surface_container"
        colorize_icons = true
        compositor_blur = false
        launcher_custom_image_colorize = true
        pinned = [ "rio" ]
        radius = 80
        radius_top_left = 80
        reserve_space = false
        show_dots = true

        [hot_corners.top_left]
        action = "launcher"

        [idle]
        behavior_order = [ "lock", "screen-off", "lock-and-suspend" ]

            [idle.behavior.lock]
            action = "lock"
            enabled = true
            timeout = 600.0

            [idle.behavior.lock-and-suspend]
            action = "lock_and_suspend"
            enabled = true
            timeout = 900.0

            [idle.behavior.screen-off]
            action = "screen_off"
            enabled = true
            timeout = 660.0

        [location]
        address = "Samara, Russia"

        [lockscreen]
        allow_empty_password = true
        blur_intensity = 0.0
        fingerprint = false
        tint_intensity = 0.0
        transition = [ "zoom" ]
        transition_duration = 800

        [lockscreen_widgets]
        enabled = true
        schema_version = 2
        widget_order = [
            "lockscreen-widget-0000000000000003",
            "lockscreen-login-box@DP-1",
            "lockscreen-login-box@eDP-1",
            "lockscreen-widget-0000000000000001",
            "lockscreen-login-box@DP-2",
            "lockscreen-widget-0000000000000002"
        ]

            [lockscreen_widgets.grid]
            cell_size = 16
            major_interval = 4
            visible = true

            [lockscreen_widgets.widget."lockscreen-login-box@DP-1"]
            box_height = 196.0
            box_width = 810.0
            cx = 1720.0
            cy = 1258.0
            output = "DP-1"
            placement_height = 1440.0
            placement_width = 3440.0
            rotation = 0.0
            type = "login_box"

                [lockscreen_widgets.widget."lockscreen-login-box@DP-1".settings]
                background_color = "surface_container"
                background_opacity = 0.88
                background_radius = 12.0
                center_password_text = false
                input_opacity = 1.0
                input_radius = 6.0
                layout = "regular"
                show_caps_lock = true
                show_keyboard_layout = true
                show_login_button = true
                show_media = true
                show_media_controls = true
                show_password_reveal = true
                show_session_buttons = true
                show_unlock_hint = true
                show_weather = true

            [lockscreen_widgets.widget."lockscreen-login-box@DP-2"]
            box_height = 70.0
            box_width = 400.0
            cx = 1720.0
            cy = 752.0
            output = "DP-2"
            placement_height = 1440.0
            placement_width = 3440.0
            rotation = 0.0
            type = "login_box"

                [lockscreen_widgets.widget."lockscreen-login-box@DP-2".settings]
                background_color = "surface_container"
                background_opacity = 0.0
                background_radius = 32.0
                center_password_text = true
                input_opacity = 1.0
                input_radius = 32.0
                layout = "compact"
                show_caps_lock = true
                show_keyboard_layout = true
                show_login_button = false
                show_media = true
                show_media_controls = true
                show_password_reveal = true
                show_session_buttons = true
                show_unlock_hint = false
                show_weather = true

            [lockscreen_widgets.widget."lockscreen-login-box@eDP-1"]
            box_height = 70.0
            box_width = 400.0
            cx = 960.0
            cy = 633.0
            output = "eDP-1"
            placement_height = 1080.0
            placement_width = 1920.0
            rotation = 0.0
            type = "login_box"

                [lockscreen_widgets.widget."lockscreen-login-box@eDP-1".settings]
                background_color = "surface_container"
                background_opacity = 0.0
                background_radius = 32.0
                center_password_text = true
                input_opacity = 1.0
                input_radius = 32.0
                layout = "compact"
                show_caps_lock = true
                show_keyboard_layout = true
                show_login_button = true
                show_media = true
                show_media_controls = true
                show_password_reveal = true
                show_session_buttons = true
                show_unlock_hint = true
                show_weather = true

            [lockscreen_widgets.widget.lockscreen-widget-0000000000000001]
            box_height = 320.0
            box_width = 704.0
            cx = 1720.0
            cy = 544.0
            output = "DP-2"
            placement_height = 1440.0
            placement_width = 3440.0
            rotation = -0.0
            type = "clock"

                [lockscreen_widgets.widget.lockscreen-widget-0000000000000001.settings]
                background_color = "on_secondary"
                background_opacity = 0.0
                background_padding = 0
                background_radius = 32
                center_text = true
                clock_style = "digital"
                color = "primary"
                font_family = "Dynalight"
                format = "{:%H:%M}"
                shadow = true
                timezone = ""

            [lockscreen_widgets.widget.lockscreen-widget-0000000000000002]
            box_height = 128.0
            box_width = 256.0
            cx = 1720.0
            cy = 688.0
            output = "DP-2"
            placement_height = 1440.0
            placement_width = 3440.0
            rotation = -0.0
            type = "clock"

                [lockscreen_widgets.widget.lockscreen-widget-0000000000000002.settings]
                background_color = "on_secondary"
                background_opacity = 0.0
                background_padding = 0
                background_radius = 32
                center_text = true
                clock_style = "digital"
                color = "primary"
                font_family = "JetBrains Mono"
                format = "{:%A, %d %B}"
                shadow = true
                timezone = ""

            [lockscreen_widgets.widget.lockscreen-widget-0000000000000003]
            box_height = 350.55078125
            box_width = 607.4931640625
            cx = 960.0
            cy = 395.275390625
            output = "eDP-1"
            placement_height = 1080.0
            placement_width = 1920.0
            rotation = 0.0
            type = "clock"

                [lockscreen_widgets.widget.lockscreen-widget-0000000000000003.settings]
                background = false
                center_text = true
                clock_style = "digital"
                color = "primary"
                font_family = "Dynalight"
                shadow = true

        [nightlight]
        temperature_day = 4000

        [notification]
        background_opacity = 0.8499999810010195
        border_color = "surface_container"
        border_width = 1.5
        colorize_icons = true
        follow_focused_output = true
        history_retention_hours = 24
        max_visible = 4
        newest_on_edge = true
        offset_x = 11
        offset_y = 11
        position = "bottom_right"
        scale = 1.0500000081956387
        show_app_name = false
        width = 300

        [osd]
        border_color = "surface_container"
        border_width = 1.5
        offset_y = 30
        position = "bottom_center"
        position_vertical = "bottom_center"

            [osd.kinds]
            keyboard_layout = false
            media = false
            privacy = false

        [plugin_settings."aabidk20/yt-music"]
        mini_placement = "attached"
        panel_position = "center"

        [plugin_settings."alexander/screen-toolkit"]
        record-copy-to-clipboard = true

        [plugin_settings."avivbintangaringga/nix-monitor"]
        branch = "nixos-26.05"

        [plugin_settings."icefish/phone-connect"]
        battery_display = "hidden"

        [plugin_settings."icefish/phone-operate"]
        bit_rate = 17
        state_update_interval = 0

        [plugin_settings."noctalia/wallhaven"]
        browser_placement = "floating"
        browser_position = "center"

        [plugins]
        enabled = [ "noctalia/translator" ]

        [shell]
        avatar_path = "/home/hezaki/Downloads/Pictures/icon.jpg"
        button_borders = false
        card_borders = false
        clipboard_auto_paste = "off"
        corner_radius_scale = 2.0
        font_family = "Inter"
        input_borders = false
        niri_overview_close_on_launch_enabled = true
        niri_overview_type_to_launch_enabled = true
        panel_anchor_bar = "default"
        password_style = "random"
        polkit_colorize_icons = true
        screen_time_colorize_icons = true
        show_close_buttons = false
        show_location = false

            [shell.animation]
            speed = 1.0500000156462193

            [shell.launcher]
            auto_paste = "off"
            categories = false
            colorize_icons = true
            layout = "simple"
            provider_prefix = ":"
            search_position = "top"
            show_app_actions = true
            show_navigation_labels = false
            show_session_button = false
            show_settings_button = false
            width = 560

                [shell.launcher.panels]
                ignored = [ "polkit", "setup-wizard", "test", "launcher", "clipboard" ]

                [shell.launcher.providers.emoji]
                global = false
                prefix = ""

                [shell.launcher.providers.panels]
                global = false

                [shell.launcher.providers.session]
                global = false

                [shell.launcher.providers.wallpaper]
                global = false

                [shell.launcher.providers.windows]
                global = false

            [shell.panel]
            border_color = "surface_container"
            border_width = 1.5
            control_center_placement = "floating"
            control_center_position = "center"
            launcher_position = "center"
            list_item_background = true
            open_near_click_control_center = true
            session_placement = "floating"
            session_position = "center"
            wallpaper_placement = "floating"
            wallpaper_position = "center"

            [shell.screen_corners]
            size = 1

            [shell.screenshot]
            confirm_region = true
            show_cursor = true

            [shell.session]
            grid = true
            grid_columns = 4

                [[shell.session.actions]]
                action = "logout"
                countdown_seconds = 0.0
                enabled = true
                shortcut = "1"
                variant = "default"

                [[shell.session.actions]]
                action = "lock_and_suspend"
                countdown_seconds = 0.0
                enabled = true
                shortcut = "2"
                variant = "default"

                [[shell.session.actions]]
                action = "reboot"
                countdown_seconds = 0.0
                enabled = true
                shortcut = "3"
                variant = "default"

                [[shell.session.actions]]
                action = "shutdown"
                countdown_seconds = 0.0
                enabled = true
                shortcut = "4"
                variant = "destructive"

                [[shell.session.actions]]
                action = "lock"
                countdown_seconds = 0.0
                enabled = false
                shortcut = "1"
                variant = "default"

            [shell.window_switcher]
            colorize_icons = true

        [system.monitor]
        enabled = false

        [theme]
        builtin = "Rosé Pine"
        community_palette = "Oxocarbon"
        custom_palette = "_live_preview"
        mode = "dark"
        source = "wallpaper"
        wallpaper_scheme = "m3-monochrome"

            [theme.templates]
            community_ids = [ "steam" ]
            enable_builtin_templates = false

        [wallpaper]
        directory = "/home/hezaki/Downloads"
        favorite = []
        fill_color = "on_primary"
        per_monitor_directories = true
        transition = [ "zoom" ]
        transition_on_startup = true

            [wallpaper.default]
            path = "/home/hezaki/Downloads/Pictures/wallhaven-lqjmy2.png"

            [wallpaper.last]
            path = "/home/hezaki/Downloads/Pictures/wallhaven-lqjmy2.png"

            [wallpaper.monitors.DP-2]
            path = "/home/hezaki/Downloads/Pictures/wallhaven-lqjmy2.png"

        [widget.active_window]
        colorize_icons = true
        empty_label = "~"
        icon_size = 15
        max_length = 646
        min_length = 325
        scale = 1.05
        show_empty_label = true
        title_scroll = "always"

        [widget.audio_visualizer]
        bands = 11
        color_2 = "on_tertiary"
        interactive = false
        mirrored = false
        reversed = true
        width = 35

        [widget.battery]
        display_mode = "graphic"
        hide_when_full = true
        scale = 0.6000000000000001
        show_glyph = false
        show_label = false
        show_tooltip = true

        [widget.brightness]
        show_label = false

        [widget.clock]
        font_family = "JetBrains Mono"
        format = "{:%H:%M} — {:%d:%m}"

        [widget.control-center]
        capsule_padding = 3
        color = "primary"
        custom_image = "/home/hezaki/Downloads/StickerLogo/nix-snowflake-white.svg"
        custom_image_colorize = true
        glyph = ""
        scale = 1.1500000000000001

        [widget.input_volume]
        show_label = false

        [widget.keyboard_layout]
        font_family = "JetBrains Mono"
        show_glyph = false

        [widget.launcher]
        glyph = "noctalia"

        [widget.media]
        circular_album_art = true
        hide_when_idle = true
        hide_when_no_media = true
        rotate_album_art = true
        scale = 1.2
        scroll_repeat = "gesture"
        title_scroll = "always"

        [widget.network]
        show_label = false

        [widget.output_volume]
        show_label = false

        [widget.power_profile]
        scale = 1.05

        [widget.sysmon]
        stat = "cpu_temp"

        [widget.taskbar]
        capsule_radius = 8
        colorize_icons = true
        group_by_workspace = true
        icon_scale = 0.9
        show_workspace_label = false
        workspace_group_capsule = false

        [widget.tray]
        colorize_icons = true
        drawer = true

        [widget.weather]
        font_family = "JetBrains Mono"
        font_scale = 0.9000000000000001
        interactive = false
        scale = 1.1500000000000001

        [widget.workspaces]
        capsule = true
        colorize_icons = true
        focused_output_only = true
        font_family = "JetBrains Mono"
        font_scale = 0.98
        labels_only_when_occupied = true
        monitors = [ "*" ]
        pill_scale = 0.75
        show_glyph = false
        show_labels = false
      '';
  };
}
