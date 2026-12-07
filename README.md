# PSAA 2.2.0 迁移包

PSAA 车载投屏迁移包，适用于带 Magisk Root 的 Android 手机。

## 内容

```text
aare-psaa-2.2.0.apk
psaa-display-host.zip
安装说明.md
CHANGELOG.md
LICENSE
SHA256SUMS.txt
```

- `aare-psaa-2.2.0.apk`：PSAA 主程序；
- `psaa-display-host.zip`：Magisk Root Display Host，负责中控/仪表独立显示组；
- `安装说明.md`：安装、Root、Magisk 和车机配对步骤；
- `CHANGELOG.md`：2.2.0 主要变更。

## 不包含

- 高德车机版 APK。高德是第三方商业软件，请从官方渠道自行安装；
- 用户个人数据、车机证书私钥、账号信息；
- 研究资料和构建缓存。

## 源码

GPLv3 对应源码：

```text
https://github.com/daixirui/psaa-source
```

## 新手机安装概览

```text
1. 安装 PSAA APK
2. 在 PSAA 中允许 Root
3. 安装 Magisk 模块 psaa-display-host.zip
4. 重启手机
5. 重新配对车机
```

详细步骤见 [安装说明.md](安装说明.md)。

## 版本

- versionName：`2.2.0`
- versionCode：`20200`

## 安全说明

- 公开 APK 不包含 Google AA 证书私钥；
- 本安装包使用调试签名，仅用于个人设备迁移；
- Root / Magisk 模块具有高权限，安装前请自行评估风险。
