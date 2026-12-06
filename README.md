# Scripts for building opnsense (https://opnsense.org) focused on ARM64 targets
This files aim for Nanopi R5S and R4S, and Orange Pi 5 Plus. Can be used for other ARM64 systems, and also for building images for AMD64 if desired as well.

The scripts use the 1.98 version of Realtek 2.5Gbps driver (https://www.freshports.org/net/realtek-re-kmod198/), the last known version that works on R5S. Orange Pi 5 Plus needs also the same driver.

In the case for R5S, both EDK2 and U-BOOT firmware are supported. As the latter is under development and testing under FreeBSD, no image is published yet.
## How-to use
- Writing to the sdcard or USB storage:
  - ```
    dd if=image_file of=/dev/STORAGE_DEV bs=1m status=progress conv=sync
    ```
## Caveats
- First boot on devices that use the 1.98 Realtek driver (for now, R5S and OP5P) needs to have all network cables disconnected. Might be a bug on the driver, I don't know how to explain this yet :(
## TO-DO
- Wait for sdcard support for rk3588
- For Orange Pi 5 Plus: Wait for opnsense use FreeBSD 15.X. Both Realtek 2.5Gbps will work, and NMVe also (tested on 15.0R, vanilla FreeBSD)
## News
- 2025-12-07: Due to storage problems and the Holiday Season, I won't be able to build 25.7.9 Images. In about two weeks I will have new hardware to rebuild the ARM64 box.
- 2026-05-21: 26.1.8 release used 26.1.7 packages and aux tar files. If needed, refer to 26.1.7 tar page. Package caddy-customs won't build as a result of its Github repository update.
- 2026-07-21: Due to upgrade issues on my building box, I am still working on fixing a functional 15.1-RELEASE box to build 26.7. I hope to have the images by this weekend. Any news I will post here. Nice week to all :)
- 2026-07-30: I got to upgrade, even got (on a temporary basis) another arm64 building box to have a backup, but things are building since last Wednesday, and are yet on "plugins" phase. I searched about this slow building time and got the info that some changes on the 15.X family led to this. I have some hints on how to easy the pain, but will not try till this is done. So as soon as this is over, 26.7.1 will have its images.
- 2026-10-06: 26.7.5 used src tagged 26.7.4. The stable/26.7 would not compile.
- 2026-10-06: /etc/rc from core opnsense repo was edited to have resize for these images.
- 2026-10-15: To build need a change on the sysutils/sysinfo description file, to reflect the new tar size and SHA256.
- 2026-10-21: Tested Orange Pi 5 Plus and the OP5P on NVMe was OK. Used EDK2 from https://github.com/edk2-porting/edk2-rk3588 on microSD. Tested also R5S using U-BOOT from FreeBSD Ports (new version), but the Realtek's didn't show up. 
- 2026-12-06: 26.7.10 is late here, as I got issues building the ports tar. I am still trying, but as I had to travel and my time is not the best for now :( I will keep trying.
