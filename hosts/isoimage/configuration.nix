{
  lib,
  pkgs,
  inputs,
  modulesPath,
  ...
}:
{
  imports = [
    "${modulesPath}/installer/cd-dvd/installation-cd-minimal.nix"
    ./firmware.nix
    ./networking.nix
  ];

  time.timeZone = lib.mkDefault "Asia/Jakarta";

  nixpkgs = {
    overlays = [ inputs.asep5k.overlays.default ];
    hostPlatform = lib.mkForce "x86_64-linux";
  };

  nix.settings = {
    experimental-features = [
      "flakes"
      "nix-command"
    ];
  };

  security = {
    sudo.enable = lib.mkForce false;
    doas = {
      enable = lib.mkForce true;
      extraRules = lib.mkDefault [
        {
          groups = [ "wheel" ];
          keepEnv = true;
          persist = true;
        }
      ];
    };
  };

  environment.systemPackages = with pkgs; [
    doas-sudo-shim
    doasedit
    git
    curl
    tmux
    e2fsprogs
    rsync
  ];

  services.openssh = {
    enable = true;
    settings.PermitRootLogin = "no";
  };

  # Editor defauklt (nvim) сука
  programs = {
    nano.enable = lib.mkForce false;
    neovim = {
      enable = lib.mkForce true;
      viAlias = lib.mkDefault true;
      vimAlias = lib.mkDefault true;
      defaultEditor = lib.mkForce true;
    };

  };

  boot = {
    initrd.kernelModules = lib.mkDefault [ "i915" ];
    extraModprobeConfig = "blacklist b43";
  };

}
