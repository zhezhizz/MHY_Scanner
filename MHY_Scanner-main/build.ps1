# MHY_Scanner 自动编译和打包脚本
# 需要先安装: Visual Studio 2022, Qt 6.8.0, CMake 3.26+, vcpkg

param(
    [string]$Qt6Dir = "C:\Qt\6.8.0\msvc2022_64",
    [string]$VcpkgRoot = "C:\vcpkg",
    [string]$OutputDir = "C:\Users\zhezhi\Desktop\1"
)

# ==================== 配置 ====================
$ProjectDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$BuildDir = "$ProjectDir\build"
$InstallPrefix = $OutputDir

# ==================== 函数 ====================
function Write-Section {
    param([string]$Text)
    Write-Host "`n" + ("=" * 60) -ForegroundColor Cyan
    Write-Host "  $Text" -ForegroundColor Cyan
    Write-Host ("=" * 60) -ForegroundColor Cyan
}

function Write-Info {
    param([string]$Text)
    Write-Host "[INFO] $Text" -ForegroundColor Blue
}

function Write-Success {
    param([string]$Text)
    Write-Host "[✓] $Text" -ForegroundColor Green
}

function Write-Warning {
    param([string]$Text)
    Write-Host "[⚠] $Text" -ForegroundColor Yellow
}

function Write-Error {
    param([string]$Text)
    Write-Host "[✗] $Text" -ForegroundColor Red
}

function Test-Tool {
    param([string]$Name, [string]$Command)
    try {
        $output = & $Command --version 2>&1
        Write-Success "$Name 已安装"
        return $true
    }
    catch {
        Write-Error "$Name 未找到"
        return $false
    }
}

# ==================== 验证环境 ====================
Write-Section "环境检查"

Write-Info "检查必需工具..."
$toolsOk = $true

if (-not (Test-Tool "CMake" "cmake")) { $toolsOk = $false }
if (-not (Test-Path $Qt6Dir)) {
    Write-Error "Qt6 目录不存在: $Qt6Dir"
    $toolsOk = $false
}
if (-not (Test-Path $VcpkgRoot)) {
    Write-Error "vcpkg 目录不存在: $VcpkgRoot"
    $toolsOk = $false
}

if (-not $toolsOk) {
    Write-Error "环境检查失败，请安装缺少的工具"
    exit 1
}

Write-Success "所有工具已就绪"

# ==================== 清理 ====================
Write-Section "清理旧构建"

if (Test-Path $BuildDir) {
    Write-Info "删除旧构建目录: $BuildDir"
    Remove-Item $BuildDir -Recurse -Force -ErrorAction SilentlyContinue
    Write-Success "清理完成"
}

if (Test-Path $InstallPrefix) {
    Write-Warning "输出目录已存在，将覆盖"
}

# ==================== 配置 ====================
Write-Section "CMake 配置"

Write-Info "项目目录: $ProjectDir"
Write-Info "构建目录: $BuildDir"
Write-Info "安装目录: $InstallPrefix"
Write-Info "Qt6 目录: $Qt6Dir"
Write-Info "vcpkg 路径: $VcpkgRoot"

$env:Qt6_DIR = $Qt6Dir
$env:VCPKG_ROOT = $VcpkgRoot

cd $ProjectDir

Write-Info "运行 CMake 配置..."
cmake -B $BuildDir `
    -G "Visual Studio 17 2022" `
    -A x64 `
    -DCMAKE_BUILD_TYPE=Release `
    -DCMAKE_TOOLCHAIN_FILE="$VcpkgRoot\scripts\buildsystems\vcpkg.cmake" `
    -DVCPKG_TARGET_TRIPLET=x64-windows-static-md `
    -DUNIT_TESTS=OFF `
    -DDEV=OFF

if ($LASTEXITCODE -ne 0) {
    Write-Error "CMake 配置失败"
    exit 1
}
Write-Success "CMake 配置完成"

# ==================== 编译 ====================
Write-Section "编译项目"

Write-Info "开始编译 (Release 配置)..."
cmake --build $BuildDir --config Release --parallel

if ($LASTEXITCODE -ne 0) {
    Write-Error "编译失败"
    exit 1
}
Write-Success "编译完成"

# ==================== 安装 ====================
Write-Section "安装文件"

Write-Info "安装到: $InstallPrefix"
cmake --install $BuildDir --config Release --prefix $InstallPrefix

if ($LASTEXITCODE -ne 0) {
    Write-Error "安装失败"
    exit 1
}
Write-Success "安装完成"

# ==================== 验证 ====================
Write-Section "验证输出"

$exePath = "$InstallPrefix\MHY_Scanner.exe"
if (Test-Path $exePath) {
    Write-Success "可执行文件: $exePath"
    $exeSize = (Get-Item $exePath).Length / 1MB
    Write-Info "文件大小: $([Math]::Round($exeSize, 2)) MB"
}
else {
    Write-Error "可执行文件未找到"
}

$dllCount = (Get-ChildItem "$InstallPrefix\*.dll" -ErrorAction SilentlyContinue).Count
Write-Info "DLL 文件数: $dllCount"

$modelDir = "$InstallPrefix\ScanModel"
if (Test-Path $modelDir) {
    $modelFiles = (Get-ChildItem $modelDir).Count
    Write-Success "ScanModel 文件数: $modelFiles"
}

# ==================== 最终报告 ====================
Write-Section "编译完成"

Write-Success "打包完成！"
Write-Host ""
Write-Host "输出位置: $InstallPrefix" -ForegroundColor Green
Write-Host "可执行文件: $exePath" -ForegroundColor Green
Write-Host ""
Write-Host "下一步:" -ForegroundColor Cyan
Write-Host "1. 测试运行: $exePath"
Write-Host "2. 如需部署，复制整个目录到目标位置"
Write-Host "3. 如需分发，创建 ZIP 文件或安装程序"
Write-Host ""

# 打开输出目录
Write-Info "打开输出目录..."
Start-Process explorer.exe $InstallPrefix
