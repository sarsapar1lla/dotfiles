{
  ...
}:
{
  programs.niri.enable = true;

  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = [ "timo" ];
    settings = {
      user = {
        default = "timo";
      };
    };
  };

  services.accounts-daemon.enable = true;

  services.gvfs.enable = true;

  services.displayManager.autoLogin.enable = false;
}
