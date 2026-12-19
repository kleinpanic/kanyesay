#!/usr/bin/env bash
# Exercises kanyesay's offline paths. Never calls the live quote API.
set -euo pipefail

script="$(cd "$(dirname "$0")/.." && pwd)/kanyesay.sh"
HOME="$(mktemp -d)"
export HOME
config="$HOME/.config/kanyesay/config.conf"

fail() { echo "FAIL: $*" >&2; exit 1; }

# Help
out=$(bash "$script" -h)
grep -q "Usage: kanyesay" <<<"$out" || fail "-h"

# Custom message, default thought bubble read back literally from config
out=$(bash "$script" -c "Stay humble")
grep -q "| Stay humble |" <<<"$out" || fail "-c bubble"
grep -q "(@)" <<<"$out" || fail "default thought bubble"
[ -f "$config" ] || fail "config not created"

# Positional message, wrap width and thought bubble
out=$(bash "$script" -W 10 -t "(o)" this is a longer positional message)
grep -q "(o)" <<<"$out" || fail "-t"
grep -q "| this is a  |" <<<"$out" || fail "-W wrap"

# Invalid wrap width is rejected
if bash "$script" -W abc -c hi >/dev/null 2>&1; then fail "-W abc accepted"; fi

# -C saves settings and they are reused
bash "$script" -W 25 -t "(*)" -C -c hi >/dev/null
grep -qx "wrap_width=25" "$config" || fail "-C wrap_width"
grep -qx "thought_bubble=(\*)" "$config" || fail "-C thought_bubble"
out=$(bash "$script" -c hi)
grep -q "(\*)" <<<"$out" || fail "saved bubble not used"

# Quoted values in a hand-edited config are accepted
printf 'wrap_width=30\nthought_bubble="(@)"\nselected_kanye=3\n' > "$config"
out=$(bash "$script" -c hi)
grep -q "^               (@)$" <<<"$out" || fail "quoted config value"

# Selection mode saves the choice
echo 2 | bash "$script" -s >/dev/null
grep -qx "selected_kanye=2" "$config" || fail "-s"

# Install menu: cancel and dependency-check-only, short and long forms
out=$(echo 2 | bash "$script" -i)
grep -q "Installation cancelled." <<<"$out" || fail "-i cancel"
out=$(echo 2 | bash "$script" --install)
grep -q "Installation cancelled." <<<"$out" || fail "--install cancel"
out=$(echo 3 | bash "$script" --install)
grep -q "dependencies" <<<"$out" || fail "--install dep check"

echo "All offline checks passed."
