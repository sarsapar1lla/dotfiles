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

  services.displayManager.autoLogin.enable = false;
}
