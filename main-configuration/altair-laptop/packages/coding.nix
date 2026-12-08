{ unstable, stable, ... }: { 
  environment.systemPackages = [
    unstable.rust-analyzer
    unstable.zed-editor
    unstable.python311
    unstable.poetry
    unstable.rustup
    unstable.sublime3 # Вайб
    stable.pkg-config
    stable.openssl
    stable.nodejs
    stable.gcc
  ];
}
