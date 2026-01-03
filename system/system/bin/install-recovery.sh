#!/system/bin/sh
if ! applypatch -c EMMC:/dev/block/platform/soc/soc.ap-ahb/20600000.sdio/by-name/recovery:41943040:4dc20997c91f8bf20be1579367a1437af953ff55; then
  applypatch  EMMC:/dev/block/platform/soc/soc.ap-ahb/20600000.sdio/by-name/boot:36700160:8d0af54f4a95c91e5ffe4ebf0d08a09d4d987bd5 EMMC:/dev/block/platform/soc/soc.ap-ahb/20600000.sdio/by-name/recovery 4dc20997c91f8bf20be1579367a1437af953ff55 41943040 8d0af54f4a95c91e5ffe4ebf0d08a09d4d987bd5:/system/recovery-from-boot.p && log -t recovery "Installing new recovery image: succeeded" || log -t recovery "Installing new recovery image: failed"
else
  log -t recovery "Recovery image already installed"
fi
