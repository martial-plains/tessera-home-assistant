# Tessera for Home Assistant

A Home Assistant add-on repository for [Tessera](https://github.com/martial-plains/tessera), your own
music library, podcasts, video and radio.

## Install

1. In Home Assistant: Settings > Apps (Add-ons on older versions) > Store > menu (top right) > Repositories.
2. Add `https://github.com/martial-plains/tessera-home-assistant`.
3. Install **Tessera**, set a setup code in its Configuration tab, and start it.

Read `tessera/DOCS.md` for the first-time setup. It also shows in the add-on's Documentation tab.

## Layout

```
repository.yaml            describes this repository to Home Assistant
tessera/                   the add-on
  config.yaml              name, version, ports, options
  Dockerfile               builds Tessera from a tagged release of its source
  translations/en.yaml     labels for the options
  DOCS.md, CHANGELOG.md    shown in the add-on's tabs
  icon.png, logo.png
.github/workflows/
  build.yaml               builds the images and pushes them to ghcr.io when you tag a release
  lint.yaml                checks the add-on files on every push
```

## Publishing (once)

This repository is set up for the `martial-plains` GitHub account. The Tessera source repository (`martial-plains/tessera`) must be public, or the Dockerfile cannot download it.

In the repository's Settings > Actions > General, allow workflows
to have read and write permissions, so the build can publish the image. After the first build, open the
package under your profile > Packages and make it public, or Home Assistant cannot pull it.

## Releasing a new version

1. Tag the Tessera source repository, for example `v0.4.0`.
2. Here, change `version` in `tessera/config.yaml` to `0.4.0` and add a line to `tessera/CHANGELOG.md`.
3. Commit, then tag this repository `v0.4.0` and push the tag. The workflow builds `amd64` and `aarch64`
   images and publishes `ghcr.io/martial-plains/tessera-addon:0.4.0`.
4. Home Assistant shows the update after it next checks the store.

The tag in this repository and `version` in `config.yaml` must match. The workflow stops if they don't.

## Trying it locally without GitHub

Copy the `tessera/` folder into your Home Assistant `addons` share, delete the `image:` line from its
`config.yaml` so Home Assistant builds it on the machine, set `TESSERA_REPO` and `TESSERA_REF` in the
Dockerfile, and install it from Local add-ons. The first build takes a while, because it compiles Tessera.
