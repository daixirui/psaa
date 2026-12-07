# PSAA 2.2.0

PSAA 是车载投屏软件，把安卓手机上的应用画面和播放信息投到车机。面向沃尔沃、极星 2 等 AOSP 车机，并对极星 2 仪表盘显示做了定向优化。

## 适用范围

- 手机系统：Android 12 及以上。
- 运行环境：已安装并正常工作的 Magisk。投屏不依赖谷歌框架，任何安卓手机都可以使用。
- 车机：沃尔沃、极星 2 等 AOSP 车机。仪表盘显示按极星 2 定向优化。

## 功能

1. 不需要谷歌框架，任何安卓手机都可以投屏。
2. 可以投屏任何应用。目前定向优化的应用有：抖音 HD、哔哩哔哩、小红书、腾讯视频 HD、优酷视频 HD、网易云音乐、高德地图车机版 9.5.0。
3. 把应用画面投到仪表盘。
4. 把播放信息显示到仪表盘，不显示歌词。
5. 可以开启网易云唱歌模式。

## 操作步骤

1. 准备一台 Android 12 及以上的手机，完成 Root 并安装 Magisk。
2. 下载并安装 PSAA。
3. 下载 `psaa-display-host.zip` 模块，安装到 Magisk，然后重启手机。
4. 打开 PSAA。进入「高级 → 设置 → 车机音频」，允许权限；再进入「高级 → 允许 Root 启动」。
5. 点击车机屏幕，勾选要显示在车机内的应用。

命令行安装见 [安装说明.md](安装说明.md)。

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

## 注意事项

- 高德车机版 APK。高德是第三方商业软件，请从官方渠道自行安装；链接：https://auto.amap.com/download
- 用户个人数据、车机证书私钥、账号信息；
- 研究资料和构建缓存。

## 源码

GPLv3 对应源码：

```text
https://github.com/daixirui/psaa-source
```

## 版本

- versionName：`2.2.0`
- versionCode：`20200`

## 安全说明

- 公开 APK 不包含 Google AA 证书私钥；
- 本安装包使用调试签名，仅用于个人设备迁移；
- Root / Magisk 模块具有高权限，安装前请自行评估风险。
