# OpenWrt 云编译 · X86 / lede

[![Build](https://github.com/jianhuashao6/OpenWrt/actions/workflows/build-x86.yml/badge.svg)](https://github.com/jianhuashao6/OpenWrt/actions)

| | |
|--|--|
| 源码 | [coolsnowwolf/lede](https://github.com/coolsnowwolf/lede) master（每次最新） |
| 架构 | X86_64 |
| IP | `192.168.100.253` |
| 登录 | `root` / `password` |
| 根分区 | **1G** |
| 主题 | 仅 Argon |
| 定时 | 周一 UTC 02:17 |

**使用：** Settings → Actions → Workflow permissions = **Read and write** → Actions → **Run workflow**（main）→ 下固件。  
推荐 `*-combined-efi.img.gz`。访问 http://192.168.100.253 （请改密）。

**改配置：** `diy-part2.sh` 顶部 `DEFAULT_IP` / `ROOTFS_PARTSIZE`；`config` 过小则自动从 cs-star 拉取。  
自动剔除 `v2ray-plugin`、`geoview`（OpenClash 不受影响）。

教程 https://www.youtube.com/watch?v=6j4ofS0GT38 · 致谢 xinlingduyu / cs-star / lede / argon · GPL-2.0
