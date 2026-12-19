@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ==========================================
echo   本地语音输入 - 退出
echo ==========================================
echo.

echo 正在通知语音输入退出...
echo. > exit.flag

for /l %%i in (1,1,8) do (
  if not exist exit.flag goto done
  ping -n 2 127.0.0.1 >nul
)

del exit.flag >nul 2>&1
echo 语音输入当前没有在运行，不需要退出。
echo.
pause
exit /b 1

:done
echo.
echo 语音输入已退出。
echo   鼠标侧键已恢复原来的功能。
echo   想再次使用时，双击 start_voice.vbs。
echo.
pause
exit /b 0
