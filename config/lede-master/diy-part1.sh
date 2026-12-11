#!/bin/bash
# feeds 更新前：Argon + 清理其它主题
set -eu
log() { printf '[diy-part1] %s\n' "$*"; }
die() { printf '[diy-part1] ERROR: %s\n' "$*" >&2; exit 1; }
[ -f include/toplevel.mk ] || die "请在 OpenWrt 源码根目录执行"

clone_or_pull() {
  local dir=$1 url=$2 required=${3:-0}
  if [ ! -d "$dir/.git" ]; then
    rm -rf "$dir"
    if git clone --depth=1 "$url" "$dir"; then
      log "已添加 $(basename "$dir")"
    elif [ "$required" = 1 ]; then
      die "克隆失败: $url"
    else
      rm -rf "$dir"
      log "跳过 $(basename "$dir")"
    fi
  else
    git -C "$dir" pull --ff-only --depth=1 2>/dev/null || log "更新跳过: $(basename "$dir")"
  fi
}

clone_or_pull package/luci-theme-argon https://github.com/jerrykuku/luci-theme-argon.git 1
[ -f package/luci-theme-argon/Makefile ] || die "luci-theme-argon 缺少 Makefile"
clone_or_pull package/luci-app-argon-config https://github.com/jerrykuku/luci-app-argon-config.git 0

for t in luci-theme-bootstrap luci-theme-design luci-theme-material \
  luci-theme-openwrt luci-theme-openwrt-2020 luci-theme-netgear \
  luci-theme-pink luci-theme-purple; do
  find package -type d -name "$t" 2>/dev/null | while read -r d; do
    rm -rf "$d" && log "已删除 $d"
  done || true
done

log "完成（仅 Argon）"
