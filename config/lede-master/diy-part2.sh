#!/bin/bash
# feeds 更新后：Argon 默认 / IP / 1G 根分区 / 剔坏包
set -eu
log() { printf '[diy-part2] %s\n' "$*"; }
die() { printf '[diy-part2] ERROR: %s\n' "$*" >&2; exit 1; }
[ -f include/toplevel.mk ] || die "请在 OpenWrt 源码根目录执行"

settings_file="package/lean/default-settings/files/zzz-default-settings"
cfg_gen="package/base-files/files/bin/config_generate"
DEFAULT_IP="192.168.100.253"
ROOTFS_PARTSIZE="1024"
THEMES="bootstrap design material openwrt openwrt-2020 netgear pink purple"

# 易坏 Go 包
rm -rf feeds/helloworld/v2ray-plugin package/feeds/helloworld/v2ray-plugin \
  feeds/packages/net/geoview package/feeds/packages/geoview 2>/dev/null || true

# 主题依赖 → Argon
replace_theme() {
  local f=$1
  [ -f "$f" ] || return 0
  sed -i \
    -e 's/luci-theme-bootstrap/luci-theme-argon/g' \
    -e 's/luci-theme-design/luci-theme-argon/g' \
    -e 's/luci-theme-material/luci-theme-argon/g' \
    -e 's|/luci-static/bootstrap|/luci-static/argon|g' \
    -e 's|/luci-static/design|/luci-static/argon|g' \
    "$f" 2>/dev/null || true
}

if [ -d feeds/luci/collections ]; then
  find feeds/luci/collections -type f -name Makefile 2>/dev/null | while read -r mf; do
    grep -qE 'luci-theme-(bootstrap|design|material)' "$mf" 2>/dev/null || continue
    replace_theme "$mf"
  done || true
fi
replace_theme include/target.mk
replace_theme "$settings_file"
if [ -f "$settings_file" ] && ! grep -q "luci.main.mediaurlbase" "$settings_file"; then
  printf "\nuci set luci.main.mediaurlbase='/luci-static/argon'\nuci commit luci\n" >> "$settings_file"
fi

# .config
if [ -f .config ]; then
  grep -q 'CONFIG_PACKAGE_luci-theme-argon' .config \
    && sed -i 's/.*CONFIG_PACKAGE_luci-theme-argon.*/CONFIG_PACKAGE_luci-theme-argon=y/' .config \
    || echo 'CONFIG_PACKAGE_luci-theme-argon=y' >> .config

  if [ -d package/luci-app-argon-config ] || [ -d feeds/luci/applications/luci-app-argon-config ]; then
    grep -q 'CONFIG_PACKAGE_luci-app-argon-config' .config \
      && sed -i 's/.*CONFIG_PACKAGE_luci-app-argon-config.*/CONFIG_PACKAGE_luci-app-argon-config=y/' .config \
      || echo 'CONFIG_PACKAGE_luci-app-argon-config=y' >> .config
  fi

  for t in $THEMES; do
    if grep -q "CONFIG_PACKAGE_luci-theme-${t}" .config; then
      sed -i "s/^CONFIG_PACKAGE_luci-theme-${t}=[ym]/# CONFIG_PACKAGE_luci-theme-${t} is not set/" .config
    else
      echo "# CONFIG_PACKAGE_luci-theme-${t} is not set" >> .config
    fi
  done

  sed -i \
    -e 's/^CONFIG_PACKAGE_luci-app-passwall_INCLUDE_V2ray_Plugin=y/# CONFIG_PACKAGE_luci-app-passwall_INCLUDE_V2ray_Plugin is not set/' \
    -e 's/^CONFIG_PACKAGE_v2ray-plugin=y/# CONFIG_PACKAGE_v2ray-plugin is not set/' \
    -e 's/^CONFIG_PACKAGE_geoview=y/# CONFIG_PACKAGE_geoview is not set/' \
    -e 's/^CONFIG_DEFAULT_luci-app-ssr-plus=y/# CONFIG_DEFAULT_luci-app-ssr-plus is not set/' \
    .config || true

  for pkg in v2ray-plugin geoview; do
    grep -q "CONFIG_PACKAGE_${pkg}" .config || echo "# CONFIG_PACKAGE_${pkg} is not set" >> .config
  done

  grep -q '^CONFIG_TARGET_ROOTFS_PARTSIZE=' .config \
    && sed -i "s/^CONFIG_TARGET_ROOTFS_PARTSIZE=.*/CONFIG_TARGET_ROOTFS_PARTSIZE=${ROOTFS_PARTSIZE}/" .config \
    || echo "CONFIG_TARGET_ROOTFS_PARTSIZE=${ROOTFS_PARTSIZE}" >> .config
fi

# 删除其它主题目录
for t in $THEMES; do
  find package feeds -type d -name "luci-theme-${t}" 2>/dev/null | while read -r d; do
    case "$d" in *luci-theme-argon*) continue ;; esac
    rm -rf "$d" && log "已删除 $d"
  done || true
done

# 构建日期
build_date="$(date +%Y.%m.%d)"
[ -f "$settings_file" ] && grep -q '@BUILD_DATE@' "$settings_file" \
  && sed -i "s/@BUILD_DATE@/${build_date}/g" "$settings_file" || true

# 源码标识
release_file="package/base-files/files/etc/openwrt_release"
if [ -f "$release_file" ]; then
  grep -q '^DISTRIB_SOURCECODE=' "$release_file" \
    && sed -i "s|^DISTRIB_SOURCECODE=.*|DISTRIB_SOURCECODE='lede'|" "$release_file" \
    || printf "DISTRIB_SOURCECODE='lede'\n" >> "$release_file"
fi

# IP
for f in "$cfg_gen" "$settings_file"; do
  [ -f "$f" ] || continue
  sed -i "s/192\.168\.[0-9]\+\.[0-9]\+/${DEFAULT_IP}/g" "$f" 2>/dev/null \
    || sed -i "s/192\.168\.[0-9]\+\.1/${DEFAULT_IP}/g" "$f" 2>/dev/null || true
done

# 时区
for f in "$cfg_gen" "$settings_file"; do
  [ -f "$f" ] || continue
  sed -i "s/timezone='UTC'/timezone='CST-8'/g" "$f" 2>/dev/null || true
  sed -i "s/zonename='UTC'/zonename='Asia\/Shanghai'/g" "$f" 2>/dev/null || true
done

log "完成 IP=${DEFAULT_IP} ROOTFS=${ROOTFS_PARTSIZE}MB Argon"
