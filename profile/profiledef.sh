#!/usr/bin/env bash
iso_name="TEMIK-OS"
iso_label="TEMIK_OS"
iso_publisher="TEMIK OS"
iso_application="TEMIK OS Live"
iso_version="1.0"
install_dir="arch"
buildmodes=('iso')
bootmodes=('bios.syslinux' 'uefi.grub')
arch="x86_64"
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'xz' '-Xbcj' 'x86' '-b' '1M' '-Xdict-size' '1M')
file_permissions=(
  ["/etc/shadow"]="0:0:400"
  ["/etc/sudoers.d/10-liveuser"]="0:0:440"
  ["/usr/local/bin/temikos-update.sh"]="0:0:755"
  ["/usr/local/bin/temik-store.sh"]="0:0:755"
  ["/etc/calamares"]="0:0:755"
  ["/etc/calamares/branding/temikos"]="0:0:755"
)
