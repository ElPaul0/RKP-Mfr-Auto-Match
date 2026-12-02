# Install

[README](../README.md) · **English** · [简体中文](zh-CN/install.md)

Flash the zip from Releases in KSU / APatch / Magisk. If an old hardcoded module like `rkp_nubia` is still present, `customize.sh` disables it non-destructively (it can be re-enabled from the manager) so both modules do not fight over `ro.product.manufacturer`.

- If you are updating from a previous version and the Zygisk native libraries did not change (WebUI / script-only updates), `customize.sh` hot-installs directly into `/data/adb/modules/rkp_mfr_auto` and clears KernelSU's pending `update` marker so the WebUI stays accessible right away without a reboot.
- On a first install, whenever the Zygisk `.so` changes, or when an update has to reset an old Zygisk setting, it installs the normal way and the module card asks for a reboot.
- You can also tap **Hot Apply** in the WebUI after swapping keyboxes or switching keystore modules.
- Removing the module runs `uninstall.sh`, which deletes `/data/adb/rkp_mfr_auto.*` and the private export directory. Props return to their stock values on the next reboot.

## Updates and canary

**Settings > Updates** in the WebUI checks GitHub only when you press **Check for update**, then installs with your module manager (KernelSU, APatch or Magisk). Three channels:

| Channel | What it follows |
| --- | --- |
| Release (default) | The newest full release. |
| Pre-release | The newest release or pre-release (`vX.Y.Z-pre.N`), never the canary. |
| Canary | The rolling CI build of the `main` branch, may be broken. Use it only to test. |

The canary is a pre-release called `canary` that CI deletes and recreates on every push to `main`, so its date is the time of the last build. It holds one zip, `rkp-mfr-auto-canary-<version>-<commit>.zip`, and its notes carry the `versionCode`, which is how the WebUI knows a canary is newer than the one you have. You can also flash that zip by hand.

The download only accepts files from this repository's releases and is checked to be this module (`id=rkp_mfr_auto`) before anything is installed; if a step fails nothing is changed. The installer output is kept in `/data/adb/rkp_mfr_auto.update.log`. The normal rules above apply: a WebUI / script-only update is live right away (reload the WebUI), a change in the Zygisk code asks for a reboot.

Check what got detected:
```sh
su -c cat /data/adb/modules/rkp_mfr_auto/last.log
```

Test detection without changing props:
```sh
su -c "/data/adb/ksu/bin/busybox sh /data/adb/modules/rkp_mfr_auto/post-fs-data.sh --dry-run"
```

`--dry-run` prints the detected keystore module, every keybox that was inspected, the chosen `map[3]` manufacturer and any compatibility warnings.
