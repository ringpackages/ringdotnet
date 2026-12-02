# Building RingDotNet from source

## What you need

- A Ring source tree with its headers and library: `ring/language/include`, and `ring.lib` (Windows) or `libring` (Linux/macOS) in `ring/lib`.
- A C compiler: MSVC or clang on Windows, gcc or clang on Linux/macOS.
- The .NET SDK (to build the C# parts).

## Steps

All commands start from `extensions/ringdotnet` unless a path says otherwise.

### 1. Build the C extension

It hosts .NET through hostfxr and gives Ring its `dotnet_*` functions.

- Windows with MSVC: `buildvc_x64.bat` (it also runs step 2).
- Windows with clang: `buildclang_win.bat`, or by hand:

  ```
  clang --target=x86_64-pc-windows-msvc -shared -O2 -D_CRT_SECURE_NO_WARNINGS -I<ring>/language/include ring_dotnet.c <ring>/lib/ring.lib -lole32 -o ../../bin/ring_dotnet.dll
  ```

- Linux: `sh buildgcc.sh` (writes `libring_dotnet.so` to `ring/lib`).
- macOS: `sh buildclang.sh`.

### 2. Build the C# bridge

The reflection layer between the extension and .NET:

```
cd bridge
dotnet build -c Release -o ../../../bin
```

On Linux use `../../../lib` as the output folder.

### 3. Build the `web` and `data` projects

The ASP.NET and database helpers. The same command in each folder:

```
dotnet build -c Release -o ../../../bin
```

The Windows bat file and `buildgcc.sh` build only the bridge.

### 4. Regenerate the Ring classes (only after a change)

Needed when you change the manifest (`dotnetmanifest.ring`), the generator (`gendotnetcore.ring`) or the bridge:

```
cd tools/dotnettools
ring gendotnet.ring
```

It takes about 30 seconds and writes `libraries/dotnetlib/generated`.

### 5. Verify

Before running either command, unset `RING_HOME` and put `ringdotnet/bin` on `PATH`.

- Generator checks (about 1.5 minutes): `ring tools/dotnettools/checkgenerator.ring`
- Test suite: `sh samples/UsingDotNet/tests/run.sh <path-to-ring>`. Add `--quick` for about 50 seconds; the full run takes about 10 minutes. It prints `N failed`.

On Linux, WinForms and WPF programs do not work, so the suite reports them as failed. The Avalonia samples and applications (`samples/UsingDotNet/tests/packages/AvaloniaSamples`) run on Linux when there is a display (`DISPLAY` or `WAYLAND_DISPLAY`); Avalonia also needs the system libraries `libICE` and `libSM` (on Debian and Ubuntu: `sudo apt install libice6 libsm6`), without them a program stops with `Unable to load shared library 'libICE.so.6'`.

### 6. Pack for release

```
ring tools/dotnettools/makepackage.ring
```

It writes `extensions/ringdotnet.zip` from the files that git tracks. `setup.ring` extracts that zip into the Ring folder. Run it again whenever the library, samples, DLLs or tests change.

## Building the documentation (HTML and PDF)

The manual is written in Markdown in `docs/src/*.md` and built with [ringdoc](https://github.com/ringpackages/ringdoc) (`ringpm install ringdoc from ringpackages`). The project is described in `docs/docproject.ring`; the parts that only RingDotNet needs (the numbers of the home page, the class reference) are in `docs/tools/ringdotnetdoc.ring` and `docs/tools/apipages.ring`. Run `ringdoc` from the `docs` folder:

```
cd docs
```

As in step 5, unset `RING_HOME`. `apipages.ring` reads JSON with Ring's standard `jsonlib` (which needs the `ringcjson` extension): a Ring built from source has both, a minimal build may not. On Linux the tools write the same files as on Windows, except that the line ends are LF (Windows writes CR LF). The example programs that the pages show (`{{output:...}}`) have their output kept in `docs/.ringdoc-cache`, so a normal build does not run them.

### 7. Make the API data (only when the wrapped classes changed)

```
cd tools
ring dumpapi.ring
cd ..
```

It lists the wrapped classes of the generated library, asks .NET (by reflection) for the API of each one and writes `docs/tools/api-data/types.txt` and `api.jsonl`. This is the only documentation tool that uses RingDotNet, so `ringdotnet/bin` must be on `PATH`. Run it after step 4 and before step 8.

### 8. Build the HTML pages

```
ringdoc build
```

It turns `docs/src/*.md` into `docs/*.html`, makes the gallery pages from the samples, builds the class reference (one page per namespace, `docs/api/*.html`, from `apipages.ring`) and writes the search index `docs/assets/search-index.js`. It takes about 40 seconds.

Option:

- `--refresh`: run every example program again and replace the cache in `docs/.ringdoc-cache` (do it when the library changed; `ringdotnet/bin` must be on `PATH`).

`ringdoc check` builds the pages again and checks the links, the images and the output of the programs.

### 9. Make the PDF (optional)

```
ringdoc pdf
```

It joins all the pages, in the order of the navigation, into `docs/pdf/RingDotNet-documentation.html` and prints it with headless Chrome or Edge to `docs/pdf/RingDotNet-documentation.pdf`, with the class reference (one part for each namespace) at the end. The links between pages become links inside the PDF, and the PDF has bookmarks. Chrome or Edge must be installed.

Option:

- `--html-only`: write the joined HTML file only, no PDF.

### The files of the tools

| File | What it has |
|------|-------------|
| `../docproject.ring` | The project of ringdoc: the pages of the manual in the order of the navigation, the galleries, the PDF |
| `ringdotnetdoc.ring` | The numbers of the home page (`{{stats}}`), the page counts, the tutorial screenshots |
| `apipages.ring` | The class reference |
| `page.template`, `cover.svg`, `ring-logo.png` | The HTML of a page, and the cover of the PDF |
| `tutorialshots.ring` | The list of the tutorial screenshots |
| `dumpapi.ring` | The API data of the wrapped classes |
| `doclib.ring`, `bracify.ring`, `booleans.ring` | Tools for editing Ring samples: turn runs of `oVar.Member = value` into brace blocks, and write `True`/`False` for logical values (`ring bracify.ring [--dry] file ...`) |

### Screenshots (only when a window sample or tutorial changed)

The pictures in `docs/img/shots` are made by running the GUI programs and capturing their windows (Windows only). `ringdoc shoot` calls the Windows API with [ring-cffi](https://github.com/ysdragon/ring-cffi), so install it once: `ringpm install ring-cffi from ysdragon`.

```
cd docs
ringdoc shoot [forms] [wpf] [apps] [avalonia] [avalonia-apps]     # samples and applications (no name: all)
ringdoc shoot tutorials                                          # tutorial programs (or shot names such as g01c)
ringdoc shoot --missing                                          # only the pictures that do not exist
```

ringdoc does the work (start the program, find its window, copy it with `PrintWindow`, crop it to the frame, write the PNG with GDI+); `tutorialshots.ring` lists the tutorial shots. The tool puts `ringdotnet/bin` first in `PATH` for the program it starts.
