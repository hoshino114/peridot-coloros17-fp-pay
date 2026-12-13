#!/system/bin/sh
MODDIR=${0%/*}

# 1) ColorOS 移植包在 /my_product/build.prop:108 写死了 true
setprop persist.sys.block.fingerprint false

# 2) 用 bind mount 把桥接版 ifaamanager.jar 盖到系统路径上
#    （KernelSU 的 overlay 在这个 ROM 上对 app 进程不可见，必须 bind mount）
if [ -f "$MODDIR/system/framework/ifaamanager.jar" ]; then
  mount --bind "$MODDIR/system/framework/ifaamanager.jar" /system/framework/ifaamanager.jar 2>/dev/null
fi

# 3) 拉起小米 mlipay HAL（/odm/bin/mlipayd 被移植包删了，这里用模块自带的一份）
#    setsid 用来脱离 init 的进程组，否则脚本退出时会被 SIGKILL
if [ -f "$MODDIR/mlipayd" ]; then
  chmod 755 "$MODDIR/mlipayd"
  setsid env LD_LIBRARY_PATH=/odm/lib64:/vendor/lib64 "$MODDIR/mlipayd" </dev/null >/dev/null 2>&1 &
fi
