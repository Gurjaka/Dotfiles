{
  pkgs,
  user,
  shell,
  ...
}: {
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."${user}" = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "audio"
      "pipewire"
      "gamemode"
    ]; # Enable ‘sudo’ for the user.

    shell = pkgs.${shell};
  };
}
