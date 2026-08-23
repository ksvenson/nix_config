{ inputs, config, lib, pkgs, modulesPath, ... }: {
  imports =
    [ "${inputs.nixpkgs}/nixos/modules/installer/scan/not-detected.nix"
    ];

  boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "nvme" "usbhid" "usb_storage" "sd_mod" ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

  #############################################################
  # Extra config added to catch the suspend/reboot hang
  boot.kernelParams = [
    "no_console_suspend"
    "pm_debug_messages"
    "nowatchdog"
    # convert a silent hang into a recorded panic:
    "nmi_watchdog=1"
    "panic_on_hardlockup=1"
    "printk.devkmsg=on"
  ];
  boot.crashDump.enable = false;   # pstore is enough; kdump is heavier
  #############################################################

  fileSystems."/" =
    { device = "/dev/disk/by-uuid/59cb076e-555b-4d09-a94a-3993faa6823b";
      fsType = "ext4";
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/D546-01A0";
      fsType = "vfat";
      options = [ "fmask=0077" "dmask=0077" ];
    };

  swapDevices =
    [ { device = "/dev/disk/by-uuid/9e5f8fba-9f97-4753-bac5-c0d81e260bf2"; }
    ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
