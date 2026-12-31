#!/bin/bash
#==============================================================
# https://github.com/xzhhzx222/actions-builder
#==============================================================

sed -i 's/^CONFIG_TARGET_ROOTFS_TARGZ=.*/# CONFIG_TARGET_ROOTFS_TARGZ is not set/' .config
sed -i 's/^CONFIG_ISO_IMAGES=.*/# CONFIG_ISO_IMAGES is not set/' .config
sed -i 's/^CONFIG_QCOW2_IMAGES=.*/# CONFIG_QCOW2_IMAGES is not set/' .config
sed -i 's/^CONFIG_VDI_IMAGES=.*/# CONFIG_VDI_IMAGES is not set/' .config
sed -i 's/^CONFIG_VMDK_IMAGES=.*/# CONFIG_VMDK_IMAGES is not set/' .config
sed -i 's/^CONFIG_VHDX_IMAGES=.*/# CONFIG_VHDX_IMAGES is not set/' .config
sed -i 's/^CONFIG_JSON_OVERVIEW_IMAGE_INFO=.*/# CONFIG_JSON_OVERVIEW_IMAGE_INFO is not set/' .config
sed -i 's/^CONFIG_JSON_CYCLONEDX_SBOM=.*/# CONFIG_JSON_CYCLONEDX_SBOM is not set/' .config

echo "::group::make info"
make info
echo "::endgroup::"

CUSTOM_PKG="\
  -default-settings -default-settings-chn \
  \
  -kmod-8139cp -kmod-8139too -kmod-amazon-ena -kmod-bnx2 \
  -kmod-dwmac-intel -kmod-forcedeth -kmod-pcnet32 -kmod-r8101 \
  -kmod-tulip -kmod-usb-net-rtl8150 \
  \
  grub2 grub2-bios-setup grub2-efi \
  \
  kmod-inet-diag kmod-nft-tproxy \
  \
  acme-acmesh-dnsapi autocore ddns-scripts-cloudflare git-http htop \
  iperf3 ipset python3 qemu-ga tcpdump tree vim-full \
  \
  luci-compat \
  \
  luci-app-ddns luci-app-ramfree luci-app-timewol \
  \
  luci-i18n-base-zh-cn luci-i18n-ddns-zh-cn luci-i18n-firewall-zh-cn \
  luci-i18n-package-manager-zh-cn luci-i18n-ramfree-zh-cn \
  luci-i18n-timewol-zh-cn \
  "
CUSTOM_PKG="${CUSTOM_PKG} \
  kmod-crypto-ecdh kmod-crypto-gcm kmod-crypto-sha256 kmod-nft-xfrm \
  \
  strongswan strongswan-charon strongswan-libtls \
  strongswan-mod-aes strongswan-mod-attr strongswan-mod-curve25519 \
  strongswan-mod-eap-identity strongswan-mod-eap-mschapv2 \
  strongswan-mod-gcm strongswan-mod-gmp strongswan-mod-hmac \
  strongswan-mod-kernel-netlink strongswan-mod-mgf1 \
  strongswan-mod-openssl strongswan-mod-pem strongswan-mod-pkcs1 \
  strongswan-mod-pkcs12 strongswan-mod-pubkey strongswan-mod-random \
  strongswan-mod-rc2 strongswan-mod-sha2 strongswan-mod-socket-default \
  strongswan-mod-x509 strongswan-pki strongswan-swanctl \
  \
  luci-proto-xfrm \
  "
CUSTOM_PKG="${CUSTOM_PKG} \
  geoip-shell \
  \
  luci-app-advanced luci-app-maofan luci-app-openclash \
  luci-app-rtp2httpd luci-app-wechatpush luci-app-wolplus \
  \
  luci-i18n-argon-config-zh-cn luci-i18n-rtp2httpd-zh-cn \
  luci-i18n-wechatpush-zh-cn luci-i18n-wolplus-zh-cn \
  \
  luci-theme-argon luci-theme-maofan \
  "

echo "::group::make image"
make image PROFILE="${TARGET_PROFILE}" PACKAGES="${CUSTOM_PKG}" \
  FILES="files" ROOTFS_PARTSIZE="300"
echo "::endgroup::"
