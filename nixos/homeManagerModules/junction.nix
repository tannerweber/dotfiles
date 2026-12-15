{
  pkgs,
  lib,
  config,
  ...
}:

let
  junction = "re.sonny.Junction.desktop";
in
{
  options = {
    myModJunction.enable = lib.mkEnableOption "junction modules";
  };

  config = lib.mkIf config.myModJunction.enable {
    home.packages = [
      pkgs.junction
    ];
    xdg.mimeApps = {
      enable = true;
      defaultApplications = {
        "text/*" = junction;
        "x-scheme-handler/http" = junction;
        "x-scheme-handler/https" = junction;
        "application/pdf" = junction;
        "x-scheme-handler/file" = junction;
        "image/png" = junction;
        "image/jpeg" = junction;
        "inode/directory" = junction;
      };
    };

    xdg.desktopEntries.zen-pdf = {
      name = "Zen Browser PDF";
      exec = "zen --name zen %U";
      icon = "zen";
      terminal = false;
      categories = [
        "Office"
        "Viewer"
      ];
      mimeType = [
        "application/pdf"
      ];
    };
  };
}
