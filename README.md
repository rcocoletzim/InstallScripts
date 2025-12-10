# Instalación de herramientas de desarrollo con Winget

Este proyecto incluye un script de PowerShell para instalar y/o verificar la instalación de las siguientes herramientas usando **winget**:

- **Python 3.12** (`Python.Python.3.12`)
- **CMake** (`Kitware.CMake`)
- **7-Zip** (`7zip.7zip`)
- **Device Tree Compiler (DTC)** (`DTC.DTC`*)  
- **Visual Studio Code** (`Microsoft.VisualStudioCode`)

> \* El identificador de DTC puede variar o no existir en tu catálogo de winget. Revisa la sección de _Personalización_.

---

## Requisitos previos

1. **Windows 10/11** con acceso a PowerShell.
2. **Winget** instalado y disponible en la terminal.
3. Permisos para ejecutar scripts en PowerShell.
4. Idealmente, ejecutar la instalación desde una **sesión de PowerShell con privilegios de administrador**.

---

## Contenido

- `install-dev-tools.ps1`  
  Script de PowerShell que:
  - Verifica si cada herramienta está instalada.
  - Si no lo está, la instala mediante `winget`.

---

## Uso

### 1. Clonar o copiar este repositorio

Si lo tienes en un repositorio Git:

```powershell
git clone <URL_DE_TU_REPO>
cd <CARPETA_DEL_REPO>
