<p align="center">
  <img alt="header" src="https://shieldcn.dev/header/gradient.svg?title=ZMK+Corne+Firmware&amp;subtitle=A+delightful+component+library&amp;logo=qmk&amp;mode=dark" />
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/header/grid.svg?title=Stavros+Corne&amp;subtitle=Wireless+split+keyboard+firmware&amp;theme=blue&amp;align=left&amp;mode=dark">
    <img src="https://shieldcn.dev/header/grid.svg?title=Stavros+Corne&amp;subtitle=Wireless+split+keyboard+firmware&amp;theme=blue&amp;align=left&amp;mode=light" alt="Stavros Corne — wireless split keyboard firmware">
  </picture>
</p>

<p align="center">
  <a href="https://github.com/nikero41/zmk-config-corne/actions/workflows/build.yml">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/github/ci/nikero41/zmk-config-corne.svg?workflow=build.yml&amp;branch=main&amp;variant=secondary&amp;mode=dark">
      <img src="https://shieldcn.dev/github/ci/nikero41/zmk-config-corne.svg?workflow=build.yml&amp;branch=main&amp;variant=secondary&amp;mode=light" alt="Firmware build status">
    </picture>
  </a>
  <a href="https://github.com/zmkfirmware/zmk/tree/v0.3">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/badge/ZMK-v0.3-2563eb.svg?variant=secondary&amp;mode=dark">
      <img src="https://shieldcn.dev/badge/ZMK-v0.3-2563eb.svg?variant=secondary&amp;mode=light" alt="ZMK v0.3">
    </picture>
  </a>
  <a href="https://nicekeyboards.com/nice-nano/">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/badge/Controller-nice%21nano%20v2-2563eb.svg?variant=secondary&amp;mode=dark">
      <img src="https://shieldcn.dev/badge/Controller-nice%21nano%20v2-2563eb.svg?variant=secondary&amp;mode=light" alt="nice!nano v2 controller">
    </picture>
  </a>
</p>

Personal ZMK config for a wireless Corne

## Keymap

[![Stavros Corne keymap: layers, tap and hold actions, and combos](keymap-drawer/corne.svg)](keymap-drawer/corne.svg)

Generated from [`config/corne.keymap`](config/corne.keymap) with [Keymap Drawer](https://github.com/caksoylar/keymap-drawer). Click the diagram for a full-size view.

To regenerate the diagram locally, install Keymap Drawer with [pipx](https://pipx.pypa.io/) and Python 3.12 or newer, then run from the repository root:

```sh
pipx install keymap-drawer
make keymap
```

This updates `keymap-drawer/corne.yaml` and `keymap-drawer/corne.svg` without building firmware. Use `pipx upgrade keymap-drawer` to update an existing installation to the latest CLI release.

## Build and flash

Download the left and right UF2 artifacts from a successful [firmware build](https://github.com/nikero41/zmk-config-corne/actions/workflows/build.yml), or install and start Docker Desktop and build both locally from the repository root:

```sh
make build
```

`make` also defaults to the firmware build. The Makefile runs `docker compose run --rm build` and writes `build/corne-left.uf2` and `build/corne-right.uf2`. The first run downloads the ZMK workspace into a Docker volume; later runs reuse it.

Connect one half over USB and double-tap its reset button to enter the bootloader. Copy the matching UF2 onto the mounted drive, then repeat for the other half.

## Customize

- [`config/corne.keymap`](config/corne.keymap) — key bindings and behaviors
- [`config/corne.conf`](config/corne.conf) — Bluetooth, power, display, and pointing settings
- [`build.yaml`](build.yaml) — firmware targets for both halves
- [`keymap_drawer.config.yaml`](keymap_drawer.config.yaml) — diagram styling and custom behavior labels
