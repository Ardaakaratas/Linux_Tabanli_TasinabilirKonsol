#!/bin/bash
# Raspberry Pi Zero 2 W - Waveshare 1.3" LCD HAT (ST7789)
# RetroPie (Debian) üzerinde SPI arayüzü ve fbcp (framebuffer copy) kurulum adımları

set -e

echo "1. Paket listesi ve derleme araçları güncelleniyor..."
sudo apt-get update
sudo apt-get install -y cmake git build-essential p7zip-full

echo "2. Donanımsal SPI arayüzü etkinleştiriliyor..."
sudo raspi-config nonint do_spi 0

echo "3. Waveshare fbcp sürücü paketi indiriliyor ve derleniyor..."
mkdir -p ~/waveshare_lcd && cd ~/waveshare_lcd
wget -O Waveshare_fbcp.7z https://files.waveshare.com/upload/1/18/Waveshare_fbcp.7z
7z x Waveshare_fbcp.7z -o./fbcp
cd ./fbcp
mkdir -p build && cd build
cmake -DSPI_BUS_CLOCK_DIVISOR=20 -DWAVESHARE_1INCH3_LCD_HAT=ON -DBACKLIGHT_CONTROL=ON ..
make -j

echo "4. fbcp sistem yoluna kopyalanıyor..."
sudo cp ./fbcp /usr/local/bin/fbcp

echo "Kurulum tamamlandı. 240x240 ekran çözünürlüğü için /boot/config.txt ayarlarını yapıp yeniden başlatın."
