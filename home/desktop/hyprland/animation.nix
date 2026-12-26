{ ... }:

{
  wayland.windowManager.hyprland.settings.animation = [
    { 
      leaf = "windows";
      enabled = true;
      speed = 2;
      bezier = "default";
    }
    { 
      leaf = "layers";
      enabled = true;
      speed = 2;
      bezier = "default";
    }
    { 
      leaf = "fade";
      enabled = true;
      speed = 1;
      bezier = "default";
    }
    { 
      leaf = "border";
      enabled = true;
      speed = 3;
      bezier = "default";
    }
    { 
      leaf = "workspaces";
      enabled = true;
      speed = 1;
      bezier = "default";
    }
  ];
}
