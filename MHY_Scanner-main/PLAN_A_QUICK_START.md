# 🚀 方案 A：快速打包 (GitHub Actions)

**预计时间**: 20-30 分钟  
**难度**: ⭐ 简单  
**所需**: GitHub 账号 (无需安装工具)

---

## ✅ 本方案的优势

- ✅ **完全免费** - GitHub Actions 免费
- ✅ **自动化** - 云端自动编译
- ✅ **快速** - 20 分钟完成
- ✅ **无需本地工具** - 无需安装 VS2022, Qt, CMake
- ✅ **省空间** - 无需 22GB 本地空间

---

## 📋 前置检查

- ✅ 有 GitHub 账号 (没有的话免费注册)
- ✅ 本地已修复的源代码 (`C:\Users\zhezhi\Desktop\MHY_Scanner-main`)
- ✅ 安装了 Git (检查: `git --version`)

---

## 🎯 分步操作

### 📍 第 1 步: Fork 项目到你的 GitHub (2 分钟)

1. **打开浏览器**
   ```
   https://github.com/Theresa-0328/MHY_Scanner
   ```

2. **点击右上角 Fork 按钮**
   - 这会在你的 GitHub 账号下创建一个副本

3. **Fork 完成后**
   - 你的项目链接将是: `https://github.com/你的用户名/MHY_Scanner`

---

### 📍 第 2 步: 检查本地 Git 配置 (2 分钟)

在 PowerShell 中运行:

```powershell
# 检查 Git 是否安装
git --version

# 查看 Git 配置
git config --global user.name
git config --global user.email
```

如果没有配置，设置一下:
```powershell
git config --global user.name "你的名字"
git config --global user.email "你的邮箱"
```

---

### 📍 第 3 步: 上传修改的代码到 GitHub (3 分钟)

在项目目录打开 PowerShell:

```powershell
# 进入项目目录
cd C:\Users\zhezhi\Desktop\MHY_Scanner-main

# 初始化 git (如果还没有)
git init

# 添加你的 GitHub 仓库作为远程源
# 🔴 重要: 将 "你的用户名" 替换为你的 GitHub 用户名!
git remote add origin https://github.com/你的用户名/MHY_Scanner.git

# 添加所有修改的文件
git add .

# 提交修改
git commit -m "修复屏幕扫码、直播流扫码和内存泄漏问题"

# 上传到 GitHub
git push -u origin main
```

**如果遇到 "fatal: 'origin' already exists"**:
```powershell
# 移除旧的 remote
git remote remove origin

# 重新添加
git remote add origin https://github.com/你的用户名/MHY_Scanner.git
```

---

### 📍 第 4 步: 启用 GitHub Actions (1 分钟)

1. **访问你的 Fork 项目**
   ```
   https://github.com/你的用户名/MHY_Scanner
   ```

2. **点击 "Actions" 标签**

3. **点击 "I understand my workflows, go ahead and enable them"**
   - (如果没有这个提示，说明已经启用了)

---

### 📍 第 5 步: 等待自动编译 (15 分钟)

1. **打开 Actions 标签**
   ```
   https://github.com/你的用户名/MHY_Scanner/actions
   ```

2. **查看编译进度**
   - 应该能看到一个 "Build for Windows" 或类似的工作流
   - 黄色圆点 = 运行中
   - 绿色对号 = 编译成功
   - 红色 ✗ = 编译失败

3. **等待 15-20 分钟直到完成**

---

### 📍 第 6 步: 下载编译结果 (2 分钟)

1. **编译完成后，点击 Actions 中的最新工作流**

2. **向下滚动找 "Artifacts" 部分**

3. **下载名为 `MHY_Scanner_Release` 的文件**
   - 这是一个 .zip 文件
   - 大小约 200-300 MB

4. **保存到电脑上**

---

### 📍 第 7 步: 提取 exe 到输出文件夹 (2 分钟)

