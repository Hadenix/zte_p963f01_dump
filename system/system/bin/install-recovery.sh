#!/system/bin/sh
if ! applypatch -c EMMC:/dev/block/platform/soc/soc.ap-ahb/20600000.sdio/by-name/recovery:41943040:4b07eab5031df0b57bb017eccde1e14a46567940; then
  applypatch  EMMC:/dev/block/platform/soc/soc.ap-ahb/20600000.sdio/by-name/boot:36700160:76799afe4f2c89170fc21715ff78f746624fc0e9 EMMC:/dev/block/platform/soc/soc.ap-ahb/20600000.sdio/by-name/recovery 4b07eab5031df0b57bb017eccde1e14a46567940 41943040 76799afe4f2c89170fc21715ff78f746624fc0e9:/system/recovery-from-boot.p && log -t recovery "Installing new recovery image: succeeded" || log -t recovery "Installing new recovery image: failed"
else
  log -t recovery "Recovery image already installed"
fi
