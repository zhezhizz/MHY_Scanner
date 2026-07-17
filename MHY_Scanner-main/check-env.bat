@echo off
REM MHY_Scanner 编译环境检查工具

setlocal enabledelayedexpansion

echo.
echo =========================================================================
echo   MHY_Scanner 编译环境检查
echo =========================================================================
echo.

REM 检查 CMake
echo [检查] CMake 3.26+
cmake --version >nul 2>&1
if errorlevel 1 (
    echo  [✗] CMake 未找到
    echo  下载: https://cmake.org/download/
) else (
    echo  [✓] CMake 已安装
    cmake --version | find "version" | for /f "tokens=3" %%i in ('more') do echo  版本: %%i
)

REM 检查 Visual Studio
echo.
echo [检查] Visual Studio 2022
if exist "C:\Program Files\Microsoft Visual Studio\2022\Community" (
    echo  [✓] Visual Studio 2022 已安装
) else (
    echo  [✗] Visual Studio 2022 未找到
    echo  下载: https://visualstudio.microsoft.com/vs/
)

REM 检查 Qt6
echo.
echo [检查] Qt 6.8.0
if exist "C:\Qt\6.8.0\msvc2022_64\bin\Qt6Core.dll" (
    echo  [✓] Qt 6.8.0 已安装 (位置: C:\Qt\6.8.0\msvc2022_64)
) else if exist "C:\Qt\6.7.0\msvc2022_64\bin\Qt6Core.dll" (
    echo  [✓] Qt 6.7.0 已安装 (位置: C:\Qt\6.7.0\msvc2022_64)
) else (
    echo  [✗] Qt 未找到
    echo  下载: https://www.qt.io/download
)

REM 检查 vcpkg
echo.
echo [检查] vcpkg
if exist "C:\vcpkg\vcpkg.exe" (
    echo  [✓] vcpkg 已安装 (位置: C:\vcpkg)
) else if exist "%USERPROFILE%\vcpkg\vcpkg.exe" (
    echo  [✓] vcpkg 已安装 (位置: %USERPROFILE%\vcpkg)
) else (
    echo  [✗] vcpkg 未找到
    echo  克隆: git clone https://github.com/Microsoft/vcpkg.git C:\vcpkg
    echo  初始化: C:\vcpkg\bootstrap-vcpkg.bat
)

echo.
echo =========================================================================
echo   编译工具检查完成
echo =========================================================================
echo.
echo [下一步]
echo 如果所有工具都已安装，运行编译脚本:
echo.
echo   cd C:\Users\zhezhi\Desktop\MHY_Scanner-main
echo   build.ps1
echo.
echo =========================================================================
echo.

pause
