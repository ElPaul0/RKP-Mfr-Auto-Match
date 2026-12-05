#!/bin/sh
# The module's scripts run under two shells: BusyBox sh (boot, install) and Android's own sh, mksh (a WebUI on a manager
# whose BusyBox is not found). They must read every line the same way.
# One known difference: inside ${name%pattern} and ${name#pattern}, mksh reads an unescaped "|" as "or", BusyBox sh as a
# plain character. "pair%%|*" gave an empty module id under mksh, and the WebUI then showed "No keybox found
# (rezygisk|ReZygisk)" on APatch while the boot run was right. Such a "|" must be written "\|".
cd "$(dirname "$0")/.."
fail=0
chk() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; fail=1; fi; }

BAD='\$\{[A-Za-z_][A-Za-z_0-9]*[%#]([^}]*[^\\}])?\|'
for f in module/*.sh; do
  hits=$(grep -nE "$BAD" "$f" | grep -vE '^[0-9]+:[[:space:]]*#')
  chk "$f: no unescaped | in a \${name%..} or \${name#..} pattern" '[ -z "$hits" ]'
  [ -z "$hits" ] || printf '%s\n' "$hits" | sed 's/^/       /'
done

# the check itself: it must catch the old spelling and accept the new one
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT
printf '%s\n' 'id="${pair%%|*}"' > "$T/old1"
printf '%s\n' 'label="${pair#*|}"' > "$T/old2"
printf '%s\n' 'x="${a#|b}"' > "$T/old3"
printf '%s\n' 'id="${pair%%\|*}"; label="${pair#*\|}"' 'case "$x" in a|b) y="${x#*=}" ;; esac' 'echo "${a%/*}" | grep -q b' > "$T/new"
chk "check catches %%|*" 'grep -qE "$BAD" "$T/old1"'
chk "check catches #*|" 'grep -qE "$BAD" "$T/old2"'
chk "check catches a | right after the operator" 'grep -qE "$BAD" "$T/old3"'
chk "check accepts \\| , case lists and pipes" '! grep -qE "$BAD" "$T/new"'

# the escaped spelling splits the way the script expects, in the shell running this test
pair="zygisksu|Zygisk Next"
chk "escaped pattern: id" '[ "${pair%%\|*}" = "zygisksu" ]'
chk "escaped pattern: label" '[ "${pair#*\|}" = "Zygisk Next" ]'
entry="5|omk|1|/data/adb/modules/oh_my_keymint"; rest="${entry#*\|}"
chk "escaped pattern: four fields" '[ "${entry%%\|*}" = 5 ] && [ "${rest%%\|*}" = omk ] && [ "${rest#*\|}" = "1|/data/adb/modules/oh_my_keymint" ]'

# the WebUI must try each manager's BusyBox before Android's sh
for b in /data/adb/ksu/bin/busybox /data/adb/ap/bin/busybox /data/adb/magisk/busybox; do
  chk "WebUI runner knows $b" 'grep -q "SCRIPT_SHELLS = .*\"$b\"" module/webroot/index.html'
done

[ "$fail" = 0 ] && echo "ALL OK" || { echo "SOME FAILED"; exit 1; }
