{ pkgs, ... }:

{
  # Uncomment the line below ONLY if home-manager.useGlobalPkgs is NOT set to true:
  # nixpkgs.config.allowUnfree = true;

  home.packages = with pkgs; [
    ffmpeg
    shotcut
    vlc
    obs-studio-plugins.obs-vkcapture
  ];

  programs.obs-studio = {
    enable = true;
    package = pkgs.obs-studio.override {
      cudaSupport = true;
    };
    plugins = with pkgs.obs-studio-plugins; [
      advanced-scene-switcher
      obs-pipewire-audio-capture
      obs-vkcapture
      obs-teleport
      obs-multi-rtmp
      obs-move-transition
      obs-scene-as-transition
      obs-transition-table
      distroav
    ];
  };
}