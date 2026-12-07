# 云编译 OpenWrt（仅 X86 / lede）

**本仓库：** https://github.com/jianhuashao6/OpenWrt

[![Build](https://github.com/jianhuashao6/OpenWrt/actions/workflows/build-x86.yml/badge.svg)](https://github.com/jianhuashao6/OpenWrt/actions/workflows/build-x86.yml)

基于 [xinlingduyu/build-openwrt](https://github.com/xinlingduyu/build-openwrt)，同步 [cs-star/OpenWrt](https://github.com/cs-star/OpenWrt) 精简方案并保留自用优化。

## 当前默认

| 项目 | 说明 |
|------|------|
| 源码 | [coolsnowwolf/lede](https://github.com/coolsnowwolf/lede) `master`（每次重新拉取） |
| 架构 | **X86_64** |
| 默认 IP | `192.168.100.253` |
| 账号 / 密码 | `root` / **`password`** |
| 根分区 | **1G（1024MB）** |
| 主题 | **仅 Argon**（jerrykuku，可自动更新） |
| 时区 | Asia/Shanghai |
| 定时 | 每周一 UTC 02:17 |

## 使用方法

1. **Settings → Actions → General → Workflow permissions → Read and write → Save**
2. **Actions → X86设备编译固件 (lede-master) → Run workflow**（选 `main`）
3. 从 **Artifact**（7 天）或 **Releases** 下载
4. 访问 `http://192.168.100.253`，`root` / `password`（请尽快改密）

**推荐镜像：** `*-combined-efi.img.gz`（UEFI）或 `*-combined.img.gz`（BIOS）

视频参考：https://www.youtube.com/watch?v=6j4ofS0GT38

### 可选修改

| 文件 | 作用 |
|------|------|
| `config/lede-master/diy-part1.sh` | Argon 拉取/更新 |
| `config/lede-master/diy-part2.sh` | IP / 1G 根分区 / 仅 Argon / 剔坏包 |
| `config/lede-master/config` | 完整 `.config`（过小则自动从 cs-star 备用源拉取） |

```bash
# diy-part2.sh 顶部
DEFAULT_IP="192.168.100.253"
ROOTFS_PARTSIZE="1024"
```

## 稳定性

- 自动剔除易坏包：`v2ray-plugin`、`geoview`（**OpenClash 不受影响**）
- 仓库内 config 过小时，构建自动从 cs-star 拉取完整配置
- 定时任务可能延迟或跳过，重要构建请手动触发

## 致谢

[xinlingduyu/build-openwrt](https://github.com/xinlingduyu/build-openwrt) · [cs-star/OpenWrt](https://github.com/cs-star/OpenWrt) · [coolsnowwolf/lede](https://github.com/coolsnowwolf/lede) · [jerrykuku/luci-theme-argon](https://github.com/jerrykuku/luci-theme-argon)

## License

GPL-2.0
