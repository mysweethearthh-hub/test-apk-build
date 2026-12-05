#!/usr/bin/env bash
# Production keystore banao (OPTIONAL — sirf Play Store jaane se pehle).
# Keystore + passwords KABHI repo me nahi jate: sirf
# ~/.config/notes-release/ me save hote hain (700/600 perms).
# Script ke andar koi password hardcode NAHI hai — run karte waqt poochha
# jata hai, ya khali chhorne par random banaya jata hai.
# Chalao: bash tools/make-keystore.sh
set -euo pipefail

OUT_DIR="$HOME/.config/notes-release"
KEYSTORE="$OUT_DIR/notes-release.keystore"
PROPS="$OUT_DIR/keystore.properties"

command -v keytool >/dev/null 2>&1 || { echo "ERROR: keytool nahi mila (JDK chahiye)." >&2; exit 1; }
mkdir -p "$OUT_DIR"
chmod 700 "$OUT_DIR"

if [ -f "$KEYSTORE" ]; then
  echo "ERROR: keystore pehle se hai: $KEYSTORE — naya banane se pehle purana hatao (soch kar)." >&2
  exit 1
fi

printf "Alias (khali = notes-release): "
read -r alias_in
ALIAS="${alias_in:-notes-release}"

printf "Keystore password (khali = random banega): "
read -r -s store_pass; echo
if [ -z "$store_pass" ]; then
  store_pass="$(openssl rand -base64 24 2>/dev/null || head -c 24 /dev/urandom | base64)"
  echo "Random store password banaya (neeche wali file me save hoga)."
fi
printf "Key password (khali = store password jaisa): "
read -r -s key_pass; echo
key_pass="${key_pass:-$store_pass}"

keytool -genkeypair -v \
  -keystore "$KEYSTORE" -alias "$ALIAS" \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -storepass "$store_pass" -keypass "$key_pass" \
  -dname "CN=Murad Ali, O=Notes App, C=PK"
chmod 600 "$KEYSTORE"

# Passwords sirf yahan (repo se bahar, 600 perms) — kahin aur NAHI likhne.
{
  echo "storeFile=$KEYSTORE"
  echo "storePassword=$store_pass"
  echo "keyAlias=$ALIAS"
  echo "keyPassword=$key_pass"
} > "$PROPS"
chmod 600 "$PROPS"

echo ""
echo "OK: keystore ban gaya: $KEYSTORE"
echo "Passwords sirf is file me hain (600 perms): $PROPS"
echo "BACKUP LAZMI: keystore kho gaya to Play Store update kabhi nahi hoga — is ki 2 copies alag jagah rakho."
echo "GitHub Secrets me ye 4 cheezein daalni hongi (KEYSTORE-PROD.md dekho)."
