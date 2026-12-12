{ stable, unstable, ... }: {
  environment.systemPackages = [
    unstable.telegram-desktop
    unstable.keepassxc
    unstable.chromium
    unstable.waypaper
    unstable.foliate
    unstable.motrix

    stable.super-productivity
    stable.freecad
    stable.gmsh
    stable.calculix-ccx
    stable.krita
    stable.netgen
  ];
}
