
<#
.SYNOPSIS
    Explora directorios del sistema utilizando PowerShell 7.

.DESCRIPTION
    Muestra informacion de seis directorios del sistema,
    descubre comandos de PowerShell y presenta resultados.
    Funciona en Windows y Linux.
#>

function Get-DirInfo {
    param(
        [string]$Path,
        [int]$Max = 10
    )

    Get-ChildItem -LiteralPath $Path -ErrorAction SilentlyContinue |
        Select-Object -First $Max Name, Length, LastWriteTime
}

function Show-Seccion {
    param(
        [string]$Path,
        [string]$Desc,
        [string]$ActualPath,
        [switch]$Processes
    )

    Write-Output "=== $Path ==="
    Write-Output $Desc

    if ($Processes) {
        Get-Process |
            Select-Object -First 10 ProcessName, Id, CPU |
            Format-Table -AutoSize |
            Out-String |
            Write-Output
    }
    else {
        Get-DirInfo -Path $ActualPath |
            Format-Table -AutoSize |
            Out-String |
            Write-Output
    }

    Write-Output ("-" * 50)
    Write-Output ""
}

# Directorios equivalentes segun el sistema operativo
if ($IsWindows) {
    $directorios = @(
        @{
            Path = "/etc"
            Actual = "$env:WINDIR\System32\drivers\etc"
            Desc = "Configuracion del sistema (equivalente Windows)."
        },
        @{
            Path = "/var"
            Actual = $env:ProgramData
            Desc = "Datos y archivos de programas."
        },
        @{
            Path = "/home"
            Actual = (Split-Path $env:USERPROFILE -Parent)
            Desc = "Directorios personales de usuarios."
        },
        @{
            Path = "/bin"
            Actual = "$env:WINDIR\System32"
            Desc = "Programas y comandos esenciales."
        },
        @{
            Path = "/tmp"
            Actual = $env:TEMP
            Desc = "Archivos temporales."
        }
    )
}
else {
    $directorios = @(
        @{
            Path = "/etc"
            Actual = "/etc"
            Desc = "Archivos de configuracion del sistema."
        },
        @{
            Path = "/var"
            Actual = "/var"
            Desc = "Datos variables del sistema."
        },
        @{
            Path = "/home"
            Actual = "/home"
            Desc = "Directorios personales de usuarios."
        },
        @{
            Path = "/bin"
            Actual = "/bin"
            Desc = "Programas y comandos esenciales."
        },
        @{
            Path = "/tmp"
            Actual = "/tmp"
            Desc = "Archivos temporales."
        }
    )
}

# Exploracion de los cinco directorios
foreach ($dir in $directorios) {
    Show-Seccion -Path $dir.Path -Desc $dir.Desc -ActualPath $dir.Actual
}

# Exploracion de procesos: equivalente de /proc en Windows
if ($IsWindows) {
    Show-Seccion -Path "/proc" `
        -Desc "Informacion de procesos del sistema (equivalente Windows)." `
        -Processes
}
else {
    Show-Seccion -Path "/proc" `
        -Desc "Informacion de procesos del sistema." `
        -ActualPath "/proc"
}

# Descubrimiento de comandos
Write-Output "=== Descubrimiento ==="

Write-Output "Comandos relacionados con Item:"

Get-Command -Noun Item |
    Where-Object { $_.CommandType -eq 'Cmdlet' } |
    Select-Object Name, Source |
    Format-Table -AutoSize |
    Out-String |
    Write-Output

Write-Output "Ayuda de Get-ChildItem:"

Get-Help Get-ChildItem |
    Select-Object Name, Synopsis |
    Format-List |
    Out-String |
    Write-Output

# Conteo de elementos del directorio equivalente a /etc
if ($IsWindows) {
    $rutaEtc = "$env:WINDIR\System32\drivers\etc"
}
else {
    $rutaEtc = "/etc"
}

Write-Output "Cantidad de elementos en /etc:"

(Get-ChildItem -LiteralPath $rutaEtc -ErrorAction SilentlyContinue).Count

Write-Output "Exploracion completada."
