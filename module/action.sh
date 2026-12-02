#!/system/bin/sh
# Action button on this module's card: a short health check of the RKP manufacturer setup (not a Play Integrity check).
# Each line is one test: ✅ passed, ⚠️ works but worth a look, ❌ failed, ➖ not used / for information.
# Then the screen closes by itself after 10 seconds (or right away with the manager's Close / Back).
ADB="${RKP_TEST_ADB:-/data/adb}"
MODS="$ADB/modules"
# this module's folder, however the manager started the script
D="${0%/*}"; [ "$D" = "$0" ] && D=.
[ -f "$D/post-fs-data.sh" ] || D="$MODS/rkp_mfr_auto"
CLOSE_SECS="${RKP_TEST_CLOSE_SECS:-10}"
DL_JAR="${DL_JAR:-$D/bin/dl.jar}"
DL_APP="${DL_APP:-/system/bin/app_process}"

# One result line per second, so the checks show up one by one.
STEP_SECS="${RKP_TEST_STEP:-1}"
pace() {
  [ "$STEP_SECS" -gt 0 ] 2>/dev/null || return 0
  sleep "$STEP_SECS" 2>/dev/null || sleep 1
  return 0
}
pass=0; warn=0; failc=0
ok()   { pace; echo "✅ $1"; pass=$((pass + 1)); }
wrn()  { pace; echo "⚠️ $1"; warn=$((warn + 1)); }
# Help for a code: the matching section of our troubleshooting page.
help_url() { echo "https://github.com/Najip/RKP-Mfr-Auto-Match/blob/main/docs/troubleshooting.md#$(printf '%s' "$1" | tr 'A-Z' 'a-z')"; }
# bad CODE "text": a failed check, with its error code; the help links for all codes are printed at the end
HELP_CODES=""
bad()  { pace; echo "❌ $2 [$1]"; failc=$((failc + 1)); HELP_CODES="$HELP_CODES $1"; }
info() { pace; echo "➖ $1"; }
kv()   { printf '%s\n' "$2" | sed -n "s/^$1=//p" | head -n 1; }
has_warn() { case ";$(kv WARNINGS "$ST");" in *";$1;"*) return 0 ;; esac; return 1; }

echo "RKP-Mfr-Auto-Match: health check"
echo "$(date '+%Y-%m-%d %H:%M:%S' 2>/dev/null)"
echo ""
echo "Checking..."

# The same status the WebUI reads (read-only; it also refreshes the text on the module card).
if [ -n "$RKP_TEST_STATUS" ]; then ST=$(cat "$RKP_TEST_STATUS")
elif [ -x "$ADB/ksu/bin/busybox" ]; then ST=$("$ADB/ksu/bin/busybox" sh "$D/post-fs-data.sh" --status 2>/dev/null)
else ST=$(sh "$D/post-fs-data.sh" --status 2>/dev/null); fi

ZYG=$(kv ZYGISK_BACKEND "$ST"); KS=$(kv KEYSTORE_MODULE "$ST"); KB=$(kv KEYBOX_PATH "$ST")
RKP=$(kv IS_RKP "$ST"); MFR=$(kv RKP_MFR "$ST"); PEND=$(kv PENDING_REBOOT "$ST"); MISM=$(kv PROP_MISMATCH "$ST")

# 1. Zygisk backend, and our Zygisk library
if [ -n "$ZYG" ]; then ok "Zygisk backend: $ZYG"
else bad HC-01 "No Zygisk backend (install ReZygisk, Zygisk Next, BreZygisk or NeoZygisk, or turn on Magisk's Zygisk)"; fi
if [ -f "$D/zygisk/arm64-v8a.so" ] || [ -f "$D/zygisk/armeabi-v7a.so" ]; then ok "Zygisk library of this module is in place"
else bad HC-02 "Zygisk library of this module is missing (flash the zip again)"; fi

# 2. keystore module and its keybox
if [ -n "$KS" ]; then ok "Keystore module: $KS"
elif has_warn module_disabled; then bad HC-03 "The keystore module is switched off in the module manager"
elif [ -n "$KB" ]; then info "No keystore module recognised; a keybox was found by its path only"
else bad HC-04 "No keystore module found (Oh My Keymint, TrickyStore, TEESimulator...)"; fi
if has_warn multi_module; then wrn "More than one keystore module is switched on: keep only one"; fi
if [ -n "$KB" ]; then ok "Keybox found: $KB"
elif [ -n "$KS" ]; then bad HC-05 "No keybox.xml found (import one in your keystore module)"; fi

