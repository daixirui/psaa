#!/system/bin/sh
# Sourced by the Magisk installer after the module files are extracted.
ui_print "- PSAA display host and car-phone boot policy"
mkdir -p /data/adb/aare-car-phone
if [ ! -f /data/adb/aare-car-phone/config.sh ]; then
  cp "$MODPATH/config.sh" /data/adb/aare-car-phone/config.sh
  chmod 644 /data/adb/aare-car-phone/config.sh
  ui_print "- Config: /data/adb/aare-car-phone/config.sh"
else
  ui_print "- Kept the existing config"
fi
ui_print "- Reboot to apply. The log is /data/adb/aare-car-phone/apply.log"
