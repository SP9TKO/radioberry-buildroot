# Radioberry Buildroot

A dedicated Linux system for RadioBerry V2.0 on Raspberry Pi 4 and Raspberry Pi 5.

The main idea is simple. Build an image with one command, write it to a microSD card, and use the radio from a display connected to the Pi. Buildroot will include the required kernel, driver, public FPGA gateware, and SDR software. Docker will provide the build environment on the host computer.

This is a solo final project for **Linux Embedded System Topics and Projects**, by [SP9TKO](https://github.com/SP9TKO).

- [Project Overview](https://github.com/SP9TKO/radioberry-buildroot/wiki/Project-Overview)
- [Schedule](https://github.com/SP9TKO/radioberry-buildroot/wiki/Project-Schedule)
- [Implementation issues](https://github.com/SP9TKO/radioberry-buildroot/issues)

**Current stage:** project proposal. Image builds and hardware support are planned. Test results will be added during the implementation sprints.

The project uses the existing [Radioberry hardware and software](https://github.com/pa3gsb/Radioberry-2.x). The course work covers build automation, Linux integration, local SDR applications, and optimization. New FPGA interfaces remain future work.
