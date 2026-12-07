#!/system/bin/sh
MODDIR=${0%/*}

# Car-phone policy (trim, permissions, cold-boot props follow-up). Magisk
# late_start can still beat the settings provider, so wait briefly, then apply
# beside the display-host loop instead of delaying it.
(
  i=0
  until settings get global device_provisioned >/dev/null 2>&1 || [ "$i" -ge 15 ]; do
    i=$((i + 1))
    sleep 1
  done
  sh "$MODDIR/apply.sh"
) &

APK=""
for i in $(seq 1 60); do
  APK=$(pm path net.prototux.aare 2>/dev/null | head -n 1 | cut -d: -f2)
  [ -f "$APK" ] && break
  sleep 2
done
[ -f "$APK" ] || exit 0
CLASSPATH="$APK" nohup app_process / net.prototux.aare.launch.DisplayDaemon net.prototux.aare >/data/local/tmp/psaa-display-host.log 2>&1 &
