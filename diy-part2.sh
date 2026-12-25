#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#

# Modify default IP
sudo apt install libfuse-dev
rm -rf feeds/packages/lang/golang
git clone https://github.com/sbwml/packages_lang_golang -b 26.x feeds/packages/lang/golang

# 默认主题改为 argon（首次启动生效）
mkdir -p package/base-files/files/etc/uci-defaults
cat > package/base-files/files/etc/uci-defaults/99-argon-default <<'EOS'
#!/bin/sh
uci -q batch <<-EOU
	set luci.main.mediaurlbase='/luci-static/argon'
	commit luci
EOU
exit 0
EOS
chmod +x package/base-files/files/etc/uci-defaults/99-argon-default
