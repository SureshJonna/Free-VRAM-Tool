# Windows GPU VRAM Monitor & Cleanup (Windows 10/11 GPU Memory Manager)

**A Windows GUI utility for inspecting GPU memory use and managing selected AI model or application processes. V1 source is available; V2 is distributed as a compiled executable.**

- **Author:** Suresh Jonnalagadda
- **Platform:** Windows 10 / Windows 11 (64-bit)
- **Tested On:** Windows 11 Pro (64-bit) with **NVIDIA GeForce GTX 1650 (4 GB VRAM)** + **Windows GPU Performance Counters** + **LM Studio / Ollama**
- **License:** All Rights Reserved (Personal Use Only)

---

## Screenshot
![Windows GPU VRAM Monitor & Cleanup screenshot](assets/screenshot.png)

---

## Who This Tool Is For
- Windows 10/11 users running local AI tools (**LM Studio**, **Ollama**, **LiteLLM**, **AnythingLLM**, **OpenCode**, Python/PyTorch, image/video AI) who run out of GPU VRAM and want to see and clear it with one click.
- **Not for:** macOS or Linux. GPU process-memory reporting depends on Windows performance-counter and driver support; NVIDIA, AMD, and Intel compatibility should be treated as hardware-dependent until tested on each GPU family.

---

## Background & What Problem This Tool Fixes
When switching between local AI models or apps on a laptop/PC with limited VRAM (such as 4 GB–8 GB), models often stay loaded in GPU memory even after you finish using them—causing new apps to fail with **Out of Memory (CUDA OOM)** errors or slow down dramatically.

**Windows GPU VRAM Monitor & Cleanup** aims to provide a simple visual window:
- **GPU memory summary:** Uses the available GPU reporting mechanism. On NVIDIA systems, `nvidia-smi` can report adapter-level memory; Windows GPU process counters can provide process-level dedicated-memory figures. These are different measurements and may not add up exactly.
- **One-click "Clear VRAM" per item:**
  - **LM Studio & Ollama models:** The V1 source identifies loaded models and invokes the relevant CLI unload/stop command. Its displayed model-memory values are placeholders, not measured per-model VRAM.
  - **Other GPU apps (Python, `llama-server`, browsers, etc.):** The V1 source uses a warning dialog and then force-stops the selected process. Unsaved work can be lost; the warning does not guarantee data safety.
  - **Windows system protection:** The V1 source excludes a list of selected Windows process names. This is not a complete guarantee that every critical or user-important process is protected.
- **V1 "Clear All AI VRAM" behaviour:** The source attempts to unload detected LM Studio and Ollama models, then offers to close detected AI-related processes. The process-closing path uses force termination and can lose unsaved work. V2 behaviour has not been verified from source.

---

## How It Works

```mermaid
flowchart TD
    A["Double-click Free_VRAM_v2.exe"] --> B["Opens GUI Window (no CMD)"]
    B --> C["Reads GPU VRAM (nvidia-smi) + LM Studio + Ollama"]
    C --> D["Lists each model/app with Clear VRAM button"]
    D -- "LM Studio / Ollama" --> E["Unloads model cleanly (keeps app open)"]
    D -- "Other GPU App" --> F["Shows Warning -> Closes app if confirmed"]
    E --> G["Refreshes live VRAM stats"]
    F --> G
```

---

## How to Use
**No installation required** — it is a standalone `.exe` file.
1. Download **`Free_VRAM_v2.0.zip`** from the **[Releases](https://github.com/SureshJonna/Windows-GPU-VRAM-Monitor-and-Cleanup/releases)** page and extract **`Free_VRAM_v2.exe`**.
2. Double-click **`Free_VRAM_v2.exe`**.
3. Click **Clear VRAM** next to any model/app, or click **Clear All AI VRAM**.

---

## Dependencies & Alternatives
| Component | Required? | Notes |
| :--- | :--- | :--- |
| Windows GPU process-memory counters | For process-level figures | Availability depends on Windows, the GPU driver, and the exposed performance-counter provider. |
| NVIDIA `nvidia-smi` | NVIDIA adapter summary only | Optional for the separate Windows-counter diagnostic script; availability depends on NVIDIA driver installation. |
| LM Studio CLI (`lms.exe`) | Only for LM Studio model actions | The V1 source checks the expected per-user CLI path. |
| Ollama CLI (`ollama`) | Only for Ollama model actions | The V1 source invokes the CLI when it is available. |


## Source and Diagnostics

- V1 source: [v1/Free_VRAM_v1.vbs](v1/Free_VRAM_v1.vbs)
- Read-only GPU process-memory diagnostic: [scripts/Get-GpuProcessMemory.ps1](scripts/Get-GpuProcessMemory.ps1)
- Verified findings and limitations: [docs/TECHNICAL_AUDIT.md](docs/TECHNICAL_AUDIT.md)

The diagnostic script does not unload models or terminate applications. Run it from PowerShell with `./scripts/Get-GpuProcessMemory.ps1`. It reports Windows GPU process counters when the counter class is available.

**Important:** V2 is currently distributed as a compiled executable in this repository. Its internal source and build process are not included, so the V2 implementation has not been independently source-audited or rebuilt here.
