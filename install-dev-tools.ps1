# install-dev-tools.ps1
# Script para instalar herramientas básicas con winget

# Asegura que el script falle si algún comando importante falla
$ErrorActionPreference = "Stop"

function Install-PackageIfMissing {
    param(
        [Parameter(Mandatory = $true)]
        [string] $Id,

        [Parameter(Mandatory = $false)]
        [string] $Name
    )

    if (-not $Name) {
        $Name = $Id
    }

    Write-Host ">>> Verificando $Name..."

    # Buscar si ya está instalado
    $installed = winget list --id $Id --accept-source-agreements 2>$null

    if ($LASTEXITCODE -eq 0 -and $installed) {
        Write-Host "    $Name ya está instalado."
    } else {
        Write-Host "    $Name no está instalado. Instalando..."
        winget install --id $Id --source winget --accept-package-agreements --accept-source-agreements -h
        if ($LASTEXITCODE -ne 0) {
            Write-Host "    [ERROR] No se pudo instalar $Name (Id = $Id)" -ForegroundColor Red
        } else
            {
            Write-Host "    $Name instalado correctamente." -ForegroundColor Green
        }
    }
}

Write-Host "=== Instalando herramientas de desarrollo con winget ===`n"

# 1) Python 3.12 (según lo que pediste: Python.Python.3.12)
Install-PackageIfMissing -Id "Python.Python.3.12" -Name "Python 3.12"

# 2) CMake (Id común: Kitware.CMake)
Install-PackageIfMissing -Id "Kitware.CMake" -Name "CMake"

# 3) 7-Zip (Id típico: 7zip.7zip)
Install-PackageIfMissing -Id "7zip.7zip" -Name "7-Zip"

# 4) DTC (Device Tree Compiler)
# OJO: el Id puede variar o no existir en tu catálogo de winget.
# Ajusta este Id si tu winget muestra otro:
#   winget search dtc
Install-PackageIfMissing -Id "DTC.DTC" -Name "Device Tree Compiler"

# 5) Visual Studio Code (Id habitual: Microsoft.VisualStudioCode)
Install-PackageIfMissing -Id "Microsoft.VisualStudioCode" -Name "Visual Studio Code"

Write-Host "`n=== Proceso terminado ==="
