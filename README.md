# Fazzite

Custom [bootc](https://github.com/bootc-dev/bootc) image based on
`ghcr.io/ublue-os/bazzite-nvidia:stable`, with a few personal additions.

Published image: `ghcr.io/shfaray/fazzite`

## What's included

- Base: Bazzite (NVIDIA)
- **Clash Verge Rev** — installed from the upstream release RPM
- **ZeroTier One** — from the official ZeroTier repository, service enabled
- **Hibiki** — Flatpak installed from the `hibiki` custom remote
- Config/policy files from `system_files/` copied into the image

## Switching to the image

On a bootc system:

```bash
sudo bootc switch ghcr.io/shfaray/fazzite:latest
sudo systemctl reboot
```

## Verification

The image is signed with cosign. The public key is shipped at
`/etc/pki/containers/shfaray-fazzite.pub` and wired into the container policy
(`system_files/etc/containers/policy.json`), so `podman`/`bootc` verify the
signature automatically.

## Building locally

Requires [just](https://just.systems), podman and jq.

```bash
just build            # build ghcr.io/shfaray/fazzite:latest locally
just rechunk          # flatten/split layers with chunkah
```

Other helper recipes:

- `just check` — validate Justfile syntax
- `just lint` — run shellcheck on all shell scripts
- `just format` — run shfmt on all shell scripts
- `just clean` — remove build artifacts

Image settings (name, organization, description, tag) are defined at the top of the `Justfile`.

## Repository layout

| Path | Purpose |
|---|---|
| `Containerfile` | Image definition and build entrypoint |
| `build_files/build.sh` | Package installs and customizations |
| `system_files/` | Files copied verbatim into `/` |
| `Justfile` | Image settings and build/rechunk/tag helpers used by CI |
| `.github/workflows/build.yml` | Builds, pushes and signs the image |

## License

Apache-2.0 — see [LICENSE](./LICENSE).
