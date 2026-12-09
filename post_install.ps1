#Requires -RunAsAdministrator
<#
.SYNOPSIS
    Post-Install Automation Script for Windows 11
.DESCRIPTION
    Automates privacy, performance, and UI tweaks, and installs essential apps.
#>

Write-Host "=== Starting Windows 11 Post-Install Setup ===" -ForegroundColor Cyan

# ==========================================
# 1. Privacy & Telemetry Tweaks
# ==========================================
Write-Host "[1/4] Disabling Telemetry and Privacy Tracking..." -ForegroundColor Yellow
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection" -Name "AllowTelemetry" -Type DWord -Value 0 -ErrorAction SilentlyContinue
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" -Name "Enabled" -Type DWord -Value 0 -ErrorAction SilentlyContinue
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" -Name "SubscribedContent-338393Enabled" -Type DWord -Value 0 -ErrorAction SilentlyContinue
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" -Name "SilentInstalledAppsEnabled" -Type DWord -Value 0 -ErrorAction SilentlyContinue

# ==========================================
# 2. Performance & System Tweaks
# ==========================================
Write-Host "[2/4] Applying Performance Tweaks..." -ForegroundColor Yellow
# Disable Hibernation (saves SSD space)
powercfg -h off

# ==========================================
# 3. UI & Explorer Tweaks
# ==========================================
Write-Host "[3/4] Configuring UI and Explorer..." -ForegroundColor Yellow
# Show file extensions
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "HideFileExt" -Type DWord -Value 0 -ErrorAction SilentlyContinue
# Show hidden files
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "Hidden" -Type DWord -Value 1 -ErrorAction SilentlyContinue
# Disable Taskbar Animations (visual performance)
Set-ItemProperty -Path "HKCU:\Control Panel\Desktop\WindowMetrics" -Name "MinAnimate" -Type String -Value "0" -ErrorAction SilentlyContinue

# ==========================================
# 4. Installing Essential Apps via Winget
# ==========================================
Write-Host "[4/4] Installing Essential Applications..." -ForegroundColor Yellow

if (Get-Command winget -ErrorAction SilentlyContinue) {
    $appsToInstall = @(
        "Valve.Steam",
        "Discord.Discord",
        "Google.Chrome",
        "RARLab.WinRAR"
    )

    foreach ($app in $appsToInstall) {
        Write-Host " - Installing: $app" -ForegroundColor Gray
        # Запускаем установку и проверяем код возврата
        winget install --id $app -e --silent --accept-package-agreements --accept-source-agreements
        
        if ($LASTEXITCODE -ne 0) {
            Write-Host "   [!] WARNING: Failed to install $app. Please install it manually." -ForegroundColor Red
        }
    }
} else {
    Write-Host "Winget not found. Please install App Installer from Microsoft Store." -ForegroundColor Red
}

Write-Host "=== All Done! Please restart your PC for all changes to take effect. ===" -ForegroundColor Green
Write-Host "Нажмите любую клавишу для выхода..."
$Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown") | Out-Null
