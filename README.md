# 云编译 OpenWrt（X86 / lede）

https://github.com/jianhuashao6/OpenWrt

[![Build](https://github.com/jianhuashao6/OpenWrt/actions/workflows/build-x86.yml/badge.svg)](https://github.com/jianhuashao6/OpenWrt/actions/workflows/build-x86.yml)

| 项目 | 默认 |
|------|------|
| 源码 | [coolsnowwolf/lede](https://github.com/coolsnowwolf/lede) `master`（每次最新） |
| 架构 | X86_64 |
| IP | `192.168.100.253` |
| 账号 | `root` / `password` |
| 根分区 | **1G** |
| 主题 | 仅 Argon |
| 时区 | Asia/Shanghai |
| 定时 | 周一 UTC 02:17 |

## 使用

1. **Settings → Actions → General → Workflow permissions = Read and write**
2. **Actions → X86设备编译固件 → Run workflow**（`main`）
3. 下载 Artifact / Releases  
   推荐：`*-combined-efi.img.gz`（UEFI）或 `*-combined.img.gz`（BIOS）
4. 访问 `http://192.168.100.253`（请改密）

教程：https://www.youtube.com/watch?v=6j4ofS0GT38

## 修改

| 文件 | 作用 |
|------|------|
| `diy-part1.sh` | Argon 拉取 |
| `diy-part2.sh` | IP / 1G / Argon / 剔坏包 |
| `config` | `.config`（过小则从 cs-star 备用拉取） |

```bash
DEFAULT_IP="192.168.100.253"
ROOTFS_PARTSIZE="1024"
```

自动剔除：`v2ray-plugin`、`geoview`（OpenClash 不受影响）。

## 致谢

[xinlingduyu/build-openwrt](https://github.com/xinlingduyu/build-openwrt) · [cs-star/OpenWrt](https://github.com/cs-star/OpenWrt) · [coolsnowwolf/lede](https://github.com/coolsnowwolf/lede) · [jerrykuku/luci-theme-argon](https://github.com/jerrykuku/luci-theme-argon)

GPL-2.0
