#!/bin/sh
# Fixture test for module/action.sh (health check on the module card): a healthy setup passes everything, broken ones
# report the right failures with their codes, and the script ends without waiting (close delay 0 in tests).
cd "$(dirname "$0")/.." || exit 1
fail=0
chk() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; fail=1; fi; }
T=$(mktemp -d)
export RKP_TEST_ADB="$T/adb" RKP_TEST_CLOSE_SECS=0 RKP_TEST_STEP=0 RKP_TEST_STATUS="$T/status"
M="$T/adb/modules"; D="$M/rkp_mfr_auto"
mkdir -p "$D/zygisk" "$D/bin" "$M/omk_control"
cp -r module/. "$D/"
: > "$D/zygisk/arm64-v8a.so"; : > "$D/bin/dl.jar"
printf '#!/bin/sh\n' > "$T/app_process"; chmod +x "$T/app_process"; export DL_APP="$T/app_process"
printf 'id=omk_control\nversion=v1.2.0\n' > "$M/omk_control/module.prop"
st() { printf '%s\n' "$@" > "$T/status"; }
run() { sh "$D/action.sh" 2>&1; }

st ZYGISK_BACKEND=ReZygisk KEYSTORE_MODULE=OhMyKeymint KEYBOX_PATH=/data/misc/keystore/omk/keybox.xml IS_RKP=1 RKP_MFR=Xiaomi PENDING_REBOOT=0 PROP_MISMATCH= CONFLICTS= WARNINGS=
OUT=$(run)
chk "healthy: 0 failed, no ❌" 'echo "$OUT" | grep -q ", 0 to check, 0 failed" && ! echo "$OUT" | grep -q "^❌"'
chk "healthy: backend, keystore, keybox, mfr, props" 'echo "$OUT" | grep -q "^✅ Zygisk backend: ReZygisk" && echo "$OUT" | grep -q "^✅ Keystore module: OhMyKeymint" && echo "$OUT" | grep -q "^✅ RKP keybox, manufacturer: Xiaomi" && echo "$OUT" | grep -q "^✅ Manufacturer props match Xiaomi"'
chk "healthy: recommended pair shown with version" 'echo "$OUT" | grep -q "^✅ OhMyKeymint-webui-addon v1.2.0 is installed"'
chk "says it closes in 0 seconds here" 'echo "$OUT" | grep -q "This screen closes in 0 seconds"'
OUT3=$(cd "$D" && sh action.sh 2>&1)
chk "started without a path: still finds its files" 'echo "$OUT3" | grep -q "^✅ Module files are complete" && echo "$OUT3" | grep -q "^✅ Zygisk library"'

st ZYGISK_BACKEND= KEYSTORE_MODULE= KEYBOX_PATH= IS_RKP=0 WARNINGS=module_disabled
rm -f "$D/zygisk/arm64-v8a.so" "$D/bin/dl.jar" "$D/service.sh"; rm -rf "$M/omk_control"
OUT=$(PATH=/usr/bin:/bin run)
chk "no Zygisk: HC-01" 'echo "$OUT" | grep -q "^❌ No Zygisk backend.*\[HC-01\]"'
chk "no Zygisk library: HC-02" 'echo "$OUT" | grep -q "^❌ Zygisk library of this module is missing.*\[HC-02\]"'
chk "keystore module off: HC-03, no extra keybox failure" 'echo "$OUT" | grep -q "\[HC-03\]" && ! echo "$OUT" | grep -q "HC-05"'
chk "files missing: HC-08 names service.sh" 'echo "$OUT" | grep -q "^❌ Module files missing: service.sh.*\[HC-08\]"'
chk "help links printed per code" 'echo "$OUT" | grep -q "HC-01: https://github.com/Najip/RKP-Mfr-Auto-Match/blob/main/docs/troubleshooting.md#hc-01"'
chk "addon not installed: info only" 'echo "$OUT" | grep -q "^➖ OhMyKeymint-webui-addon is not installed"'
cp module/service.sh "$D/service.sh"; : > "$D/zygisk/arm64-v8a.so"; : > "$D/bin/dl.jar"

st ZYGISK_BACKEND=ReZygisk KEYSTORE_MODULE=TrickyStore KEYBOX_PATH= IS_RKP=0 WARNINGS=multi_module
OUT=$(run)
chk "keystore but no keybox: HC-05, multi module warning" 'echo "$OUT" | grep -q "\[HC-05\]" && echo "$OUT" | grep -q "^⚠️ More than one keystore module"'

st ZYGISK_BACKEND=ReZygisk KEYSTORE_MODULE=TEESimulator KEYBOX_PATH=/x/keybox.xml IS_RKP=0
OUT=$(run)
chk "classic keybox: info, not a failure" 'echo "$OUT" | grep -q "^➖ Classic keybox (not RKP)" && echo "$OUT" | grep -q ", 0 failed"'

st ZYGISK_BACKEND=ReZygisk KEYSTORE_MODULE=OhMyKeymint KEYBOX_PATH=/x/keybox.xml IS_RKP=1 RKP_MFR=Xiaomi PENDING_REBOOT=0 'PROP_MISMATCH=ro.product.manufacturer=Google;' 'CONFLICTS=some_mod|system.prop:3|prop|ro.product.manufacturer=Google;'
OUT=$(run)
chk "props differ: HC-06 with the prop" 'echo "$OUT" | grep -q "^❌ Manufacturer props do not match Xiaomi: ro.product.manufacturer=Google.*\[HC-06\]"'
chk "other module sets props: named" 'echo "$OUT" | grep -q "^⚠️ Other modules also set manufacturer props: some_mod"'

st ZYGISK_BACKEND=ReZygisk KEYSTORE_MODULE=OhMyKeymint KEYBOX_PATH=/x/keybox.xml IS_RKP=1 RKP_MFR=Xiaomi PENDING_REBOOT=1
OUT=$(run)
chk "reboot pending: warning, not a failure" 'echo "$OUT" | grep -q "^⚠️ Reboot pending" && echo "$OUT" | grep -q ", 0 failed"'

rm -rf "$T"
[ "$fail" = 0 ] && echo "action.sh: all passed" || { echo "action.sh: FAILED"; exit 1; }
