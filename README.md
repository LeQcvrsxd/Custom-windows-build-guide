# Custom-windows-build-guide
Guide and PowerShell scripts to safely debloat Windows 11 (24H2/25H2/26H2) without breaking core apps.

# Custom Windows 11 Build Guide / Руководство по созданию чистого билда Windows 11

This repository contains a guide and PowerShell scripts to safely debloat the official Windows 11 ISO image from bloatware, telemetry, and AI features without breaking core system functionality.

**Warning:** We do not distribute pre-built ISO images. You must download the original image from Microsoft's website and modify it yourself using this guide.

---
Этот репозиторий содержит инструкцию и PowerShell-скрипты для безопасной очистки официального ISO-образа Windows 11 от встроенного мусора, телеметрии и ИИ-функций без нарушения работы системы.

**Внимание:** Мы не распространяем готовые ISO-образы. Вы должны скачать оригинальный образ с сайта Microsoft и модифицировать его самостоятельно, используя эту инструкцию.

---
## Requirements / Требования

* Official Windows 11 ISO (24H2, 25H2, or 26H2).
* Windows 11 Pro (for applying Group Policies).
* NTLite (Free version) or AnyBurn installed.
* Rufus utility for writing to USB.

---
* Официальный ISO-образ Windows 11 (24H2, 25H2 или 26H2).
* Windows 11 Pro (для применения групповых политик).
* Установленная программа NTLite (Free версия) или AnyBurn.
* Утилита Rufus для записи флешки.

---
## Step 1: Image Preparation

1. Download the original ISO from the Microsoft website.
2. Create a folder `C:\Win11_Build` and copy all ISO contents into it.
3. Go to `C:\Win11_Build\sources`. If there is an `install.esd` file, delete it.

---
### Шаг 1: Подготовка образа

1. Скачайте оригинальный ISO с сайта Microsoft.
2. Создайте папку `C:\Win11_Build` и скопируйте туда всё содержимое ISO.
3. Перейдите в `C:\Win11_Build\sources`. Если там есть файл `install.esd`, удалите его.

---
## Step 2: Mounting and App Removal

Run **PowerShell as Administrator** and execute the following commands:

```powershell
# Create a folder for mounting
New-Item -ItemType Directory -Force -Path C:\Mount

# Mount install.wim (index 1 is typically Windows Pro)
Dism /Mount-Image /ImageFile:"C:\Win11_Build\sources\install.wim" /Index:1 /MountDir:C:\Mount
```

### Appx Removal Script

This script safely removes the following pre-installed applications (bloatware):
*Clipchamp, Bing News, Bing Weather, Bing Search, Xbox apps (Gaming App, Game Overlay, TCUI, Identity Provider), Get Help, Tips, Power Automate, To Do, Your Phone, Solitaire, Office Hub, Feedback Hub, Maps, People, Sticky Notes, and Cortana.*

Paste this block into PowerShell:

```powershell
$appsToRemove = @(
    "Clipchamp.Clipchamp",
    "Microsoft.BingNews",
    "Microsoft.BingWeather",
    "Microsoft.BingSearch",
    "Microsoft.GamingApp",
    "Microsoft.XboxGamingOverlay",
    "Microsoft.Xbox.TCUI",
    "Microsoft.XboxIdentityProvider",
    "Microsoft.GetHelp",
    "Microsoft.Getstarted",
    "Microsoft.PowerAutomateDesktop",
    "Microsoft.Todos",
    "Microsoft.YourPhone",
    "Microsoft.MicrosoftSolitaireCollection",
    "Microsoft.MicrosoftOfficeHub",
    "Microsoft.WindowsFeedbackHub",
    "Microsoft.WindowsMaps",
    "Microsoft.People",
    "Microsoft.MicrosoftStickyNotes",
    "Microsoft.549981C3F5F10" # Cortana
)

foreach ($app in $appsToRemove) {
    Get-AppxProvisionedPackage -Path "C:\Mount" | Where-Object { $_.DisplayName -eq $app } | Remove-AppxProvisionedPackage -Path "C:\Mount" -ErrorAction SilentlyContinue
    Write-Host "Removed: $app" -ForegroundColor Green
}
```

### Save changes

```powershell
Dism /Unmount-Image /MountDir:C:\Mount /Commit
```

---
### Шаг 2: Монтирование и удаление приложений

Запустите **PowerShell от имени администратора** и выполните следующие команды:

```powershell
# Создаем папку для монтирования
New-Item -ItemType Directory -Force -Path C:\Mount

# Монтируем install.wim (индекс 1 обычно соответствует Windows Pro)
Dism /Mount-Image /ImageFile:"C:\Win11_Build\sources\install.wim" /Index:1 /MountDir:C:\Mount
```

### Скрипт для удаления Appx-пакетов

Этот скрипт безопасно удаляет следующие предустановленные приложения (встроенный мусор):
*Clipchamp, Bing News, Bing Weather, Bing Search, приложения Xbox (Gaming App, Game Overlay, TCUI, Identity Provider), Get Help (Получить помощь), Советы, Power Automate, To Do, Связь с телефоном, Косынка, Office Hub, Центр отзывов, Карты, Люди, Записки и Cortana.*

Вставьте этот блок в PowerShell:

