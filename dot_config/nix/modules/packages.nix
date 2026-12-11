{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.nil
    pkgs.vim
    pkgs.nixd
    pkgs.nixfmt
  ];

  nix.settings.experimental-features = "nix-command flakes";
}
