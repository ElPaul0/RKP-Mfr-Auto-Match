# WebUI: developer option

For developers and people asked to help debug. Users report through **Report Issue** and do not need any of this, which
is why the user docs do not mention it.

## Turning it on and off

Tap the status banner on **Home** 5 times within 2 seconds. A toast confirms it. The same taps turn it off again.

It is kept: the WebUI writes `/data/adb/rkp_mfr_auto.dev` (root only), and `post-fs-data.sh --status` reports it as
`DEV_OPTION=1`, so it is still on the next time the WebUI opens. Uninstalling the module removes the file. Turning on the
debug log does not turn it on.

## What it shows

**Settings > Debug Logging: the log tools.** The log viewer, **Export Log** (a root-only copy at
`/data/adb/rkp_mfr_auto_export/`), **Refresh**, **Copy**, **Clear** and **Save log to Download**. Save stays greyed out
until the debug log is on; no reboot is needed. It writes `Download/rkp-mfr-auto-log-<date>-<time>.txt` with: timings of
opening the WebUI and of each check, the full diagnostic log, the last boot log, the updater output, the downloaders,
and what the phone still has from before the debug log was on (filtered logcat since boot, processes). Never keybox
contents.

**A fourth tab, Diagnostics: the Props Health Check.** Read-only. It compares the `system` / `vendor` / `odm` /
`product` manufacturer props and `ro.build.fingerprint` against `ro.product.manufacturer`, and shows what a detector
that compares partitions or the fingerprint can see. While the module spoofs the global manufacturer, "Mismatch" is the
expected result there. It used to be a card on Home; a real problem (another module changing the props after this one)
is still shown on Home under possible conflicts, for everyone.

## Error codes

### DEV-01
**The log could not be saved to Download.** The message shows why. Unlock the phone once after boot (shared storage is
not ready before that) and check there is free space, then try again.
