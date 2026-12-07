# QuasarCode

**Find, install and run AI models on your own Windows computer.** QuasarCode by Convergent searches Hugging Face,
picks the quantization that fits your graphics card, installs it with one click and lets you chat with it, locally.

[**Download QuasarCode for Windows**](https://github.com/eronbubi/QuasarCode/releases/latest/download/QuasarCode-Setup-1.0.0.exe)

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
- **Installed models** with their size, quantization and abilities, and a **hardware page** that explains which
  quantization runs on your GPU.
- Light and dark theme, with the logo of every model maker.

## Requirements

- Windows 10 or 11, 64-bit
- [Ollama](https://ollama.com/download) installed and running (QuasarCode uses it to run the models)
- An NVIDIA GPU is recommended; models also run on the CPU, only slower
- Internet access for searching and downloading models; chats run locally

## Install

1. Download `QuasarCode-Setup-1.0.0.exe` from the [latest release](https://github.com/eronbubi/QuasarCode/releases/latest).
2. Run it and choose the install folder.
3. The installer is not code-signed yet, so Windows SmartScreen may warn you. Choose *More info*, then *Run anyway*.
   You can compare the file with the SHA-256 checksum in the release notes first.

## Privacy

Your chats are stored only on your computer. Models run locally through Ollama. QuasarCode talks to the internet only
to search Hugging Face, download models, load maker logos and, when you turn it on, run a web search.

## Made by Convergent

QuasarCode is part of the Quasar 3.2 launch. It works with any GGUF chat model, including the Quasar 3.2 family.
