# 📦 MHY_Scanner 编译打包完整指南

## 🔴 重要提示

**你的系统目前缺少编译工具**。要生成 exe，需要先安装以下工具：

---

## ⚠️ 系统要求

### 必须安装

1. **Visual Studio 2022** (含C++开发工具) - ~15 GB
2. **Qt 6.8.0+** (for Windows, MSVC2022) - ~5 GB  
3. **CMake 3.26+** - ~100 MB
4. **vcpkg** (依赖包管理器) - ~2 GB
5. **Git** (用于克隆 vcpkg) - ~300 MB

**总大小**: 约 ~22 GB
**安装时间**: 1-2 小时

---

## 📥 工具安装步骤

### 1️⃣ 安装 Visual Studio 2022

**下载**: https://visualstudio.microsoft.com/vs/

**安装时选择组件**:
- ✅ Desktop development with C++
- ✅ CMake tools for Windows
- ✅ Windows 10 SDK (or 11)

**或使用命令** (如果你有 winget):
```powershell
winget install Microsoft.VisualStudio.2022.Community
```

---

### 2️⃣ 安装 CMake

**下载**: https://cmake.org/download/

**或使用 winget**:
```powershell
winget install Kitware.CMake
```

---

### 3️⃣ 安装 Qt 6.8.0

**方法 A - 图形界面** (推荐):
1. 访问 https://www.qt.io/download
2. 下载 Qt Online Installer
3. 选择 Qt 6.8.0 → MSVC2022 64-bit
4. 安装到 `C:\Qt\6.8.0\msvc2022_64`

**方法 B - 命令行** (需要 Python):
```powershell
pip install aqt
aqt install-qt windows desktop 6.8.0 win64_msvc2022_64 -O C:\Qt
```

---

### 4️⃣ 安装 vcpkg

```powershell
# 克隆
git clone https://github.com/Microsoft/vcpkg.git C:\vcpkg

# 初始化
C:\vcpkg\bootstrap-vcpkg.bat
```

---

## 🔨 编译步骤

### 验证环境

安装完后，运行检查脚本:
```powershell
cd C:\Users\zhezhi\Desktop\MHY_Scanner-main
.\check-env.bat
```

所有工具都显示 ✓ 后才能继续。

---

### 编译

1. **打开 PowerShell 或 cmd**
2. **设置环境变量**:

```powershell
# 方法 1: 直接运行 (推荐)
cd C:\Users\zhezhi\Desktop\MHY_Scanner-main
.\build.ps1
```

或者**手动设置**:
```powershell
$env:Qt6_DIR = "C:\Qt\6.8.0\msvc2022_64"
$env:VCPKG_ROOT = "C:\vcpkg"
$env:Path += ";C:\Program Files\CMake\bin"

cd C:\Users\zhezhi\Desktop\MHY_Scanner-main
.\build.ps1
```

3. **等待编译完成** (30 分钟左右)

---

## ✅ 编译完成

成功后，输出在:
```
C:\Users\zhezhi\Desktop\1\
├── MHY_Scanner.exe
├── ScanModel/
│   ├── detect.caffemodel
│   ├── detect.prototxt
│   ├── sr.caffemodel
│   └── sr.prototxt
├── plugins/
│   ├── platforms/
│   │   ├── qwindows.dll
│   │   └── ...
│   └── styles/
│       └── qmodernwindowsstyle.dll
└── *.dll (Qt, FFmpeg, OpenCV 等)
```

---

## 🚀 使用

### 运行程序
```powershell
C:\Users\zhezhi\Desktop\1\MHY_Scanner.exe
```

### 打包分发

**创建 ZIP 包**:
```powershell
Compress-Archive -Path "C:\Users\zhezhi\Desktop\1\*" `
    -DestinationPath "C:\Users\zhezhi\Desktop\MHY_Scanner_v1.1.15.zip"
```

**分发给其他人**:
- 将 ZIP 包发给用户
- 用户解压即可运行 exe
- 无需在目标电脑安装 Visual Studio 或 Qt

---

## 🐛 常见问题

### Q1: 编译失败 "CMake not found"
**解决**: 
```powershell
$env:Path = "C:\Program Files\CMake\bin;" + $env:Path
cmake --version
```

### Q2: 找不到 Qt6
**解决**:
```powershell
$env:Qt6_DIR = "C:\Qt\6.8.0\msvc2022_64"
# 或使用实际的 Qt 安装路径
```

### Q3: vcpkg 依赖下载慢
**解决**: 
- 检查网络连接
- 或配置代理
- vcpkg 会缓存，第二次编译更快

### Q4: 编译出错 "cannot find vcpkg.cmake"
**解决**:
```powershell
$env:VCPKG_ROOT = "C:\vcpkg"
# 确保 C:\vcpkg\scripts\buildsystems\vcpkg.cmake 存在
```

### Q5: 编译时内存不足
**解决**: 
```powershell
# 使用单线程编译 (而不是 --parallel)
cmake --build build --config Release
```

---

## 📞 获取帮助

1. **检查日志**: 查看编译输出的错误信息
2. **GitHub Issues**: https://github.com/Theresa-0328/MHY_Scanner/issues
3. **项目文档**: `BUILD_GUIDE.md`

---

## 🎯 快速参考

| 步骤 | 命令 |
|------|------|
| 环境检查 | `.\check-env.bat` |
| 编译 | `.\build.ps1` |
| 清理 | `Remove-Item build -Recurse` |
| 输出位置 | `C:\Users\zhezhi\Desktop\1` |

---

## ✨ 完成！

编译后的 exe 在 `C:\Users\zhezhi\Desktop\1\MHY_Scanner.exe`

可以：
- ✅ 直接运行
- ✅ 复制到其他电脑
- ✅ 打包分发
- ✅ 创建快捷方式

祝编译顺利！🎉
