#!/system/bin/sh
# Runs before zygote. Package manager is not up yet, so this only sets properties
# that the boot itself reads. Disabling apps happens later in service.sh.
MODDIR=${0%/*}
CONF=/data/adb/aare-car-phone/config.sh
[ -f "$CONF" ] || CONF=$MODDIR/config.sh
# shellcheck disable=SC1090
[ -f "$CONF" ] && . "$CONF"

if [ "${FAST_BOOT:-1}" = 1 ]; then
  resetprop -n debug.sf.nobootanimation 1
  # verify compiles during boot. extract only unpacks, so a cold boot after the
  # car cable comes back finishes sooner. Background dexopt is cancelled later.
  resetprop -n pm.dexopt.boot extract
fi
