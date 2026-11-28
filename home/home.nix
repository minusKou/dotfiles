{ username, ... }:
{
  home = {
    homeDirectory = "/home/${username}";
    stateVersion = "26.11";
  };

  imports = [
    ./modules
  ];

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "image/png" = [ "image-roll.desktop" ];
      "image/jpeg" = [ "image-roll.desktop" ];
      "image/jpg" = [ "image-roll.desktop" ];
      "image/gif" = [ "image-roll.desktop" ];
      "image/webp" = [ "image-roll.desktop" ];
      "image/bmp" = [ "image-roll.desktop" ];
      "image/svg+xml" = [ "image-roll.desktop" ];
      "image/heic" = [ "image-roll.desktop" ];
      "image/avif" = [ "image-roll.desktop" ];
    };
  };

  programs.home-manager.enable = true;
}
