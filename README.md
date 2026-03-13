# oo7-pam

Standalone Nix flake for building the `pam_oo7.so` PAM module from the upstream
`oo7` source tree.

## Build

```sh
nix build .#default
```

The resulting PAM module is installed at:

```text
result/lib/security/pam_oo7.so
```
