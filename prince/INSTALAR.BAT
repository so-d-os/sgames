@echo off
rem Baixa e instala o Prince of Persia (SDLPoP 1.23) no SODOS.
rem   instalar            instala em D:\GAMES\SDLPoP
rem   instalar D:\PASTA   instala em outra pasta (a pasta acima dela tem de existir)
rem Depois:  rodar
rem
rem So usa programas do SODOS (git, curl, xcopy) e precisa de rede:
rem  1. os dados do jogo (imagens, sons, niveis) vem do repositorio do SDLPoP,
rem     github.com/NagyD/SDLPoP, com o git do SODOS; a copia fica guardada em
rem     D:\TEMP\SDLPOP.GIT e nao e baixada de novo na proxima vez;
rem  2. o prince.exe, a SDL2.dll, a SDL2_image.dll e o SDLPoP.ini vem da pasta
rem     bin deste repositorio (github.com/so-d-os/sgames), com o curl.
rem O jogo e um programa de Windows de 64 bits: roda pelo WINE do SODOS.
set pop=%1
if "%pop%"=="" set pop=D:\GAMES\SDLPoP
set popgit=D:\TEMP\SDLPOP.GIT
set popbin=https://raw.githubusercontent.com/so-d-os/sgames/main/prince/bin
echo Prince of Persia (SDLPoP 1.23) em %pop%

rem A pasta do jogo. O IF EXIST do BAT nao ve pastas, entao o md roda sempre
rem na primeira vez; se a pasta ja existe ele so avisa "ja existe".
if exist %pop%\COPYING goto tempasta
if "%pop%"=="D:\GAMES\SDLPoP" md D:\GAMES
md %pop%
:tempasta

if exist %popgit%\data\icon.png goto temdados
echo Baixando os dados do jogo (github.com/NagyD/SDLPoP)...
git clone https://github.com/NagyD/SDLPoP %popgit%
if errorlevel 1 goto erro
if not exist %popgit%\data\icon.png goto erro
:temdados

echo Copiando os dados para %pop% ...
xcopy %popgit%\data %pop%\data /E /I /Y /Q
if errorlevel 1 goto erro
xcopy %popgit%\doc %pop%\doc /E /I /Y /Q
xcopy %popgit%\mods %pop%\mods /E /I /Y /Q
xcopy %popgit%\replays %pop%\replays /E /I /Y /Q
copy %popgit%\COPYING %pop%\COPYING
copy %popgit%\README.md %pop%\README.md

echo Baixando o programa (prince.exe e as DLLs do SDL2)...
curl -L -s -o %pop%\prince.exe %popbin%/prince.exe
if errorlevel 1 goto erro
curl -L -s -o %pop%\SDL2.dll %popbin%/SDL2.dll
if errorlevel 1 goto erro
curl -L -s -o %pop%\SDL2_image.dll %popbin%/SDL2_image.dll
if errorlevel 1 goto erro
rem o SDLPoP.ini de quem ja joga fica como esta
if exist %pop%\SDLPoP.ini goto temini
curl -L -s -o %pop%\SDLPoP.ini %popbin%/SDLPoP.ini
if errorlevel 1 goto erroini
:temini
if not exist %pop%\prince.exe goto erro
if not exist %pop%\SDL2.dll goto erro
if not exist %pop%\SDL2_image.dll goto erro
if not exist %pop%\SDLPoP.ini goto erro

echo Pronto: %pop%
echo Para jogar:  rodar
goto fim
:erroini
rem um SDLPoP.ini pela metade nao pode ficar: a proxima rodada nao baixaria outro
del %pop%\SDLPoP.ini
:erro
echo Falhou. A rede esta pronta (veja: net)? O que ja foi baixado fica como esta;
echo rode de novo para continuar.
:fim
set pop=
set popgit=
set popbin=
