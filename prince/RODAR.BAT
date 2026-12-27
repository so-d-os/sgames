@echo off
rem Prince of Persia (SDLPoP 1.23, Windows de 64 bits) pelo WINE do SODOS.
rem   rodar            abre o jogo de D:\GAMES\SDLPoP
rem   rodar D:\PASTA   abre o de outra pasta (a mesma dada ao instalar)
rem
rem AUDIO=1            liga o som do SODOS (sem ele a placa fica no driver nulo)
rem SDL_AUDIODRIVER    directsound: o jogo pede 44100 Hz e o WASAPI do WINE so
rem                    aceita 48000 Hz
rem WINERAW=prince.exe entrada crua do teclado (apertar e soltar de verdade);
rem                    sem ela o principe nao anda. Precisa do WINE.DLL de
rem                    27/12/2026 em diante (wine/dll/user.c).
rem
rem Teclas: setas andam, seta para cima pula, Shift pega e golpeia, Espaco
rem mostra o tempo, Esc pausa, Ctrl+A recomeca o nivel, Ctrl+Q sai.
rem F11 ou Alt+Enter: tela cheia.
set pop=%1
if "%pop%"=="" set pop=D:\GAMES\SDLPoP
if not exist %pop%\prince.exe goto falta
set AUDIO=1
set SDL_AUDIODRIVER=directsound
set WINERAW=prince.exe
cd %pop%
%pop%\prince.exe
set SDL_AUDIODRIVER=
set WINERAW=
goto fim
:falta
echo Falta %pop%\prince.exe. Rode antes:  instalar
:fim
set pop=
