{ lib, pkgs, ... }:

let
  groups = import ../../packages { inherit pkgs; };
  managedByHomeManager = with pkgs; [
    git
    neovim
    tmux
    fzf
    zoxide
    direnv
    nix-direnv
  ];
in
{
  home.packages = lib.filter (package: !(lib.elem package managedByHomeManager)) groups.all;

  home.sessionPath = [
    "$HOME/go/bin"
    "$HOME/.local/bin"
  ];

  home.sessionVariables = {
    DOTNET_CLI_TELEMETRY_OPTOUT = "1";
    DOTNET_SKIP_FIRST_TIME_EXPERIENCE = "1";
    EDITOR = "nvim";
    VISUAL = "nvim";
    PAGER = "less -FR";
    GOPATH = "$HOME/go";
  };
}
