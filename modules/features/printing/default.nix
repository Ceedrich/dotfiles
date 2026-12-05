{
  flake.nixosModules.printing = {pkgs, ...}: {
    services = {
      printing = {
        drivers = with pkgs; [
          gutenprint
          hplip
          splix
        ];
      };
      avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
      };
    };
  };
}
