@echo off
title Compilar o CrossSider
cd /d "%~dp0codigo-fonte"
echo Compilando o CrossSider (a primeira vez demora uns 3 minutos)...
echo.
cargo build --release
if errorlevel 1 goto erro
copy /Y "target\release\crosssider.exe" "%~dp0Programa\CrossSider.exe" >nul
if errorlevel 1 goto erro_copia
echo.
echo ==================================================
echo  Pronto! O programa esta em:
echo  %~dp0Programa\CrossSider.exe
echo ==================================================
start "" "%~dp0Programa"
pause
exit /b 0

:erro
echo.
echo ERRO ao compilar. Copie a mensagem de erro acima e envie para pedir ajuda.
echo (Se aparecer "cargo nao e reconhecido", instale o Rust em rustup.rs e tente de novo.)
pause
exit /b 1

:erro_copia
echo.
echo Nao foi possivel copiar o programa. Se o CrossSider estiver aberto, feche e tente de novo.
pause
exit /b 1
