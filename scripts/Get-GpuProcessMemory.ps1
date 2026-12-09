# Windows GPU VRAM Monitor & Cleanup - diagnostic helper
# Read-only: this script does not stop processes, unload models, or change settings.
# Compatible with Windows PowerShell 5.1 and PowerShell 7 on Windows.

[CmdletBinding()]
param(
    [ValidateRange(1, 3600)]
    [int]$RefreshSeconds = 0
)

$ErrorActionPreference = 'Stop'
$className = 'Win32_PerfFormattedData_GPUPerformanceCounters_GPUProcessMemory'

try {
    $null = Get-CimClass -ClassName $className -ErrorAction Stop
}
catch {
    Write-Error "The Windows GPU process-memory performance counter class is unavailable on this system. Details: $($_.Exception.Message)"
    exit 2
}

function Get-GpuProcessMemorySnapshot {
    $rows = @(Get-CimInstance -ClassName $className -ErrorAction Stop |
        Where-Object { $_.DedicatedUsage -gt 0 })

    $byPid = foreach ($group in ($rows | Group-Object {
        if ($_.Name -match 'pid_(\d+)') { $Matches[1] } else { $null }
    })) {
        $pidText = $group.Name
        if (-not $pidText -or $pidText -notmatch '^\d+$') { continue }

        $processId = [int]$pidText
        $process = Get-Process -Id $processId -ErrorAction SilentlyContinue
        if (-not $process) { continue }

        $bytes = ($group.Group | Measure-Object -Property DedicatedUsage -Sum).Sum
        [pscustomobject]@{
            ProcessName = $process.ProcessName
            PID         = $processId
            DedicatedMB = [math]::Round(([double]$bytes / 1MB), 1)
        }
    }

    $byPid | Sort-Object DedicatedMB -Descending
}

do {
    try {
        $snapshot = @(Get-GpuProcessMemorySnapshot)
        Clear-Host
        Write-Host 'Windows GPU Process Memory (read-only)' -ForegroundColor Cyan
        Write-Host "Updated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
        Write-Host 'Values are per-process dedicated GPU memory counters, not total GPU VRAM.'
        Write-Host ''

        if ($snapshot.Count -eq 0) {
            Write-Host 'No process entries with dedicated GPU memory were reported.'
        }
        else {
            $snapshot | Format-Table ProcessName, PID, DedicatedMB -AutoSize
        }
    }
    catch {
        Write-Warning "Could not read GPU process counters: $($_.Exception.Message)"
    }

    if ($RefreshSeconds -gt 0) {
        Start-Sleep -Seconds $RefreshSeconds
    }
} while ($RefreshSeconds -gt 0)
