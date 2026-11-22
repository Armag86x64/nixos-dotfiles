{ unstable, ... }: {
  programs.throne = {
    enable = true;
    tunMode.enable = true;
  };

  programs.wireshark = {
    enable = true;
    package = unstable.wireshark;
  };

  environment.systemPackages = [
    unstable.localsend    
  ];
}
