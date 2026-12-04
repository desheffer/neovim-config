inputs:

{
  config,
  lib,
  pkgs,
  ...
}:

let
  lib' = import ../lib inputs;

in
{
  imports = [
    (import ./neovim.nix inputs)
    (import ./whichkey.nix inputs)

    (import ./buffer.nix inputs)
    (import ./colorscheme.nix inputs)
    (import ./completion.nix inputs)
    (import ./dashboard.nix inputs)
    (import ./editing.nix inputs)
    (import ./explorer.nix inputs)
    (import ./finder.nix inputs)
    (import ./general.nix inputs)
    (import ./git.nix inputs)
    (import ./lsp.nix inputs)
    (import ./navigation.nix inputs)
    (import ./preview.nix inputs)
    (import ./register.nix inputs)
    (import ./status.nix inputs)
    (import ./syntax.nix inputs)
    (import ./tmux.nix inputs)
    (import ./whitespace.nix inputs)
    (import ./window.nix inputs)
  ];

  config._module.args.pkgs' = lib'.mkPkgs pkgs.stdenv.hostPlatform.system;
}
