@echo off
chcp 65001 >nul
REM VideoTranscribe — Windows 一键启动脚本
REM 用法：双击运行，或 run.bat --input "video.mp4"

set "SCRIPT_DIR=%~dp0"

REM 自动加载 Gemini API Key
if exist "%USERPROFILE%\.shared-skills\api-registry\.env" (
    for /f "tokens=2 delims==" %%a in ('findstr "GEMINI_API_KEY" "%USERPROFILE%\.shared-skills\api-registry\.env"') do (
        set "GEMINI_API_KEY=%%a"
    )
)

REM 检测 Python
set "PYTHON="
where python >nul 2>&1 && set "PYTHON=python"
where python3 >nul 2>&1 && set "PYTHON=python3"
if "%PYTHON%"=="" (
    echo ❌ 未找到 Python，请先安装：https://www.python.org/downloads/
    pause
    exit /b 1
)

REM 运行
%PYTHON% "%SCRIPT_DIR%Tools\transcribe.py" %*
pause
