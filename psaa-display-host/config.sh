# Copied once to /data/adb/aare-car-phone/config.sh. Edit that copy; module
# updates do not overwrite it. 1 applies the step, 0 leaves the phone alone.
# Nothing here pins a USB mode: Android Auto accessory mode has to be free to switch.

PACKAGE=net.prototux.aare
ANDROID_USER=0

# Only the wired car path stays out of standby. 网易云 is left to sleep until it
# is opened, so it does not occupy memory after boot. Missing packages are skipped.
MIRROR_PKGS="com.autonavi.amapauto"

# Official Android Auto takes the USB accessory port. Turn this off to keep it.
DISABLE_GEARHEAD=1

# CarBoxSetup's screen policy: the panel does not time out, and charging does not
# force it on, so AARE can still blank the phone while the car is projecting.
CAR_BOX_SCREEN=1

# Turns off the lock screen. Off by default; set to 1 only on a phone that is
# not carrying a PIN you still need.
DISABLE_LOCKSCREEN=0

# AARE and MIRROR_PKGS only. Leaving this on does not pin every other app in RAM.
RELAX_STANDBY=1
DATA_SAVER_OFF=1
# 1 would stop Android from freezing any app. That spends the memory this module frees.
GLOBAL_STANDBY_OFF=0

# Wired connection does not need the radios held on. 1 turns Wi-Fi, Bluetooth and
# the always-scan settings back on for a phone that starts using wireless.
KEEP_RADIOS=0
LOCATION_ON=1

# The phone loses power when the cable is pulled, so the next connection is a cold
# boot. Skip the boot animation, do not compile apps during boot, and cut the
# window animations. The package disables below are what actually shorten the
# following boot: this boot still starts them once, then they stay disabled.
FAST_BOOT=1

# User apps that are not part of the wired car path. pm disable-user, reversed by
# pm enable --user 0 <package>, or by uninstalling this module.
# Kept on purpose: AARE, 高德车机版, 极星伴侣, Shizuku, Magisk, the keyboard.
# Add com.netease.cloudmusic, com.android.chrome, com.tencent.wework, com.v2ray.ang
# here only when that phone does not need them.
TRIM_BOOT=1
TRIM_PKGS="com.xingin.xhs com.baidu.appsearch com.ss.android.ugc.aweme tv.danmaku.bili com.youku.phone com.bilibili.bilithings com.smile.gifmaker com.uptodown com.synology.DSfile"

# AARE's own runtime permissions, notification reader, and the touch-forwarding
# accessibility service. The service only receives input while AARE is mirroring.
GRANT_PERMISSIONS=1
ENABLE_NOTIFICATION_LISTENER=1
ENABLE_ACCESSIBILITY=1

# Writes AARE's unattended settings when the process is not running:
# ignore driving mode, blank the phone while projecting, cluster shows media.
APPLY_APP_SETTINGS=1
