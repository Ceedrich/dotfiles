{
  withSystem,
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations = let
    system = "x86_64-linux";
  in
    withSystem system ({
      self',
      inputs',
      ...
    }: let
      selfpkgs = self'.packages;
      mkNixos = hostname: users:
        inputs.nixpkgs.lib.nixosSystem {
          specialArgs = let
            pkgs-unstable = import inputs.nixpkgs-unstable {inherit system;};
            selfnixosmodules = self.nixosModules;
          in {
            inherit inputs inputs' selfpkgs selfnixosmodules; # Pass in until fully migrated to dendritic pattern
            inherit pkgs-unstable;
            meta = {inherit hostname;};
          };
          modules =
            [
              self.nixosModules.homelab
              self.nixosModules.logoutCommands
              self.nixosModules.system-core
              self.nixosModules."host-${hostname}"
              {
                home-manager.useGlobalPkgs = true;
                home-manager.useUserPackages = true;
                home-manager.extraSpecialArgs = {inherit selfpkgs;};
                home-manager.sharedModules = [
                  inputs.catppuccin.homeModules.catppuccin
                ];
                home-manager.users = inputs.nixpkgs.lib.genAttrs users (user: {
                  imports = [
                    {
                      home.username = user;
                      home.homeDirectory = "/home/${user}";
                      home.stateVersion = "24.11";
                    }
                  ];
                });
              }
            ]
            ++ builtins.map (user: self.nixosModules."user-${user}") users;
        };
    in {
      jabba = mkNixos "jabba" ["ceedrich"];
      ahsoka = mkNixos "ahsoka" ["ceedrich"];
      satine = mkNixos "satine" ["ceedrich"];
      jarjar = mkNixos "jarjar" ["ceedrich"];
    });
}
