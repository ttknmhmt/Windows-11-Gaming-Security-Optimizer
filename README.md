# 🚀 Windows 11 All-in-One Gaming, GPU & Security Optimizer

[![Windows 11](https://shields.io)](https://microsoft.com)
[![Zero Bloatware](https://shields.io)](https://github.com)
[![License: MIT](https://shields.io)](LICENSE)

A lightweight, **100% open-source** maintenance, gaming optimization, and security toolkit for Windows 11. Built purely with native Windows commands—**no third-party software installation required.**

💖 **Support This Project:**  
[![Buy Me A Coffee](https://shields.io)](https://buymeacoffee.com/mtutkun17)

---

## ✨ Key Features

| Module | What It Does |
| :--- | :--- |
| **🛡️ Safety Backup** | Automatically creates a **System Restore Point** before making any system changes. |
| **🧹 Deep & GPU Clean** | Clears Temp, Prefetch, Windows Update leftovers, and **NVIDIA / AMD / DirectX Shader Caches**. |
| **🎮 Gaming & Ping Boost** | Enables Game Mode, Hardware-Accelerated GPU Scheduling (`HwSchMode`), High GPU/CPU priority, and removes network throttling. |
| **💾 SSD Optimization** | Runs native SSD `TRIM` optimization and silent Windows Disk Cleanup. |
| **🌐 Network Reset** | Flushes DNS cache, renews IP, and resets Winsock to fix connection drops. |
| **🔧 System Repair** | Runs `SFC /scannow` and `DISM /RestoreHealth` to fix corrupted OS files. |
| **📦 App Updater** | Updates all installed programs securely using Windows' built-in **WinGet**. |
| **🦠 Defender Scan** | Updates virus definitions and runs Quick or Full scans via Microsoft Defender CLI. |
| **⏱️ Automation Ready** | Supports `/auto` (EN) and `/oto` (TR) flags for silent monthly scheduling via Task Scheduler. |

---

## 📥 How to Use

1. Download **`Win11_Optimizer_EN.bat`** (English) or **`Win11_Bakim_TR.bat`** (Turkish) from this repository.
2. Right-click the downloaded `.bat` file and select **"Run as administrator"**.
3. Choose an option from the menu (`1` to `10`) and press **Enter**.

> **Note on Shader Cache:** After cleaning NVIDIA/AMD shader caches, your games may take 10–15 seconds to rebuild fresh shaders on the first launch. Subsequent gameplay will be smoother with fewer micro-stutters.

---

## 🔒 Is It Safe?
**Yes.** Because this is a plain-text `.bat` script, you can right-click and click **Edit** to inspect every single line of code before running it. It uses zero external executables and creates a System Restore Point automatically in All-in-One mode.

---

⭐ **If this tool boosted your FPS or cleaned up your PC, please consider giving this repository a Star!**
