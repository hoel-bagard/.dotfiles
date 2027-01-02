# Language toolchains, which install the per-project tools themselves:
# - uv: Python versions and the project's tools (pyright, ruff, ty...), in its venv.
# - rustup: Rust toolchains (cargo, rustc, rustfmt, rust-analyzer), per project (rust-toolchain.toml).
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    uv
    rustup
  ];
}
