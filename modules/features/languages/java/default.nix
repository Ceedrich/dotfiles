{
  flake.nixosModules.java = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [intellij-idea];
    allowedUnfree = ["intellij-idea"];
  };
}
