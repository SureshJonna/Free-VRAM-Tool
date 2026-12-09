# Changelog

## v2.0 (2026-12-06)
- Compiled as a standalone Windows executable (`v2/Free_VRAM_v2.exe`) — no `.vbs` file needed and zero Command Prompt window.
- Window now opens **immediately** with a live **0% to 100% progress bar** while scanning GPU VRAM and apps.

## v1.0 (2026-12-06)
- Initial release (`v1/Free_VRAM_v1.vbs`): Single-file Windows GUI (no CMD window) showing live NVIDIA GPU VRAM, loaded LM Studio & Ollama models, and other GPU compute processes with a **Clear VRAM** button next to each item and safety warnings before closing apps.

## Repository maintenance (2026-12-09)
- Clarified V1 source limitations, including placeholder LM Studio/Ollama memory values and force-termination risks.
- Added a read-only PowerShell diagnostic for Windows GPU process-memory counters.
- Added a technical audit note documenting verified findings and the unverified V2 binary scope.
- Corrected README compatibility language and the dependency table; V2 implementation claims remain explicitly unverified.
