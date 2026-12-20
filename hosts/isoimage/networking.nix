{ lib, ... }:
{
  networking = {
    wireless.enable = lib.mkForce false;
    dhcpcd.enable = lib.mkForce false;
    networkmanager.enable = lib.mkForce false;

    wireless.iwd = {
      enable = lib.mkDefault true;
      settings = {
        General = {
          EnableNetworkConfiguration = lib.mkDefault true;
          AddressRandomization = lib.mkDefault "once";
          Country = lib.mkDefault "ID";
        };
        DriverQuirks = {
          PowerSaveDisable = lib.mkDefault "brcmsmac";
          MulticastRxDisable = lib.mkDefault "brcmsmac";
        };
      };
    };
  };

  services.resolved = {
    enable = lib.mkDefault true;
    settings.Resolve = {
      LLMNR = lib.mkDefault false;
      MulticastDNS = lib.mkDefault false;
      DNS = lib.mkDefault [
        "1.1.1.1#cloudflare-dns.com"
        "9.9.9.9#dns.quad9.net"
      ];
      DNSSEC = lib.mkDefault true;
      FallbackDNS = lib.mkDefault [
        "1.0.0.1#one.one.one.one"
        "8.8.8.8#dns.google"
      ];
      DNSOverTLS = lib.mkDefault true;
      Domains = lib.mkDefault [ "~." ];
    };
  };
}
