# 云编译 OpenWrt（仅 X86 / lede）

**本仓库：** https://github.com/jianhuashao6/OpenWrt

[![Build](https://github.com/jianhuashao6/OpenWrt/actions/workflows/build-x86.yml/badge.svg)](https://github.com/jianhuashao6/OpenWrt/actions/workflows/build-x86.yml)

利用 **GitHub Actions** 在线编译固件。基于 [xinlingduyu/build-openwrt](https://github.com/xinlingduyu/build-openwrt)，对齐 [cs-star/OpenWrt](https://github.com/cs-star/OpenWrt) 精简方案并保留自用优化。

## 当前支持

| 项目 | 说明 |
|------|------|
| 源码 | [coolsnowwolf/lede](https://github.com/coolsnowwolf/lede) `master`（每次重新拉取） |
| 架构 | **X86_64** |
| 默认 IP | `192.168.100.253` |
| 账号 / 密码 | `root` / **`password`** |
| 根分区 | **1G（1024MB）** |
| 主题 | **仅 Argon**（jerrykuku） |
| 时区 | Asia/Shanghai |
| 定时 | 每周一 UTC 02:00 |

## 使用方法

### 1. 权限（仅首次）

**Settings → Actions → General → Workflow permissions → Read and write → Save**

### 2. 开始编译

1. **Actions** → **X86设备编译固件 (lede-master)** → **Run workflow**（选 `main`）
2. 成功后从 **Artifact**（7 天）或 **Releases** 下载
3. 访问：`http://192.168.100.253`，账号 `root`，密码 `password`（请尽快改密）

视频参考：https://www.youtube.com/watch?v=6j4ofS0GT38

### 3. 可选修改

| 文件 | 作用 |
|------|------|
| `config/lede-master/diy-part1.sh` | 拉取 Argon，清理其它主题 |
| `config/lede-master/diy-part2.sh` | 默认 IP / 根分区 1G / 仅 Argon |
| `config/lede-master/config` | 完整 `.config`（可选；过小则自动从备用源拉取） |

改默认 IP：编辑 `diy-part2.sh` 中的 `DEFAULT_IP`。  
改根分区大小：同时改 `diy-part2.sh` 的 `ROOTFS_PARTSIZE` 与 workflow 中的 `ROOTFS_PARTSIZE`。

## 稳定性处理

构建时自动剔除会挂编译的上游 Go 包：

- `v2ray-plugin`
- `geoview`

**OpenClash 不受影响。** PassWall 仍可用 Xray / SingBox 等。

若仓库内 `config` 文件异常（小于约 10KB），工作流会自动从 cs-star 备用地址拉取完整配置，再应用上述自定义。

## 说明

- 每次构建 `git clone` 最新 lede `master`
- 仅编译 **X86_64**，主题仅 **Argon**
- 启用 ccache；并行失败时自动降级 `make -j1 V=s`
- 内核版本跟随源码，不强制覆盖

## 致谢

[xinlingduyu/build-openwrt](https://github.com/xinlingduyu/build-openwrt) · [cs-star/OpenWrt](https://github.com/cs-star/OpenWrt) · [coolsnowwolf/lede](https://github.com/coolsnowwolf/lede) · [jerrykuku/luci-theme-argon](https://github.com/jerrykuku/luci-theme-argon)

## License

GPL-2.0
