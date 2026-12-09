# Radioberry Buildroot

A dedicated Linux system for RadioBerry V2.0 on Raspberry Pi 4 and Raspberry Pi 5.

The goal is to generate a bootable microSD card image with a single command. Buildroot will integrate the Linux kernel, RadioBerry driver, public FPGA gateware, and SDR applications. Docker will provide a reproducible build environment. The resulting system will support local radio operation using a display connected to the Raspberry Pi.
This is a solo final project for **Linux Embedded System Topics and Projects**, by [SP9TKO](https://github.com/SP9TKO).

- [Project Overview](https://github.com/SP9TKO/radioberry-buildroot/wiki/Project-Overview)
- [Schedule](https://github.com/SP9TKO/radioberry-buildroot/wiki/Project-Schedule)
- [Implementation issues](https://github.com/SP9TKO/radioberry-buildroot/issues)

**Current stage:** project proposal. Image builds and hardware support are planned. Test results will be added during the implementation sprints.

The project uses the existing [Radioberry hardware and software](https://github.com/pa3gsb/Radioberry-2.x). The course work covers build automation, Linux integration, local SDR applications, and optimization. New FPGA interfaces remain future work.
