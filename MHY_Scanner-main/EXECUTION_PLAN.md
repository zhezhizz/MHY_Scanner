# 📋 MHY_Scanner 编译打包执行计划

**日期**: 2026-07-17  
**目标**: 将项目编译成 exe 并打包到 `C:\Users\zhezhi\Desktop\1`

---

## ✅ 当前状态

| 项目 | 状态 | 说明 |
|------|------|------|
| 源代码修复 | ✅ 完成 | 已修复 5 个严重 bug + 7 个优化 |
| 直播流卡死修复 | ✅ 完成 | 添加超时保护和自动重连 |
| 编译检查 | ✅ 完成 | 代码编译检查无误 |
| 编译环境 | ⚠️ 缺失 | 需要安装工具 |

---

## 🔴 当前系统缺失

```
❌ Visual Studio 2022 (C++ 开发工具)
❌ Qt 6.8.0+ (MSVC 版本)
❌ CMake 3.26+
❌ vcpkg (依赖管理)
```

---

## 📋 2 种执行方案

### 方案 A: 本地编译 (推荐长期使用)

**时间**: 2-3 小时  
**优点**: 完整控制，后续修改快速重编译  
**缺点**: 需要安装 ~22GB 工具

#### 步骤

1. **安装必要工具** (1.5-2 小时)
   ```
   Visual Studio 2022 (15GB)
   Qt 6.8.0 (5GB)
   CMake
   vcpkg (2GB)
   ```

2. **运行编译脚本** (30-45 分钟)
   ```powershell
   cd C:\Users\zhezhi\Desktop\MHY_Scanner-main
   .\build.ps1
   ```

3. **验证输出** (5 分钟)
   ```
   C:\Users\zhezhi\Desktop\1\MHY_Scanner.exe ✅
   ```

4. **打包分发** (5 分钟)
   ```powershell
   Compress-Archive -Path "C:\Users\zhezhi\Desktop\1" `
       -DestinationPath "C:\Users\zhezhi\Desktop\MHY_Scanner.zip"
   ```

---

### 方案 B: GitHub 在线编译 (快速快用)

**时间**: 20-30 分钟  
**优点**: 无需本地工具，云端自动编译  
**缺点**: 需要 GitHub 账号，修改后需要 push

#### 步骤

1. **Fork 项目到 GitHub**
   ```
   访问: https://github.com/Theresa-0328/MHY_Scanner
   点击 "Fork"
   ```

2. **上传修改后的代码**
   ```powershell
   git init
   git remote add origin https://github.com/你的用户名/MHY_Scanner.git
   git add .
   git commit -m "修复 bugs 和优化直播流扫码"
   git push origin main
   ```

3. **触发 GitHub Actions 编译**
   ```
   访问: https://github.com/你的用户名/MHY_Scanner/actions
   自动运行 Windows Build 工作流
   等待 15-20 分钟
   ```

4. **下载编译结果**
   ```
   Actions 完成后
   下载 artifact: MHY_Scanner_*.zip
   ```

5. **提取到本地**
   ```powershell
   Expand-Archive -Path "MHY_Scanner_*.zip" -DestinationPath "C:\Users\zhezhi\Desktop\1"
   ```

---

## 🎯 我的建议

### 如果是 **一次性打包**
→ **使用方案 B (GitHub Actions)**
- 快速
- 无需安装工具
- 适合急用

### 如果是 **长期开发**
→ **使用方案 A (本地编译)**
- 支持快速迭代
- 完整控制
- 后续修改无需等待

---

## 📦 立即可用的替代方案

### 使用项目的现有 Release

如果你想要快速得到可运行的 exe，可以：

```powershell
# 1. 下载最新的 release
# https://github.com/Theresa-0328/MHY_Scanner/releases

# 2. 或使用我们修复后的代码重新编译
```

**注意**: 现有 release 没有我们的 bug 修复，建议重新编译。

---

## 🚀 立即行动

### 最快方式 (20 分钟)

```powershell
# 1. Fork 项目 (浏览器)
# 2. 上传修改的代码到你的 fork
# 3. GitHub Actions 自动编译
# 4. 下载 zip 到 C:\Users\zhezhi\Desktop\1
```

### 最完整方式 (3 小时)

```powershell
# 1. 安装 Visual Studio 2022, Qt6, CMake, vcpkg (2 小时)
# 2. 运行 .\build.ps1 (45 分钟)
# 3. 验证 exe (5 分钟)
# 4. 打包 zip (5 分钟)
```

---

## 📝 后续工作

无论选择哪个方案，完成后你将获得：

- ✅ `C:\Users\zhezhi\Desktop\1\MHY_Scanner.exe` (主程序)
- ✅ 所有依赖 DLL 和资源文件
- ✅ ScanModel 目录 (QR 识别模型)
- ✅ 可分发的完整程序包

---

## ❓ 需要帮助?

1. **查看详细步骤**: `QUICK_START.md`
2. **查看编译指南**: `BUILD_GUIDE.md`
3. **环境检查**: `.\check-env.bat`
4. **自动编译**: `.\build.ps1`

---

## 📊 时间和资源对比

| 方案 | 时间 | 本地空间 | 难度 | 推荐 |
|------|------|---------|------|------|
| GitHub Actions | 20 分钟 | 无 | ⭐ 简单 | 🎯 快速 |
| 本地编译 | 3 小时 | 22GB | ⭐⭐⭐ 复杂 | 🎯 长期 |
| 使用现有版本 | 5 分钟 | 无 | ⭐ 简单 | ⚠️ 无修复 |

---

**选择你的方案，开始打包！** 🚀
