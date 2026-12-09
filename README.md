# Windows GPU VRAM Monitor & Cleanup

**A Windows desktop utility for monitoring GPU memory and managing memory used by AI models and applications.**

- **Author:** Suresh Jonnalagadda
- **Platform:** Windows 10 / Windows 11 (64-bit)
- **Test environment:** Windows 11 Pro (64-bit), NVIDIA GeForce GTX 1650 (4 GB VRAM), LM Studio and Ollama
- **License:** All Rights Reserved (Personal Use Only)

---

## Screenshot

![Windows GPU VRAM Monitor & Cleanup screenshot](assets/screenshot.png)

---

## Who This Tool Is For

Windows users running local AI tools such as LM Studio, Ollama, Python/PyTorch, and image or video AI applications who need to inspect GPU memory use and manage processes that occupy it.

GPU process-memory reporting can depend on Windows, the GPU driver, and the hardware. NVIDIA, AMD, and Intel compatibility should be considered hardware-dependent until tested on each GPU family.

---

## Current Release

The current release is **V2.0**, distributed as a standalone Windows executable.

- Download `Free_VRAM_v2.0.zip` from the [GitHub Releases](https://github.com/SureshJonna/Windows-GPU-VRAM-Monitor-and-Cleanup/releases) page.
- Extract and run `Free_VRAM_v2.exe`.
- The V2.0 release notes describe an immediately opening GUI with a loading progress bar.

## Important Technical Note

The repository contains the compiled V2 executable but does not currently include its matching source project or build instructions. Therefore, the internal implementation—including GPU detection, memory measurement, model unloading, and process cleanup—has not been independently source-audited or rebuilt. Do not assume support for a particular GPU, model manager, or cleanup behaviour beyond what has been verified on your system.

---

## Release History

See [CHANGELOG.md](CHANGELOG.md) for the current release notes.
