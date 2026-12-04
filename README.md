# Raspberry Pi Zero 2 W – Portable Embedded Linux Handheld Console (RetroPie & SPI LCD)

This project covers converting a **Raspberry Pi Zero 2 W** into a completely portable embedded Linux handheld console—independent of external monitors and wall power—by integrating a hand-soldered 40-pin GPIO interface, a **Waveshare 1.3" SPI LCD HAT** display module, official manufacturer drivers, and a **5V USB powerbank**.

## Hardware and Measurement Tools Used
- **Raspberry Pi Zero 2 W** and aluminum heatsink
- **Waveshare 1.3" LCD HAT:** 240×240 IPS panel, ST7789 SPI display driver, onboard 5-way joystick, and 3 physical buttons (KEY1, KEY2, KEY3)
- **2×20 (40-Pin) Male GPIO Header:** For direct mechanical and electrical connection between the Pi Zero 2 W and the HAT module
- **5V USB Powerbank (10,000 mAh):** Portable power supply via Micro-USB
- **Equipment:** Soldering iron and **UNI-T UT89XD** digital multimeter

## Operating System Architecture Selection and Troubleshooting
During portable SPI display integration, multiple embedded Linux distributions were tested and the final architecture was selected based on technical constraints:
- **Why Were Batocera and Recalbox Ruled Out?** Due to their read-only (`squashfs`) root filesystems and lack of build tools (`apt` / `gcc` / `cmake`), Waveshare's ST7789 SPI display driver and the `fbcp` package could not be compiled and persisted reliably.
- **Hardware Verification (Raspberry Pi OS):** To isolate whether the issue was hardware- or software-related, Waveshare's driver and test packages were run on Debian-based Raspberry Pi OS, confirming proper SPI communication, display output, and GPIO button/joystick responses.
- **Final Solution (RetroPie):** Thanks to its writable Debian-based root filesystem, SSH terminal access, and full build toolchain support, both Waveshare's official driver (`fbcp`) and the GPIO controller mappings were permanently installed and configured.

## Technical Steps Performed

**1. 40-Pin GPIO Soldering and Electrical Verification**
- Individually hand-soldering a 2×20 (40-pin) male GPIO header onto the headerless Raspberry Pi Zero 2 W board.
- Performing continuity checks with a **UNI-T UT89XD** digital multimeter prior to powering on the board to verify there were no solder bridges or short circuits across the 3.3V, 5V, and GND rails.
- Mounting the aluminum heatsink and seating the Waveshare 1.3" LCD HAT directly onto the 40-pin header.

**2. Official Waveshare Driver Installation and SPI Display Configuration**
- Enabling the hardware SPI interface via `raspi-config`.
- Downloading, compiling, and installing the official manufacturer driver package for the 1.3" LCD HAT (ST7789) directly from **Waveshare's official website and Wiki documentation**.
- Configuring **`fbcp` (framebuffer copy)** as a background service to mirror RetroPie's primary video output in real time over the SPI bus to the 240×240 ST7789 display.
- Tuning screen rotation, resolution scaling, and menu readability for the compact display.

**3. Onboard Joystick and Physical Button Integration**
- Configuring the GPIO pin assignments and pull-up settings for the 5-way joystick and 3 physical buttons (KEY1, KEY2, KEY3) on the Waveshare HAT.
- Testing input mapping across the RetroPie / EmulationStation interface and in-game controls.

**4. Portable Power Management and Load Testing**
- Running the system untethered via Micro-USB from a 5V USB powerbank (10,000 mAh).
- Monitoring undervoltage warnings, unexpected reboots, and thermal behavior under combined display backlight, Wi-Fi, and CPU load.

## Technical Challenges and Solutions
- **Read-Only Filesystem Limitation:** Migrated from read-only distributions to Debian-based RetroPie when official SPI display drivers could not be compiled and persisted.
- **Post-Soldering Short-Circuit Risk:** Verified all 40 pins with a multimeter before applying power to protect the board from damage.
- **Smooth Video Output Over SPI:** Implemented `fbcp` framebuffer copying alongside the Waveshare driver to achieve smooth output on the 240×240 ST7789 SPI screen instead of standard HDMI.


## Demo Video

https://github.com/user-attachments/assets/f0e00a64-492d-4cb4-94e0-ff385f03f1a1

https://github.com/user-attachments/assets/8253ba20-79c0-446d-8f40-13605272cb81


