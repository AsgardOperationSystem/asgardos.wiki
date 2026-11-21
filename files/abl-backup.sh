mkdir -p /sdcard/Download/abl-backup
for p in abl_a abl_b xbl_a xbl_b xbl_config_a xbl_config_b uefi_a uefi_b; do dd if=/dev/block/by-name/$p of=/sdcard/Download/abl-backup/$p.img bs=1M; done
cd /sdcard/Download/abl-backup && sha256sum *.img > sha256.txt
getprop ro.build.display.id > /sdcard/Download/abl-backup/firmware.txt
cd /sdcard/Download/abl-backup && [ -s abl_a.img ] && [ -s abl_b.img ] && echo "Backup done" > ../abl-backup-result.txt || echo "Backup FAILED" > ../abl-backup-result.txt
