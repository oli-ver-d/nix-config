{
  self,
  inputs,
  ...
}: {
  flake.homeModules.luciole = {
    pkgs,
    lib,
    ...
  }: {
    imports = [
      inputs.luciole.homeModules.default
    ];
    programs.luciole.enable = true;
  };
}
