# Technical audit notes

## Scope

These notes describe what can be established from the repository files. The V2 executable is a compiled binary; its internal implementation has not been verified from the available source files.

## Confirmed source-level findings in V1

- v1/Free_VRAM_v1.vbs embeds a Base64-encoded PowerShell script.
- The embedded code assigns fixed placeholder memory values to LM Studio and Ollama model rows. Those values are not per-model VRAM measurements.
- Other process memory is collected from the Windows GPUProcessMemory performance-counter class and grouped by PID.
- The per-process cleanup path uses Stop-Process -Force after a confirmation dialog. This can discard unsaved work.
- The model unload paths call the LM Studio CLI and Ollama CLI. Their availability and behaviour depend on the installed app version and runtime state.

## Important limitations

- A process-level GPU memory counter is not necessarily equal to the total VRAM shown by the GPU driver. Shared memory, multiple adapters, counter instance naming, and driver support can affect results.
- Model rows with placeholder values must not be presented as measured VRAM.
- A process name matching an AI-related pattern does not prove that the process is safe to terminate.
- The V2 executable cannot be safely audited or rebuilt without its matching source project and build instructions.
- Hardware compatibility claims for AMD and Intel should remain qualified until tested on those devices.

## Safe verification

Use scripts/Get-GpuProcessMemory.ps1 to inspect the Windows GPU process-memory counters. It is read-only and does not unload models or terminate applications.

Run from PowerShell:

    .\scripts\Get-GpuProcessMemory.ps1

To refresh every five seconds:

    .\scripts\Get-GpuProcessMemory.ps1 -RefreshSeconds 5

If the counter class is unavailable, the script reports that condition rather than inventing a value.

## Recommended next engineering steps

1. Replace placeholder model memory figures with an explicit "model loaded; per-model VRAM not measured" status.
2. Prefer graceful application shutdown where supported; require a separate, explicit confirmation before any forced termination.
3. Re-check process identity immediately before cleanup to reduce PID-reuse risk.
4. Add automated tests for missing CLIs, unavailable counters, multiple GPU adapters, and process exit races.
5. Publish V2 source and reproducible build instructions before claiming that V2 has been source-audited.
