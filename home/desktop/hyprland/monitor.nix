{ ... }:

{
  wayland.windowManager.hyprland.settings = {
    monitor = [
      {
        output = "";
        mode = "preferred";
        position = "auto-left";
        scale = 1;
      }
      {
        output = "eDP-1";
        mode = "preferred";
        position = "0x0";
        scale = 1;
      }
      {
        output = "desc:Dell Inc. DELL P2719H 8ZMZ6R2";
        mode = "preferred";
        position = "auto-right";
        scale = 1;
      }
    ];

    config.workspace = [
      "1, monitor:HDMI-A-1"
    ];

    config = {
      cursor = {
        default_monitor = "HDMI-A-1";
      };
    };
  };
}
