{ ... }:

{
  wayland.windowManager.hyprland.settings = {
    config.general = {
      gaps_in = 3;
      gaps_out = 6;
      border_size = 1;
    };

    config.decoration = {
      shadow = {
        enabled = false;
      };

      blur = {
        enabled = true;
        size = 4;
      };
    };

    config.layerrule = [
      "blur on, match:namespace rofi"
      "blur on, match:namespace kitty"
    ];
  };
}
