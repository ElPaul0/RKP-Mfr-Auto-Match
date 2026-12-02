# Troubleshooting

[README](../README.md) · **English** · [简体中文](zh-CN/troubleshooting.md)

Every error in the WebUI and in the health check (the **Action** button on this module's card) has a code. Tap an error message that says **Tap for help**, the **Help** link in the status banner on Home, or the **Help** button in the update window, and it opens the help for that code. Anything about this module or its WebUI opens the matching section below. When the message is about how Android itself works (Remote Key Provisioning keyboxes), it opens Android's own documentation instead. Every code is listed here as well, with the same outside links.

Still stuck? Turn on the debug log (Settings > Debug Logging), reboot, do what went wrong again, tap **Capture Snapshot**, then **Report Issue**: it opens a pre-filled GitHub issue. Please report there rather than in chats.

| Codes | Area |
| --- | --- |
| [RKP-01 to RKP-06](#rkp-01) | Status banner on Home |
| [UPD-01 to UPD-08](#upd-01) | Updating this module (Settings > Updates) |
| [ADD-01 to ADD-08](#add-01) | Installing the Oh My Keymint WebUI addon (Home > Recommended modules) |
| [SET-01 to SET-06](#set-01) | Saving settings, the app list, Hot Apply and backups |
| [LOG-01 to LOG-03](#log-01) | Debug log and Report Issue |
| [DEV-01](#dev-01) | Developer option |
| [HC-01 to HC-08](#hc-01) | Health check (Action button) |

## Status banner (RKP)

### RKP-01
**Could not read the module status.** The WebUI asks the module's script for its status and got no answer. Open the WebUI from your root manager (KernelSU, APatch or Magisk with a WebUI app), not from a normal browser. If it already is, the module files may be damaged: flash the latest zip again and reboot.

### RKP-02
**No Zygisk backend found.** The per-app part of this module (stock manufacturer for Pixel Camera and the apps in your list) needs Zygisk. Install one of ReZygisk, Zygisk Next, BreZygisk or NeoZygisk, or turn on Zygisk in Magisk, then reboot. The global manufacturer props still work without it. See [How it works](how-it-works.md).

### RKP-03
**The keystore module is disabled.** A keystore module (Oh My Keymint, TrickyStore, TEESimulator...) is installed but switched off in your root manager, so the module does not use its keybox and waits. Switch it on, reboot, then open this page again. See [Keystore modules](keystore.md).

More: [what happens if Oh My Keymint is disabled](https://github.com/qwq233/OhMyKeymint/blob/master/docs/FAQ.md#what-happens-if-i-disable-or-uninstall-omk) (Oh My Keymint FAQ).

### RKP-04
**No keybox.xml found.** None of the supported keystore modules has a keybox in its usual place. Import a keybox in your keystore module first (for Oh My Keymint: its WebUI's Keybox tab), then press **Refresh**. The places checked are listed in [Keystore modules](keystore.md).

More: [what makes a keybox valid](https://github.com/qwq233/OhMyKeymint/blob/master/docs/FAQ.md#what-makes-a-keybox-valid) (Oh My Keymint FAQ).

### RKP-05
**This module is not needed (no RKP keybox).** Not an error. Your keybox is a classic one, not a Remote Key Provisioning (RKP) keybox, so it carries no manufacturer for this module to match and nothing is changed. You can keep the module or remove it.

Opens: [Remote Key Provisioning](https://source.android.com/docs/core/ota/modular-system/remote-key-provisioning) (Android Open Source Project).

### RKP-06
**This module is not needed (no `map[3]` manufacturer).** Not an error. Your keybox is an RKP keybox, but it has no `map[3]` manufacturer field, so there is nothing to match and nothing is changed.

Opens: [Remote Key Provisioning](https://source.android.com/docs/core/ota/modular-system/remote-key-provisioning) (Android Open Source Project).

## Updates (UPD)

### UPD-01
**The download link was refused.** The updater only downloads from this module's own GitHub releases. A different link means the release list looked wrong. Press **Check for update** again; if it keeps happening, report it.

### UPD-02
**No downloader on this phone.** The module brings its own (`bin/dl.jar`, run with Android's `app_process`). If it is missing, the module was installed from an old zip: flash the latest zip once by hand, then updates work from the WebUI again.

### UPD-03
**The download failed.** The update window says what each downloader answered. Usually a connection problem: no internet, a VPN, private DNS or an ad blocker or firewall that blocks `github.com` or `objects.githubusercontent.com`. The updater tries 3 times by itself; after that, fix the connection and press **Try again**. If your internet works fine (other apps and the browser load GitHub), use **Internet works fine? Report it**.

### UPD-04
**The downloaded file does not match the SHA-256 GitHub publishes for it.** The file was deleted and nothing was installed. It was damaged on the way or changed in between (a proxy, a captive portal page, a bad connection). Try again, on another network if you can. If it happens again, report it.

### UPD-05
**The downloaded file is not this module.** Nothing was installed. Usually a web page (login or captive portal) came back instead of the zip. Try again on another network; if it keeps happening, report it.

### UPD-06
**No root manager installer found.** The updater installs with KernelSU (`ksud`), APatch (`apd`) or Magisk. If none of them is found, install the zip by hand from your manager, and report it with your manager's name and version.

### UPD-07
**The installer failed.** The update window shows its own output: the last lines say why. Common causes: not enough space, a manager that refuses to install while it is busy, or a module the manager has marked for removal. Reboot and try again; if it fails again, use **Report bug** (it attaches that output).

### UPD-08
**Could not check GitHub for updates.** No internet, or GitHub's API limit was reached (60 checks per hour per network without a login). Wait a while and check again.

## Installing the WebUI addon (ADD)

### ADD-01
**The download link was refused.** Only the latest release of Najip/OhMyKeymint-webui-addon is downloaded. Try again later; if it keeps happening, report it.

### ADD-02
**No downloader on this phone.** Same as [UPD-02](#upd-02): flash the latest zip of this module once by hand.

### ADD-03
**Could not read the latest release from GitHub.** No internet, or GitHub's API limit was reached. Wait a while and try again.

### ADD-04
**The latest release has no zip to install.** The release may still be uploading. Try again later, or install it by hand from the [addon's releases page](https://github.com/Najip/OhMyKeymint-webui-addon/releases).

### ADD-05
**The download failed.** See [UPD-03](#upd-03).

### ADD-06
**The downloaded file is not the addon.** Its module ID (`omk_control`) is checked before installing. Nothing was installed. Try again; if it keeps happening, report it.

### ADD-07
**No root manager installer found.** See [UPD-06](#upd-06).

### ADD-08
**The installer failed.** Nothing was changed. Reboot and try again, or install the zip by hand from the [addon's releases page](https://github.com/Najip/OhMyKeymint-webui-addon/releases).

## Settings (SET)

### SET-01
**A setting could not be saved.** The module keeps its settings in small files under `/data/adb/` (for example `rkp_mfr_auto.mode` and `rkp_mfr_auto.exclude`). Writing there failed: the WebUI may have lost root access, or `/data` is full or read-only. Check that your root manager still grants the WebUI root, free some space, then try again.

### SET-02
**The mode (whitelist / blacklist) could not be saved.** Same causes as [SET-01](#set-01). The old mode stays in use.

### SET-03
**The app list could not be saved.** Same causes as [SET-01](#set-01). The old list stays in use.

### SET-04
**The selected apps could not be restarted.** The WebUI force-stops them and clears their cache, so they start again with the new manufacturer. Close them by hand (recent apps, or App info > Force stop) and open them again.

### SET-05
**Hot Apply failed.** Hot Apply sets the manufacturer props again without a reboot. The message shows what the script answered. Reboot instead: the module applies everything at boot.

### SET-06
**A backup could not be restored (or made).** The message says why: `missing` (the backup was deleted meanwhile), `badname`, or `failed` (`/data` full or the WebUI lost root access). Nothing was changed. Backups are in `/data/adb/rkp_mfr_auto_backup`.

## Debug log (LOG)

### LOG-01
**The log could not be exported.** The message shows why. Usually storage that is not writable: `/data` is full, or, for a copy in `/sdcard/Download`, the phone has not been unlocked since boot. Free some space or unlock the phone, then try again.

### LOG-02
**Report Issue could not collect the module information.** Turn on the debug log, reboot, and try again. If it keeps failing, open a new issue on [GitHub](https://github.com/Najip/RKP-Mfr-Auto-Match/issues/new/choose) by hand and describe what happened.

### LOG-03
**The log could not be copied.** Your WebUI does not allow the clipboard. The log file is `/data/adb/rkp_mfr_auto.log`.

## Developer option (DEV)

### DEV-01
**The log could not be saved to Download.** The message shows why. Unlock the phone once after boot (shared storage is not ready before that) and check there is free space, then try again.

## Health check (HC)

The **Action** button on this module's card runs a short check, one line per second: ✅ passed, ⚠️ works but worth a look, ❌ failed (with its code), ➖ not used or for information. The screen closes by itself 10 seconds after the last check. It reads the same status as the WebUI and changes nothing.

### HC-01
**No Zygisk backend.** Same as [RKP-02](#rkp-02).

### HC-02
**The Zygisk library of this module is missing** (`zygisk/arm64-v8a.so`, `zygisk/armeabi-v7a.so`). The module was not installed completely. Flash the latest zip again and reboot.

### HC-03
**The keystore module is switched off.** Same as [RKP-03](#rkp-03).

### HC-04
**No keystore module found.** This module reads the keybox of Oh My Keymint, TrickyStore (and its forks) or TEESimulator. Install one of them first. See [Keystore modules](keystore.md).

### HC-05
**The keystore module has no keybox.** Same as [RKP-04](#rkp-04).

### HC-06
**The manufacturer props do not match the keybox.** The line shows which prop has which value. Press **Hot Apply** in the WebUI, or reboot. If it comes back, another module sets the same props after this one: the health check and the WebUI's compatibility card name it.

### HC-07
**The built-in downloader is missing.** Same as [UPD-02](#upd-02).

### HC-08
**Module files are missing.** The line lists them. Flash the latest zip again.