```powershell
# 假设你下载的文件是 MHY_Scanner_Release.zip

# 解压到临时位置
Expand-Archive -Path "C:\Users\zhezhi\Downloads\MHY_Scanner_Release.zip" `
    -DestinationPath "C:\Users\zhezhi\Desktop\1"

# 验证 exe
ls "C:\Users\zhezhi\Desktop\1\MHY_Scanner.exe"
```

✅ **完成！exe 已在 `C:\Users\zhezhi\Desktop\1` 文件夹**

---

## 🎉 验证编译结果

```powershell
# 检查 exe 是否存在
Test-Path "C:\Users\zhezhi\Desktop\1\MHY_Scanner.exe"

# 检查文件大小
(Get-Item "C:\Users\zhezhi\Desktop\1\MHY_Scanner.exe").Length / 1MB

# 查看文件夹内容
ls "C:\Users\zhezhi\Desktop\1" -Recurse | Select-Object Name, Length
```

---

## 🚀 运行程序

```powershell
# 直接运行
C:\Users\zhezhi\Desktop\1\MHY_Scanner.exe

# 或者双击文件夹中的 MHY_Scanner.exe
```

---

## 📦 创建可分发的包

```powershell
# 创建 ZIP 包用于分发
Compress-Archive -Path "C:\Users\zhezhi\Desktop\1\*" `
    -DestinationPath "C:\Users\zhezhi\Desktop\MHY_Scanner_v1.1.15.zip"

# 这个 ZIP 文件就可以发给别人了
# 他们解压后可以直接运行 exe，无需任何依赖
```

---

## ⚠️ 常见问题

### Q1: Git 命令不能用?
**答**: 安装 Git for Windows
```powershell
winget install Git.Git
```

### Q2: GitHub 上传不了代码?
**答**: 检查网络和 GitHub 登录状态
```powershell
# 测试 GitHub 连接
git ls-remote https://github.com/你的用户名/MHY_Scanner.git
```

### Q3: Actions 编译失败?
**答**: 
1. 检查项目是否正确 Fork
2. 查看 Actions 的错误日志
3. 确保所有文件都上传了
4. 尝试手动运行 workflow (Actions 页面右侧的 "Run workflow")

### Q4: 下载的 zip 解压出来没有 exe?
**答**: 
- 检查 zip 文件大小是否 > 100 MB
- 确保解压到正确的路径
- 尝试用 7-Zip 或 WinRAR 重新解压

### Q5: exe 运行时出错?
**答**: 
- 确保解压的文件夹包含所有 DLL 和资源
- 查看 ScanModel 文件夹是否存在
- 检查权限设置

---

## 📝 总结步骤

| 步骤 | 内容 | 时间 |
|------|------|------|
| 1 | Fork 项目 | 2 分钟 |
| 2 | 配置 Git | 2 分钟 |
| 3 | 上传代码 | 3 分钟 |
| 4 | 启用 Actions | 1 分钟 |
| 5 | 等待编译 | 15 分钟 |
| 6 | 下载结果 | 2 分钟 |
| 7 | 提取到输出 | 2 分钟 |
| **总计** | | **27 分钟** |

---

## ✨ 完成标志

✅ `C:\Users\zhezhi\Desktop\1\MHY_Scanner.exe` 已生成  
✅ 所有依赖 DLL 已复制  
✅ ScanModel 资源已包含  
✅ 程序可以运行  
✅ 可以打包分发  

---

## 🎁 你现在拥有

- ✅ 修复了所有 bug 的源代码
- ✅ 通过 GitHub Actions 自动编译的 exe
- ✅ 可以直接运行的程序
- ✅ 可以分发给他人的完整包

---

## 🚀 现在就开始!

```powershell
# 打开 PowerShell，进入项目目录
cd C:\Users\zhezhi\Desktop\MHY_Scanner-main

# 然后按照上面的 7 个步骤操作
# 大约 30 分钟后，exe 就会在 Desktop\1 文件夹里!
```

---

**祝编译成功！** 🎉

如有问题，查看上面的 FAQ 部分。
