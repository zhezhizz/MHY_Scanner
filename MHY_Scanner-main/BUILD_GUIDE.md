# MHY_Scanner 编译和打包指南

## ⚠️ 前置需求

### 必须安装的工具

1. **Visual Studio 2022** (C++开发工具)
   - 下载: https://visualstudio.microsoft.com/vs/
   - 需要组件: MSVC, CMake Tools, Windows SDK
   
2. **Qt 6.8.0+**
   - 下载: https://www.qt.io/download
   - 或使用: `pip install aqt` + `aqt install-qt windows desktop 6.8.0 win64_msvc2022_64`

3. **CMake 3.26+**
   - 下载: https://cmake.org/download/
   - 或使用: `winget install Kitware.CMake`

4. **vcpkg** (依赖管理)
   - 克隆: `git clone https://github.com/Microsoft/vcpkg.git`
   - 初始化: `.\vcpkg\bootstrap-vcpkg.bat`

---

## 🔨 编译步骤

### 1. 设置环境变量

```powershell
# 设置 Qt6 路径
$env:Qt6_DIR = "C:\Qt\6.8.0\msvc2022_64"

# 设置 vcpkg 路径
$env:VCPKG_ROOT = "C:\vcpkg"
```

### 2. 配置项目

```powershell
cd C:\Users\zhezhi\Desktop\MHY_Scanner-main

cmake -B build `
  -DCMAKE_BUILD_TYPE=Release `
  -DCMAKE_TOOLCHAIN_FILE=$env:VCPKG_ROOT\scripts\buildsystems\vcpkg.cmake `
  -DVCPKG_TARGET_TRIPLET=x64-windows-static-md `
  -DUNIT_TESTS=OFF `
  -DDEV=OFF
```

### 3. 编译

```powershell
cmake --build build --config Release --parallel
```

### 4. 安装

```powershell
cmake --install build --config Release --prefix "C:\Users\zhezhi\Desktop\1"
```

---

## 📦 打包输出

编译成功后，exe 和依赖文件会自动安装到:
```
C:\Users\zhezhi\Desktop\1\
├── MHY_Scanner.exe
├── Qt6Core.dll
├── Qt6Widgets.dll
├── Qt6Gui.dll
├── plugins/
│   ├── platforms/
│   └── styles/
├── ScanModel/
│   ├── detect.caffemodel
│   ├── detect.prototxt
│   ├── sr.caffemodel
│   └── sr.prototxt
└── (其他依赖DLL)
```

---

## 🚀 快速打包脚本

### Windows PowerShell 脚本 (build.ps1)

```powershell
# 设置变量
$ProjectDir = "C:\Users\zhezhi\Desktop\MHY_Scanner-main"
$BuildDir = "$ProjectDir\build"
$InstallDir = "C:\Users\zhezhi\Desktop\1"
$Qt6Dir = "C:\Qt\6.8.0\msvc2022_64"
$VcpkgRoot = "C:\vcpkg"

Write-Host "═════════════════════════════════════════"
Write-Host "  MHY_Scanner 编译和打包脚本"
Write-Host "═════════════════════════════════════════" -ForegroundColor Cyan

# 1. 清理旧构建
Write-Host "`n[1/4] 清理旧构建..." -ForegroundColor Yellow
if (Test-Path $BuildDir) { Remove-Item $BuildDir -Recurse -Force }

# 2. 配置
Write-Host "`n[2/4] 配置 CMake..." -ForegroundColor Yellow
$env:Qt6_DIR = $Qt6Dir
$env:VCPKG_ROOT = $VcpkgRoot

cmake -B $BuildDir `
  -DCMAKE_BUILD_TYPE=Release `
  -DCMAKE_TOOLCHAIN_FILE="$VcpkgRoot\scripts\buildsystems\vcpkg.cmake" `
  -DVCPKG_TARGET_TRIPLET=x64-windows-static-md `
  -DUNIT_TESTS=OFF `
  -DDEV=OFF

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ CMake 配置失败!" -ForegroundColor Red
    exit 1
}

# 3. 编译
Write-Host "`n[3/4] 编译项目..." -ForegroundColor Yellow
cmake --build $BuildDir --config Release --parallel

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ 编译失败!" -ForegroundColor Red
    exit 1
}

# 4. 安装
Write-Host "`n[4/4] 安装到输出目录..." -ForegroundColor Yellow
cmake --install $BuildDir --config Release --prefix $InstallDir

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ 安装失败!" -ForegroundColor Red
    exit 1
}

Write-Host "`n✅ 编译和打包完成!" -ForegroundColor Green
Write-Host "输出目录: $InstallDir" -ForegroundColor Green
Write-Host "可执行文件: $InstallDir\MHY_Scanner.exe" -ForegroundColor Green
```

### 使用脚本

```powershell
# 在 PowerShell 中运行
cd C:\Users\zhezhi\Desktop\MHY_Scanner-main
.\build.ps1
```

---

## 🐛 常见问题

### Q1: CMake 找不到 Qt6
**解决方案**: 设置 Qt6_DIR 环境变量
```powershell
$env:Qt6_DIR = "C:\Qt\6.8.0\msvc2022_64"
```

### Q2: vcpkg 依赖安装失败
**解决方案**: 运行 vcpkg 更新
```powershell
cd $env:VCPKG_ROOT
git pull
.\vcpkg update
```

### Q3: 编译出现 LNK2019 错误
**解决方案**: 确保 VCPKG_TARGET_TRIPLET 正确
```
x64-windows-static-md  # 静态运行库 + 动态CRT
x64-windows           # 所有动态链接
```

### Q4: 找不到 FFmpeg
**解决方案**: vcpkg 会自动下载，如果缓存问题运行:
```powershell
.\vcpkg remove ffmpeg:x64-windows-static-md
.\vcpkg install ffmpeg:x64-windows-static-md
```

---

## 📋 完整编译清单

- [ ] 安装 Visual Studio 2022
- [ ] 安装 Qt 6.8.0+
- [ ] 安装 CMake 3.26+
- [ ] 安装/配置 vcpkg
- [ ] 设置环境变量
- [ ] 运行编译脚本
- [ ] 验证 exe 和 DLL
- [ ] 检查 ScanModel 目录

---

## ✅ 验证打包结果

编译完成后，验证输出目录:

```powershell
dir "C:\Users\zhezhi\Desktop\1"

# 应该包含:
# - MHY_Scanner.exe
# - 所有 .dll 文件
# - ScanModel/ 目录 (包含 .caffemodel 和 .prototxt)
# - plugins/ 目录 (Qt 插件)
```

---

## 🎯 下一步

1. **在目标电脑上部署**: 
   - 复制整个 `C:\Users\zhezhi\Desktop\1` 目录
   - 或创建安装程序 (使用 NSIS/WiX)

2. **测试运行**:
   - 双击 MHY_Scanner.exe
   - 测试屏幕扫描功能
   - 测试直播流扫码功能

3. **分发**:
   - 创建 ZIP 文件
   - 上传到 GitHub Releases
   - 或使用安装程序

---

## 📞 需要帮助?

- 查看项目 README.md
- 检查 .github/workflows/windows-build.yml (CI/CD 配置参考)
- 查看编译错误日志
