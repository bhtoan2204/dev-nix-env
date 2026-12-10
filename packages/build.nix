{ pkgs }:

let
  pythonEnvironment = pkgs.python3.withPackages (
    pythonPackages: with pythonPackages; [
      pip
      black
      autopep8
      pycodestyle
    ]
  );
in
with pkgs;
[
  dotnet-sdk_8
  clang
  gnumake
  cmake
  ninja
  pkg-config
  openssl
  nixfmt
  shellcheck
  shfmt
  stylua
  pythonEnvironment
]
