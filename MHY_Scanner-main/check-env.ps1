# MHY_Scanner 环境检查和工具安装助手

param(
    [switch]$AutoInstall = $false
)

function Write-Header {
    Write-Host ""
    Write-Host ("=" * 70) -ForegroundColor Cyan
    Write-Host "  MHY_Scanner 编译环境检查工具" -ForegroundColor Cyan
    Write-Host ("=" * 70) -ForegroundColor Cyan
}

function Write-Section {
    param([string]$Title)
    Write-Host ""
    Write-Host "► $Title" -ForegroundColor Yellow
    Write-Host ("-" * 70)
}

function Check-Tool {
    param(
        [string]$Name,
        [string]$TestCommand,
        [string]$InstallUrl,
        [string]$InstallCmd = ""
    )
    
    Write-Host "  检查 $Name..." -NoNewline
    
    try {
        $result = Invoke-Expression $TestCommand -ErrorAction SilentlyContinue
        if ($LASTEXITCODE -eq 0 -or $null -ne $result) {
            Write-Host " ✓" -ForegroundColor Green
            return $true
        }
    }
    catch { }
    
    Write-Host " ✗" -ForegroundColor Red
    Write-Host "    📥 下载地址: $InstallUrl" -ForegroundColor Cyan
    if ($InstallCmd) {
        Write-Host "    💻 或运行命令: $InstallCmd" -ForegroundColor Gray
    }
    return $false
}

function Check-Directory {
    param(
        [string]$Name,
        [string]$Path,
        [string]$SetEnv = ""
    )
    
    Write-Host "  检查 $Name..." -NoNewline
    
    if (Test-Path $Path) {
        Write-Host " ✓" -ForegroundColor Green
        Write-Host "    位置: $Path" -ForegroundColor Gray
        if ($SetEnv) {
            Write-Host "    环境变量: `$env:$SetEnv = '$Path'" -ForegroundColor Gray
        }
        return $true
    }
    else {
        Write-Host " ✗" -ForegroundColor Red
        if ($SetEnv) {
            Write-Host "    需要设置: `$env:$SetEnv" -ForegroundColor Cyan
        }
        return $false
    }
}

# ==================== 主程序 ====================

Write-Header

Write-Section "1. 系统信息"
Write-Host "  操作系统: $(Get-ComputerInfo -Property WindowsVersion).WindowsVersion"
Write-Host "  PowerShell 版本: $($PSVersionTable.PSVersion.Major).$($PSVersionTable.PSVersion.Minor)"

Write-Section "2. 编译工具检查"

$cmake_ok = Check-Tool `
    "CMake 3.26+" `
    "cmake --version" `
    "https://cmake.org/download/" `
    "winget install Kitware.CMake"

