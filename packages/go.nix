{ pkgs }:

with pkgs;
[
  go_1_26
  gopls
  delve
  golangci-lint
  gofumpt
  govulncheck
  gotools
  go-tools
  mockgen
  (nilaway.overrideAttrs { doCheck = false; }) # upstream tests fail on nixpkgs 2026-11-19
  gotests
  gomodifytags
  impl
  go-migrate
  protoc-gen-go
  protoc-gen-go-grpc
]
