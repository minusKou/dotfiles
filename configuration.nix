{ inputs, username, nix-osu-stable, ... }:
{
  imports = [
    ./system/modules
  ];

  # Custom Drives
 fileSystems."/mnt/Sae" = {
   device = "/dev/disk/by-uuid/2c14bfc6-d3b9-4fc9-af2c-8e7a380e002d";
   fsType = "btrfs";
   options = [
     "noatime"
     "compress=zstd:3"
     "ssd"
     "discard=async"
   ];
 };

  fileSystems."/mnt/Jin" = {
    device = "/dev/disk/by-uuid/5102bdc9-8ae0-4f0b-b3de-d5d17fd06f87";
    fsType = "btrfs";
    options = [
      "noatime"
      "compress=zstd:3"
      "ssd"
      "discard=async"
    ];
  };

  # System-wide Font Directory
  fonts.fontDir.enable = true;

  time.timeZone = "Asia/Manila";

  # Home Manager
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "bak";

    extraSpecialArgs = { inherit inputs username; };
    users.alhanz = import ./home/home.nix;
  };

  programs.gamescope = {
    enable = true;
    capSysNice = true; # May need adjustment depending on specific kernel/package versions
  };

  # Required for cudaSupport (NVENC) and distroav (proprietary NDI runtime)
    nixpkgs.config.allowUnfree = true;

    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
      publish = {
        enable = true;
        userServices = true;
      };
    };
    
    networking.firewall = {
      allowedTCPPorts = [
        9999 # obs-teleport default port
      ];
      allowedUDPPorts = [
        9999 # obs-teleport default port
      ];
      allowedTCPPortRanges = [
        { from = 5959; to = 5969; } # NDI messaging/control
        { from = 6960; to = 7999; } # NDI 6 dynamic TCP streams (includes 7022)
      ];
      allowedUDPPortRanges = [
        { from = 5959; to = 5969; } # NDI discovery/control
        { from = 6960; to = 7999; } # NDI 6 dynamic UDP streams (includes 7022)
      ];
    };

  system.stateVersion = "26.11";
}
