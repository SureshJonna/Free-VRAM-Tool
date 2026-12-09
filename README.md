# Windows GPU VRAM Monitor & Cleanup (Windows 10/11 GPU Memory Manager)

**A clean, one-click Windows GUI tool that shows which AI models and apps are using your GPU VRAM and lets you click "Clear VRAM" next to any item—with zero typing and no Command Prompt window.**

- **Author:** Suresh Jonnalagadda
- **Platform:** Windows 10 / Windows 11 (64-bit)
- **Tested On:** Windows 11 Pro (64-bit) with **NVIDIA GeForce GTX 1650 (4 GB VRAM)** + **Windows GPU Performance Counters** + **LM Studio / Ollama**
- **License:** All Rights Reserved (Personal Use Only)

---

## Screenshot
![Free VRAM GUI Screenshot](assets/screenshot.png)

---

## Who This Tool Is For
- Windows 10/11 users running local AI tools (**LM Studio**, **Ollama**, **LiteLLM**, **AnythingLLM**, **OpenCode**, Python/PyTorch, image/video AI) who run out of GPU VRAM and want to see and clear it with one click.
- **Not for:** macOS, Linux, or PCs without an Windows 10/11 PCs (works on NVIDIA, AMD, and Intel GPUs—even without LM Studio or Ollama).

---

## Background & What Problem This Tool Fixes
When switching between local AI models or apps on a laptop/PC with limited VRAM (such as 4 GB–8 GB), models often stay loaded in GPU memory even after you finish using them—causing new apps to fail with **Out of Memory (CUDA OOM)** errors or slow down dramatically.

**Windows GPU VRAM Monitor & Cleanup** gives you a simple visual window:
- **Live GPU VRAM bar:** Shows GPU name, Used MB, Total MB, and Free MB (`nvidia-smi`).
- **One-click "Clear VRAM" per item:**
  - **LM Studio & Ollama models:** Click **Clear VRAM** to unload the model cleanly *without* closing LM Studio or Ollama.
  - **Other GPU apps (Python, `llama-server`, browsers, etc.):** Marked in dark red with a **warning confirmation dialog** before closing, so you never lose unsaved work.
  - **Windows system protection:** Core Windows desktop processes (`dwm.exe`, `explorer.exe`, etc.) are automatically hidden and protected.
- **"Clear All AI VRAM" button:** Unloads all LM Studio and Ollama models at once, then asks before closing any other apps still holding VRAM.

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
| Dependency | Required? | What Happens If Not Installed |
| :--- | :--- | :--- |
| **Windows GPU Performance Counters (`GPUProcessMemory`) work on all Windows 10/11 GPUs (NVIDIA, AMD, Intel) with zero extra drivers. |
| **LM Studio CLI (`lms.exe`)** | Optional | Skipped if LM Studio is not installed or not running. |
| **Ollama CLI (`ollama`)** | Optional | Skipped if Ollama is not installed or not running. |
