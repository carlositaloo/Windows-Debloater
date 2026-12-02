<# 
    iNooTh
        version 1.13.7
        
    iex ([System.Text.Encoding]::UTF8.GetString((New-Object System.Net.WebClient).DownloadData('https://bit.ly/WinDebloater')))
#>

# Verifica se o script está sendo executado como administrador
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    # Se não estiver sendo executado como administrador, relança o script como administrador
    if ($PSCommandPath) {
        # Rodando de um arquivo .ps1
        Start-Process -FilePath "powershell.exe" -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    } else {
        # Rodando via iex (sem arquivo): baixa o script de novo na janela de Administrador
        $ScriptUrl = 'https://raw.githubusercontent.com/carlositaloo/Windows-Debloater/main/WindowsDebloater.ps1'
        Start-Process -FilePath "powershell.exe" -ArgumentList "-NoProfile -ExecutionPolicy Bypass -Command `"iex ([System.Text.Encoding]::UTF8.GetString((New-Object System.Net.WebClient).DownloadData('$ScriptUrl')))`"" -Verb RunAs
    }
    exit
}

# Baixa um script que cria um ponto de restauração
Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -Command `"iex ((New-Object System.Net.WebClient).DownloadString('https://raw.githubusercontent.com/carlositaloo/Windows-Debloater/main/restorePoint.ps1'))`"" -WindowStyle Hidden -Wait

Write-Host " "
Write-Host "=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#"
Write-Host "#                                                                    ="
Write-Host "=    ___ _                      ___           _            ___  ___  #"
Write-Host "#   / __\ | ___  __ _ _ __     / __\__ _  ___| |__   ___  / _ \/ __\ ="
Write-Host "=  / /  | |/ _ \/ _`  | '_ \   / /  / _`  |/ __| '_ \ / _ \/ /_)/ /    #"
Write-Host "# / /___| |  __/ (_| | | | | / /__| (_| | (__| | | |  __/ ___/ /___  ="
Write-Host "= \____/|_|\___|\__,_|_| |_| \____/\__,_|\___|_| |_|\___\/   \____/  #"
Write-Host "#                                                                    ="
Write-Host "=                                                                    #"
Write-Host "#                                                                    ="
Write-Host "=                                                                    #"
Write-Host "#            Limpar sujeira do Computador após formatação.           ="
Write-Host "=                                                                    #"
Write-Host "#                                                                    ="
Write-Host "=  By: iNooth                                       Version: 1.13.7  #"
Write-Host "=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#"
Write-Host " "

Add-Type -AssemblyName System.Windows.Forms
[System.Windows.Forms.Application]::EnableVisualStyles()

$Form                            = New-Object system.Windows.Forms.Form
$Form.ClientSize                 = New-Object System.Drawing.Point(400,557)
$Form.text                       = "Limpeza do windows após Formatação"
$Form.TopMost                    = $false
$Form.BackColor                  = [System.Drawing.ColorTranslator]::FromHtml("#10212f")

$Button1                         = New-Object system.Windows.Forms.Button
$Button1.text                    = "Desinstalar APPS Desnecessários"
$Button1.width                   = 326
$Button1.height                  = 63
$Button1.location                = New-Object System.Drawing.Point(35,53)
$Button1.Font                    = New-Object System.Drawing.Font('Microsoft Sans Serif',13,[System.Drawing.FontStyle]([System.Drawing.FontStyle]::Bold))
$Button1.ForeColor               = [System.Drawing.ColorTranslator]::FromHtml("#ffffff")
$Button1.BackColor               = [System.Drawing.ColorTranslator]::FromHtml("#133c5e")

$Button2                         = New-Object system.Windows.Forms.Button
$Button2.text                    = "Desinstalar OneDrive"
$Button2.width                   = 326
$Button2.height                  = 63
$Button2.location                = New-Object System.Drawing.Point(35,130)
$Button2.Font                    = New-Object System.Drawing.Font('Microsoft Sans Serif',13,[System.Drawing.FontStyle]([System.Drawing.FontStyle]::Bold))
$Button2.ForeColor               = [System.Drawing.ColorTranslator]::FromHtml("#ffffff")
$Button2.BackColor               = [System.Drawing.ColorTranslator]::FromHtml("#133c5e")

$Button3                         = New-Object system.Windows.Forms.Button
$Button3.text                    = "Limpar pastas Temporárias"
$Button3.width                   = 326
$Button3.height                  = 63
$Button3.location                = New-Object System.Drawing.Point(35,207)
$Button3.Font                    = New-Object System.Drawing.Font('Microsoft Sans Serif',13,[System.Drawing.FontStyle]([System.Drawing.FontStyle]::Bold))
$Button3.ForeColor               = [System.Drawing.ColorTranslator]::FromHtml("#ffffff")
$Button3.BackColor               = [System.Drawing.ColorTranslator]::FromHtml("#133c5e")

$Button4                         = New-Object system.Windows.Forms.Button
$Button4.text                    = "Ativar modo de Desempenho"
$Button4.width                   = 326
$Button4.height                  = 63
$Button4.location                = New-Object System.Drawing.Point(35,284)
$Button4.Font                    = New-Object System.Drawing.Font('Microsoft Sans Serif',13,[System.Drawing.FontStyle]([System.Drawing.FontStyle]::Bold))
$Button4.ForeColor               = [System.Drawing.ColorTranslator]::FromHtml("#ffffff")
$Button4.BackColor               = [System.Drawing.ColorTranslator]::FromHtml("#133c5e")

$Button5                         = New-Object system.Windows.Forms.Button
$Button5.text                    = "Desativar Telemetry"
$Button5.width                   = 326
$Button5.height                  = 63
$Button5.location                = New-Object System.Drawing.Point(35,361)
$Button5.Font                    = New-Object System.Drawing.Font('Microsoft Sans Serif',13,[System.Drawing.FontStyle]([System.Drawing.FontStyle]::Bold))
$Button5.ForeColor               = [System.Drawing.ColorTranslator]::FromHtml("#ffffff")
$Button5.BackColor               = [System.Drawing.ColorTranslator]::FromHtml("#133c5e")

$Button7                         = New-Object system.Windows.Forms.Button
$Button7.text                    = "Religar VBS (Valorant/FACEIT)"
$Button7.width                   = 326
$Button7.height                  = 63
$Button7.location                = New-Object System.Drawing.Point(35,438)
$Button7.Font                    = New-Object System.Drawing.Font('Microsoft Sans Serif',13,[System.Drawing.FontStyle]([System.Drawing.FontStyle]::Bold))
$Button7.ForeColor               = [System.Drawing.ColorTranslator]::FromHtml("#ffffff")
$Button7.BackColor               = [System.Drawing.ColorTranslator]::FromHtml("#133c5e")

$Button6                         = New-Object system.Windows.Forms.Button
$Button6.text                    = "Sair"
$Button6.width                   = 60
$Button6.height                  = 30
$Button6.location                = New-Object System.Drawing.Point(326,513)
$Button6.Font                    = New-Object System.Drawing.Font('Microsoft Sans Serif',10,[System.Drawing.FontStyle]([System.Drawing.FontStyle]::Bold))
$Button6.ForeColor               = [System.Drawing.ColorTranslator]::FromHtml("#ffffff")
$Button6.BackColor               = [System.Drawing.ColorTranslator]::FromHtml("#133c5e")

$Label1                          = New-Object system.Windows.Forms.Label
$Label1.text                     = "Limpeza de formatação"
$Label1.AutoSize                 = $true
$Label1.width                    = 25
$Label1.height                   = 10
$Label1.location                 = New-Object System.Drawing.Point(51,10)
$Label1.Font                     = New-Object System.Drawing.Font('Microsoft Sans Serif',19,[System.Drawing.FontStyle]([System.Drawing.FontStyle]::Bold))
$Label1.ForeColor                = [System.Drawing.ColorTranslator]::FromHtml("#ffffff")

$Label2                          = New-Object system.Windows.Forms.Label
$Label2.text                     = "By: iNooTh                                          Version: 1.13.7"
$Label2.AutoSize                 = $true
$Label2.width                    = 25
$Label2.height                   = 10
$Label2.location                 = New-Object System.Drawing.Point(17,525)
$Label2.Font                     = New-Object System.Drawing.Font('Microsoft Sans Serif',10)
$Label2.ForeColor                = [System.Drawing.ColorTranslator]::FromHtml("#ffffff")


$Form.controls.AddRange(@($Button1,$Button2,$Button3,$Button4,$Button5,$Button7,$Button6,$Label1,$Label2))


#region Logic 

$Button1.Add_Click( {
    Write-Host "`n`n=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#"
    Write-Host "`n                     Desinstalar APPS Desnecessários`n`n"
    Write-Host "Desistalação de aplicativos iniciada" -ForegroundColor Cyan
        
    # Abre um novo PowerShell e executa o comando para desinstalar aplicativos
    $process = Start-Process powershell -ArgumentList "-NoExit", "-Command", "iex ((New-Object System.Net.WebClient).DownloadString('https://raw.githubusercontent.com/carlositaloo/Windows-Debloater/main/UninstallApps.ps1'))" -PassThru

    # Aguarda até que o outro PowerShell seja fechado
    Write-Host "Aguardando o fechamento do PowerShell..."

    while (-not $process.HasExited) {
        Start-Sleep -Milliseconds 500
    }

    Write-Host "Aplicativos desnecessarios desinstalados!`n" -ForegroundColor Yellow

    Write-Host "`n`n=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#`n`n"
})

#############################

$Button2.Add_Click( { 
    Write-Host "`n`n=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#"
    Write-Host "`n                          Desinstalar OneDrive`n`n"
        Write-Host "Inicializando desinstalação do OneDrive!" -ForegroundColor Cyan
        If (Test-Path "$env:USERPROFILE\OneDrive\*") {
            Write-Host "Arquivos encontrados na pasta OneDrive! Verificando se existe uma pasta chamada OneDriveBackupFiles." -ForegroundColor Green
            Start-Sleep 1

            If (Test-Path "$env:USERPROFILE\Desktop\OneDriveBackupFiles") {
                Write-Host "Uma pasta chamada OneDriveBackupFiles já existe em sua área de trabalho. Todos os arquivos do seu local do OneDrive serão movidos para essa pasta." -ForegroundColor Green
            }
            else {
                If (!(Test-Path "$env:USERPROFILE\Desktop\OneDriveBackupFiles")) {
                    Write-Host "Uma pasta chamada OneDriveBackupFiles será criada e estará localizada em sua área de trabalho. Todos os arquivos do seu local do OneDrive estarão localizados nessa pasta." -ForegroundColor Green
                    New-item -Path "$env:USERPROFILE\Desktop" -Name "OneDriveBackupFiles"-ItemType Directory -Force
                }
            }
            Start-Sleep 1
            Move-Item -Path "$env:USERPROFILE\OneDrive\*" -Destination "$env:USERPROFILE\Desktop\OneDriveBackupFiles" -Force
            Write-Host "Todos os arquivos/pastas foram movidos com sucesso da sua pasta OneDrive para a pasta 'OneDriveBackupFiles' na área de trabalho." -ForegroundColor Green
            Start-Sleep 1
            Write-Host "Continuando com a remoção do OneDrive." -ForegroundColor Cyan
            Start-Sleep 1
        }
        Else {
            Write-Host "A pasta OneDrive não existe ou não há arquivos encontrados na pasta. Continuando com a remoção do OneDrive." -ForegroundColor Green
            Start-Sleep 1
        }

        # Roda nos dois casos (com ou sem arquivos)
        Write-Host "Habilitando a Política de Grupo 'Impedir o uso do OneDrive para Armazenamento de Arquivos'." -ForegroundColor Green
        $OneDriveKey = 'HKLM:\Software\Policies\Microsoft\Windows\OneDrive'
        if (!(Test-Path $OneDriveKey)) { New-Item -Path $OneDriveKey -Force | Out-Null }
        Set-ItemProperty -Path $OneDriveKey -Name DisableFileSyncNGSC -Value 1 -Type DWord

        Write-Host "Desinstalando o OneDrive. Por favor, aguarde..." -ForegroundColor Green

        New-PSDrive  HKCR -PSProvider Registry -Root HKEY_CLASSES_ROOT
        $onedrive = "$env:SYSTEMROOT\SysWOW64\OneDriveSetup.exe"
        $ExplorerReg1 = "HKCR:\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}"
        $ExplorerReg2 = "HKCR:\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}"
        Stop-Process -Name "OneDrive*"
        Start-Sleep 2
        If (!(Test-Path $onedrive)) {
            $onedrive = "$env:SYSTEMROOT\System32\OneDriveSetup.exe"
        }
        Start-Process $onedrive "/uninstall" -NoNewWindow -Wait
        Start-Sleep 2
        Write-Host "Parando o explorador de arquivos." -ForegroundColor Gray
        Start-Sleep 1
        taskkill.exe /F /IM explorer.exe
        Start-Sleep 3
        Write-Host "Removendo arquivos restantes." -ForegroundColor Green
        If (Test-Path "$env:USERPROFILE\OneDrive") {
            Remove-Item "$env:USERPROFILE\OneDrive" -Force -Recurse
        }
        If (Test-Path "$env:LOCALAPPDATA\Microsoft\OneDrive") {
            Remove-Item "$env:LOCALAPPDATA\Microsoft\OneDrive" -Force -Recurse
        }
        If (Test-Path "$env:PROGRAMDATA\Microsoft OneDrive") {
            Remove-Item "$env:PROGRAMDATA\Microsoft OneDrive" -Force -Recurse
        }
        If (Test-Path "$env:SYSTEMDRIVE\OneDriveTemp") {
            Remove-Item "$env:SYSTEMDRIVE\OneDriveTemp" -Force -Recurse
        }
        Write-Host "Removendo o OneDrive do Windows Explorer" -ForegroundColor Green
        If (!(Test-Path $ExplorerReg1)) {
            New-Item $ExplorerReg1
        }
        Set-ItemProperty $ExplorerReg1 System.IsPinnedToNameSpaceTree -Value 0 
        If (!(Test-Path $ExplorerReg2)) {
            New-Item $ExplorerReg2
        }
        Set-ItemProperty $ExplorerReg2 System.IsPinnedToNameSpaceTree -Value 0
        Write-Host "Reiniciando o Explorer que foi desligado antes." -ForegroundColor Gray
        Start-Process explorer.exe -NoNewWindow
        Write-Host "O OneDrive foi desinstalado com sucesso!" -ForegroundColor Yellow
        
        Remove-item env:OneDrive -ErrorAction SilentlyContinue

        Write-Host "`n`n=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#`n`n"
    }
)

#############################

$Button3.Add_Click( {
    Write-Host "`n`n=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#"
    Write-Host "`n                        Limpar pastas Temporárias`n`n"
        write-Host "Limpeza de pastas iniciada..`n" -ForegroundColor Cyan

        write-Host "Removendo Windows\Temp" -ForegroundColor Green
        Remove-Item -Path "$env:WinDir\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue


        write-Host "Removendo Windows\Prefetch" -ForegroundColor Green
        Remove-Item -Path "$env:WinDir\Prefetch\*" -Recurse -Force -ErrorAction SilentlyContinue

        write-Host "Removendo *\Appdata\Local\Temp\ - %Temp%" -ForegroundColor Green
        Remove-Item -Path "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue


        write-Host "Removendo *\Appdata\...\Recent\" -ForegroundColor Green
        Remove-Item -Path "$env:USERPROFILE\AppData\Roaming\Microsoft\Windows\Recent\*" -Recurse -Force -ErrorAction SilentlyContinue


        write-Host "Removendo Windows\SoftwareDistribution\Download" -ForegroundColor Green
        Remove-Item -Path "$env:WinDir\SoftwareDistribution\Download\*" -Recurse -Force -ErrorAction SilentlyContinue
        write-Host " "

        write-Host "`nExecutando a ferramenta de limpeza de disco do Windows" -ForegroundColor Cyan
        # Marca o que limpar (perfil 1). Sem isso, o /sagerun:1 trava esperando.
        # A pasta Downloads fica de fora para não apagar seus arquivos.
        $VolumeCaches = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches"
        Get-ChildItem $VolumeCaches | Where-Object { $_.PSChildName -ne "DownloadsFolder" } | ForEach-Object {
            New-ItemProperty -Path $_.PSPath -Name StateFlags0001 -Value 2 -PropertyType DWord -Force -ErrorAction SilentlyContinue | Out-Null
        }
        # Roda em segundo plano: no Sandbox o cleanmgr não fechava e o script ficava preso
        Start-Process cleanmgr.exe -ArgumentList "/sagerun:1"
        write-Host "A limpeza de disco continua rodando sozinha em segundo plano." -ForegroundColor Green

        Start-Sleep 3
        write-Host "Limpeza de arquivos temporários feita!" -ForegroundColor Yellow 
        Start-Sleep 1
        Write-Host "`n`n=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#`n`n"
    }
)

#############################

$Button4.Add_Click( {
    Write-Host "`n`n=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#"
    Write-Host "`n                        Ativar modo de Desempenho`n`n"
        # Desativa a hibernação do sistema:
        Write-Host "Desativando Hibernação" -ForegroundColor Cyan
        powercfg.exe /hibernate off
        Start-Sleep 3
        Write-Host "Hibernação Desativada!" -ForegroundColor Yellow
        
        Write-Host "Instalando WinRAR" -ForegroundColor Cyan
        winget install --id RARLab.WinRar --silent --accept-package-agreements --accept-source-agreements

        Write-Host "Ativar o Sensor de Armazenamento" -ForegroundColor Cyan
        $StoragePolicy = "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy"
        if (!(Test-Path $StoragePolicy)) { New-Item -Path $StoragePolicy -Force | Out-Null }
        New-ItemProperty -Path $StoragePolicy -Name "01" -Value 1 -PropertyType DWORD -Force | Out-Null

        Write-Host "Ativar histórico de area de transferência" -ForegroundColor Cyan
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Clipboard" -Name "EnableClipboardHistory" -Value 1 -Type DWord

        Write-Host "Ocultar a barra de pesquisa na barra de tarefas" -ForegroundColor Cyan
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Search" -Name "SearchboxTaskbarMode" -Value 0

        Write-Host "Submenus e prévias da barra de tarefas abrindo na hora" -ForegroundColor Cyan
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "ExtendedUIHoverTime" -Value 50 -Type DWord
        Set-ItemProperty -Path "HKCU:\Control Panel\Desktop" -Name "MenuShowDelay" -Value "50"

        Write-Host "Ocultar a Visão de Tarefas" -ForegroundColor Cyan
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "ShowTaskViewButton" -Value 0

        Write-Host "Desativando VBS e Integridade de Memória (HVCI) - vale depois de reiniciar" -ForegroundColor Cyan
        Write-Host "Valorant e FACEIT podem exigir VBS: se precisar, use o botão 'Religar VBS'" -ForegroundColor Yellow
        bcdedit.exe /set hypervisorlaunchtype off | Out-Null
        $DG = "HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard"
        if (!(Test-Path $DG)) { New-Item -Path $DG -Force | Out-Null }
        Set-ItemProperty -Path $DG -Name "EnableVirtualizationBasedSecurity" -Value 0 -Type DWord
        Set-ItemProperty -Path $DG -Name "RequirePlatformSecurityFeatures" -Value 0 -Type DWord
        foreach ($s in "HypervisorEnforcedCodeIntegrity", "KernelShadowStacks", "CredentialGuard", "WindowsHello") {
            if (!(Test-Path "$DG\Scenarios\$s")) { New-Item -Path "$DG\Scenarios\$s" -Force | Out-Null }
            Set-ItemProperty -Path "$DG\Scenarios\$s" -Name "Enabled" -Value 0 -Type DWord
        }
        Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa" -Name "LsaCfgFlags" -Value 0 -Type DWord

        Write-Host "Colocando a Busca do Windows em manual" -ForegroundColor Cyan
        Stop-Service "WSearch" -Force -ErrorAction SilentlyContinue
        Set-Service "WSearch" -StartupType Manual -ErrorAction SilentlyContinue

        Write-Host "Impedindo o Edge de abrir sozinho ao ligar o PC" -ForegroundColor Cyan
        $RunKey = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run"
        (Get-Item $RunKey).Property | Where-Object { $_ -like "MicrosoftEdgeAutoLaunch*" } | ForEach-Object {
            Remove-ItemProperty -Path $RunKey -Name $_ -ErrorAction SilentlyContinue
        }
        $EdgeKey = "HKLM:\SOFTWARE\Policies\Microsoft\Edge"
        if (!(Test-Path $EdgeKey)) { New-Item -Path $EdgeKey -Force | Out-Null }
        Set-ItemProperty -Path $EdgeKey -Name StartupBoostEnabled -Value 0 -Type DWord

        Write-Host "Desativando a precisão do mouse (aceleração)" -ForegroundColor Cyan
        Set-ItemProperty -Path "HKCU:\Control Panel\Mouse" -Name MouseSpeed -Value "0"
        Set-ItemProperty -Path "HKCU:\Control Panel\Mouse" -Name MouseThreshold1 -Value "0"
        Set-ItemProperty -Path "HKCU:\Control Panel\Mouse" -Name MouseThreshold2 -Value "0"

        Write-Host "Desativando a gravação do Game Bar" -ForegroundColor Cyan
        if (!(Test-Path "HKCU:\System\GameConfigStore")) { New-Item -Path "HKCU:\System\GameConfigStore" -Force | Out-Null }
        Set-ItemProperty -Path "HKCU:\System\GameConfigStore" -Name GameDVR_Enabled -Value 0 -Type DWord
        if (!(Test-Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR")) { New-Item -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR" -Force | Out-Null }
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR" -Name AppCaptureEnabled -Value 0 -Type DWord

        Write-Host "Desativando o GameBar Presence Writer (Game Bar rodando escondido)" -ForegroundColor Cyan
        try {
            Add-Type -TypeDefinition @'
        using System;
        using System.Runtime.InteropServices;
        public static class TokenPriv {
            [StructLayout(LayoutKind.Sequential, Pack = 1)]
            struct TP { public int Count; public long Luid; public int Attr; }
            [DllImport("kernel32.dll")] static extern IntPtr GetCurrentProcess();
            [DllImport("advapi32.dll", SetLastError = true)] static extern bool OpenProcessToken(IntPtr h, int acc, out IntPtr tok);
            [DllImport("advapi32.dll", SetLastError = true)] static extern bool LookupPrivilegeValue(string sys, string name, out long luid);
            [DllImport("advapi32.dll", SetLastError = true)] static extern bool AdjustTokenPrivileges(IntPtr tok, bool dis, ref TP ns, int len, IntPtr prev, IntPtr rl);
            public static bool Enable(string name) {
                IntPtr tok;
                if (!OpenProcessToken(GetCurrentProcess(), 0x28, out tok)) return false;
                TP tp; tp.Count = 1; tp.Attr = 2;
                if (!LookupPrivilegeValue(null, name, out tp.Luid)) return false;
                return AdjustTokenPrivileges(tok, false, ref tp, 0, IntPtr.Zero, IntPtr.Zero) && Marshal.GetLastWin32Error() == 0;
            }
        }
'@
            [void][TokenPriv]::Enable('SeTakeOwnershipPrivilege')
            $sub = 'SOFTWARE\Microsoft\WindowsRuntime\ActivatableClassId\Windows.Gaming.GameBar.PresenceServer.Internal.PresenceWriter'
            $admins = New-Object System.Security.Principal.SecurityIdentifier('S-1-5-32-544')
            $k = [Microsoft.Win32.Registry]::LocalMachine.OpenSubKey($sub, 'ReadWriteSubTree', 'TakeOwnership')
            $acl = $k.GetAccessControl('None'); $acl.SetOwner($admins); $k.SetAccessControl($acl); $k.Close()
            $k = [Microsoft.Win32.Registry]::LocalMachine.OpenSubKey($sub, 'ReadWriteSubTree', 'ChangePermissions')
            $acl = $k.GetAccessControl()
            $acl.AddAccessRule((New-Object System.Security.AccessControl.RegistryAccessRule($admins, 'FullControl', 'ContainerInherit', 'None', 'Allow')))
            $k.SetAccessControl($acl); $k.Close()
            Set-ItemProperty -Path "HKLM:\$sub" -Name 'ActivationType' -Value 0 -Type DWord
        } catch { "GameBar Presence Writer: $_" | Write-Warning }


        Write-Host "Desativando Widgets (Win11)" -ForegroundColor Cyan
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "TaskbarDa" -Value 0 -Type DWord -ErrorAction SilentlyContinue

        Write-Host "Desativando Chat (Win11)" -ForegroundColor Cyan
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "TaskbarMn" -Value 0 -Type DWord -ErrorAction SilentlyContinue

        Write-Host "Desativando sugestões de aplicativos" -ForegroundColor Cyan
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" -Name "SubscribedContent-338388Enabled" -Value 0 -Type DWord

        Write-Host "Ativar Finalizar tarefa na barra de tarefas" -ForegroundColor Cyan
        if (!(Test-Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings")) { New-Item -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings" -Force | Out-Null }
        New-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings" -Name "TaskbarEndTask" -Value 1 -PropertyType DWORD -Force

        Write-Host "Obter atualizações assim que disponiveis" -ForegroundColor Cyan
        Set-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" -Name "IsContinuousInnovationOptedIn" -Value 1

        Write-Host "Alterar o layout do Menu Iniciar para priorizar aplicativos fixados" -ForegroundColor Cyan
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name Start_Layout -Value 1

        Write-Host "Desativando anúncios na tela de bloqueio" -ForegroundColor Cyan
        If (!(Test-Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\CloudContent")) {
            New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\CloudContent" -Force
        }
        Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\CloudContent" -Name "DisableWindowsSpotlightFeatures" -Value 1 -Type DWord
        
        Write-Host "Ativando modo 'Desempenho Máximo' de Energia!" -ForegroundColor Cyan
        powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61
        Start-Sleep 1
        # Coloca em vigor o modo desempenho:
        # powercfg /setactive e9a42b02-d5df-448d-aa00-03f14749eb61 
        # Start-Sleep 1

        # Desativa a busca na Web (Bing) no Menu Iniciar - Windows 10 e 11
        Write-Host "Desativando Busca na Web no menu iniciar" -ForegroundColor Cyan

        $SearchKeyPath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Search"
        $ExplorerKeyPath = "HKCU:\Software\Policies\Microsoft\Windows\Explorer"

        # Cria as chaves se não existirem
        if (!(Test-Path $SearchKeyPath)) { New-Item -Path $SearchKeyPath -Force | Out-Null }
        if (!(Test-Path $ExplorerKeyPath)) { New-Item -Path $ExplorerKeyPath -Force | Out-Null }

        # -Force cria o valor ou sobrescreve se já existir
        New-ItemProperty -Path $SearchKeyPath -Name BingSearchEnabled -PropertyType DWord -Value 0 -Force | Out-Null
        New-ItemProperty -Path $SearchKeyPath -Name CortanaConsent -PropertyType DWord -Value 0 -Force | Out-Null
        # Essa é a que funciona no Windows 11
        New-ItemProperty -Path $ExplorerKeyPath -Name DisableSearchBoxSuggestions -PropertyType DWord -Value 1 -Force | Out-Null
        
        Write-Host "Aumenta o limite de tamanho para endereços de diretórios" -ForegroundColor Cyan
        Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\FileSystem" -Name "LongPathsEnabled" -Value 1 -Type DWORD

        Write-Host "Ativando o modo escuro!" -ForegroundColor Cyan
        New-ItemProperty -Path HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize -Name AppsUseLightTheme -Value 0 -PropertyType DWORD -Force
        New-ItemProperty -Path HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize -Name SystemUsesLightTheme -Value 0 -PropertyType DWORD -Force
        Start-Sleep 1
        
        Write-Host "Pronto Modo de Desempenho." -ForegroundColor Yellow
        Write-Host "`n`n=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#`n`n"

        Stop-Process -Name explorer -Force
        Start-Process explorer

    }
)

#############################

$Button5.Add_Click( { 
    Write-Host "`n`n=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#"
    Write-Host "`n                            Desativar Telemetry`n`n"
        $ErrorActionPreference = 'SilentlyContinue'

        Write-Host "Desativando a Telemetria" -ForegroundColor Cyan
        Write-Host "Desativando o programa de experiência de comentários do Windows" -ForegroundColor Green
        # Cria a chave se não existir e desliga o ID de anúncio
        foreach ($Advertising in @("HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo", "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo")) {
            if (!(Test-Path $Advertising)) { New-Item -Path $Advertising -Force | Out-Null }
            Set-ItemProperty -Path $Advertising -Name Enabled -Value 0 -Type DWord
        }

        #Impede que a experiência de comentários do Windows envie dados anônimos
        Write-Host "Parando o programa de experiência de comentários do Windows" -ForegroundColor Green
        $Period = "HKCU:\Software\Microsoft\Siuf\Rules"
        If (!(Test-Path $Period)) { 
            New-Item $Period
        }
        Set-ItemProperty $Period PeriodInNanoSeconds -Value 0 

        #Impede que aplicativos bloatware retornem e remove as sugestões do Menu Iniciar            
        Write-Host "Adicionando a chave do Registro para evitar que aplicativos bloatware retornem" -ForegroundColor Green
        $registryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\CloudContent"
        $registryOEM = "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager"
        If (!(Test-Path $registryPath)) { 
            New-Item $registryPath
        }
        Set-ItemProperty $registryPath DisableWindowsConsumerFeatures -Value 1 

        If (!(Test-Path $registryOEM)) {
            New-Item $registryOEM
        }
        Set-ItemProperty $registryOEM ContentDeliveryAllowed -Value 0 
        Set-ItemProperty $registryOEM OemPreInstalledAppsEnabled -Value 0 
        Set-ItemProperty $registryOEM PreInstalledAppsEnabled -Value 0 
        Set-ItemProperty $registryOEM PreInstalledAppsEverEnabled -Value 0 
        Set-ItemProperty $registryOEM SilentInstalledAppsEnabled -Value 0 
        Set-ItemProperty $registryOEM SystemPaneSuggestionsEnabled -Value 0          

        #Preparando o portal de realidade mista para remoção
        Write-Host "Definir o valor do Mixed Reality Portal como 0 para que você possa desinstalá-lo em Configurações" -ForegroundColor Green
        $Holo = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Holographic"    
        If (Test-Path $Holo) {
            Set-ItemProperty $Holo  FirstRunSucceeded -Value 0 
        }

        #Desativa a coleta de dados por meio da chave AllowTelemtry alterando-a para 0
        Write-Host "Desativando a coleta de dados" -ForegroundColor Green
        $DataCollection1 = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection"
        $DataCollection2 = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection"
        $DataCollection3 = "HKLM:\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Policies\DataCollection"    
        # Cria a chave se não existir e depois define o valor
        foreach ($DataCollection in @($DataCollection1, $DataCollection2, $DataCollection3)) {
            if (!(Test-Path $DataCollection)) { New-Item -Path $DataCollection -Force | Out-Null }
            Set-ItemProperty -Path $DataCollection -Name AllowTelemetry -Value 0 -Type DWord
        }

        #Desativando o rastreamento de localização
        Write-Host "Desativando o rastreamento de localização" -ForegroundColor Green
        $SensorState = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Sensor\Overrides\{BFA794E4-F964-4FDB-90F6-51056BFE4B44}"
        $LocationConfig = "HKLM:\SYSTEM\CurrentControlSet\Services\lfsvc\Service\Configuration"
        If (!(Test-Path $SensorState)) {
            New-Item $SensorState
        }
        Set-ItemProperty $SensorState SensorPermissionState -Value 0 
        If (!(Test-Path $LocationConfig)) {
            New-Item $LocationConfig
        }
        Set-ItemProperty $LocationConfig Status -Value 0 

        #Pare e desative o serviço WAP Push
        Write-Host "Parando e desabilitando o serviço WAP Push" -ForegroundColor Green
        Stop-Service "dmwappushservice"
        Set-Service "dmwappushservice" -StartupType Disabled

        #Disabling the Diagnostics Tracking Service
        Write-Host "Parando e desativando o serviço de rastreamento de diagnóstico" -ForegroundColor Green
        Stop-Service "DiagTrack"
        Set-Service "DiagTrack" -StartupType Disabled

        #Desativa o Histórico de atividades (lista do que você abre no PC)
        Write-Host "Desativando o Histórico de atividades" -ForegroundColor Green
        $ActivityKey = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\System"
        if (!(Test-Path $ActivityKey)) { New-Item -Path $ActivityKey -Force | Out-Null }
        Set-ItemProperty -Path $ActivityKey -Name EnableActivityFeed -Value 0 -Type DWord
        Set-ItemProperty -Path $ActivityKey -Name PublishUserActivities -Value 0 -Type DWord
        Set-ItemProperty -Path $ActivityKey -Name UploadUserActivities -Value 0 -Type DWord

        #Desativa o Copilot
        Write-Host "Desativando o Copilot" -ForegroundColor Green
        $CopilotKey = "HKCU:\Software\Policies\Microsoft\Windows\WindowsCopilot"
        if (!(Test-Path $CopilotKey)) { New-Item -Path $CopilotKey -Force | Out-Null }
        Set-ItemProperty -Path $CopilotKey -Name TurnOffWindowsCopilot -Value 1 -Type DWord
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name ShowCopilotButton -Value 0 -Type DWord

        Write-Host "A telemetria foi desativada!" -ForegroundColor Yellow

        Write-Host "`n`n=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#`n`n"
    }
)

#############################

$Button7.Add_Click( {
    Write-Host "`n`n=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#"
    Write-Host "`n                        Religar VBS (Valorant/FACEIT)`n`n"
        Write-Host "Religando o hypervisor" -ForegroundColor Cyan
        bcdedit.exe /set hypervisorlaunchtype auto | Out-Null

        Write-Host "Voltando VBS e Integridade de Memória (HVCI) ao padrão" -ForegroundColor Cyan
        $DG = "HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard"
        Remove-ItemProperty -Path $DG -Name "EnableVirtualizationBasedSecurity", "RequirePlatformSecurityFeatures" -ErrorAction SilentlyContinue
        foreach ($s in "KernelShadowStacks", "CredentialGuard", "WindowsHello") {
            Remove-ItemProperty -Path "$DG\Scenarios\$s" -Name "Enabled" -ErrorAction SilentlyContinue
        }
        Remove-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa" -Name "LsaCfgFlags" -ErrorAction SilentlyContinue
        if (!(Test-Path "$DG\Scenarios\HypervisorEnforcedCodeIntegrity")) { New-Item -Path "$DG\Scenarios\HypervisorEnforcedCodeIntegrity" -Force | Out-Null }
        Set-ItemProperty -Path "$DG\Scenarios\HypervisorEnforcedCodeIntegrity" -Name "Enabled" -Value 1 -Type DWord

        Write-Host "VBS religado! Reinicie o PC para valer." -ForegroundColor Yellow
        Write-Host "`n`n=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#=#`n`n"
    }
)

#############################

$Button6.Add_Click( {
        Write-Host "Reiniciar o Explorador do Windows para aplicar as alterações" -ForegroundColor Green
        Stop-Process -Name explorer -Force
        Start-Sleep 1
        Start-Process explorer

        $form.close()
    }
)


#endengine

[void]$Form.ShowDialog()
