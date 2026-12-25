# NAS firmware for the JIDU6411

OpenWrt build for a JioRouter AX6000 JIDU6411 used as a wired home NAS (no Wi-Fi): file sharing (Samba),
a family cloud (OpenCloud + imagor thumbnails), Syncthing, nightly hard-linked snapshots and a daily health check.

- **Source:** openwrt/openwrt PR #26498 head `727ed7916a` = official main `f76496253d` (26 Nov 2026) + the JIDU6J11
  commit. Feeds pinned to the same day (`feeds.conf`). The build refuses any other commit.
- **Our feed (`feed/`):** libde265 + libheif (HEIC decode only), the packages feed's vips with HEIF and WebP on,
  and imagor. `packages.yml` compile-checks them in ~30 min with the official armsr SDK.
- **Two images per run** (`build.yml`, run by hand): `jidu6411` (qualcommbe/ipq95xx, the real box; the 43 MB
  Wi-Fi firmware carve-out is turned off, `patches/`) and `twin` (armsr/armv8 for QEMU, same source and packages,
  plus `ntfs-3g-utils` to fake drives for tests).
- **All kernel modules** are built and signed with a fixed key (secret `APK_SIGN_KEY`), so modules can be added
  later from a local store without reflashing.
- **First boot** (`files/etc/uci-defaults/99-nas-generic`) is safe on any home LAN: DHCP client, never a DHCP/RA
  server, WAN off, unknown drives never mounted, Samba with no shares, every app off.
- **Nothing personal is in this repo or the images.** Per-house settings (SSH key, names, drives, shares, alert
  topic, schedules) are packed on the owner's computer and restored with the flash:
  `sysupgrade -f /tmp/settings.tgz /tmp/<image>`.

## Drive layout the apps expect
Two ext4 partitions, mounted by the settings: `/mnt/server` (programs and app settings, small) and
`/mnt/files` (everything else: the Samba share, OpenCloud's data, Syncthing folders, snapshots).
`/etc/init.d/nas-apps` starts the apps only once both are mounted.

## Apps on the box
| App | Where | Off until |
|---|---|---|
| Samba (+ avahi, wsdd2) | image | shares added by the settings |
| OpenCloud | official `linux-arm64` binary on the server partition (`nas-opencloud-install <version>`, sha256 checked; needs `/lib/ld-linux-aarch64.so.1` → musl, shipped) | `nas-opencloud-install` |
| imagor | image (our feed), 127.0.0.1:8000 only | `uci set imagor.imagor.enabled=1` |
| Syncthing | image | the settings |
| Trusted certificate that renews itself | image (OpenWrt's `acme`), Let's Encrypt through DuckDNS, handed to OpenCloud by `hotplug.d/acme/50-nas-opencloud` | `nas-cert <name>.duckdns.org`, with a DuckDNS token in `/root/duckdns-token` |
| `nas-opencloud-password <user>` | image; sets a new OpenCloud password at the keyboard (about a minute off) | run by hand |
| `nas-snapshot`, `nas-health`, `nas-alert` | image, `/etc/config/nas` | the settings |
