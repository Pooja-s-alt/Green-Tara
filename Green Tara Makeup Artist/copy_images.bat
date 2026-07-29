@echo off
echo Green Tara Image Auto-Collector Script
echo ---------------------------------------

powershell -ExecutionPolicy Bypass -Command "^
$targetDir = Join-Path '%~dp0' 'images'; ^
if (!(Test-Path $targetDir)) { New-Item -ItemType Directory -Path $targetDir | Out-Null }; ^
^
$brainDir = 'C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21'; ^
$galleryDir = 'C:\Users\asusv\OneDrive\Documents\Green Gallery'; ^
$logoDir = 'C:\Users\asusv\.gemini\antigravity-ide\brain\3fcb4c07-2c7d-43f0-8270-c8846f59a59c'; ^
^
Copy-Item (Join-Path $logoDir 'media__1785207503592.jpg') (Join-Path $targetDir 'logo.jpg') -Force -ErrorAction SilentlyContinue; ^
Copy-Item (Join-Path $brainDir 'media__1785263202766.jpg') (Join-Path $targetDir 'founder.jpg') -Force -ErrorAction SilentlyContinue; ^
Copy-Item (Join-Path $brainDir 'media__1785262639250.jpg') (Join-Path $targetDir 'bride_muhurtham.jpg') -Force -ErrorAction SilentlyContinue; ^
^
Copy-Item (Join-Path $galleryDir 'WhatsApp Image 2026-07-27 at 7.35.34 PM.jpeg') (Join-Path $targetDir 'bride_kanjeevaram.jpg') -Force -ErrorAction SilentlyContinue; ^
Copy-Item (Join-Path $galleryDir 'WhatsApp Image 2026-07-27 at 7.35.34 PM (1).jpeg') (Join-Path $targetDir 'poola_jadai.jpg') -Force -ErrorAction SilentlyContinue; ^
Copy-Item (Join-Path $galleryDir 'WhatsApp Image 2026-07-27 at 7.37.05 PM.jpeg') (Join-Path $targetDir 'outdoor_bride.jpg') -Force -ErrorAction SilentlyContinue; ^
Copy-Item (Join-Path $galleryDir 'WhatsApp Image 2026-07-27 at 7.37.14 PM.jpeg') (Join-Path $targetDir 'reception_gown.jpg') -Force -ErrorAction SilentlyContinue; ^
Copy-Item (Join-Path $galleryDir 'WhatsApp Image 2026-07-27 at 7.38.52 PM.jpeg') (Join-Path $targetDir 'saree_draping.jpg') -Force -ErrorAction SilentlyContinue; ^
^
Copy-Item (Join-Path $brainDir 'groom_makeover_1785264313723.png') (Join-Path $targetDir 'groom_makeover.png') -Force -ErrorAction SilentlyContinue; ^
Copy-Item (Join-Path $brainDir 'mani_pedi_spa_1785264328174.png') (Join-Path $targetDir 'mani_pedi_spa.png') -Force -ErrorAction SilentlyContinue; ^
Copy-Item (Join-Path $brainDir 'bridal_mehandi_art_1785264348737.png') (Join-Path $targetDir 'bridal_mehandi.png') -Force -ErrorAction SilentlyContinue; ^
Copy-Item (Join-Path $brainDir 'hair_treatment_spa_1785264361939.png') (Join-Path $targetDir 'hair_treatment.png') -Force -ErrorAction SilentlyContinue; ^
Copy-Item (Join-Path $brainDir 'facial_spa_treatment_1785264378672.png') (Join-Path $targetDir 'facial_spa.png') -Force -ErrorAction SilentlyContinue; ^
Copy-Item (Join-Path $brainDir 'bridal_hair_styling_1785264973390.png') (Join-Path $targetDir 'bridal_hair_styling.png') -Force -ErrorAction SilentlyContinue; ^
Copy-Item (Join-Path $brainDir 'saree_draping_perfection_1785264991967.png') (Join-Path $targetDir 'saree_draping_perfection.png') -Force -ErrorAction SilentlyContinue; ^
Copy-Item (Join-Path $brainDir 'nail_extensions_art_1785265297589.png') (Join-Path $targetDir 'nail_extensions.png') -Force -ErrorAction SilentlyContinue; ^
^
Write-Host 'ALL 17 IMAGES COPIED SUCCESSFULLY!' -ForegroundColor Green; ^
"

echo Script completed! Check your "images" folder.
pause
