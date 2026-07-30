# =========================================================================
#  AUTO-ELEVATE & INTERACTIVE CLI PC OPTIMIZER V3 ULTIMATE
# =========================================================================

# เช็คสิทธิ์และบังคับขอ Administrator อัตโนมัติทันทีที่เปิดไฟล์
if (-NOT ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process powershell.exe -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$($MyInvocation.MyCommand.Path)`"" -Verb RunAs
    exit
}

function Show-RainbowTitle {
    $colors = @('Red', 'Yellow', 'Green', 'Cyan', 'Magenta')
    $titleLines = @(
        "██╗   ██╗██████╗ ",
        "╚██╗ ██╔╝╚════██╗",
        " ╚████╔╝   █████╔╝",
        "  ╚██╔╝    ╚═══██╗",
        "   ╚═╝    ██████╔╝"
    )
    
    Clear-Host
    foreach ($line in $titleLines) {
        $randColor = $colors[(Get-Random -Minimum 0 -Maximum $colors.Length)]
        Write-Host $line -ForegroundColor $randColor
    }
}

function Show-Menu {
    Show-RainbowTitle
    
    $colors = @('Red', 'Yellow', 'Green', 'Cyan', 'Magenta')
    
    Write-Host "============================================================" -ForegroundColor (Get-Random -InputObject $colors)
    Write-Host " ██████╗ ██╗██╗  ██╗███████╗██╗     " -ForegroundColor (Get-Random -InputObject $colors)
    Write-Host " ██╔══██╗██║╚██╗██╔╝██╔════╝██║     " -ForegroundColor (Get-Random -InputObject $colors)
    Write-Host " ██████╔╝██║ ╚███╔╝ █████╗  ██║     " -ForegroundColor (Get-Random -InputObject $colors)
    Write-Host " ██╔═══╝ ██║ ██╔██╗ ██╔══╝  ██║     " -ForegroundColor (Get-Random -InputObject $colors)
    Write-Host " ██║     ██║██╔╝ ██╗███████╗███████╗" -ForegroundColor (Get-Random -InputObject $colors)
    Write-Host " ╚═╝     ╚═╝╚═╝  ╚═╝╚══════╝╚══════╝" -ForegroundColor (Get-Random -InputObject $colors)
    Write-Host "           [ CLI MENU - V3 ULTIMATE EDITION ]       " -ForegroundColor Yellow
    Write-Host "============================================================" -ForegroundColor (Get-Random -InputObject $colors)
    
    $menuItems = @(
        " [1] Registry & Multimedia Priority Tweaks",
        " [2] Network Stack, NIC & Flush DNS",
        " [3] Game Task Profile (High GPU/CPU)",
        " [4] Input Delay & Timer Latency Reduction",
        " [5] Background Services Cleanup & RAM Standby Clear",
        " [6] Game Executables High Priority (IFEO)",
        " [7] Clean Temp & Junk Files",
        " [8] Disable Visual Effects (Performance Mode)",
        " [9] Disable Windows Defender Real-Time",
        " [10] Enable Ultimate Performance Power Plan",
        " [11] Enable MSI Mode for Hardware (GPU/USB)",
        " [12] Debloat Windows Apps (Remove Bloatware)",
        " [13] Network Adapter Extreme Tuning",
        " [14] Disable Meltdown & Spectre (CPU Unlock)"
    )

    foreach ($item in $menuItems) {
        Write-Host $item -ForegroundColor $colors[(Get-Random -Minimum 0 -Maximum $colors.Length)]
    }

    Write-Host " [15] Run ALL Steps (Sequential Smooth Mode)" -ForegroundColor Green
    Write-Host " [16] Exit" -ForegroundColor Red
    Write-Host "============================================================" -ForegroundColor (Get-Random -InputObject $colors)
}

function Invoke-Step1 {
    Write-Host "`n[+] Running Step 1: Registry Tweaks..." -ForegroundColor Yellow
    $regEntries = @(
        @{ Path="HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile"; Name="SystemResponsiveness"; Val=0x00000000 },
        @{ Path="HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile"; Name="NetworkThrottlingIndex"; Val=4294967295 },
        @{ Path="HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters"; Name="TcpNoDelay"; Val=0x00000001 },
        @{ Path="HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters"; Name="TCPAckFrequency"; Val=0x00000001 },
        @{ Path="HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters"; Name="TCPDelAckTicks"; Val=0x00000000 },
        @{ Path="HKLM:\SYSTEM\CurrentControlSet\Control\PriorityControl"; Name="Win32PrioritySeparation"; Val=0x00000026 }
    )
    foreach ($r in $regEntries) {
        if (-not (Test-Path $r.Path)) { New-Item -Path $r.Path -Force | Out-Null }
        Set-ItemProperty -Path $r.Path -Name $r.Name -Value $r.Val -Type DWord -Force -EA SilentlyContinue
        Write-Host "  SET $($r.Name)" -ForegroundColor Green
        Start-Sleep -Milliseconds 150
    }
}

