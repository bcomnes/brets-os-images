# brets-os-images
[![Tests][test-img]][test-url]
[![Build Images][build-img]][build-url]

[test-img]: https://github.com/bcomnes/brets-os-images/actions/workflows/test.yml/badge.svg
[test-url]: https://github.com/bcomnes/brets-os-images/actions/workflows/test.yml
[build-img]: https://github.com/bcomnes/brets-os-images/actions/workflows/build-images.yml/badge.svg
[build-url]: https://github.com/bcomnes/brets-os-images/actions/workflows/build-images.yml

Personal flashable Linux OS image configurations built with [imgbuild](https://github.com/bcomnes/imgbuild).

## Images

- **[images/archlinux-arm-rpi5](./images/archlinux-arm-rpi5)**: Arch Linux ARM (`arm64`) for Raspberry Pi 5 and Compute Module 5 (`linux-rpi-16k`, official RPi bootloader/firmware, `etckeeper`, `resizerootfs`, `mac-host`, `throttle.sh`, mDNS, SSH keys).
- **[images/archlinux-x86_64](./images/archlinux-x86_64)**: Arch Linux (`x86_64`) customized from the official `Arch-Linux-x86_64-basic.qcow2` image (`etckeeper`, mDNS, SSH keys).
- **[images/alpine-arm64](./images/alpine-arm64)**: Alpine Linux (`arm64`) customized from the official UEFI `nocloud` `.qcow2` image (`etckeeper`, OpenRC `resizerootfs`/`mac-host`, Avahi mDNS, `doas`/`sudo`, SSH keys).

## GitHub Actions Builds

Trigger on-demand builds from the **Actions** tab (**Build Images** -> **Run workflow**) or with `gh`:

```console
# Build all 7 image profiles
gh workflow run build-images.yml -f target=all

# Build a single profile with custom overrides
gh workflow run build-images.yml -f target=archlinux-arm-rpi5 -f hostname=pi5-lab
```

Each job uploads a compressed `.img.gz` image and matching `.img.gz.sha256` checksum artifact.
ARM64 targets build natively on `ubuntu-24.04-arm` runners and `x86_64` targets build natively on `ubuntu-latest`.

## Local Validation & Builds

Validate every configuration, host profile, and bootstrap script using the `imgbuild` version pinned in `go.mod`:

```console
make test
```

To build locally on Linux (requires `sudo`) or on macOS (using an embedded `imgbuild` binary):

```console
imgbuild build -var-file images/archlinux-arm-rpi5/hosts/raspi5-aarch64.json images/archlinux-arm-rpi5/imgbuild.json
imgbuild build images/archlinux-x86_64/imgbuild.json
imgbuild build -var-file images/alpine-arm64/hosts/alpine-arm64.json images/alpine-arm64/imgbuild.json
```

## License

MIT
