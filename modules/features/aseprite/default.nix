{
  flake.nixosModules.aseprite = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [aseprite];
    allowedUnfree = ["aseprite"];
  };
}
