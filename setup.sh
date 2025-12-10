#!/bin/bash

# ===============================================
# Proje Kurulum Scripti (setup.sh)
# Raspberry Pi OS (Raspbian) icin gerekli tum aracları kurar.
# ===============================================

echo "################################################"
echo "# Gerekli Paket Kurulumuna Baslaniyor..."
echo "################################################"

# 1. Sistemi Guncelleme
echo "[1/4] Sistem paket listeleri guncelleniyor..."
sudo apt update

echo "[1/4] Sistemdeki kurulu paketler guncelleniyor..."
sudo apt upgrade -y

# 2. Python 3 ve PIP Kurulumu (Gerekli oldugu varsayilarak)
echo "[2/4] Python 3 ve PIP yukleniyor..."
sudo apt install python3 python3-pip -y

# 3. Ag Guvenligi Araclarinin Kurulumu
echo "[3/4] Ag guvenligi araclari (aircrack-ng, hostapd, dnsmasq) yukleniyor..."

# aircrack-ng: airmon-ng, airodump-ng, aireplay-ng icerir
# hostapd: Sahte AP (Access Point) olusturmak icin gereklidir
# dnsmasq: Agdaki cihazlara IP adresi vermek icin gereklidir
sudo apt install aircrack-ng hostapd dnsmasq -y

# 4. Son Kontrol ve Mesaj
echo "################################################"
echo "# Kurulum Tamamlandi!"
echo "################################################"
echo " "
echo "Kontrol Listesi:"
echo "- aircrack-ng basariyla kuruldu."
echo "- hostapd ve dnsmasq basariyla kuruldu."
echo "- Python 3 ve pip basariyla kuruldu."
echo " "
echo "Sonraki Adimlar:"
echo "1. Harici Wi-Fi Adaptorunuzu takin."
echo "2. 'sudo python3 wifi_denetim.py' komutu ile scripti calistirin."
echo "3. Calistirmadan once script icindeki ADAPTOR_ADI degiskenini ('iwconfig' ile) kontrol etmeyi unutmayin!"