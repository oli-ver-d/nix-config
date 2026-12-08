# NixOS Dotfiles — Claude Maintainer Guide

## Overview
NixOS configuration for a Dell XPS laptop (hostname: `xps`). Uses flake-parts + import-tree ("dendritic pattern") to auto-discover modules under `modules/`.

## Architecture

### Flake Structure
- **Entry**: `flake.nix` → `flake-parts.lib.mkFlake` with `import-tree ./modules`
- **Parts config**: `modules/parts.nix` — systems list, home-manager flake module import
- **Host definition**: `modules/hosts/xps/default.nix` — wires `xpsConfiguration` + `myHomeManager` into `nixosConfigurations.xps`

### Module Layers
All modules are auto-imported by import-tree. Each file sets attributes under `flake.*` or `perSystem`.

| Path | Purpose | Namespace |
|------|---------|-----------|
| `modules/hosts/xps/configuration.nix` | System config (nvidia, hyprland, packages) | `flake.nixosModules.xpsConfiguration` |
| `modules/hosts/xps/hardware.nix` | Hardware/filesystems | `flake.nixosModules.xpsHardware` |
| `modules/hosts/xps/home.nix` | Home-manager user config | `flake.homeModules.hitecModule` + `flake.homeConfigurations.hitec` |
| `modules/features/fonts.nix` | Font packages | `flake.nixosModules.fonts` |
| `modules/features/home-manager.nix` | HM NixOS integration module | `flake.nixosModules.myHomeManager` |
| `modules/home-features/*.nix` | Per-app home-manager modules | `flake.homeModules.*` (helix, kitty, noctalia, zsh) |
| `modules/wrapped-apps/*.nix` | nix-wrapper-modules packages | `perSystem.packages.*` (myHelix, myKitty, myNoctalia) |

### Key Inputs
- `nixpkgs` (unstable), `home-manager`, `flake-parts`, `import-tree`
- `noctalia` (legacy-v4) — desktop shell/bar for Hyprland
- `wrapper-modules` (BirdeeHub/nix-wrapper-modules) — wraps helix/kitty with config baked in
- `nixos-wsl`, `cbr-to-cbz` — **DEAD inputs, should be removed**

## User & System Details
- **User**: hitec (Oliver Dennis)
- **Editor**: helix (`hx`)
- **Shell**: zsh (oh-my-zsh, robbyrussell theme)
- **Terminal**: kitty (Tokyo Night theme, 60% opacity)
- **Desktop**: Hyprland + noctalia-shell bar
- **GPU**: NVIDIA (open kernel module + modesetting)
- **Locale**: en_GB, Europe/London timezone

## Build & Deploy
```sh
# Rebuild and switch (from repo root)
sudo nixos-rebuild switch --flake .#xps

# Update all flake inputs
nix flake update

# Update a single input
nix flake lock --update-input <name>

# Check flake evaluation
nix flake check

# Format nix files
alejandra .
```

## Conventions
- Module files use the outer `{self, inputs, ...}:` pattern for flake-parts compatibility
- Wrapped apps (helix, kitty) use `nix-wrapper-modules` — config is Nix-native, not dotfiles
- Hyprland config is a raw `.conf` file symlinked via `home.file`, not managed by home-manager's hyprland module
- System packages go in `configuration.nix`; user packages go in `home.nix`
- The noctalia bar config is a JSON file at `modules/home-features/noctalia.settings.json`

## Known Issues
- `nixos-wsl` and `cbr-to-cbz` inputs are dead (WSL host removed, cbr-to-cbz commented out)
- `wrapper-modules` input doesn't `follows = "nixpkgs"` — brings a separate nixpkgs copy
- `noctalia.settings.json` has avatar path `/home/drfoobar/.face` instead of `/home/hitec/.face`
- Zsh alias `tb` points to nonexistent `~/dotfiles/scripts/kitty_background.sh`
- Helix config defines `pylyzer` language server but doesn't install it in `extraPackages`