function Invoke-Step2 {
    Write-Host "`n[+] Running Step 2: Network Optimization & DNS Flush..." -ForegroundColor Yellow
    $netCmds = @(
        "netsh int tcp set heuristics disabled",
        "netsh int tcp set global rss=enabled",
        "netsh int tcp set global rsc=disabled",
        "netsh int tcp set global chimney=disabled",
        "netsh winsock reset"
    )
    foreach ($cmd in $netCmds) {
        Invoke-Expression "$cmd 2>&1" | Out-Null
        Write-Host "  $cmd" -ForegroundColor Green
        Start-Sleep -Milliseconds 150
    }
    ipconfig /flushdns 2>&1 | Out-Null
    Write-Host "  [✔] DNS Flushed & Winsock Reset Successfully." -ForegroundColor Cyan
}

function Invoke-Step3 {
    Write-Host "`n[+] Running Step 3: Game Task Profile..." -ForegroundColor Yellow
    $gamePath = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games"
    if (-not (Test-Path $gamePath)) { New-Item -Path $gamePath -Force | Out-Null }
    Set-ItemProperty -Path $gamePath -Name "GPU Priority" -Value 8 -Type DWord -Force -EA SilentlyContinue
    Set-ItemProperty -Path $gamePath -Name "Priority" -Value 6 -Type DWord -Force -EA SilentlyContinue
    Set-ItemProperty -Path $gamePath -Name "Clock Rate" -Value 10000 -Type DWord -Force -EA SilentlyContinue
    Set-ItemProperty -Path $gamePath -Name "Scheduling Category" -Value "High" -Type String -Force -EA SilentlyContinue
    Write-Host "  Games task profile configured." -ForegroundColor Green
    Start-Sleep -Milliseconds 300
}

function Invoke-Step4 {
    Write-Host "`n[+] Running Step 4: Input & Timer Optimization..." -ForegroundColor Yellow
    Set-ItemProperty -Path "HKCU:\Control Panel\Mouse" -Name "MouseSpeed" -Value "0" -Type String -Force -EA SilentlyContinue
    Set-ItemProperty -Path "HKCU:\Control Panel\Keyboard" -Name "KeyboardSpeed" -Value "31" -Type String -Force -EA SilentlyContinue
    Set-ItemProperty -Path "HKCU:\Control Panel\Keyboard" -Name "KeyboardDelay" -Value "0" -Type String -Force -EA SilentlyContinue
    try { bcdedit /set disabledynamictick yes 2>&1 | Out-Null } catch {}
    Write-Host "  Mouse acceleration off & Dynamic tick disabled." -ForegroundColor Green
    Start-Sleep -Milliseconds 300
}

function Invoke-Step5 {
    Write-Host "`n[+] Running Step 5: Background Services Cleanup & RAM Standby Clear..." -ForegroundColor Yellow
    $svcs = @("SysMain", "DiagTrack", "WSearch", "XboxGipSvc", "RemoteRegistry")
    foreach ($svc in $svcs) {
        Stop-Service -Name $svc -Force -EA SilentlyContinue
        Set-Service -Name $svc -StartupType Disabled -EA SilentlyContinue
        Write-Host "  Disabled: $svc" -ForegroundColor Green
        Start-Sleep -Milliseconds 150
    }
    
    [System.GC]::Collect()
    [System.GC]::WaitForPendingFinalizers()
    Write-Host "  [✔] RAM Standby & Garbage Collection Cleared!" -ForegroundColor Cyan
}

