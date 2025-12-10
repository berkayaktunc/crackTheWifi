# 📡 Taşınabilir Wi-Fi Güvenlik Denetim Aracı (Portable Wi-Fi Audit Tool)

## ⚠️ Yasal ve Etik Sorumluluk Reddi

Bu proje, **yalnızca eğitim ve yasal güvenlik denetimi (penetration testing) amaçlıdır.**

**Bu araçları ASLA izniniz olmayan ağlara, cihazlara veya üçüncü taraf sistemlere karşı kullanmayın.** İzinsiz erişim denemeleri birçok ülkede YASA DIŞIDIR ve ciddi hukuki sonuçları olabilir. Tüm kullanıcılar, bu projenin kullanımıyla ilgili yerel yasalara uymaktan tamamen sorumludur.

---

## 🎯 Proje Amacı

Bu proje, bir Raspberry Pi 3+ ve harici bir Wi-Fi adaptörü kullanarak, kablosuz ağ güvenliğini denetlemek ve WPA/WPA2 şifreleme anahtarlarını ele geçirmek için gereken Handshake paketlerini yakalama sürecini otomatikleştiren taşınabilir bir araç oluşturmayı amaçlar.

### Ana İşlevler:

1.  **Monitor Modu Aktivasyonu:** Harici adaptörü paket dinleme moduna alır.
2.  **Ağ Taraması:** Çevredeki ağları listeler ve hedefi belirlemeyi sağlar.
3.  **Deauthentication (Bağlantı Kesme) Saldırısı:** Hedef ağdaki cihazların bağlantısını keserek yeniden bağlanmaya zorlar.
4.  **Handshake Yakalama:** Cihazlar yeniden bağlanırken oluşan WPA/WPA2 Handshake paketlerini yakalar.
5.  **Otomasyon:** Süreci Python scripti ile basitleştirir.

---

## 🛠️ Kurulum ve Gereksinimler

### Donanım Gereksinimleri

* **Mikrobilgisayar:** Raspberry Pi 3 Model B+ (veya üzeri)
* **İşletim Sistemi:** Raspberry Pi OS (Raspbian) veya Kali Linux
* **Harici Wi-Fi Adaptörü (ZORUNLU):** Paket Enjeksiyonu ve Monitor Mode destekleyen bir adaptör.

| Model | Yonga Seti | Neden Önemli |
| :--- | :--- | :--- |
| **Alfa AWUS036ACH** | Realtek RTL8812AU | Bu alanda en çok güvenilen ve en güçlü adaptörlerden biridir. Linux ile tam uyumludur. |
| **TP-Link TL-WN722N** (Eski versiyon) | Atheros AR9271 | Daha ucuz bir alternatif, ancak piyasada bulunan yeni versiyonları bazen uyumlu olmayabilir. Eski (v1) yonga setini arayın. |

### Yazılım Gereksinimleri

1.  **Gerekli Araçlar:** `aircrack-ng` paketi, `hostapd`, `dnsmasq`
2.  **Dil:** Python 3

### Kurulum Adımları

1.  **RPi'ya Dosyaları Aktarma:** `wifi_denetim.py` ve `setup.sh` dosyalarını Raspberry Pi'nizin ana dizinine aktarın.
2.  **Kurulum Scriptini Çalıştırma:** Terminali açın ve yetkilendirme vererek kurulumu başlatın:

```bash
chmod +x setup.sh
./setup.sh
```

(Bu, tüm gerekli Linux araçlarını otomatik olarak kuracaktır.)

---

## 🚀 Projenin Çalışma Mantığı ve Kullanımı

### 1. Adaptör Adını Ayarlama (Ön Hazırlık)

**ÇOK ÖNEMLİ:** Harici Wi-Fi adaptörünüzü taktıktan sonra, terminalde adaptörün adını öğrenin (örneğin `wlan1`):

```bash
iwconfig
```

`wifi_denetim.py` dosyasını bir metin düzenleyici ile açın ve aşağıdaki değişkeni bulup doğru adla güncelleyin:

```python
ADAPTOR_ADI = "wlan1" # Harici adaptörünüzün doğru adı (örneğin wlan1 veya wlan0)
```

### 2. Scripti Çalıştırma

Scripti çalıştırmak için terminalde şu komutu kullanın:

```bash
sudo python3 wifi_denetim.py
```

### 3. Adım Adım İşlem Akışı (Terminal Çıktısı)

Script çalışmaya başladığında, sizden etkileşimli olarak aşağıdaki bilgileri girmeniz istenecektir:

1.  **Monitor Modu Aktivasyonu:** Script, adaptörü otomatik olarak `wlan1mon` moduna alacaktır.
2.  **Ağ Taraması:** Script 30 saniye boyunca çevredeki ağları tarar ve çıktıyı kaydeder.
3.  **Target Seçimi (Kullanıcı Girdisi):** Tarama tamamlandıktan sonra, hedef ağınızın bilgilerini girmeniz gerekir:

```bash
Target BSSID (MAC Adresi) girin (Ornek: 00:11:22:33:44:55): [Hedef BSSID]
Target kanal numarasini girin (Ornek: 6): [Hedef Kanal No]
Target ESSID (Ag adi) girin: [Hedef Wi-Fi Adı]
```

4.  **Handshake Yakalama ve Deauth Saldırısı:** Script, girilen bilgilere dayanarak Handshake yakalama (`airodump-ng`) işlemini arka planda başlatır ve hemen ardından kısa bir Deauthentication (`aireplay-ng --deauth 5`) saldırısı ile cihazların bağlantısını keser. 
5.  **İşlemlerin Durdurulması:** Script 10 saniye sonra tüm ağ güvenliği araçlarını durdurur ve sonuç dosyasının yerini bildirir.

---

### 4. Şifre Kırma (Son Adım)

Script başarıyla Handshake paketini yakaladıktan sonra (`.cap` dosyası), terminalde **elle** şifre kırma işlemini başlatmanız gerekir. Yakalanan Handshake paketi, **`handshake_yakalama-01.cap`** dosyasında bulunur.

**a. Parola Kırma Komutu:**

```bash
# Sadece kendi oluşturduğunuz, yasal Wordlist dosyanızı kullanın.
aircrack-ng handshake_yakalama-01.cap -w /path/to/your/wordlist.txt
```

**b. Başarılı Sonuç:**

Eğer parola, kullandığınız Wordlist içinde bulunuyorsa, `aircrack-ng` şifreyi size gösterecektir.

```bash
[+] KEY FOUND! [Wi-Fi_Parolaniz]
```
---

## 💡 İlerideki Geliştirmeler

* **Web Arayüzü:** Telefonla kolay kullanım için Flask veya Django ile basit bir web arayüzü eklemek.
* **Evil Twin Otomasyonu:** `hostapd` ve `dnsmasq` konfigürasyonlarını otomatikleştirerek Sahte AP (Evil Twin) saldırılarını da Python içine dahil etmek.
* **Wordlist Entegrasyonu:** Script içinde otomatik olarak kırma işlemini başlatma özelliği eklemek.
