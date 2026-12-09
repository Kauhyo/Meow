param(
    [Parameter(Mandatory = $true)]
    [string]$ExePath,
    [Parameter(Mandatory = $true)]
    [string]$OutputPath,
    [int]$WaitMs = 800
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $ExePath)) {
    Write-Error "Executable Standalone introuvable : $ExePath"
    exit 1
}

$outDir = Split-Path -Parent $OutputPath
if ($outDir -and -not (Test-Path $outDir)) {
    New-Item -ItemType Directory -Path $outDir -Force | Out-Null
}

Add-Type -AssemblyName System.Drawing
Add-Type @"
using System;
using System.Runtime.InteropServices;

public static class MeowWinCapture {
    [StructLayout(LayoutKind.Sequential)]
    public struct RECT { public int Left, Top, Right, Bottom; }

    [DllImport("user32.dll")]
    public static extern bool GetWindowRect(IntPtr hWnd, out RECT lpRect);

    [DllImport("user32.dll")]
    public static extern bool PrintWindow(IntPtr hwnd, IntPtr hdcBlt, uint nFlags);

    [DllImport("user32.dll")]
    public static extern bool IsWindowVisible(IntPtr hWnd);

    [DllImport("user32.dll")]
    public static extern bool SetProcessDPIAware();
}
"@

[MeowWinCapture]::SetProcessDPIAware() | Out-Null

$proc = Start-Process -FilePath $ExePath -PassThru
try {
    $hwnd = [IntPtr]::Zero
    $rect = New-Object MeowWinCapture+RECT
    $deadline = (Get-Date).AddSeconds(12)

    while ((Get-Date) -lt $deadline) {
        if ($proc.HasExited) {
            Write-Error "Le plugin Standalone s'est ferme prematurement (code $($proc.ExitCode))."
            exit 1
        }
        $proc.Refresh()
        if ($proc.MainWindowHandle -ne [IntPtr]::Zero -and [MeowWinCapture]::IsWindowVisible($proc.MainWindowHandle)) {
            [MeowWinCapture]::GetWindowRect($proc.MainWindowHandle, [ref]$rect) | Out-Null
            if (($rect.Right - $rect.Left) -gt 200 -and ($rect.Bottom - $rect.Top) -gt 200) {
                $hwnd = $proc.MainWindowHandle
                break
            }
        }
        Start-Sleep -Milliseconds 120
    }

    if ($hwnd -eq [IntPtr]::Zero) {
        Write-Error "Fenetre principale introuvable dans le delai imparti."
        exit 1
    }

    Start-Sleep -Milliseconds $WaitMs
    [MeowWinCapture]::GetWindowRect($hwnd, [ref]$rect) | Out-Null

    $w = $rect.Right - $rect.Left
    $h = $rect.Bottom - $rect.Top

    $bmp = New-Object System.Drawing.Bitmap($w, $h)
    $gfx = [System.Drawing.Graphics]::FromImage($bmp)
    $hdc = $gfx.GetHdc()
    try {
        # 2 = PW_RENDERFULLCONTENT (capture fidele meme avec rendu Direct2D/DWM)
        $ok = [MeowWinCapture]::PrintWindow($hwnd, $hdc, 2)
        if (-not $ok) {
            [MeowWinCapture]::PrintWindow($hwnd, $hdc, 0) | Out-Null
        }
    } finally {
        $gfx.ReleaseHdc($hdc)
        $gfx.Dispose()
    }

    $bmp.Save($OutputPath, [System.Drawing.Imaging.ImageFormat]::Png)
    $bmp.Dispose()
    Write-Host "[OK] Capture enregistree : $OutputPath (${w}x${h})" -ForegroundColor Green
}
finally {
    if ($proc -and -not $proc.HasExited) {
        $proc.CloseMainWindow() | Out-Null
        if (-not $proc.WaitForExit(2000)) {
            $proc.Kill()
        }
    }
}
