#!/system/bin/sh
MODDIR=${0%/*}

# jar bind mount / mlipayd 兜底
if [ -f "$MODDIR/system/framework/ifaamanager.jar" ]; then
  if ! grep -q "/system/framework/ifaamanager.jar " /proc/mounts 2>/dev/null; then
    mount --bind "$MODDIR/system/framework/ifaamanager.jar" /system/framework/ifaamanager.jar 2>/dev/null
  fi
fi

# 让支付宝能找到标准 IFAA 服务（org.ifaa.aidl.manager）
if ! pm list packages 2>/dev/null | grep -q "package:org.ifaa.aidl.manager"; then
  pm install -r "$MODDIR/IFAAService.apk" >/dev/null 2>&1
fi

if ! pidof mlipayd >/dev/null 2>&1; then
  if [ -f "$MODDIR/mlipayd" ]; then
    chmod 755 "$MODDIR/mlipayd"
    setsid env LD_LIBRARY_PATH=/odm/lib64:/vendor/lib64 "$MODDIR/mlipayd" </dev/null >/dev/null 2>&1 &
  fi
fi
