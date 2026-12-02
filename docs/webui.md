# WebUI

[README](../README.md) · **English** · [简体中文](zh-CN/webui.md)

Open the module WebUI from KSU / APatch Manager:
- **Home**: shows Zygisk backend status, the detected keystore module, keybox type (tells you if it's not an RKP keybox so the module isn't needed), detected `map[3]` manufacturer, installed detector apps, a **Recommended modules** card (see the [README](../README.md#recommended-pair)), a "Pixel Camera detected, fix applied" line when it applies, current props, a read-only **Props Health Check** card comparing `system` / `vendor` / `odm` / `product` manufacturer props and `ro.build.fingerprint` against `ro.product.manufacturer`, boot log, and a **Hot Apply** button. Compatibility warnings (multiple keystore modules, conflicting manufacturers, TEESimulator manufacturer overrides, unsafe `map[3]` values) appear here too, and a **Possible Conflicts** card lists other enabled modules that set or mention the manufacturer props or shows props that were changed after this module.
- **Apps**: editable whitelist of installed apps excluded from spoofing, or switch it to a blacklist (every app except the ones you pick; whitelist is the default). Each app shows its icon, name and package name (when your manager provides them; otherwise the package name only). Search by name or package, sort, and a system-apps toggle; no reboot required. Apps you turned on stay in the list after you uninstall them (marked **Not installed**) and apply again when you reinstall them, and **Add an app that isn't installed yet** takes a package name for an app you have not installed. Pixel Camera is handled on its own and doesn't show up here.
- **Settings**:
  - **Debug logging** (off by default; no reboot required) with **Capture Snapshot** and **Report Issue** (opens a pre-filled GitHub bug report). Viewing, copying and exporting the log are developer tools (next line), so problems get reported as GitHub issues and not as logs in chats.
  - **Updates**: pick a channel (**Release** is the default, **Pre-release**, or **Canary**), press **Check for update** and, when there is a newer build on that channel, **Update to ...** downloads it from this repository's GitHub releases and installs it with your module manager. No browser needed. See [Updates and canary](install.md#updates-and-canary).
  - **Developer option (hidden)**: like bindhosts, tap the status banner on Home 5 times within 2 seconds. the log tools appear under Debug Logging: the log viewer, **Export Log** (root-only copy at `/data/adb/rkp_mfr_auto_export/`), **Refresh**, **Copy**, **Clear** and **Save log to Download**. They are for developers only: the option is not remembered and is gone when the WebUI is closed, and turning on the debug log does not show it. It stays greyed out until the debug log is on; no reboot is needed. It writes `Download/rkp-mfr-auto-log-<date>-<time>.txt` with: timings of opening the WebUI and of each check, the full diagnostic log, the last boot log, the updater output, the downloaders, and what the phone still has from before the debug log was on (filtered logcat since boot, processes). Never keybox contents.
  - **Backups**: the app list, the list mode and the settings are backed up before they change (at most once every 10 minutes while you edit; **Back up now** any time). The newest 20 of each are kept in `/data/adb/rkp_mfr_auto_backup`. **Restore** (tap twice) backs up the current one first, so a restore can be undone the same way.
  - **Language** (`System`, `简体中文`, `English`) — follows the system language by default and can be overridden per device.
  - **Color Theme** (`System`, `Light`, `Dark`, `AMOLED` — no reboot required) and GitHub links.


The module card shows **⬆️ Update: vX (Channel)** after you checked for updates in the WebUI and a newer build is there; any install removes it.

Every error has a code: tap it for help. See [Troubleshooting](troubleshooting.md).

The WebUI is fully translated into English and Simplified Chinese; missing strings fall back to English.
