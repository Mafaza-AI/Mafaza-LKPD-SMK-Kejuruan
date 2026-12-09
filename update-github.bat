@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title Update Generator LKPD ke GitHub (repository yang sudah ada)
echo ============================================================
echo  Update Generator LKPD SLB dan Kesetaraan ke GitHub Pages
echo  (untuk repository yang SUDAH ada, file lama akan ditimpa)
echo ============================================================
echo.

where git >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Git belum terpasang. Unduh di https://git-scm.com/download/win
  pause
  exit /b 1
)
if not exist "index.template.html" (
  echo [ERROR] File index.template.html tidak ada di folder ini.
  pause
  exit /b 1
)

set "SU="
set "SR="
if exist "github-target.txt" for /f "usebackq tokens=1,2 delims=," %%A in ("github-target.txt") do (set "SU=%%A" & set "SR=%%B")

set "GHUSER="
if defined SU (set /p GHUSER=Username GitHub [%SU%]: ) else set /p GHUSER=Username GitHub: 
if "%GHUSER%"=="" set "GHUSER=%SU%"
if "%GHUSER%"=="" (
  echo Username tidak boleh kosong.
  pause
  exit /b 1
)
set "REPO="
if defined SR (set /p REPO=Nama repository yang sudah ada [%SR%]: ) else set /p REPO=Nama repository yang sudah ada: 
if "%REPO%"=="" set "REPO=%SR%"
if "%REPO%"=="" (
  echo Nama repository tidak boleh kosong.
  pause
  exit /b 1
)

set "GN="
for /f "delims=" %%A in ('git config user.name 2^>nul') do set "GN=%%A"
if "%GN%"=="" (
  set /p GN=Nama untuk git commit: 
  git config --global user.name "%GN%"
)
set "GE="
for /f "delims=" %%A in ('git config user.email 2^>nul') do set "GE=%%A"
if "%GE%"=="" (
  set /p GE=Email GitHub kamu: 
  git config --global user.email "%GE%"
)

set "SITE=https://%GHUSER%.github.io/%REPO%/"
if /i "%REPO%"=="%GHUSER%.github.io" set "SITE=https://%GHUSER%.github.io/"
set "WORK=%TEMP%\lkpd-update-%RANDOM%"

echo.
echo [1/4] Mengunduh repository https://github.com/%GHUSER%/%REPO%.git ...
git clone "https://github.com/%GHUSER%/%REPO%.git" "%WORK%"
if errorlevel 1 (
  echo.
  echo [ERROR] Repository tidak bisa diunduh. Periksa username, nama repository, dan login GitHub kamu.
  pause
  exit /b 1
)

echo [2/4] Menyalin file baru dan menyiapkan index.html ...
copy /y "index.template.html" "%WORK%\" >nul
powershell -NoProfile -Command "$t=[IO.File]::ReadAllText('index.template.html');$t=$t.Replace('__SITE_URL__','%SITE%');[IO.File]::WriteAllText('%WORK%\index.html',$t,(New-Object Text.UTF8Encoding($false)))"
if errorlevel 1 (
  echo [ERROR] Gagal menyiapkan index.html lewat PowerShell.
  rmdir /s /q "%WORK%"
  pause
  exit /b 1
)
for %%F in (Mafaza_GP.png .nojekyll README.txt deploy-github.bat update-github.bat) do if exist "%%F" copy /y "%%F" "%WORK%\" >nul
if not exist "Mafaza_GP.png" echo [PERINGATAN] Mafaza_GP.png tidak ada di folder ini, logo di GitHub tidak diperbarui.

echo [3/4] Membuat commit ...
pushd "%WORK%"
git add -A
git diff --cached --quiet
if not errorlevel 1 (
  echo.
  echo Tidak ada perubahan: isi repository sudah sama dengan file di folder ini.
  popd
  rmdir /s /q "%WORK%"
  pause
  exit /b 0
)
git commit -m "Update generator LKPD SLB dan Pendidikan Kesetaraan"

echo [4/4] Mengirim ke GitHub ...
git push
if errorlevel 1 (
  echo.
  echo [ERROR] Push gagal. Periksa login GitHub kamu atau hak akses ke repository.
  popd
  echo File sementara disimpan di: %WORK%
  pause
  exit /b 1
)
popd
rmdir /s /q "%WORK%"
>"github-target.txt" echo %GHUSER%,%REPO%

echo.
echo ============================================================
echo  Selesai. Alamat situs (diperbarui dalam 1-3 menit):
echo  %SITE%
echo ============================================================
echo.
echo Jika tampilan belum berubah, tekan Ctrl+F5 di browser.
echo Pratinjau WhatsApp tersimpan lama: kirim link dengan tambahan ?v=3
pause
endlocal
