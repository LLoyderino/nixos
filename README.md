# NixOS configuration

This is my personal laptop's [NixOS](https://nixos.org) and VMWare virtual machine
configuration.

Hosts are managed as follows:
```sh
.
├── build.sh   # nixos-rebuild build
├── switch.sh  # nixos-rebuild switch
├── common
│   └── configuration.nix
├── hosts
│   ├── laptop
│   │   ├── configuration.nix
│   │   └── hardware-configuration.nix
│   └── vmware
│       ├── configuration.nix
│       └── hardware-configuration.nix
```

Not using flakes nor home manager as this suffices.

## Installation

1. Clone the repository to `/etc/nixos`
2. Regenerate the hardware configuration with `nixos-generate-config`
3. Copy and set the `.env` file `cp .env.example .env`
4. Build the system with `./build.sh` or `./switch.sh`
