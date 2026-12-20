{ lib, pkgs, ... }: {
  hardware = {
    cpu.intel.updateMicrocode = lib.mkDefault true;

    enableRedistributableFirmware = lib.mkForce false;

    firmwareCompression = lib.mkForce "none";

    wirelessRegulatoryDatabase = lib.mkDefault true;

    firmware = lib.mkForce [ pkgs.firmware-acer-aspire-e1-471 ];
  };
}
