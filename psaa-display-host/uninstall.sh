#!/system/bin/sh
# Put back the apps this module disabled. The edited config stays at
# /data/adb/aare-car-phone/config.sh so another phone can reuse it.
CONF=/data/adb/aare-car-phone/config.sh
[ -f "$CONF" ] || exit 0
# shellcheck disable=SC1090
. "$CONF"
USER_ID=${ANDROID_USER:-0}
for pkg in $TRIM_PKGS; do
  pm enable --user "$USER_ID" "$pkg" >/dev/null 2>&1 || true
done
