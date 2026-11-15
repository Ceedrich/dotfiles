{
  inputs,
  self,
  ...
}: {
  flake.nixosModules.nas = {
    imports = [
      inputs.disko.nixosModules.disko
      self.nixosModules.nasDrives
    ];
  };
}