```powershell
$appsToRemove = @(
    "Clipchamp.Clipchamp",
    "Microsoft.BingNews",
    "Microsoft.BingWeather",
    "Microsoft.BingSearch",
    "Microsoft.GamingApp",
    "Microsoft.XboxGamingOverlay",
    "Microsoft.Xbox.TCUI",
    "Microsoft.XboxIdentityProvider",
    "Microsoft.GetHelp",
    "Microsoft.Getstarted",
    "Microsoft.PowerAutomateDesktop",
    "Microsoft.Todos",
    "Microsoft.YourPhone",
    "Microsoft.MicrosoftSolitaireCollection",
    "Microsoft.MicrosoftOfficeHub",
    "Microsoft.WindowsFeedbackHub",
    "Microsoft.WindowsMaps",
    "Microsoft.People",
    "Microsoft.MicrosoftStickyNotes",
    "Microsoft.549981C3F5F10" # Cortana
)

foreach ($app in $appsToRemove) {
    Get-AppxProvisionedPackage -Path "C:\Mount" | Where-Object { $_.DisplayName -eq $app } | Remove-AppxProvisionedPackage -Path "C:\Mount" -ErrorAction SilentlyContinue
    Write-Host "Удалено: $app" -ForegroundColor Green
}
```

### Сохранение изменений

```powershell
Dism /Unmount-Image /MountDir:C:\Mount /Commit
```

---
## Step 3: ISO Build

1. Open **NTLite**.
2. Click "Add" -> "Folder" and select `C:\Win11_Build`.
3. Click "Create ISO". Specify the path to save.

---
### Шаг 3: Сборка ISO

1. Откройте **NTLite**.
2. Нажмите «Добавить» -> «Папка» и выберите `C:\Win11_Build`.
3. Нажмите «Создать ISO». Укажите путь для сохранения.

---
## Step 4: Writing via Rufus

1. Insert a USB flash drive (minimum 8 GB).
2. Open Rufus.
3. Select your USB drive and the created ISO.
4. **Partition scheme:** GPT (for modern PCs) or MBR (for older PCs).
5. **Target system:** UEFI (non-CSM) or BIOS.
6. Click "Start". If the "Windows User Experience" window appears, uncheck all boxes for a standard installation.

---
### Шаг 4: Запись через Rufus

1. Вставьте USB-флешку (минимум 8 ГБ).
2. Откройте Rufus.
3. Выберите вашу флешку и созданный ISO.
4. **Схема раздела:** GPT (для современных ПК) или MBR (для старых ПК).
5. **Целевая система:** UEFI (non-CSM) или BIOS.
6. Нажмите «Старт». Если появится окно «Windows User Experience», снимите все галочки для стандартной установки.

---
## Step 5: Installation and Microsoft Account Bypass

1. Boot from the USB. On the disk selection screen, **delete all old partitions**, leave "Unallocated space" and click "Next".
2. When you reach the network selection screen, press **Shift + F10**.
3. Type `oobe\bypassnro` and press Enter. The computer will restart.
4. Disconnect the internet cable. The "Continue with limited setup" button will appear, allowing you to create a local account.

---
### Шаг 5: Установка и обход аккаунта Microsoft

1. Загрузитесь с флешки. На экране выбора диска **удалите все старые разделы**, оставьте «Незанятое пространство» и нажмите «Далее».
2. Когда дойдете до экрана выбора сети, нажмите **Shift + F10**.
3. Введите `oobe\bypassnro` и нажмите Enter. Компьютер перезагрузится.
4. Отключите интернет-кабель. Появится кнопка «Продолжить с ограниченной настройкой», чтобы создать локальный аккаунт.

---
## Post-Installation / После установки

1. Connect to the internet and run Windows Update to install drivers.
2. Deactivate windows defender if needs.

---
1. Подключите интернет и запустите Центр обновления Windows для установки драйверов.
2. Отключите windows defender при необходимости.
---
---
## Step 6: Post-Installation Automation (Optional)

If you want to automatically apply privacy tweaks, disable hibernation, and install essential apps (Steam, Discord, Chrome, WinRAR), use our PowerShell script.

1. Download the `install_apps.ps1` file from this repository to your Desktop.
2. Right-click the Start button and open **Terminal (Admin)** or **Windows PowerShell (Admin)**.
3. By default, Windows blocks PowerShell scripts. To allow it for this session, run:
   ```powershell
   Set-ExecutionPolicy Bypass -Scope Process -Force
4. Run the script (replace YourUsername with your actual Windows username):
   ```powershell
   & "C:\Users\YourUsername\Desktop\install_apps.ps1"
5. Wait for the script to finish and restart your PC.
---
Шаг 6: Автоматическая настройка после установки (Опционально)

Если вы хотите автоматически применить настройки конфиденциальности, отключить гибернацию и установить базовые программы (Steam, Discord, Chrome, WinRAR), используйте наш PowerShell-скрипт.

1. Скачайте файл install_apps.ps1 из этого репозитория на свой Рабочий стол.

2. Нажмите правой кнопкой мыши на кнопку «Пуск» и откройте «Терминал (Администратор)» или «Windows PowerShell (Администратор)».

3. По умолчанию Windows блокирует запуск скриптов. Чтобы разрешить запуск только для текущего окна, выполните команду:
    ```powershell
    Set-ExecutionPolicy Bypass -Scope Process -Force
4. Запустите скрипт (замените ВашеИмя на имя вашей учетной записи Windows):
    ```powershell
    & "C:\Users\ВашеИмя\Desktop\install_apps.ps1"
5. Дождитесь окончания работы скрипта и перезагрузите ПК.
---
## Credits / Благодарности

* **English**: This guide and the accompanying PowerShell scripts were developed in collaboration with the **DeepSeek AI** assistant.
* **Русский**: Это руководство и сопутствующие PowerShell-скрипты были разработаны в сотрудничестве с ИИ-ассистентом **DeepSeek**.