# 3. RKP keybox and its manufacturer
if [ -n "$KB" ]; then
  if [ "$RKP" != 1 ]; then info "Classic keybox (not RKP): nothing to match, this module is not needed for it"
  elif [ -z "$MFR" ]; then info "RKP keybox without a map[3] manufacturer: nothing to match"
  else ok "RKP keybox, manufacturer: $MFR"; fi
  has_warn mfr_conflict && wrn "The keyboxes in use name different manufacturers: only the active one is matched"
fi

# 4. manufacturer props applied
if [ "$RKP" = 1 ] && [ -n "$MFR" ]; then
  if [ "$PEND" = 1 ]; then wrn "Reboot pending: the manufacturer props are set after it"
  elif [ -n "$MISM" ]; then bad HC-06 "Manufacturer props do not match $MFR: $(printf '%s' "$MISM" | sed 's/;$//; s/;/, /g') (Hot Apply in the WebUI, or reboot)"
  else ok "Manufacturer props match $MFR"; fi
fi
CF=$(kv CONFLICTS "$ST" | tr ';' '\n' | cut -d'|' -f1 | sort -u | tr '\n' ',' | sed 's/^,*//; s/,*$//; s/,/, /g')
[ -n "$CF" ] && wrn "Other modules also set manufacturer props: $CF"

# 5. downloader for updates and installs
if [ -f "$DL_JAR" ] && [ -x "$DL_APP" ]; then ok "Built-in downloader is ready (updates and installs work without curl)"
elif command -v curl >/dev/null 2>&1; then wrn "Built-in downloader missing, curl is used instead (flash the latest zip to fix)"
else bad HC-07 "Built-in downloader missing (flash the latest zip): updates cannot download"; fi

# 6. module files
missing=""
for f in post-fs-data.sh service.sh webroot/index.html; do [ -e "$D/$f" ] || missing="$missing $f"; done
if [ -z "$missing" ]; then ok "Module files are complete"; else bad HC-08 "Module files missing:$missing (flash the zip again)"; fi

# 7. recommended pair
P="$MODS/omk_control/module.prop"
if [ -f "$ADB/modules_update/omk_control/module.prop" ]; then info "OhMyKeymint-webui-addon is installed and starts after a reboot"
elif [ -f "$P" ] && [ ! -f "$MODS/omk_control/remove" ]; then ok "OhMyKeymint-webui-addon $(sed -n 's/^version=//p' "$P" | head -n 1) is installed (recommended pair)"
else info "OhMyKeymint-webui-addon is not installed (optional, recommended)"; fi

pace
echo ""
echo "Result: $pass passed, $warn to check, $failc failed"
if [ "$failc" -gt 0 ]; then
  echo ""
  echo "Help for each problem:"
  for c in $HELP_CODES; do echo "  $c: $(help_url "$c")"; done
fi

# Close by itself, counting from the moment the checks are done.
# APatch shows the output while the script runs and closes the screen by itself when the script ends successfully,
# so the script waits there. KernelSU, KernelSU Next, SukiSU, Magisk and MMRL may show the output only once the script
# has ended, and they keep the screen open: so the script ends right away and a background step waits, then sends one
# Back press, but only while that manager is still the app in front.
echo ""
echo "This screen closes in $CLOSE_SECS seconds. To close it now, tap Close or press Back."
if [ "$APATCH" = true ] && [ "$MMRL" != true ]; then
  [ "$CLOSE_SECS" -gt 0 ] 2>/dev/null && sleep "$CLOSE_SECS"
  exit 0
fi
[ -n "$RKP_TEST_CLOSE_SECS" ] && exit 0
CLOSER='sleep "$1"; f=$(dumpsys window 2>/dev/null | grep -m 1 mCurrentFocus)
case "$f" in
  *me.weishu.kernelsu/*|*com.rifsxd.ksunext/*|*com.sukisu.ultra/*|*com.topjohnwu.magisk/*|*com.dergoogler.mmrl/*|*com.dergoogler.mmrl.wx/*) input keyevent 4 ;;
esac'
# detached, so it keeps running after this script (and the manager's shell for it) has ended
if command -v setsid >/dev/null 2>&1; then
  setsid sh -c "$CLOSER" closer "$CLOSE_SECS" </dev/null >/dev/null 2>&1 &
else
  ( trap '' HUP; sh -c "$CLOSER" closer "$CLOSE_SECS" ) </dev/null >/dev/null 2>&1 &
fi
exit 0
