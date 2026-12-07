#!/system/bin/sh
# Car-phone policy. Magisk runs this as root after boot. On a phone that already
# has the module: su -c sh /data/adb/modules/aare_car_phone/apply.sh
MODDIR=${0%/*}
CONF=/data/adb/aare-car-phone/config.sh
[ -f "$CONF" ] || CONF=$MODDIR/config.sh
# shellcheck disable=SC1090
. "$CONF"

mkdir -p /data/adb/aare-car-phone
LOG=/data/adb/aare-car-phone/apply.log
: > "$LOG"
log() { echo "$(date '+%F %T') $*" >> "$LOG"; }

PKG=${PACKAGE:-net.prototux.aare}
USER_ID=${ANDROID_USER:-0}
SDK=$(getprop ro.build.version.sdk)
[ -n "$SDK" ] || SDK=0
log "apply $PKG user=$USER_ID sdk=$SDK"

settings_put() {
  settings --user "$USER_ID" put "$1" "$2" "$3" >> "$LOG" 2>&1 || log "settings put $1 $2 failed"
}

installed() {
  pm path --user "$USER_ID" "$1" >/dev/null 2>&1
}

grant() {
  out=$(pm grant --user "$USER_ID" "$PKG" "$1" 2>&1) || true
  if [ -n "$out" ]; then
    log "grant $1: $out"
  else
    log "grant $1"
  fi
}

relax() {
  am set-inactive --user "$USER_ID" "$1" false >> "$LOG" 2>&1 || true
  am set-standby-bucket --user "$USER_ID" "$1" active >> "$LOG" 2>&1 || true
  dumpsys deviceidle whitelist +"$1" >> "$LOG" 2>&1 || true
  cmd appops set "$1" RUN_IN_BACKGROUND allow >> "$LOG" 2>&1 || true
  cmd appops set "$1" RUN_ANY_IN_BACKGROUND allow >> "$LOG" 2>&1 || true
  uid=$(pm list packages -U --user "$USER_ID" "$1" 2>/dev/null | sed -n 's/.*uid:\([0-9][0-9]*\).*/\1/p' | head -n 1)
  if [ -n "$uid" ]; then
    cmd netpolicy add restrict-background-whitelist "$uid" >> "$LOG" 2>&1 || true
  fi
  log "relaxed $1 uid=${uid:-unknown}"
}

if [ "$KEEP_RADIOS" = 1 ]; then
  settings_put global wifi_sleep_policy 2
  settings_put global ble_scan_always_enabled 1
  settings_put global wifi_scan_always_enabled 1
  svc wifi enable >> "$LOG" 2>&1 || true
  svc bluetooth enable >> "$LOG" 2>&1 || true
  log "radios on, wifi sleep policy never"
else
  log "radios left as they are"
fi

if [ "$LOCATION_ON" = 1 ]; then
  settings_put secure location_mode 3
fi

if [ "$FAST_BOOT" = 1 ]; then
  settings_put global window_animation_scale 0
  settings_put global transition_animation_scale 0
  settings_put global animator_duration_scale 0
  cmd package bg-dexopt-job --cancel >> "$LOG" 2>&1 || true
  log "boot animations off, background dexopt cancelled"
fi

if [ "$DATA_SAVER_OFF" = 1 ]; then
  cmd netpolicy set restrict-background false >> "$LOG" 2>&1 || true
  settings_put global low_power 0
  settings_put global adaptive_battery_management_enabled 0
  settings_put global automatic_power_save_mode 0
  log "low power and adaptive battery off"
fi

if [ "$GLOBAL_STANDBY_OFF" = 1 ]; then
  settings_put global app_standby_enabled 0
  log "global app standby disabled"
fi

if [ "$CAR_BOX_SCREEN" = 1 ]; then
  settings_put system screen_off_timeout 2147483647
  settings_put global stay_on_while_plugged_in 0
  log "screen timeout held open; charging does not force the panel on"
fi

if [ "$DISABLE_LOCKSCREEN" = 1 ]; then
  locksettings set-disabled true >> "$LOG" 2>&1 || log "lock screen disable failed"
  log "lock screen disabled"
fi

if [ "$DISABLE_GEARHEAD" = 1 ] && installed com.google.android.projection.gearhead; then
  pm disable-user --user "$USER_ID" com.google.android.projection.gearhead >> "$LOG" 2>&1 || log "gearhead disable failed"
  log "Google Android Auto disabled for user $USER_ID"
fi

# Never disable the packages a wired car boot still needs, even if TRIM_PKGS names them.
protected() {
  case $1 in
    android|com.android.systemui|com.android.settings|com.android.phone|com.android.shell|com.android.bluetooth|com.android.nfc|com.android.permissioncontroller|com.android.packageinstaller|com.google.android.packageinstaller|com.android.providers.settings|com.topjohnwu.magisk|moe.shizuku.privileged.api|com.google.android.inputmethod.latin|com.autonavi.amapauto|io.github.polestarcn.companion)
      return 0 ;;
  esac
  [ "$1" = "$PKG" ]
}

if [ "$TRIM_BOOT" = 1 ]; then
  for extra in $TRIM_PKGS; do
    if protected "$extra"; then
      log "refusing to trim $extra"
      continue
    fi
    if ! installed "$extra"; then
      log "trim skip $extra"
      continue
    fi
    am force-stop --user "$USER_ID" "$extra" >> "$LOG" 2>&1 || true
    pm disable-user --user "$USER_ID" "$extra" >> "$LOG" 2>&1 || log "trim failed $extra"
    log "trimmed $extra"
  done
