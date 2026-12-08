# dotfiles

NixOS configuration for a Dell XPS laptop, using [flake-parts](https://flake.parts) and [import-tree](https://github.com/vic/import-tree) for automatic module discovery.

## Structure

```
modules/
  parts.nix                  # flake-parts config (systems, home-manager import)
  hosts/xps/
    default.nix              # host definition, wires nixosConfigurations.xps
    configuration.nix        # system config (nvidia, hyprland, packages)
    hardware.nix             # hardware & filesystems
    home.nix                 # home-manager user config
  system/
    fonts.nix                # font packages
    home-manager.nix         # home-manager NixOS integration
  apps/
    helix.nix                # editor (via nix-wrapper-modules)
    kitty.nix                # terminal (via nix-wrapper-modules)
    noctalia.nix             # desktop shell/bar for Hyprland
    luciole.nix              # file browser
  home/
    zsh.nix                  # shell config (oh-my-zsh)
```

All modules are auto-imported by import-tree. Each file sets attributes under `flake.*` or `perSystem`.

## Key Inputs

- **nixpkgs** (unstable)
- **home-manager**
- **noctalia** — desktop shell/bar for Hyprland
- **wrapper-modules** — wraps helix/kitty with Nix-native config

## Usage

Requires [mask](https://github.com/jacobdeichert/mask) as a task runner.

```sh
mask build          # rebuild and switch to new config
mask update         # update all flake inputs
mask gc             # garbage collect the nix store
mask optimise       # deduplicate the nix store
mask list           # list available NixOS generations
mask format         # format nix files with alejandra
mask check          # evaluate the flake
```
