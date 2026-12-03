@echo off
setlocal
cd /d "%~dp0"
if not exist "Beltran_advmobprog\pubspec.yaml" (
  echo Project not found. First run this exact command in this folder:
  echo flutter create Beltran_advmobprog
  pause
  exit /b 1
)
copy /Y "app_source\lib\main.dart" "Beltran_advmobprog\lib\main.dart" >nul
copy /Y "app_source\pubspec.yaml" "Beltran_advmobprog\pubspec.yaml" >nul
cd "Beltran_advmobprog"
flutter pub get
if errorlevel 1 (
  echo flutter pub get failed. Check your Flutter installation and internet connection.
  pause
  exit /b 1
)
echo Setup complete. Run: flutter run
pause
