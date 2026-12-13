# QuasarCode

**Find, install and run AI models on your own Windows computer.** QuasarCode by Convergent searches Hugging Face,
picks the quantization that fits your graphics card, installs it with one click and lets you chat with it, locally.
Since version 1.1 it also creates pictures and short video clips on your computer.

[**Download QuasarCode for Windows**](https://github.com/eronbubi/QuasarCode/releases/latest/download/QuasarCode-Setup-1.1.0.exe)

## What it does

- **Discover every chat model on Hugging Face.** Search, filter by maker, see the number of parameters of each model.
  Official accounts of the makers are marked as verified. The list loads more as you scroll.
- **One click to the right version.** Open a model and press *Search quantizations*: QuasarCode finds the GGUF
  versions, prefers the maker's own, and shows the quantization that fits your hardware. *Download* installs it and
  sets it up as your chat model.
- **Chat with reasoning, effort and web search**, all from one input field. Web search uses DuckDuckGo and needs no
  account or key.
- **Context window at a glance.** A ring shows how full the model's memory is. When it gets full, QuasarCode compacts
  the conversation by itself; every earlier message stays saved on your computer.
- **Create pictures and video clips (new in 1.1).** Discover has Chat, Image and Video modes. Models QuasarCode can
  run are marked *Runs here*; one click downloads every file a model needs and picks the version that fits your
  graphics card. Supported now: Z-Image Turbo, FLUX.1 schnell and Stable Diffusion XL for pictures, Wan 2.2 TI2V 5B
  for clips. The Create view has prompt, size, clip length, steps, guidance and seed, a progress bar and a gallery.
  Results are saved as PNG or WebM in your Pictures folder.
- **Installed models** with their size, quantization and abilities, and a **hardware page** that explains which
  quantization runs on your GPU.
- Light and dark theme, with the logo of every model maker.

## Requirements

- Windows 10 or 11, 64-bit
- [Ollama](https://ollama.com/download) installed and running (QuasarCode uses it to run chat models)
- For pictures and clips QuasarCode downloads the open-source [stable-diffusion.cpp](https://github.com/leejet/stable-diffusion.cpp)
  engine once (about 1 GB for NVIDIA cards). Image and video models need 6 to 9 GB of disk space each.
- An NVIDIA GPU is recommended; models also run on the CPU, only slower
- Internet access for searching and downloading models; chats run locally

## Install

1. Download `QuasarCode-Setup-1.1.0.exe` from the [latest release](https://github.com/eronbubi/QuasarCode/releases/latest).
2. Run it and choose the install folder.
3. The installer is not code-signed yet, so Windows SmartScreen may warn you. Choose *More info*, then *Run anyway*.
   You can compare the file with the SHA-256 checksum in the release notes first.

## QuasarCode Terminal

A coding assistant for the terminal, with models that run on your own computer. It reads and changes the files of the
folder you start it in and runs commands, and it asks before every change and every command.

Install it in PowerShell (no administrator rights, no Node):

```powershell
irm https://raw.githubusercontent.com/eronbubi/QuasarCode/main/install.ps1 | iex
```

It needs [Ollama](https://ollama.com/download). Get a model once, then start it inside a project folder:

```powershell
quasarcode install qwen3.5:4b
quasarcode
```

`/help` lists the commands. Shift+Tab switches between asking, accepting edits and plan mode (read only), Esc stops the
model, `/undo` takes back file changes. Models need tool support and at least 8K context to work on files;
`quasarcode models` shows which ones do. Small models make mistakes, so read what you accept.

The program is not code-signed. The [script](install.ps1) checks the SHA-256 of the
[download](https://github.com/eronbubi/QuasarCode/releases/tag/terminal-v0.1.0) before it installs anything. To remove it,
delete `%LOCALAPPDATA%\Programs\QuasarCodeTerminal` and take that folder out of your PATH.

## Privacy

Your chats, pictures and clips are stored only on your computer. Models run locally. QuasarCode talks to the internet
only to search Hugging Face, download models and the image engine, load maker logos and, when you turn it on, run a
web search.

## Made by Convergent

QuasarCode is part of the Quasar 3.2 launch. It works with any GGUF chat model, including the Quasar 3.2 family.
