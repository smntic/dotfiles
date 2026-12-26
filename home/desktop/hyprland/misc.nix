{ ... }:

let
  mkLuaInline = str: { _type = "lua-inline"; expr = str; };
in
  {
    wayland.windowManager.hyprland = {
      settings = {
        config.misc = {
          # Disable splash screen
          disable_hyprland_logo = true;
          disable_splash_rendering = true;
  
          # How to disable update messages?
  
          # Animate events like resizeactive
          animate_manual_resizes = true;
        };
  
        env = map (p: { _args = [ p.key p.value ]; }) [
          { key = "XDG_CURRENT_DESKTOP"; value = "Hyprland"; }
          { key = "GTK_IM_MODULE"; value = "fcitx"; }
          { key = "QT_IM_MODULE"; value = "fcitx"; }
          { key = "XMODIFIERS"; value = "@im=fcitx"; }
          { key = "INPUT_METHOD"; value = "fcitx"; }
          { key = "SDL_IM_MODULE"; value = "fcitx"; }
          { key = "GLFW_IM_MODULE"; value = "ibus"; }
        ];
      };
    };
  }
