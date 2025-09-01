param(
    [string[]]$Distros = @("Ubuntu-24.04", "Ubuntu-22.04"),
    [string]$TargetRoot = "D:\WSL"
)

# Pastikan folder root ada
if (-not (Test-Path $TargetRoot)) {
    New-Item -ItemType Directory -Path $TargetRoot | Out-Null
}

foreach ($distro in $Distros) {
    $distroPath = Join-Path $TargetRoot $distro
    $tarFile = Join-Path $distroPath ($distro.ToLower().Replace(".", "") + ".tar")

    Write-Host "=== Migrasi $distro ==="

    # Buat folder target
    if (-not (Test-Path $distroPath)) {
        New-Item -ItemType Directory -Path $distroPath | Out-Null
    }

    # Export distro
    Write-Host "-> Exporting $distro ke $tarFile"
    wsl --export $distro $tarFile

    # Unregister distro lama
    Write-Host "-> Unregister $distro"
    wsl --unregister $distro

    # Import distro ke D:
    Write-Host "-> Import $distro ke $distroPath"
    wsl --import $distro $distroPath $tarFile

    # Buat folder Temp
    $tempPath = Join-Path $distroPath "Temp"
    if (-not (Test-Path $tempPath)) {
        New-Item -ItemType Directory -Path $tempPath | Out-Null
    }

    Write-Host "=== $distro selesai ==="
}

Write-Host "Semua distro sudah dimigrasikan ke $TargetRoot"