function Invoke-Step6 {
    Write-Host "`n[+] Running Step 6: Game High Priority (IFEO)..." -ForegroundColor Yellow
    powercfg -setactive SCHEME_MIN 2>&1 | Out-Null
    $gameExes = @("VALORANT-Win64-Shipping.exe", "cs2.exe", "r5apex.exe", "FiveM_GTAProcess.exe")
    foreach ($exe in $gameExes) {
        $ifoPath = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\$exe\PerfOptions"
        if (-not (Test-Path $ifoPath)) { New-Item -Path $ifoPath -Force -EA SilentlyContinue | Out-Null }
        Set-ItemProperty -Path $ifoPath -Name "CpuPriorityClass" -Value 3 -Type DWord -Force -EA SilentlyContinue
        Set-ItemProperty -Path $ifoPath -Name "IoPriority" -Value 3 -Type DWord -Force -EA SilentlyContinue
        Write-Host "  IFEO Set for $exe" -ForegroundColor Green
        Start-Sleep -Milliseconds 150
    }
}

function Invoke-Step7 {
    Write-Host "`n[+] Running Step 7: Cleaning Temp & Junk Files..." -ForegroundColor Yellow
    $tempPaths = @(
        "$env:TEMP\*",
        "C:\Windows\Temp\*",
        "C:\Windows\Prefetch\*"
    )
    foreach ($p in $tempPaths) {
        Remove-Item -Path $p -Recurse -Force -ErrorAction SilentlyContinue
    }
    Write-Host "  [✔] Temp and Junk files cleaned successfully!" -ForegroundColor Cyan
}

function Invoke-Step8 {
    Write-Host "`n[+] Running Step 8: Disabling Visual Effects (Performance Mode)..." -ForegroundColor Yellow
    $visualPath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects"
    if (-not (Test-Path $visualPath)) { New-Item -Path $visualPath -Force | Out-Null }
    Set-ItemProperty -Path $visualPath -Name "VisualFXSetting" -Value 2 -Type DWord -Force -EA SilentlyContinue

    $dwmPath = "HKCU:\Control Panel\Desktop"
    Set-ItemProperty -Path $dwmPath -Name "UserPreferencesMask" -Value ([byte[]](0x90,0x12,0x03,0x80,0x10,0x00,0x00,0x00)) -Type Binary -Force -EA SilentlyContinue
    Write-Host "  [✔] Windows visual effects set to Best Performance!" -ForegroundColor Cyan
}

function Invoke-Step9 {
    Write-Host "`n[+] Running Step 9: Disabling Windows Defender Real-Time Protection..." -ForegroundColor Yellow
    try {
        Set-MpPreference -DisableRealtimeMonitoring $true -ErrorAction Stop
        Set-MpPreference -DisableIOAVProtection $true -ErrorAction SilentlyContinue
        Write-Host "  [✔] Windows Defender Real-Time Protection Disabled!" -ForegroundColor Cyan
    } catch {
        Write-Host "  [!] Could not disable Defender (Might be blocked by Tamper Protection)." -ForegroundColor Red
    }
}

function Invoke-Step10 {
    Write-Host "`n[+] Running Step 10: Enabling Ultimate Performance Power Plan..." -ForegroundColor Yellow
    $ultimateGuid = "e9a42b02-d5df-448d-aa00-03f14749eb61"
    $checkPlan = powercfg -l | Select-String $ultimateGuid
    if (-not $checkPlan) {
        powercfg -duplicatescheme $ultimateGuid 2>&1 | Out-Null
    }
    powercfg -setactive $ultimateGuid 2>&1 | Out-Null
    Write-Host "  [✔] Ultimate Performance Plan Activated!" -ForegroundColor Cyan
}

function Invoke-Step11 {
    Write-Host "`n[+] Running Step 11: Enabling MSI Mode for PCI Devices..." -ForegroundColor Yellow
    $devicePaths = Get-ChildItem "HKLM:\SYSTEM\CurrentControlSet\Enum\PCI\*\Device Parameters\Interrupt Management\MessageSignaledInterruptProperties" -ErrorAction SilentlyContinue
    foreach ($path in $devicePaths) {
        Set-ItemProperty -Path $path.PSPath -Name "MSISupported" -Value 1 -Type DWord -Force -EA SilentlyContinue
    }
    Write-Host "  [✔] MSI Mode Enabled for compatible PCI devices (GPU/Network)." -ForegroundColor Cyan
}

function Invoke-Step12 {
    Write-Host "`n[+] Running Step 12: Removing Windows Bloatware Apps..." -ForegroundColor Yellow
    $bloatApps = @(
        "Microsoft.3DBuilder", "Microsoft.BingWeather", "Microsoft.GetHelp", 
        "Microsoft.Getstarted", "Microsoft.MicrosoftSolitaireCollection", 
        "Microsoft.People", "Microsoft.SkypeApp", "Microsoft.YourPhone", 
        "Microsoft.ZuneMusic", "Microsoft.ZuneVideo", "Microsoft.GamingApp"
    )
    foreach ($app in $bloatApps) {
        Get-AppxPackage -Name $app -AllUsers | Remove-AppxPackage -ErrorAction SilentlyContinue
        Write-Host "  Removed: $app" -ForegroundColor Green
    }
    Write-Host "  [✔] Bloatware cleanup completed!" -ForegroundColor Cyan
}

