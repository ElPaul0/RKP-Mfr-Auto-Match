# WebUI

[README](../README.md) · **English** · [简体中文](zh-CN/webui.md)

Open the module WebUI from KSU / APatch Manager:
- **Home**: shows Zygisk backend status, the detected keystore module, keybox type (tells you if it's not an RKP keybox so the module isn't needed), detected `map[3]` manufacturer, installed detector apps, a **Recommended modules** card (see the [README](../README.md#recommended-pair)), a "Pixel Camera detected, fix applied" line when it applies, current props, a read-only **Props Health Check** card comparing `system` / `vendor` / `odm` / `product` manufacturer props and `ro.build.fingerprint` against `ro.product.manufacturer`, boot log, and a **Hot Apply** button. Compatibility warnings (multiple keystore modules, conflicting manufacturers, TEESimulator manufacturer overrides, unsafe `map[3]` values) appear here too, and a **Possible Conflicts** card lists other enabled modules that set or mention the manufacturer props or shows props that were changed after this module.
- **Apps**: editable whitelist of installed apps excluded from spoofing, or switch it to a blacklist (every app except the ones you pick; whitelist is the default). Search and a system-apps toggle; no reboot required. Pixel Camera is handled on its own and doesn't show up here.
- **Settings**:
  - **Debug logging** (off by default; no reboot required) with **Capture Snapshot**, **Export Log** (root-only copy at `/data/adb/rkp_mfr_auto_export/`, mode 0600), **Report Issue** (opens a pre-filled GitHub bug report), **Refresh**, **Copy**, and **Clear**.
  - **Updates**: pick a channel (**Release** is the default, **Pre-release**, or **Canary**), press **Check for update** and, when there is a newer build on that channel, **Update to ...** downloads it from this repository's GitHub releases and installs it with your module manager. No browser needed. See [Updates and canary](install.md#updates-and-canary).
  - **Language** (`System`, `简体中文`, `English`) — follows the system language by default and can be overridden per device.
  - **Color Theme** (`System`, `Light`, `Dark`, `AMOLED` — no reboot required) and GitHub links.

The WebUI is fully translated into English and Simplified Chinese; missing strings fall back to English.
