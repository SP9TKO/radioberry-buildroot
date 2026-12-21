# RadioBerry Buildroot

A 64-bit Linux image for RadioBerry V2.0 is built with one command per board.

Solo project by [SP9TKO](https://github.com/SP9TKO) for **Linux Embedded System Topics and Projects**.

[Project Overview](https://github.com/SP9TKO/radioberry-buildroot/wiki/Project-Overview) · [Project Schedule](https://github.com/SP9TKO/radioberry-buildroot/wiki/Project-Schedule) · [Issues](https://github.com/SP9TKO/radioberry-buildroot/issues)

## Build

Buildroot 2026.11 is used in Docker on an x86-64 Linux PC. Bash, curl, flock and standard Linux tools are required.

The FPGA marking on the RadioBerry board should be checked before the build.

| Board | FPGA | Driver | Build command |
| --- | --- | --- | --- |
| Pi 4 | 10CL016 | GPIO 4.02 | `./build.sh pi4` |
| Pi 5 | 10CL025 | RP1 PIO 5.55 | `./build.sh pi5` |

Linux `6.18.66` is used for both boards. The kernel version and checksum are fixed for Sprint 1.

The image `sdcard.img` and its SHA-256 checksum are saved in `output/pi4/images/` or `output/pi5/images/`.

After both builds, `./tests/check.sh` can be used to check each Buildroot configuration against the board `defconfig` and a short reference file (`tests/pi4.config` or `tests/pi5.config`).

## microSD card and SSH

1. The image for the selected Pi is written to a spare microSD card and verified.
2. The boot partition with `config.txt`, `cmdline.txt` and `Image` is mounted on the PC.
3. The root password is set with `./tools/set-password.sh "/path/to/boot"`. The path should be replaced with the mount point. OpenSSL is required.
4. Ethernet LAN connection is used.
5. SSH access can be checked with `ssh root@PI_ADDRESS`.

The password hash is saved in private `ssh-password.txt` file. On first boot, the hash is imported and the file is deleted. SSH is disabled until a valid password file is provided.

## RadioBerry

After SSH login, the driver is loaded and FPGA activation can be checked on the RPi:

```sh
modprobe radioberry
ls -l /dev/radioberry
dmesg | grep -i gateware
```

Boot, SSH access and FPGA activation were verified on both boards. Radio reception has not been implemented yet.

[Buildroot license](external/COPYING.Buildroot) · [RadioBerry sources](https://github.com/pa3gsb/Radioberry-2.x/tree/39f6351f167e7dc3925debac8bf07ec9392cf4df)
