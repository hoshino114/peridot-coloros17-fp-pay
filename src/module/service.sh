#!/system/bin/sh
MODDIR=${0%/*}

sleep 8

# jar 的 bind mount 兜底（overlay 对 app 进程不可见）
if [ -f "$MODDIR/system/framework/ifaamanager.jar" ]; then
  if ! grep -q "/system/framework/ifaamanager.jar " /proc/mounts 2>/dev/null; then
    mount --bind "$MODDIR/system/framework/ifaamanager.jar" /system/framework/ifaamanager.jar 2>/dev/null
  fi
fi

if [ "$(getprop persist.sys.block.fingerprint)" = "true" ]; then
  setprop persist.sys.block.fingerprint false
fi

if ! pidof mlipayd >/dev/null 2>&1; then
  if [ -f "$MODDIR/mlipayd" ]; then
    chmod 755 "$MODDIR/mlipayd"
    setsid env LD_LIBRARY_PATH=/odm/lib64:/vendor/lib64 "$MODDIR/mlipayd" </dev/null >/dev/null 2>&1 &
  fi
fi
