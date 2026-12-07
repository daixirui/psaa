# PSAA 2.2.0

[中文](#中文) · [English](#english)

## 展示 · Showcase

极星 2 仪表。Polestar 2 instrument cluster.

<img src="docs/media/cluster.jpg" alt="Polestar 2 instrument cluster" width="320">

仪表投屏演示。Cluster casting demo.

https://github.com/user-attachments/assets/87e00ac8-1d93-4961-85f2-f2af311ef86c

## 中文

PSAA 是车载投屏软件，把安卓手机上的应用画面和播放信息投到车机。面向沃尔沃、极星 2 等 AOSP 车机，并对极星 2 仪表盘显示做了定向优化。

### 适用范围

- 手机系统：Android 12 及以上。
- 运行环境：已安装并正常工作的 Magisk。投屏不依赖谷歌框架，任何安卓手机都可以使用。
- 车机：沃尔沃、极星 2 等 AOSP 车机。仪表盘显示按极星 2 定向优化。

### 功能

1. 不需要谷歌框架，任何安卓手机都可以投屏。
2. 可以投屏任何应用。目前定向优化的应用有：抖音 HD、哔哩哔哩、小红书、腾讯视频 HD、优酷视频 HD、网易云音乐、高德地图车机版 9.5.0。
3. 把应用画面投到仪表盘。
4. 把播放信息显示到仪表盘，不显示歌词。
5. 可以开启网易云唱歌模式。

### 重要说明

> [!IMPORTANT]
> 为了让仪表盘在导航时也能投放内容，我按 Polestar 设计规则绘制了一整套叠加的导航元素。在尽可能精简的情况下，显示这些比较重要的信息：
>
> - 区间测速
> - 区间超速
> - 超速
> - 红绿灯倒计时
> - 路口信息
> - 转向信息
> - 下一个路口
> - 车道级导航
>
> 以前即使使用车机自带导航，仪表上也看不到这些信息，必须打开车机大屏导航才能看到。

### 操作步骤

1. 准备一台 Android 12 及以上的手机，完成 Root 并安装 Magisk。
2. 下载并安装 PSAA。
3. 下载 `psaa-display-host.zip` 模块，安装到 Magisk，然后重启手机。
4. 打开 PSAA。进入「高级 → 设置 → 车机音频」，允许权限；再进入「高级 → 允许 Root 启动」。
5. 点击车机屏幕，勾选要显示在车机内的应用。

命令行安装见 [安装说明.md](安装说明.md)。

### 内容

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

### 注意事项

- 高德车机版 APK。高德是第三方商业软件，请从官方渠道自行安装；链接：https://auto.amap.com/download
- 用户个人数据、车机证书私钥、账号信息；
- 研究资料和构建缓存。

### 源码

GPLv3 对应源码：

```text
https://github.com/daixirui/psaa-source
```

### 版本

- versionName：`2.2.0`
- versionCode：`20200`

### 安全说明

- 公开 APK 不包含 Google AA 证书私钥；
- 本安装包使用调试签名，仅用于个人设备迁移；
- Root / Magisk 模块具有高权限，安装前请自行评估风险。

### 免责声明

本软件按「现状」提供，仅供个人学习、研究和在自有设备上使用。

使用、安装或无法使用本软件所产生的一切后果，均由使用者自行承担，与作者无关。这些后果包括但不限于：车辆、手机、车机或数据损坏，行驶与显示异常，账号或第三方软件受到影响，以及因此产生的任何直接或间接损失。

作者不保证本软件适用、安全、稳定，或不间断可用，也不对上述损失负责。继续使用即表示你已理解并接受上述风险。

本软件与沃尔沃、极星及相关应用的权利人没有关联，未获其授权或认可。

### 联系方式

微信：multiroctor

## English

PSAA casts Android app screens and playback information to a car head unit. It targets AOSP head units such as Volvo and Polestar 2, with the instrument cluster display tuned for Polestar 2.

### Requirements

- Phone: Android 12 or later.
- Environment: a working Magisk install. Casting does not need Google Play services, so any Android phone can be used.
- Head unit: AOSP units such as Volvo and Polestar 2. The instrument cluster layout is optimized for Polestar 2.

### Features

1. No Google framework is required. Any Android phone can cast.
2. Any app can be cast. Apps with dedicated optimization today: Douyin HD, Bilibili, Xiaohongshu, Tencent Video HD, Youku HD, NetEase Cloud Music, and Amap Auto 9.5.0.
3. Cast an app's screen to the instrument cluster.
4. Show playback information on the instrument cluster. Lyrics are not shown.
5. NetEase Cloud Music singing mode can be turned on.

### Important

> [!IMPORTANT]
> So the instrument cluster can show content while navigating, I drew a full set of overlaid navigation elements using Polestar design rules. Kept as compact as possible, they show the information that matters:
>
> - Interval speed check
> - Speeding inside an interval-speed section
> - Speeding
> - Traffic-light countdown
> - Intersection information
> - Turn guidance
> - The next intersection
> - Lane-level navigation
>
> Even the car's built-in navigation did not show these on the cluster. You had to open the large center-screen navigation to see them.

### Setup

1. Use a phone running Android 12 or later, with root and Magisk installed.
2. Download and install PSAA.
3. Download the `psaa-display-host.zip` module, install it in Magisk, then reboot the phone.
4. Open PSAA. Go to Advanced → Settings → Car audio and grant the permissions. Then go to Advanced → Allow root startup.
5. Tap the head-unit screen and select the apps to show in the car.

Command-line install steps are in [安装说明.md](安装说明.md).

### Contents

```text
aare-psaa-2.2.0.apk
psaa-display-host.zip
安装说明.md
CHANGELOG.md
LICENSE
SHA256SUMS.txt
```

- `aare-psaa-2.2.0.apk`: the PSAA app.
- `psaa-display-host.zip`: Magisk Root Display Host. It creates separate display groups for the center screen and the instrument cluster.
- `安装说明.md`: install, root, Magisk, and head-unit pairing steps.
- `CHANGELOG.md`: changes in 2.2.0.

### Notes

- The Amap Auto APK is not included. Amap is third-party commercial software; install it from the official source: https://auto.amap.com/download
- Personal data, head-unit certificate private keys, and account information are not included.
- Research materials and build caches are not included.

### Source

GPLv3 source:

```text
https://github.com/daixirui/psaa-source
```

### Version

- versionName: `2.2.0`
- versionCode: `20200`

### Security

- The published APK does not contain a Google Android Auto certificate private key.
- This package is debug-signed and is only for setting up your own devices.
- The root / Magisk module has high privileges. Review the risk before installing.

### Disclaimer

This software is provided as is, for personal study, research, and use on devices you own.

You alone are responsible for downloading, installing, using, or being unable to use it. Any consequence is unrelated to the author. That includes, without limitation, damage to a vehicle, phone, head unit, or data, abnormal driving or display behavior, effects on accounts or third-party software, and any direct or indirect loss that follows.

The author makes no warranty that the software is suitable, safe, stable, or continuously available, and accepts no liability for those losses. Continuing to use it means you understand and accept these risks.

This software is not affiliated with, authorized by, or endorsed by Volvo, Polestar, or the owners of the related apps.

### Contact

WeChat: multiroctor
