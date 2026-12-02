# Raspberry Pi Zero 2 W – Taşınabilir Gömülü Linux El Konsolu (RetroPie & SPI LCD)

Bu proje, **Raspberry Pi Zero 2 W** kartının harici monitör ve priz bağımlılığından tamamen kurtarılarak el ile lehimlenen 40-pin GPIO arayüzü, **Waveshare 1.3" SPI LCD HAT** ekran modülü, üretici sürücü kurulumu ve **5V USB powerbank** entegrasyonuyla taşınabilir bir gömülü Linux el konsoluna dönüştürülmesini kapsar.

## Kullanılan Donanım ve Ölçüm Araçları
- **Raspberry Pi Zero 2 W** ve alüminyum soğutucu (*heatsink*)
- **Waveshare 1.3" LCD HAT:** 240×240 IPS panel, ST7789 sürücülü SPI ekran arayüzü, yerleşik 5 yönlü joystick ve 3 adet fiziksel buton (KEY1, KEY2, KEY3)
- **2×20 (40-Pin) Erkek GPIO Header:** Pi Zero 2 W ile HAT modülü arasında doğrudan mekanik ve elektriksel bağlantı için
- **5V USB Powerbank (10.000 mAh):** Micro-USB üzerinden taşınabilir güç beslemesi
- **Ekipman:** Havya ve **UNI-T UT89XD** dijital multimetre

## İşletim Sistemi Mimari Seçimi ve Problem Çözümü
Taşınabilir SPI ekran entegrasyonunda farklı gömülü Linux dağıtımları test edilmiş ve teknik kısıtlara göre mimari karar verilmiştir:
- **Batocera ve Recalbox Neden Elendi?** Salt okunur (*read-only squashfs*) kök dosya sistemi ve `apt` / `gcc` / `cmake` derleme araçlarının eksikliği nedeniyle Waveshare'in ST7789 SPI ekran sürücüsü ve `fbcp` paketi derlenip kalıcı olarak çalıştırılamadı.
- **Donanım Doğrulama (Raspberry Pi OS):** Sorunun donanımdan mı yoksa yazılımdan mı kaynaklandığını ayırmak için Debian tabanlı Raspberry Pi OS üzerinde Waveshare sürücü ve test paketleriyle SPI iletişimi, ekran çıkışı ve GPIO buton/joystick tepkileri doğrulandı.
- **Nihai Çözüm (RetroPie):** Debian tabanlı yazılabilir kök dosya sistemi, SSH terminal erişimi ve tam derleme araçları desteği sayesinde hem Waveshare'in resmi sürücüsü (`fbcp`) hem de GPIO kontrolcü eşlemesi kalıcı olarak kuruldu.

## Gerçekleştirilen Teknik İşlemler

**1. 40-Pin GPIO Lehimleme ve Elektriksel Doğrulama**
- Pinsiz gelen Raspberry Pi Zero 2 W kartına 2×20 (40-pin) erkek GPIO header'ın havya ile tek tek lehimlenmesi.
- Kartı enerjilendirmeden önce **UNI-T UT89XD** dijital multimetre ile süreklilik (*continuity*) testinin yapılması ve 3.3V, 5V ve GND hatları arasında kısa devre (*solder bridge*) olmadığının doğrulanması.
- Alüminyum soğutucu montajı ve Waveshare 1.3" LCD HAT modülünün doğrudan 40-pin header üzerine yerleştirilmesi.

**2. Waveshare Resmi Sürücü Kurulumu ve SPI Ekran Yapılandırması**
- `raspi-config` üzerinden donanımsal SPI arayüzünün etkinleştirilmesi.
- **Waveshare'in resmi web sitesi ve Wiki dokümantasyonundan** 1.3" LCD HAT (ST7789) için üretici sürücü paketinin doğrudan indirilerek sistem üzerine kurulması ve derlenmesi.
- **`fbcp` (framebuffer copy)** aracının arka plan servisi olarak yapılandırılmasıyla RetroPie video çıkışının gerçek zamanlı olarak SPI veriyolu üzerinden 240×240 ST7789 ekrana aktarılması.
- Ekran yönü (*rotation*), çözünürlük ölçekleme ve küçük ekranda menü okunabilirliğinin optimize edilmesi.

**3. Yerleşik Joystick ve Fiziksel Buton Entegrasyonu**
- Waveshare HAT üzerindeki 5 yönlü joystick ve 3 fiziksel butonun (KEY1, KEY2, KEY3) bağlı olduğu GPIO pin ve pull-up ayarlarının yapılandırılması.
- RetroPie / EmulationStation arayüzü ve oyun içi tuş eşlemelerinin (*input mapping*) test edilmesi.

**4. Taşınabilir Güç Yönetimi ve Yük Testleri**
- Sistemin 5V USB powerbank (10.000 mAh) üzerinden micro-USB ile prizden bağımsız çalıştırılması.
- Ekran arka ışığı, Wi-Fi ve işlemci yükü devredeyken voltaj düşümü (*undervoltage*), beklenmedik yeniden başlatma ve ısınma kontrollerinin yapılması.

## Karşılaşılan Teknik Zorluklar ve Çözümleri
- **Salt Okunur Dosya Sistemi Kısıtı:** Resmi SPI ekran sürücüsü derlenemediği için *read-only* dağıtımlardan Debian tabanlı RetroPie mimarisine geçildi.
- **Lehimleme Sonrası Kısa Devre Riski:** 40 pinin tamamı güç vermeden önce multimetre ile kontrol edilerek kart korumaya alındı.
- **SPI Ekranda Akıcı Görüntü:** Standart HDMI yerine 240×240 ST7789 SPI ekranda akıcı görüntü elde etmek için Waveshare sürücüsüyle birlikte `fbcp` framebuffer kopyalama yaklaşımı uygulandı.

## Görseller / Demo


https://github.com/user-attachments/assets/f0e00a64-492d-4cb4-94e0-ff385f03f1a1

https://github.com/user-attachments/assets/8253ba20-79c0-446d-8f40-13605272cb81


