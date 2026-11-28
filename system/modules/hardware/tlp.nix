{ pkgs, lib, ... }:

{
  # Disable conflicting power management daemons
  services.power-profiles-daemon.enable = false;
  services.auto-cpufreq.enable = false;

  services.tlp = {
    enable = true;
    settings = {
      # -----------------------------------------------------------------------
      # CPU Governor & Energy Performance Preference (intel_pstate)
      # -----------------------------------------------------------------------
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

      # Intel EPP values: performance, balance_performance, balance_power, power
      CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";

      # Disable Intel Turbo Boost on battery
      CPU_BOOST_ON_AC = 1;
      CPU_BOOST_ON_BAT = 0;
      CPU_HWP_DYN_BOOST_ON_AC = 1;
      CPU_HWP_DYN_BOOST_ON_BAT = 0;

      # Direct frequency cap to 1.1 GHz (1,100,000 kHz)
      # 800 MHz (800,000 kHz) is the hardware minimum floor for i5-11400H
      CPU_SCALING_MIN_FREQ_ON_BAT = 800000;
      CPU_SCALING_MAX_FREQ_ON_BAT = 1100000;

      # Percentage cap matching ~1.1 GHz against 4.5 GHz max boost (~24.4%)
      CPU_MIN_PERF_ON_BAT = 0;
      CPU_MAX_PERF_ON_BAT = 25;

      # -----------------------------------------------------------------------
      # Intel UHD Graphics (Hardware floor is 350 MHz)
      # -----------------------------------------------------------------------
      INTEL_GPU_MIN_FREQ_ON_BAT = 350;
      INTEL_GPU_MAX_FREQ_ON_BAT = 500;
      INTEL_GPU_BOOST_FREQ_ON_BAT = 500;

      # -----------------------------------------------------------------------
      # ACPI Platform Profiles & PCIe Power Management
      # -----------------------------------------------------------------------
      # Uses "quiet" (Acer Nitro 5 ACPI firmware supports: quiet, balanced, balanced-performance, performance)
      PLATFORM_PROFILE_ON_AC = "performance";
      PLATFORM_PROFILE_ON_BAT = "quiet";

      # Must be "auto" on battery to allow discrete GPU (RTX 3050) to enter D3cold sleep
      PCIE_ASPM_ON_AC = "default";
      PCIE_ASPM_ON_BAT = "powersave";
      RUNTIME_PM_ON_AC = "on";
      RUNTIME_PM_ON_BAT = "auto";

      # -----------------------------------------------------------------------
      # Storage & Peripherals
      # -----------------------------------------------------------------------
      AHCI_RUNTIME_PM_ON_BAT = "auto";
      SATA_LINKPWR_ON_BAT = "min_power";

      # Audio chip power-saving timeout (1 sec)
      SOUND_POWER_SAVE_ON_BAT = 1;
      SOUND_POWER_SAVE_CONTROLLER_ON_BAT = "Y";

      # USB autosuspend
      USB_AUTOSUSPEND = 1;
    };
  };
}