self:
{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.programs.neovim-config;

in
{
  options.programs.neovim-config = {
    enable = lib.mkEnableOption "Doug's Neovim configuration";
  };

  config = lib.mkIf cfg.enable {
    # Use this flake's package, so that the plugin versions match the
    # configuration.
    home.packages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.default ];
  };
}
