# v0.4.2-hotfix.2

### Changes

- [`c7efea3`](https://github.com/Najip/RKP-Mfr-Auto-Match/commit/c7efea390646ea21bb7e6b496648fb0857f07419) Hot install also copies bin/dl.jar into the live module (it was left out, so downloads fell back to curl/wget)
- [`b686fc4`](https://github.com/Najip/RKP-Mfr-Auto-Match/commit/b686fc4ecd2b7b9b5de13f883d9b25a41249768c) Fix the Home status banner going back to "Checking keybox...": re-applying translations no longer overwrites text the page filled in
- [`0e99051`](https://github.com/Najip/RKP-Mfr-Auto-Match/commit/0e99051b10862636bfcd5239958b3acdffdfc9b5) Log tools for developers only: everyone gets Capture Snapshot and Report Issue (pre-filled GitHub issue); viewer, copy, export and save need the hidden option, which no longer turns on with the debug log
- [`5b9b0d1`](https://github.com/Najip/RKP-Mfr-Auto-Match/commit/5b9b0d1750e2f8a95a362b463bc1a22e0406a17b) Hidden developer option like bindhosts (tap the status banner 5 times): Save log to Download, greyed out until the debug log is on, no reboot needed
- [`65d672e`](https://github.com/Najip/RKP-Mfr-Auto-Match/commit/65d672edafe15461ed0930618a88ba16dc984279) Own tiny HTTPS downloader (bin/dl.jar, run with app_process, uses Android's HTTPS stack); failed downloads say why
- [`8533910`](https://github.com/Najip/RKP-Mfr-Auto-Match/commit/85339109da5b2094e647e085f5cb804470a6f6ef) Downloads work without curl: fall back to the root manager's busybox wget; updater waits for the installer's cleanup before the manager is closed
- [`f08448d`](https://github.com/Najip/RKP-Mfr-Auto-Match/commit/f08448dcfad78f2610ccbb53bbfab09910ef0a91) Updater closes the manager after a hot update (countdown, cancel)
- [`094f55c`](https://github.com/Najip/RKP-Mfr-Auto-Match/commit/094f55c032a5db7f07cc61e0a52207bb95ca7b1a) Canary: one release per build tagged vX.Y.Z-canary-<commit>, older ones deleted (works with immutable releases)
- [`650c1e2`](https://github.com/Najip/RKP-Mfr-Auto-Match/commit/650c1e243e6d95d80a5b5604ea5b5df7be53a019) Canary publish: keep going when the canary tag is protected, still recreate the release
- [`2d4bfb0`](https://github.com/Najip/RKP-Mfr-Auto-Match/commit/2d4bfb07d833726d0ce8f894dba12d15ccd81134) WebUI updater reports how the install ended: hot (reload, reopen the manager if needed) or reboot needed
- [`aa92215`](https://github.com/Najip/RKP-Mfr-Auto-Match/commit/aa92215d06b4c6a8d75b860a237bed7a39b1beae) Updater with Release / Pre-release / Canary channels (WebUI Settings > Updates), rolling canary release from CI

**Full Changelog**: https://github.com/Najip/RKP-Mfr-Auto-Match/compare/v0.4.1...v0.4.2-hotfix.2
