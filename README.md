# 🚀 Windows 11 All-in-One Gaming, GPU & Security Optimizer

`🪟 Windows 11` • `⚡ Zero Bloatware` • `📜 MIT License` • `🌐 EN / TR`

💖 **Support This Project / Projeyi Destekle:** 👉 **[Buy Me a Coffee](https://buymeacoffee.com/mtutkun17)**


A lightweight, **100% open-source** maintenance, gaming optimization, and security toolkit for Windows 11. Built purely with native Windows commands—**no third-party software installation required.**

Windows 11 için tamamen yerel Windows komutlarıyla hazırlanmış, **%100 açık kaynaklı**, hafif bir bakım, oyun optimizasyonu ve güvenlik aracıdır. **Üçüncü taraf yazılım kurulumu gerektirmez.**


---

## 🖥️ Preview / Ekran Görüntüsü


![Windows 11 Optimizer Preview](screenshot)


---

## ✨ Key Features / Öne Çıkan Özellikler

| Module / Modül | Description (EN) | Açıklama (TR) |
| :--- | :--- | :--- |
| **🛡️ Safety Backup** | Automatically creates a **System Restore Point** before making any system changes. | Herhangi bir sistem değişikliği yapmadan önce otomatik olarak **Sistem Geri Yükleme Noktası** oluşturur. |
| **🧹 Deep & GPU Clean** | Clears Temp, Prefetch, Windows Update leftovers, and **NVIDIA / AMD / DirectX Shader Caches**. | Temp, Prefetch, Windows Update kalıntılarını ve **NVIDIA / AMD / DirectX Gölgelendirici Önbelleklerini** temizler. |
| **🎮 Gaming & Ping Boost** | Enables Game Mode, Hardware-Accelerated GPU Scheduling (`HwSchMode`), High GPU/CPU priority, and removes network throttling. | Oyun Modu'nu ve Donanım Hızlandırmalı GPU Zamanlamasını (`HwSchMode`) etkinleştirir, yüksek CPU/GPU önceliği atar ve ağ kısıtlamalarını kaldırır. |
| **💾 SSD Optimization** | Runs native SSD `TRIM` optimization and silent Windows Disk Cleanup. | Yerel SSD `TRIM` optimizasyonunu ve sessiz Windows Disk Temizleme aracını çalıştırır. |
| **🌐 Network Reset** | Flushes DNS cache, renews IP, and resets Winsock to fix connection drops. | Bağlantı kopmalarını gidermek için DNS önbelleğini temizler, IP'yi yeniler ve Winsock ayarlarını sıfırlar. |
| **🔧 System Repair** | Runs `SFC /scannow` and `DISM /RestoreHealth` to fix corrupted OS files. | Bozuk işletim sistemi dosyalarını onarmak için `SFC /scannow` ve `DISM /RestoreHealth` komutlarını çalıştırır. |
| **📦 App Updater** | Updates all installed programs securely using Windows' built-in **WinGet**. | Yüklü tüm programları Windows'un yerleşik **WinGet** aracını kullanarak güvenli bir şekilde günceller. |
| **🦠 Defender Scan** | Updates virus definitions and runs Quick or Full scans via Microsoft Defender CLI. | Virüs tanımlarını günceller ve Microsoft Defender üzerinden Hızlı veya Tam tarama başlatır. |
| **⏱️ Automation Ready** | Supports `/auto` (EN) and `/oto` (TR) flags for silent monthly scheduling via Task Scheduler. | Görev Zamanlayıcı ile aylık sessiz otomatik bakım için `/auto` (EN) ve `/oto` (TR) parametrelerini destekler. |

---

## ⚡ Quick Run via PowerShell / Tek Komutla Çalıştır

Open **PowerShell as Administrator** and paste this single line to download and launch the optimizer instantly:

**Yönetici olarak PowerShell** açın ve aracı doğrudan indirip başlatmak için şu tek satırlık komutu yapıştırın:

### 🇬🇧 English Version
```powershell
p="https"+"://"; h="raw.github"+"usercontent.com"; \(r="/ttknmhmt/Windows-11-Gaming-Security-Optimizer/main/Win11_Optimizer_EN.bat"; irm (\)p+h+r) -OutFile "\(env:TEMP\Win11_Opt.bat"; Start-Process "\)env:TEMP\Win11_Opt.bat" -Verb RunAs
```

### 🇹🇷 Türkçe Sürüm
```powershell
p="https"+"://"; h="raw.github"+"usercontent.com"; \(r="/ttknmhmt/Windows-11-Gaming-Security-Optimizer/main/Win11_Bakim_TR.bat"; irm (\)p+h+r) -OutFile "\(env:TEMP\Win11_Bakim.bat"; Start-Process "\)env:TEMP\Win11_Bakim.bat" -Verb RunAs


```

## 📥 Download & How to Use / İndirme ve Kullanım

### 🇬🇧 English
1. Go to the **[Releases](https://github.com)** page and download **`Win11_Optimizer_EN.bat`**.
2. Right-click the downloaded `.bat` file and select **"Run as administrator"**.
3. Choose an option from the menu (`1` to `10`) and press **Enter**.

> **Note on Shader Cache:** After cleaning NVIDIA/AMD shader caches, your games may take 10–15 seconds to rebuild fresh shaders on the first launch. Subsequent gameplay will be smoother with fewer micro-stutters.

### 🇹🇷 Türkçe
1. **[Releases (Sürümler)](https://github.com)** sayfasına gidin ve **`Win11_Bakim_TR.bat`** dosyasını indirin.
2. İndirdiğiniz `.bat` dosyasına sağ tıklayın ve **"Yönetici olarak çalıştır"** seçeneğini seçin.
3. Menüden yapmak istediğiniz işlemi (`1` ile `10` arası) seçip **Enter** tuşuna basın.

> **Gölgelendirici Önbelleği (Shader Cache) Notu:** NVIDIA/AMD önbellekleri temizlendikten sonra oyunlarınızın ilk açılışta yeni gölgelendiricileri derlemesi 10–15 saniye sürebilir. Sonraki oyun deneyiminiz takılmalar azalmış şekilde daha akıcı olacaktır.

---

## 🔒 Is It Safe? / Güvenli mi?
* **EN:** **Yes.** Because this is a plain-text `.bat` script, you can right-click and click **Edit** to inspect every single line of code before running it. It uses zero external executables and creates a System Restore Point automatically in All-in-One mode.
* **TR:** **Evet.** Düz metin tabanlı bir `.bat` betiği olduğu için çalıştırmadan önce sağ tıklayıp **Düzenle** diyerek her satırı inceleyebilirsiniz. Hiçbir harici çalıştırılabilir dosya (`.exe`) kullanmaz ve Hepsi Bir Arada modunda otomatik olarak Sistem Geri Yükleme Noktası oluşturur.

---

⭐ **If this tool boosted your FPS or cleaned up your PC, please consider giving this repository a Star!**  
⭐ **Bu araç FPS değerinizi artırdıysa veya bilgisayarınızı hızlandırdıysa depoya yıldız (Star) vermeyi unutmayın!**
