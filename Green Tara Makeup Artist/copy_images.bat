@echo off
echo Copying all Green Tara website images into project images folder...

if not exist "images" mkdir "images"

copy /Y "C:\Users\asusv\.gemini\antigravity-ide\brain\3fcb4c07-2c7d-43f0-8270-c8846f59a59c\media__1785207503592.jpg" "images\logo.jpg"
copy /Y "C:\Users\asusv\OneDrive\Documents\Grren founder.jpg" "images\founder.jpg"
copy /Y "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\media__1785263202766.jpg" "images\founder.jpg"
copy /Y "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\media__1785262639250.jpg" "images\bride_muhurtham.jpg"

copy /Y "C:\Users\asusv\OneDrive\Documents\Green Gallery\WhatsApp Image 2026-07-27 at 7.35.34 PM.jpeg" "images\bride_kanjeevaram.jpg"
copy /Y "C:\Users\asusv\OneDrive\Documents\Green Gallery\WhatsApp Image 2026-07-27 at 7.35.34 PM (1).jpeg" "images\poola_jadai.jpg"
copy /Y "C:\Users\asusv\OneDrive\Documents\Green Gallery\WhatsApp Image 2026-07-27 at 7.37.05 PM.jpeg" "images\outdoor_bride.jpg"
copy /Y "C:\Users\asusv\OneDrive\Documents\Green Gallery\WhatsApp Image 2026-07-27 at 7.37.14 PM.jpeg" "images\reception_gown.jpg"
copy /Y "C:\Users\asusv\OneDrive\Documents\Green Gallery\WhatsApp Image 2026-07-27 at 7.38.52 PM.jpeg" "images\saree_draping.jpg"

copy /Y "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\groom_makeover_1785264313723.png" "images\groom_makeover.png"
copy /Y "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\mani_pedi_spa_1785264328174.png" "images\mani_pedi_spa.png"
copy /Y "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\bridal_mehandi_art_1785264348737.png" "images\bridal_mehandi.png"
copy /Y "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\hair_treatment_spa_1785264361939.png" "images\hair_treatment.png"
copy /Y "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\facial_spa_treatment_1785264378672.png" "images\facial_spa.png"
copy /Y "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\bridal_hair_styling_1785264973390.png" "images\bridal_hair_styling.png"
copy /Y "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\saree_draping_perfection_1785264991967.png" "images\saree_draping_perfection.png"
copy /Y "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\nail_extensions_art_1785265297589.png" "images\nail_extensions.png"

echo All images copied successfully into images folder!
pause
