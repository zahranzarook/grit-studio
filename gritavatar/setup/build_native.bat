@echo off
setlocal
cd /d "%~dp0.."
if not exist backend\venv\Scripts\activate.bat ( echo [gritavatar] engine venv missing, run gritavatar.bat install & exit /b 1 )
call backend\venv\Scripts\activate.bat
where cargo >nul 2>nul || ( echo [gritavatar] Rust is required for the character module: install it from https://rustup.rs, then run gritavatar.bat install-native & exit /b 1 )
set "PROFILE=--release"
for %%A in (%*) do (
  if /i "%%A"=="--dev" (
    set "PROFILE="
  ) else (
    echo [gritavatar] error: the only option of install-native is --dev, not %%A 1>&2
    exit /b 1
  )
)
python -c "import maturin" 2>nul || pip install maturin==1.15.0 || exit /b 1
pushd native\favatar-core
where rustup >nul 2>nul && ( rustup toolchain install --no-self-update >nul || ( popd & exit /b 1 ) )
maturin develop %PROFILE% || ( popd & exit /b 1 )
popd
python -c "import favatar_core as c; k = c.capabilities(); print('[gritavatar] character module', k['module'], 'ready: file format', k['file_format'], 'with', len(k['methods']), 'methods')" || exit /b 1
exit /b 0
