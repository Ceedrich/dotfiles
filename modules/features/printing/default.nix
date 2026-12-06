{
  flake.nixosModules.printing = {pkgs, ...}: {
    services = {
      printing = {
        enable = true;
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