$msbuild_ok = Check-Directory `
    "Visual Studio 2022" `
    "C:\Program Files\Microsoft Visual Studio\2022\Community" `
    ""

$python_ok = Check-Tool `
    "Python 3.8+" `
    "python --version" `
    "https://www.python.org/downloads/" `
    "winget install Python.Python.3.11"

Write-Section "3. 编程环境检查"

# 检查 vcpkg
$vcpkg_paths = @(
    "C:\vcpkg",
    "$env:USERPROFILE\vcpkg",
    "D:\vcpkg"
)

$vcpkg_found = $false
$vcpkg_path = ""
foreach ($path in $vcpkg_paths) {
    if (Test-Path "$path\vcpkg.exe") {
        Write-Host "  检查 vcpkg..." -NoNewline
        Write-Host " ✓" -ForegroundColor Green
        Write-Host "    位置: $path" -ForegroundColor Gray
        $vcpkg_found = $true
        $vcpkg_path = $path
        break
    }
}

if (-not $vcpkg_found) {
    Write-Host "  检查 vcpkg..." -NoNewline
    Write-Host " ✗" -ForegroundColor Red
    Write-Host "    📥 克隆: git clone https://github.com/Microsoft/vcpkg.git C:\vcpkg" -ForegroundColor Cyan
    Write-Host "    💻 初始化: C:\vcpkg\bootstrap-vcpkg.bat" -ForegroundColor Gray
}

# 检查 Qt6
$qt_root = $null
$qt_paths = @(
    "C:\Qt\6.8.0\msvc2022_64",
    "C:\Qt\6.7.0\msvc2022_64",
    "$env:USERPROFILE\Qt\6.8.0\msvc2022_64"
)

foreach ($path in $qt_paths) {
    if (Test-Path "$path\bin\Qt6Core.dll") {
        Write-Host "  检查 Qt 6..." -NoNewline
        Write-Host " ✓" -ForegroundColor Green
        Write-Host "    位置: $path" -ForegroundColor Gray
        $qt_root = $path
        break
    }
}

if (-not $qt_root) {
    Write-Host "  检查 Qt 6..." -NoNewline
    Write-Host " ✗" -ForegroundColor Red
    Write-Host "    📥 下载: https://www.qt.io/download" -ForegroundColor Cyan
    Write-Host "    💻 或运行: pip install aqt && aqt install-qt windows desktop 6.8.0 win64_msvc2022_64" -ForegroundColor Gray
}

Write-Section "4. 环境变量配置"

if ($cmake_ok -and $msbuild_ok -and $vcpkg_found -and $qt_root) {
    Write-Host "  ✓ 所有工具已安装" -ForegroundColor Green
    Write-Host ""
    Write-Host "  在 PowerShell 中运行编译脚本:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host '    $env:Qt6_DIR = "' $qt_root '"' -ForegroundColor Gray
    Write-Host '    $env:VCPKG_ROOT = "' $vcpkg_path '"' -ForegroundColor Gray
    Write-Host "    cd C:\Users\zhezhi\Desktop\MHY_Scanner-main" -ForegroundColor Gray
    Write-Host "    .\build.ps1" -ForegroundColor Gray
}
else {
    Write-Host "  ⚠ 缺少必要的工具，需要先安装:" -ForegroundColor Yellow
    Write-Host ""
    if (-not $cmake_ok) { Write-Host "    • CMake 3.26+" -ForegroundColor Red }
    if (-not $msbuild_ok) { Write-Host "    • Visual Studio 2022 with C++ Tools" -ForegroundColor Red }
    if (-not $vcpkg_found) { Write-Host "    • vcpkg" -ForegroundColor Red }
    if (-not $qt_root) { Write-Host "    • Qt 6.8.0+" -ForegroundColor Red }
}

Write-Section "5. 快速安装命令"

Write-Host "  如果你有 winget 和 git 已安装:" -ForegroundColor Cyan
Write-Host ""
Write-Host "    # 1. 安装 CMake"
Write-Host "    winget install Kitware.CMake"
Write-Host ""
Write-Host "    # 2. 克隆 vcpkg"
Write-Host "    git clone https://github.com/Microsoft/vcpkg.git C:\vcpkg"
Write-Host "    C:\vcpkg\bootstrap-vcpkg.bat"
Write-Host ""
Write-Host "    # 3. 安装 Qt6 (使用 aqt)"
Write-Host "    pip install aqt"
Write-Host "    aqt install-qt windows desktop 6.8.0 win64_msvc2022_64"
Write-Host ""

Write-Section "6. 编译和打包"

Write-Host "  所有工具安装完后:" -ForegroundColor Cyan
Write-Host ""
Write-Host "    1. 打开 PowerShell"
Write-Host "    2. 设置环境变量"
Write-Host "    3. 运行编译脚本:"
Write-Host ""
Write-Host "       cd C:\Users\zhezhi\Desktop\MHY_Scanner-main" -ForegroundColor Gray
Write-Host "       .\build.ps1" -ForegroundColor Gray
Write-Host ""
Write-Host "  编译成功后，exe 将在以下位置:" -ForegroundColor Green
Write-Host "    C:\Users\zhezhi\Desktop\1\MHY_Scanner.exe" -ForegroundColor Green
Write-Host ""

Write-Host ("=" * 70) -ForegroundColor Cyan
