{
  flake.nixosModules.printing = {pkgs, ...}: {
    services = {
      printing = {
      };
      avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
      };
    };
  };
}
