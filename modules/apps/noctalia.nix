{
  self,
  inputs,
  ...
}: {
  flake.homeModules.noctalia = {
    pkgs,
    lib,
    ...
  }: {
    imports = [
      inputs.noctalia.homeModules.default
    ];
    programs.noctalia-shell = {
      enable = true;
      settings = ./noctalia.settings.json;
      # package = self.packages.${pkgs.stdenv.hostPlatform.system}.myNoctalia;
    };
  };

  perSystem = {
    pkgs,
    lib,
    ...
  }: {
    packages.myNoctalia = inputs.wrapper-modules.wrappers.noctalia-shell.wrap {
      inherit pkgs;
      settings = builtins.fromJSON (builtins.readFile ./noctalia.settings.json);
    };
  };
}
