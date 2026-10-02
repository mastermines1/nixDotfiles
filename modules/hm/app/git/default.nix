{settings, ...}: {
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Mastermines1";
        email = settings.git-email;
      };
    };
  };
  programs.gh = {
    enable = true;
    gitCredentialHelper.enable = true;
  };
}
