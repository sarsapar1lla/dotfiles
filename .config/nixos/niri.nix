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

  # Needed for auto-sync with the greeter
  security.polkit = {
    enable = true;
    enablePkexecWrapper = true;
  };

  services.displayManager.autoLogin.enable = false;
}
