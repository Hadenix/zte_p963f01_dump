#!/system/bin/sh
if ! applypatch -c EMMC:/dev/block/platform/soc/soc.ap-ahb/20600000.sdio/by-name/recovery:41943040:48a6b001d4b5cce1a9bc8f57ab067f4b22e2c19a; then
  applypatch  EMMC:/dev/block/platform/soc/soc.ap-ahb/20600000.sdio/by-name/boot:36700160:e94349815ecdd028e72e0af6b6f6d6d9f3f7c9c4 EMMC:/dev/block/platform/soc/soc.ap-ahb/20600000.sdio/by-name/recovery 48a6b001d4b5cce1a9bc8f57ab067f4b22e2c19a 41943040 e94349815ecdd028e72e0af6b6f6d6d9f3f7c9c4:/system/recovery-from-boot.p && log -t recovery "Installing new recovery image: succeeded" || log -t recovery "Installing new recovery image: failed"
else
  log -t recovery "Recovery image already installed"
fi
