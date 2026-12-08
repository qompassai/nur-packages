# Qompass AI flake templates

Starter flakes for the platforms Qompass AI ships to, in this repo's
style: pinned `nixpkgs`, `flake-utils`, one example package, and a
complete alphabetical `meta` block (all 44 fields nixpkgs validates,
each documented in the template's own README).

Instantiate with:

```sh
nix flake new -t github:qompassai/nur-packages#<name> my-package
```

| Template | Target | Notes |
|---|---|---|
| [android](./android/README.md) | Android (aarch64-android cross) | Cross-compile for Android (aarch64-android) from a Linux host |
| [jetson-aarch64](./jetson-aarch64/README.md) | NVIDIA Jetson (aarch64-linux) | aarch64-linux packages for NVIDIA Jetson dev kits |
| [linux-x86_64](./linux-x86_64/README.md) | Linux (x86_64-linux, native) | Native x86_64-linux package template |
| [macos](./macos/README.md) | macOS (x86_64-darwin + aarch64-darwin) | macOS packages for x86_64-darwin and aarch64-darwin |
| [windows](./windows/README.md) | Windows (x86_64-windows cross, MinGW-w64) | Cross-compile for x86_64-windows (MinGW-w64) from a Linux host |
| [iphone](./iphone/README.md) | iPhone / iOS (aarch64-ios cross) | iOS (aarch64-ios) cross template - evaluation-grade, see the README limits |

`default` (no `#name`) is the linux-x86_64 template.

Each template directory is self-contained and follows the
consolidated-files pattern: `flake.nix` is the single control panel
(inputs, package, dev shell, and the full `meta` block), `src/hello.c`
is the example source, and `README.md` covers instantiation, building,
the target's limitations, and the full meta field reference.
The field set and types come from the `metaType` record in nixpkgs'
`pkgs/stdenv/generic/check-meta.nix`.
