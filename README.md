# Peridot FP Pay Unblock (ColorOS 17 移植包 · 支付宝指纹支付修复)

版本：v2.3（versionCode 5）
适用：**红米 Turbo 3 / POCO F6（codename `peridot`，SM8635）刷 ColorOS 17 移植包**（例如 `ColorOS17_RedmiTurbo3_hoshikv`，OnePlus 12 / CPH2573 base）
要求：KernelSU Next / Magisk / APatch 任一根方案；**不需要** Zygisk / LSPosed。

## 为什么需要它

这类跨品牌移植包有个结构性矛盾：

- ROM 用的是 **小米的指纹 HAL**（`mfp-daemon` / `mfp-pickup`），指纹解锁正常；
- 但 ColorOS 的 IFAA 客户端 `/system/framework/ifaamanager.jar` 是 **OPPO 私有实现**：`IFAAManagerFactory$IFAAManagerOplus` → `android.hardware.alipay.AlipayManager` → `vendor.oplus.hardware.biometrics.fingerprintpay.IFingerprintPay` HAL；
- 这个 HAL 在移植包里**只有客户端库、没有服务端二进制**，而且依赖 OPPO 签名的 TEE TA，搬不过来；
- 结果：支付宝报 **“指纹服务暂不可用，请重启设备后尝试”**。

## 模块做了什么

1. **`ifaamanager.jar` 桥接**：把 ColorOS 的 OPPO 实现替换成一个小桥接库，将标准 IFAA AIDL（`org.ifaa.aidl.manager.IfaaManagerService`）的调用原样转发给小米的 IFAAService；
2. **`mlipayd`**：移植包删掉了 `/odm/bin/mlipayd`（小米 mlipay HAL 守护进程），模块自带一份，开机 `setsid` 启动，注册 `vendor.xiaomi.hardware.mlipay.IMlipayService/default`；
3. **`org.ifaa.aidl.manager`（IFAAService）**：小米官方的 IFAA 服务 APK，缺失时开机自动安装；
4. **`persist.sys.block.fingerprint=false`**：解除移植包在 `/my_product/build.prop:108` 写死的屏蔽；
5. 因为该 ROM 上 **KernelSU 的 overlay 对 app 进程不可见**，jar 用 **bind mount** 覆盖（post-fs-data + service + boot-completed 三重兜底）。

链路变成：支付宝 → 桥接 jar → IFAAService → mlipayd → `mlipay` TA（设备原厂小米 TEE）→ 指纹 HAL。TEE 和密钥都是本机原厂的，所以是真正的 TEE 指纹支付，不是“自动填密码”。

## 安装

1. 把 `peridot_fp_pay_unblock_v23.zip` 放到手机；
2. KernelSU Next → 模块 → 从本地安装 → 选择 zip；
3. 重启。

## 卸载 / 回滚

- KSU 模块管理器里禁用或卸载本模块 → 重启。bind mount 消失，`ifaamanager.jar` 恢复原版，指纹支付回到不可用；
- `org.ifaa.aidl.manager` 会留在 `/data/app`（KSU 模块卸载不会删 app），可手动卸载；
- `persist.sys.block.fingerprint` 会保持 `false`，需要的话 `su -c 'setprop persist.sys.block.fingerprint true'`。

## 已验证 / 未验证

- ✅ 支付宝：生物支付 → 指纹支付 开通、付款流程（日志：`[getSupportBIOTypes] res: 17`、`mlipay-aidl enter`、TA `status 0`）；
- ⏳ 微信：独立走腾讯 SOTER，不在本模块范围内。

## 注意

- 本模块内含 **Xiaomi IFAAService.apk** 与 **mlipayd**，均来自该机型的官方 HyperOS 固件（`peridot_images_OS3.0.305.0.WNPCNXM`），**仅适用于 peridot 同型号 + 该移植包**，不要给别的机型用；
- 日志里支付宝自己直接 find 指纹 HAL 出现的 `avc: denied` 是无害探测，不影响主链路；
- 刷了别的 ROM / OTA 后需要重新评估。

## 文件

```
peridot_fp_pay_unblock_v23.zip   ← 安装包
src/module/                      ← 模块源文件（脚本、jar、apk、mlipayd）
src/bridge-smali/                ← 桥接 jar 的 smali 源码
```

桥接 jar 重新构建方式：`smali a src/bridge-smali -o classes.dex`，再与 `META-INF/MANIFEST.MF` 打包为 `ifaamanager.jar`。

## 免责声明

- 本项目非官方，与小米、OPPO/一加、支付宝均无关联，仅供个人移植研究；
- 仓库内的 `IFAAService.apk`、`mlipayd`、`libmlipay.so` 等二进制版权归小米所有，提取自 peridot 官方 HyperOS 固件，仅用于同机型的互操作性测试；如有异议请开 issue，会立即移除；
- 刷机/改分区有风险，使用后果自负。

SHA-256：`454c0fde5314192069eedc8350e438cba93a8923d2e5ba345553f7e542edbd91`
