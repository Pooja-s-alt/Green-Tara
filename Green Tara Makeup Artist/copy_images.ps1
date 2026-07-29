$targetDir = Join-Path $PSScriptRoot "images"
if (!(Test-Path $targetDir)) {
    New-Item -ItemType Directory -Path $targetDir | Out-Null
}

$filesToCopy = @(
    @{ Src = "C:\Users\asusv\.gemini\antigravity-ide\brain\3fcb4c07-2c7d-43f0-8270-c8846f59a59c\media__1785207503592.jpg"; Dest = "logo.jpg" },
    @{ Src = "C:\Users\asusv\OneDrive\Documents\Grren founder.jpg"; Dest = "founder.jpg" },
    @{ Src = "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\media__1785263202766.jpg"; Dest = "founder.jpg" },
    @{ Src = "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\media__1785262639250.jpg"; Dest = "bride_muhurtham.jpg" },
    @{ Src = "C:\Users\asusv\OneDrive\Documents\Green Gallery\WhatsApp Image 2026-07-27 at 7.35.34 PM.jpeg"; Dest = "bride_kanjeevaram.jpg" },
    @{ Src = "C:\Users\asusv\OneDrive\Documents\Green Gallery\WhatsApp Image 2026-07-27 at 7.35.34 PM (1).jpeg"; Dest = "poola_jadai.jpg" },
    @{ Src = "C:\Users\asusv\OneDrive\Documents\Green Gallery\WhatsApp Image 2026-07-27 at 7.37.05 PM.jpeg"; Dest = "outdoor_bride.jpg" },
    @{ Src = "C:\Users\asusv\OneDrive\Documents\Green Gallery\WhatsApp Image 2026-07-27 at 7.37.14 PM.jpeg"; Dest = "reception_gown.jpg" },
    @{ Src = "C:\Users\asusv\OneDrive\Documents\Green Gallery\WhatsApp Image 2026-07-27 at 7.38.52 PM.jpeg"; Dest = "saree_draping.jpg" },
    @{ Src = "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\groom_makeover_1785264313723.png"; Dest = "groom_makeover.png" },
    @{ Src = "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\mani_pedi_spa_1785264328174.png"; Dest = "mani_pedi_spa.png" },
    @{ Src = "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\bridal_mehandi_art_1785264348737.png"; Dest = "bridal_mehandi.png" },
    @{ Src = "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\hair_treatment_spa_1785264361939.png"; Dest = "hair_treatment.png" },
    @{ Src = "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\facial_spa_treatment_1785264378672.png"; Dest = "facial_spa.png" },
    @{ Src = "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\bridal_hair_styling_1785264973390.png"; Dest = "bridal_hair_styling.png" },
    @{ Src = "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\saree_draping_perfection_1785264991967.png"; Dest = "saree_draping_perfection.png" },
    @{ Src = "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\nail_extensions_art_1785265297589.png"; Dest = "nail_extensions.png" }
)

foreach ($item in $filesToCopy) {
    if (Test-Path $item.Src) {
        $destPath = Join-Path $targetDir $item.Dest
        Copy-Item -Path $item.Src -Destination $destPath -Force
        Write-Host "Copied: $($item.Dest)" -ForegroundColor Green
    } else {
        Write-Host "Not found: $($item.Src)" -ForegroundColor Yellow
    }
}
Write-Host "Finished copying images!" -ForegroundColor Cyan
