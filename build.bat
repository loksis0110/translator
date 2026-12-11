@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo.
echo === Сборка EN Translator ===
echo.
where python >nul 2>nul
if errorlevel 1 (
  echo Python не найден.
  echo Скачай его с https://www.python.org/downloads/ и при установке
  echo обязательно поставь галочку "Add python.exe to PATH". Потом запусти этот файл снова.
  pause
  exit /b 1
)
python -m pip install --upgrade pip
python -m pip install pyinstaller pystray pillow
if errorlevel 1 (
  echo Не удалось установить пакеты. Проверь интернет и попробуй ещё раз.
  pause
  exit /b 1
)
python -m PyInstaller --noconfirm --clean --onefile --windowed --name ENTranslator --icon icon.ico --add-data "icon.ico;." translator.py
if errorlevel 1 (
  echo Сборка не удалась, пришли мне текст ошибки выше.
  pause
  exit /b 1
)
echo.
echo Готово! Файл: dist\ENTranslator.exe
explorer dist
pause
