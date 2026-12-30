{self, ...}: {
  flake.nixosModules.host-ahsoka = {pkgs, ...}: {
    imports = with self.nixosModules; [
      ./_hardware-configuration.nix
      # ../jarjar/minecraft-servers
      system-graphical
      steam
      bluetooth
    ];

    programs = {
      coolercontrol.enable = true;
      steam.enable = true;
    };
    environment.systemPackages = with pkgs; [
      lact
      clinfo
      jdk25
      prismlauncher

      handbrake
      ldtk
      tiled
    ];

    hardware.graphics = {
      enable32Bit = true;
      enable = true;
      extraPackages = with pkgs; [
        rocmPackages.clr.icd
      ];
    };

    systemd.packages = with pkgs; [lact];
    systemd.services.lactd.wantedBy = ["multi-user.target"];

    system.stateVersion = "24.11";
  };
}
