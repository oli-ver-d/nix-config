# Tasks

## build (system)

> Rebuild and switch to the new config. Options: xps (default), wsl

```zsh
if [[ -z "$system" ]]; then
  export system=xps
fi

echo "Building $system..."
sudo nixos-rebuild switch --flake .#$system
```

## update

> Update all flake inputs

```zsh
nix flake update
```

## check

> Evaluate the flake and check for errors

```zsh
nix flake check
```

## format

> Format all nix files with alejandra

```zsh
alejandra .
```

## optimise

> Deduplicate the nix store by replacing identical files with hard links

```zsh
nix-store --optimise
```

## gc

> Garbage collect unused store paths and old system/user profiles

```zsh
sudo nix-collect-garbage -d
nix-collect-garbage
```

## list

> List available NixOS generations

```zsh
sudo nix-env -p /nix/var/nix/profiles/system --list-generations
```
