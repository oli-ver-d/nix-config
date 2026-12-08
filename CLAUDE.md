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
| `modules/system/fonts.nix` | Font packages | `flake.nixosModules.fonts` |
| `modules/system/home-manager.nix` | HM NixOS integration module | `flake.nixosModules.myHomeManager` |
| `modules/apps/*.nix` | Per-app home-manager modules + wrapper packages | `flake.homeModules.*` + `perSystem.packages.*` (helix, kitty, noctalia) |
| `modules/home/zsh.nix` | Zsh shell config | `flake.homeModules.zsh` |

### Key Inputs
- `nixpkgs` (unstable), `home-manager`, `flake-parts`, `import-tree`
- `noctalia` (v5) — desktop shell/bar for Hyprland (uses its own homeModule, not wrapper-modules)
- `wrapper-modules` (BirdeeHub/nix-wrapper-modules) — wraps helix/kitty with config baked in (follows nixpkgs)

## User & System Details
- **User**: hitec (Oliver Dennis)
- **Editor**: helix (`hx`)
- **Shell**: zsh (oh-my-zsh, robbyrussell theme)
- **Terminal**: kitty (Tokyo Night theme, 60% opacity)
- **Desktop**: Hyprland (>= 0.57, Lua config) + noctalia v5 bar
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
- Hyprland config is a raw Lua file (`modules/hosts/xps/hyprland/hyprland.lua`) symlinked via `home.file`, not managed by home-manager's hyprland module. Hyprland 0.57+ no longer reads `.conf`. Validate with `Hyprland --verify-config -c <file>`; API stubs live at `<hyprland>/share/hypr/stubs/hl.meta.lua`
- System packages go in `configuration.nix`; user packages go in `home.nix`
- Noctalia config is Nix attrs in `modules/apps/noctalia.nix`, rendered to `~/.config/noctalia/config.toml` (v5 TOML schema, snake_case). Check with `noctalia config validate` — unknown keys are only warnings and are silently ignored

## Known Issues
None currently.
