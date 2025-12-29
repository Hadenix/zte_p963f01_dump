#!/system/bin/sh
if ! applypatch -c EMMC:/dev/block/platform/soc/soc.ap-ahb/20600000.sdio/by-name/recovery:41943040:9e7fce531ea46a0e6d5cb9d8ec2fa4ee91836c50; then
  applypatch  EMMC:/dev/block/platform/soc/soc.ap-ahb/20600000.sdio/by-name/boot:36700160:8009990f5c51495fba1a4633487dbe88a3ac7640 EMMC:/dev/block/platform/soc/soc.ap-ahb/20600000.sdio/by-name/recovery 9e7fce531ea46a0e6d5cb9d8ec2fa4ee91836c50 41943040 8009990f5c51495fba1a4633487dbe88a3ac7640:/system/recovery-from-boot.p && log -t recovery "Installing new recovery image: succeeded" || log -t recovery "Installing new recovery image: failed"
else
  log -t recovery "Recovery image already installed"
fi
