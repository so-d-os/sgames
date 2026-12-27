# Prince of Persia no SODOS

Dois BAT para baixar, instalar e rodar o **SDLPoP 1.23**, a reimplementação
livre (GPLv3) do Prince of Persia de DOS, feita por David Nagy
([NagyD/SDLPoP](https://github.com/NagyD/SDLPoP)).

No prompt do SODOS, dentro desta pasta:

```
instalar
rodar
```

| Arquivo | O que faz |
|---|---|
| `INSTALAR.BAT` | baixa o jogo e monta `D:\GAMES\SDLPoP` |
| `RODAR.BAT` | abre o jogo |
| `bin\` | o programa pronto: `prince.exe`, `SDL2.dll`, `SDL2_image.dll`, `SDLPoP.ini` |

`instalar D:\PASTA` e `rodar D:\PASTA` usam outra pasta.

## O que o INSTALAR.BAT faz

Só usa programas do SODOS (`git`, `curl`, `xcopy`) e precisa de rede.

1. **Dados do jogo** (imagens, sons, níveis): `git clone` do repositório do
   SDLPoP para `D:\TEMP\SDLPOP.GIT`. A cópia fica guardada e não é baixada de
   novo na próxima instalação. Vem o ramo principal do projeto; a pasta `data`
   dele é igual à da versão 1.23 (conferido em 27/12/2026).
2. **Programa**: `curl` dos quatro arquivos da pasta `bin` deste repositório.
3. O `SDLPoP.ini` que já existe na pasta do jogo não é trocado, nem os jogos
   salvos.

O BAT não confere hash: o SODOS ainda não tem um comando para isso. Os
arquivos vêm por HTTPS do GitHub.

## De onde vem o programa da pasta bin

O projeto SDLPoP não publica o jogo compilado para Windows no GitHub, e o
SODOS ainda não compila programas de Windows. Por isso o `prince.exe` foi
compilado uma vez, fora do SODOS, e fica aqui pronto:

| Arquivo | Origem |
|---|---|
| `prince.exe` | fonte do SDLPoP, tag `v1.23`, compilado com o mingw-w64 do Debian 12, para Windows de 64 bits |
| `SDL2.dll` | SDL 2.32.10, do pacote `SDL2-devel-2.32.10-mingw.tar.gz` de `github.com/libsdl-org/SDL` |
| `SDL2_image.dll` | SDL_image 2.8.12, do pacote `SDL2_image-devel-2.8.12-mingw.tar.gz` de `github.com/libsdl-org/SDL_image` |
| `SDLPoP.ini` | o da versão 1.23, com `use_hardware_acceleration = false` |

A compilação, dentro da pasta `src` do SDLPoP:

```sh
x86_64-w64-mingw32-windres icon.rc -O coff -o icon.res
x86_64-w64-mingw32-gcc -std=c99 -O2 -D_GNU_SOURCE=1 -Dmain=SDL_main \
  -I$SDL/include -I$SDL/include/SDL2 -I$IMG/include -I$IMG/include/SDL2 \
  main.c data.c seg0*.c seqtbl.c replay.c options.c lighting.c screenshot.c \
  menu.c midi.c opl3.c stb_vorbis.c icon.res -o prince.exe \
  -L$SDL/lib -L$IMG/lib -lmingw32 -lSDL2main -lSDL2.dll -lSDL2_image.dll -lm -mwindows
```

`$SDL` e `$IMG` são as pastas `x86_64-w64-mingw32` dos dois pacotes.

Licenças: o SDLPoP é GPLv3 (o fonte é o da tag `v1.23`, no endereço acima); o
SDL e o SDL_image são zlib.

## O que precisa

- Rede, e o `git` e o `curl` do SODOS em `D:\SODOS\BIN`.
- WINE.DLL do SODOS de 27/12/2026 em diante. É ele que tem a entrada crua do
  teclado por `SET WINERAW=` e a tela cheia em janela com entrada crua.

## Teclas

| Tecla | O que faz |
|---|---|
| ← → | andar e correr |
| ↑ | pular, subir; correndo, dá o salto |
| ↓ | agachar, descer; na luta, guarda a espada |
| Shift | passo cuidadoso, pegar a espada e as poções; na luta, golpe |
| Home / PgUp | pulo parado para a esquerda / direita |
| Espaço | mostra o tempo que falta |
| Esc | pausa e menu |
| Ctrl+A / Ctrl+R / Ctrl+Q | recomeçar o nível / voltar ao título / sair |
| F11 ou Alt+Enter | tela cheia |

A espada fica no nível 1. Com ela, o príncipe saca sozinho quando um guarda
chega perto.

## Detalhes do SODOS

- **Som**: o jogo pede 44100 Hz e o WASAPI do WINE só aceita 48000 Hz, então o
  `RODAR.BAT` manda o SDL usar o DirectSound (`SDL_AUDIODRIVER=directsound`).
- **Desenho**: `use_hardware_acceleration = false` no `SDLPoP.ini`. O jogo
  desenha pelo GDI; o WINE de 64 bits não tem Direct3D e o OpenGL dele é o
  TinyGL.
- **Teclado**: `WINERAW=prince.exe` faz o WINE entregar ao jogo o apertar e o
  soltar de cada tecla. Sem isso o príncipe não anda.
