#!/system/bin/sh
if ! applypatch -c EMMC:/dev/block/platform/soc/soc.ap-ahb/20600000.sdio/by-name/recovery:41943040:bab443bb008ab834472dea5a0e48fec2c434e653; then
  applypatch  EMMC:/dev/block/platform/soc/soc.ap-ahb/20600000.sdio/by-name/boot:36700160:56bf5bdb4c51908a34803c72c01bdced2016592f EMMC:/dev/block/platform/soc/soc.ap-ahb/20600000.sdio/by-name/recovery bab443bb008ab834472dea5a0e48fec2c434e653 41943040 56bf5bdb4c51908a34803c72c01bdced2016592f:/system/recovery-from-boot.p && log -t recovery "Installing new recovery image: succeeded" || log -t recovery "Installing new recovery image: failed"
else
  log -t recovery "Recovery image already installed"
fi
