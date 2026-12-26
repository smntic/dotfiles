{ pkgs, lib, ... }:

let
  mkLuaInline = lib.generators.mkLuaInline;

  moveWin = dir: dx: dy: ''
    (function()
      local w = hl.get_active_window()
      if not w then return end
      if w.floating then
        hl.dispatch(hl.dsp.window.move({ x = ${toString dx}, y = ${toString dy}, relative = true }))
      else
        hl.dispatch(hl.dsp.window.move({ direction = "${dir}" }))
      end
    end)
  '';

  b  = keys: dispatcher: { _args = [ keys (mkLuaInline dispatcher) ]; };
  bf = keys: dispatcher: flags: { _args = [ keys (mkLuaInline dispatcher) (mkLuaInline flags) ]; };
in
  {
    home.packages = [
      pkgs.brightnessctl
      pkgs.hyprshot
      pkgs.jq
    ];

    wayland.windowManager.hyprland.settings = {
      bind = [
        # Brightness control
        (b "XF86MonBrightnessUp" ''hl.dsp.exec_cmd("brightnessctl s +10%")'')
        (b "XF86MonBrightnessDown" ''hl.dsp.exec_cmd("brightnessctl s 10%-")'')
        (b "XF86AudioRaiseVolume" ''hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+ -l 1")'')
        (b "XF86AudioLowerVolume" ''hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-")'')
        (b "XF86AudioMute" ''hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")'')

        # Move window
        (b "SUPER + SHIFT + h" (moveWin "l" (-100) 0))
        (b "SUPER + SHIFT + j" (moveWin "d" 0 100))
        (b "SUPER + SHIFT + k" (moveWin "u" 0 (-100)))
        (b "SUPER + SHIFT + l" (moveWin "r" 100 0))
        
        # Resize window
        (b "SUPER + ALT + h" ''hl.dsp.window.resize({ x = -100, y = 0, relative = true })'')
        (b "SUPER + ALT + j" ''hl.dsp.window.resize({ x = 0, y = 100, relative = true })'')
        (b "SUPER + ALT + k" ''hl.dsp.window.resize({ x = 0, y = -100, relative = true })'')
        (b "SUPER + ALT + l" ''hl.dsp.window.resize({ x = 100, y = 0, relative = true })'')

        # Kill active window
        (b "SUPER + SHIFT + Q" ''hl.dsp.window.close()'')

        # Full screen active window
        (b "SUPER + F" ''hl.dsp.window.fullscreen()'')

        # Run apps
        (b "SUPER + D" ''hl.dsp.exec_cmd("uwsm app -- rofi -show drun")'')
        (b "SUPER + RETURN" ''hl.dsp.exec_cmd("uwsm app -- kitty")'')
        (b "SUPER + W" ''hl.dsp.exec_cmd("uwsm app -- firefox")'')

        # Lock screen
        (b "ALT + CTRL + l" ''hl.dsp.exec_cmd("uwsm app -- hyprlock")'')

        # Move focus
        (b "SUPER + h" ''hl.dsp.focus({ direction = "l" })'')
        (b "SUPER + l" ''hl.dsp.focus({ direction = "r" })'')
        (b "SUPER + k" ''hl.dsp.focus({ direction = "u" })'')
        (b "SUPER + j" ''hl.dsp.focus({ direction = "d" })'')

        # Toggle window floating
        (b "SUPER + SHIFT + SPACE" ''hl.dsp.window.float({ action = "toggle" })'')

        # Toggle focus between floating and tiled windows
        (b "SUPER + SPACE" ''
          (function()
            local w = hl.get_active_window()
            if not w then return end
            hl.dispatch(hl.dsp.window.cycle_next({
              floating = not w.floating,
              tiled = w.floating,
            }))
          end)
        '')

        # Move focus between monitors
        (b "SUPER + CTRL + h" ''hl.dsp.focus({ monitor = "l" })'')
        (b "SUPER + CTRL + l" ''hl.dsp.focus({ monitor = "r" })'')

        # Move workspace between monitors
        (b "SUPER + CTRL + SHIFT + h" ''hl.dsp.workspace.move({ monitor = "l" })'')
        (b "SUPER + CTRL + SHIFT + l" ''hl.dsp.workspace.move({ monitor = "r" })'')

        # Switch workspace
        (b "SUPER + 1" ''hl.dsp.focus({ workspace = 10 })'')
        (b "SUPER + 2" ''hl.dsp.focus({ workspace = 9 })'')
        (b "SUPER + 3" ''hl.dsp.focus({ workspace = 8 })'')
        (b "SUPER + 4" ''hl.dsp.focus({ workspace = 7 })'')
        (b "SUPER + 5" ''hl.dsp.focus({ workspace = 6 })'')
        (b "SUPER + 6" ''hl.dsp.focus({ workspace = 5 })'')
        (b "SUPER + 7" ''hl.dsp.focus({ workspace = 4 })'')
        (b "SUPER + 8" ''hl.dsp.focus({ workspace = 3 })'')
        (b "SUPER + 9" ''hl.dsp.focus({ workspace = 2 })'')
        (b "SUPER + 0" ''hl.dsp.focus({ workspace = 1 })'')

        # Move window to workspace
        (b "SUPER + SHIFT + 1" ''hl.dsp.window.move({ workspace = 10, follow = false })'')
        (b "SUPER + SHIFT + 2" ''hl.dsp.window.move({ workspace = 9, follow = false })'')
        (b "SUPER + SHIFT + 3" ''hl.dsp.window.move({ workspace = 8, follow = false })'')
        (b "SUPER + SHIFT + 4" ''hl.dsp.window.move({ workspace = 7, follow = false })'')
        (b "SUPER + SHIFT + 5" ''hl.dsp.window.move({ workspace = 6, follow = false })'')
        (b "SUPER + SHIFT + 6" ''hl.dsp.window.move({ workspace = 5, follow = false })'')
        (b "SUPER + SHIFT + 7" ''hl.dsp.window.move({ workspace = 4, follow = false })'')
        (b "SUPER + SHIFT + 8" ''hl.dsp.window.move({ workspace = 3, follow = false })'')
        (b "SUPER + SHIFT + 9" ''hl.dsp.window.move({ workspace = 2, follow = false })'')
        (b "SUPER + SHIFT + 0" ''hl.dsp.window.move({ workspace = 1, follow = false })'')

        # Take screenshot
        (b "SUPER + Print" ''hl.dsp.exec_cmd("hyprshot --clipboard-only -m region")'')

        # Wayscriber (screen annotation tool)
        (b "SUPER + A" ''hl.dsp.exec_cmd("wayscriber --active")'')

        # fcitx
        (b "SUPER + U" ''hl.dsp.exec_cmd("fcitx5-remote -s keyboard-us")'')
        (b "SUPER + I" ''hl.dsp.exec_cmd("fcitx5-remote -s pinyin")'')
        (b "SUPER + O" ''hl.dsp.exec_cmd("fcitx5-remote -s mozc")'')
        (b "SUPER + P" ''hl.dsp.exec_cmd("fcitx5-remote -s hangul")'')

        # laptop sleep
        (b "SUPER + End" ''hl.dsp.exec_cmd("systemctl suspend")'')

        # Move/resize windows with mouse
        (bf "SUPER + mouse:272" ''hl.dsp.window.drag()'' "{ mouse = true }")
        (bf "SUPER + mouse:273" ''hl.dsp.window.resize()'' "{ mouse = true }")
      ];
    };
  }