fi

if ! installed "$PKG"; then
  log "$PKG is not installed; system policy applied, app steps skipped"
  exit 0
fi

if [ "$RELAX_STANDBY" = 1 ]; then
  relax "$PKG"
  for extra in $MIRROR_PKGS; do
    installed "$extra" || continue
    relax "$extra"
  done
fi

if [ "$GRANT_PERMISSIONS" = 1 ]; then
  for perm in android.permission.RECORD_AUDIO \
    android.permission.ACCESS_COARSE_LOCATION \
    android.permission.ACCESS_FINE_LOCATION \
    android.permission.ACCESS_BACKGROUND_LOCATION \
    android.permission.CALL_PHONE \
    android.permission.ANSWER_PHONE_CALLS \
    android.permission.READ_CALL_LOG \
    android.permission.READ_CONTACTS \
    android.permission.READ_PHONE_STATE \
    android.permission.READ_CALENDAR
  do
    grant "$perm"
  done
  if [ "$SDK" -ge 31 ]; then
    grant android.permission.BLUETOOTH_CONNECT
    grant android.permission.BLUETOOTH_SCAN
  fi
  if [ "$SDK" -ge 33 ]; then
    grant android.permission.POST_NOTIFICATIONS
    grant android.permission.NEARBY_WIFI_DEVICES
  fi
  if [ "$SDK" -ge 36 ]; then
    grant android.permission.ACCESS_LOCAL_NETWORK
  fi
  cmd appops set "$PKG" ACCESS_FINE_LOCATION allow >> "$LOG" 2>&1 || true
  cmd appops set "$PKG" ACCESS_COARSE_LOCATION allow >> "$LOG" 2>&1 || true
  cmd appops set "$PKG" ACCESS_BACKGROUND_LOCATION allow >> "$LOG" 2>&1 || true
  cmd appops set "$PKG" RECORD_AUDIO allow >> "$LOG" 2>&1 || true
fi

if [ "$ENABLE_NOTIFICATION_LISTENER" = 1 ]; then
  cmd notification allow_listener "$PKG/net.prototux.aare.notify.CarNotificationListener" "$USER_ID" >> "$LOG" 2>&1 \
    || log "notification listener command failed"
  log "notification listener requested"
fi

if [ "$ENABLE_ACCESSIBILITY" = 1 ]; then
  comp="$PKG/net.prototux.aare.mirror.MirrorTouchService"
  cur=$(settings --user "$USER_ID" get secure enabled_accessibility_services 2>/dev/null | tr -d '\r')
  case "$cur" in
    *"$comp"*) log "accessibility already listed" ;;
    ""|null) settings_put secure enabled_accessibility_services "$comp" ;;
    *) settings_put secure enabled_accessibility_services "$cur:$comp" ;;
  esac
  settings_put secure accessibility_enabled 1
fi

if [ "$APPLY_APP_SETTINGS" = 1 ]; then
  if pidof "$PKG" >/dev/null 2>&1; then
    log "app is running; left its settings file alone"
  else
    prefs=""
    for dir in "/data/user/$USER_ID/$PKG" "/data/data/$PKG"; do
      if [ -f "$dir/shared_prefs/settings.xml" ]; then
        prefs="$dir/shared_prefs/settings.xml"
        break
      fi
    done
    if [ -z "$prefs" ]; then
      log "no settings.xml yet; open AARE once, then reboot"
    else
      # Toybox sed does not treat \n the same on every Android release, so rewrite
      # the small preferences file with the shell instead.
      put_pref() {
        kind=$1
        name=$2
        value=$3
        tmp="$prefs.tmp"
        found=0
        : > "$tmp"
        while IFS= read -r line || [ -n "$line" ]; do
          case $line in
            *"name=\"$name\""*)
              if [ "$kind" = boolean ]; then
                printf '    <boolean name="%s" value="%s" />\n' "$name" "$value" >> "$tmp"
              else
                printf '    <string name="%s">%s</string>\n' "$name" "$value" >> "$tmp"
              fi
              found=1
              ;;
            *"</map>"*)
              if [ "$found" = 0 ]; then
                if [ "$kind" = boolean ]; then
                  printf '    <boolean name="%s" value="%s" />\n' "$name" "$value" >> "$tmp"
                else
                  printf '    <string name="%s">%s</string>\n' "$name" "$value" >> "$tmp"
                fi
              fi
              printf '%s\n' "$line" >> "$tmp"
              ;;
            *)
              printf '%s\n' "$line" >> "$tmp"
              ;;
          esac
        done < "$prefs"
        mv "$tmp" "$prefs"
      }
      put_pref boolean ignore_driving true
      put_pref boolean screen_off_while_projection true
      put_pref boolean check_updates false
      put_pref boolean carbox_configured true
      put_pref string cluster_mode media
      owner=$(stat -c '%u:%g' "$(dirname "$prefs")" 2>/dev/null || true)
      [ -n "$owner" ] && chown "$owner" "$prefs"
      chmod 660 "$prefs"
      restorecon "$prefs" >/dev/null 2>&1 || true
      log "wrote unattended settings in $prefs"
    fi
  fi
fi

log "done"
exit 0
