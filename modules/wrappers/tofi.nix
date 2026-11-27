{ self, ... }: {
  flake.wrappers.tofi = { wlib, inputs', ... }: {
    imports = [
      wlib.wrapperModules.tofi
      self.nixosModules.inputs
    ];

    settings = {
      include = "${inputs'.catppuccin.packages.tofi}/catppuccin-macchiato";
      drun-launch = true;
      placeholder-text = ":3";
    };
  };
}