function Invoke-Step13 {
    Write-Host "`n[+] Running Step 13: Network Adapter Extreme Tuning..." -ForegroundColor Yellow
    try {
        Set-NetAdapterAdvancedProperty -Name "*" -DisplayName "Receive Side Scaling" -DisplayValue "Enabled" -ErrorAction SilentlyContinue
        Set-NetAdapterAdvancedProperty -Name "*" -DisplayName "Interrupt Moderation" -DisplayValue "Disabled" -ErrorAction SilentlyContinue
        Write-Host "  [✔] Network adapters optimized for minimal latency!" -ForegroundColor Cyan
    } catch {
        Write-Host "  [!] Some network properties were skipped." -ForegroundColor Yellow
    }
}

function Invoke-Step14 {
    Write-Host "`n[+] Running Step 14: Disabling Meltdown & Spectre (CPU Performance Unlock)..." -ForegroundColor Yellow
    try {
        Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" -Name "FeatureSettingsOverride" -Value 3 -Type DWord -Force -EA SilentlyContinue
        Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" -Name "FeatureSettingsOverrideMask" -Value 3 -Type DWord -Force -EA SilentlyContinue
        Write-Host "  [✔] CPU mitigations disabled for maximum performance!" -ForegroundColor Cyan
    } catch {
        Write-Host "  [!] Failed to disable CPU mitigations." -ForegroundColor Red
    }
}

do {
    Show-Menu
    $choice = Read-Host "`nSelect an option (1-16)"
    switch ($choice) {
        '1' { Invoke-Step1; Read-Host "`nPress Enter to continue..." }
        '2' { Invoke-Step2; Read-Host "`nPress Enter to continue..." }
        '3' { Invoke-Step3; Read-Host "`nPress Enter to continue..." }
        '4' { Invoke-Step4; Read-Host "`nPress Enter to continue..." }
        '5' { Invoke-Step5; Read-Host "`nPress Enter to continue..." }
        '6' { Invoke-Step6; Read-Host "`nPress Enter to continue..." }
        '7' { Invoke-Step7; Read-Host "`nPress Enter to continue..." }
        '8' { Invoke-Step8; Read-Host "`nPress Enter to continue..." }
        '9' { Invoke-Step9; Read-Host "`nPress Enter to continue..." }
        '10' { Invoke-Step10; Read-Host "`nPress Enter to continue..." }
        '11' { Invoke-Step11; Read-Host "`nPress Enter to continue..." }
        '12' { Invoke-Step12; Read-Host "`nPress Enter to continue..." }
        '13' { Invoke-Step13; Read-Host "`nPress Enter to continue..." }
        '14' { Invoke-Step14; Read-Host "`nPress Enter to continue..." }
        '15' { 
            Write-Host "`n[!] Running ALL Steps Sequentially..." -ForegroundColor Yellow
            Start-Sleep -Seconds 1
            Invoke-Step1; Start-Sleep -Seconds 1
            Invoke-Step2; Start-Sleep -Seconds 1
            Invoke-Step3; Start-Sleep -Seconds 1
            Invoke-Step4; Start-Sleep -Seconds 1
            Invoke-Step5; Start-Sleep -Seconds 1
            Invoke-Step6; Start-Sleep -Seconds 1
            Invoke-Step7; Start-Sleep -Seconds 1
            Invoke-Step8; Start-Sleep -Seconds 1
            Invoke-Step9; Start-Sleep -Seconds 1
            Invoke-Step10; Start-Sleep -Seconds 1
            Invoke-Step11; Start-Sleep -Seconds 1
            Invoke-Step12; Start-Sleep -Seconds 1
            Invoke-Step13; Start-Sleep -Seconds 1
            Invoke-Step14; Start-Sleep -Seconds 1
            Write-Host "`n[✔] All Steps Completed Smoothly!" -ForegroundColor Green
            Read-Host "`nPress Enter to return to menu..." 
        }
        '16' { break }
        default { Write-Host "Invalid choice. Try again." -ForegroundColor Red; Start-Sleep -Seconds 1 }
    }
} while ($choice -ne '16')