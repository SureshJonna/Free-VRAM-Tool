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

This is particularly relevant on systems with limited dedicated GPU memory. When a local AI model or another GPU-intensive application is active, it can occupy memory needed by the next application you want to run.

GPU process-memory reporting can depend on Windows, the GPU driver, and the hardware. NVIDIA, AMD, and Intel compatibility should be considered hardware-dependent until tested on each GPU family.

---

## Background & What Problem This Tool Addresses

GPU memory (VRAM) is a limited resource. Local AI models, image-generation tools, video applications, and other GPU-intensive programs may reserve or use a substantial amount of it.

When switching between models or applications, you may find that available GPU memory is insufficient for the next task. This can lead to out-of-memory errors, failed model loading, or reduced performance.

A GPU memory monitor helps you inspect reported memory usage and identify applications or processes that may be occupying GPU resources. Cleanup controls can help you close or unload selected workloads when you no longer need them.

**Important:** Releasing memory by closing an application can interrupt its work. Save your work before using any cleanup action, and review any confirmation or warning shown by the application.

---

## How It Works

The utility is intended to provide a graphical view of GPU memory use and the workloads associated with it.

A few distinctions are important when interpreting GPU memory figures:

- **Adapter-level memory** describes memory usage reported for the GPU as a whole.
- **Process-level memory** describes memory attributed to individual processes by the operating system or graphics driver.
- These figures may not add up exactly because they can come from different reporting mechanisms and may account for shared, reserved, or otherwise separately reported memory.

The exact GPU detection, memory-measurement, model-detection, and cleanup mechanisms used by the current executable have not been independently verified from source code. Treat the figures shown by the application as reported values, not as independently audited measurements.

---

## How to Use

1. Download the current release ZIP from the [GitHub Releases](https://github.com/SureshJonna/Windows-GPU-VRAM-Monitor-and-Cleanup/releases) page.
2. Extract the ZIP file to a folder on your Windows computer.
3. Run `Free_VRAM_v2.exe`.
4. Allow the application to finish initializing and displaying its information.
5. Review the listed GPU memory and application information.
6. Before using a cleanup control, save any open work and read the application's confirmation or warning carefully.

The exact controls and cleanup options available are those displayed in the application.

---

## Dependencies & Compatibility

The application is distributed as a standalone Windows executable. However, standalone packaging does not guarantee that every GPU reporting feature is supported on every Windows system.

| Component | Purpose / compatibility note |
| :--- | :--- |
| Windows 10 / Windows 11 (64-bit) | Supported platform stated for this utility. |
| GPU driver | Required for normal GPU operation and for driver-provided reporting features. |
| GPU memory reporting | Availability and accuracy can vary with the GPU, driver, and Windows reporting support. |
| NVIDIA `nvidia-smi` | A common NVIDIA utility for reporting adapter-level GPU memory; use by the current executable has not been verified. |
| Windows GPU performance counters | Windows may expose process-level GPU memory information through performance counters; use by the current executable has not been verified. |
| LM Studio / Ollama | Listed in the test environment; the current executable's model detection and unload integration have not been independently verified. |

Compatibility with AMD and Intel GPUs, and with individual model managers or AI applications, should be treated as unconfirmed until tested.

---

## Current Release

The current release is **V2.0**, distributed as a standalone Windows executable.

- Download `Free_VRAM_v2.0.zip` from the [GitHub Releases](https://github.com/SureshJonna/Windows-GPU-VRAM-Monitor-and-Cleanup/releases) page.
- Extract and run `Free_VRAM_v2.exe`.
- The V2.0 release notes describe an immediately opening GUI with a loading progress bar.

## Source and Technical Verification

The repository contains the compiled V2 executable but does not currently include its matching source project or build instructions. Therefore, the internal implementation—including GPU detection, memory measurement, model unloading, and process cleanup—has not been independently source-audited or rebuilt.

The explanatory sections above describe the purpose of the utility and general GPU-memory concepts. They do not claim that a particular detection method, model integration, or cleanup mechanism has been verified in the current executable.

---

## Release History

See [CHANGELOG.md](CHANGELOG.md) for the current release notes.
