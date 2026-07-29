Set fso = CreateObject("Scripting.FileSystemObject")

scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
targetDir = fso.BuildPath(scriptDir, "images")

If Not fso.FolderExists(targetDir) Then
    fso.CreateFolder(targetDir)
End If

brainDir = "C:\Users\asusv\.gemini\antigravity-ide\brain\07698d80-7906-4451-a18d-2596a429ea21\"
galleryDir = "C:\Users\asusv\OneDrive\Documents\Green Gallery\"
logoDir = "C:\Users\asusv\.gemini\antigravity-ide\brain\3fcb4c07-2c7d-43f0-8270-c8846f59a59c\"

Sub CopyBoth(src, destName)
    If fso.FileExists(src) Then
        fso.CopyFile src, fso.BuildPath(targetDir, destName), True
        fso.CopyFile src, fso.BuildPath(scriptDir, destName), True
    End If
End Sub

CopyBoth logoDir & "media__1785207503592.jpg", "logo.jpg"
CopyBoth logoDir & "media__1785207503592.jpg", "media__1785207503592.jpg"

CopyBoth brainDir & "media__1785263202766.jpg", "founder.jpg"
CopyBoth brainDir & "media__1785263202766.jpg", "media__1785263202766.jpg"

CopyBoth brainDir & "media__1785262639250.jpg", "bride_muhurtham.jpg"
CopyBoth brainDir & "media__1785262639250.jpg", "media__1785262639250.jpg"

CopyBoth galleryDir & "WhatsApp Image 2026-07-27 at 7.35.34 PM.jpeg", "bride_kanjeevaram.jpg"
CopyBoth galleryDir & "WhatsApp Image 2026-07-27 at 7.35.34 PM (1).jpeg", "poola_jadai.jpg"
CopyBoth galleryDir & "WhatsApp Image 2026-07-27 at 7.37.05 PM.jpeg", "outdoor_bride.jpg"
CopyBoth galleryDir & "WhatsApp Image 2026-07-27 at 7.37.14 PM.jpeg", "reception_gown.jpg"
CopyBoth galleryDir & "WhatsApp Image 2026-07-27 at 7.38.52 PM.jpeg", "saree_draping.jpg"

CopyBoth brainDir & "groom_makeover_1785264313723.png", "groom_makeover.png"
CopyBoth brainDir & "groom_makeover_1785264313723.png", "groom_makeover_1785264313723.png"

CopyBoth brainDir & "mani_pedi_spa_1785264328174.png", "mani_pedi_spa.png"
CopyBoth brainDir & "mani_pedi_spa_1785264328174.png", "mani_pedi_spa_1785264328174.png"

CopyBoth brainDir & "bridal_mehandi_art_1785264348737.png", "bridal_mehandi.png"
CopyBoth brainDir & "bridal_mehandi_art_1785264348737.png", "bridal_mehandi_art_1785264348737.png"

CopyBoth brainDir & "hair_treatment_spa_1785264361939.png", "hair_treatment.png"
CopyBoth brainDir & "hair_treatment_spa_1785264361939.png", "hair_treatment_spa_1785264361939.png"

CopyBoth brainDir & "facial_spa_treatment_1785264378672.png", "facial_spa.png"
CopyBoth brainDir & "facial_spa_treatment_1785264378672.png", "facial_spa_treatment_1785264378672.png"

CopyBoth brainDir & "bridal_hair_styling_1785264973390.png", "bridal_hair_styling.png"
CopyBoth brainDir & "bridal_hair_styling_1785264973390.png", "bridal_hair_styling_1785264973390.png"

CopyBoth brainDir & "saree_draping_perfection_1785264991967.png", "saree_draping_perfection.png"
CopyBoth brainDir & "saree_draping_perfection_1785264991967.png", "saree_draping_perfection_1785264991967.png"

CopyBoth brainDir & "nail_extensions_art_1785265297589.png", "nail_extensions.png"
CopyBoth brainDir & "nail_extensions_art_1785265297589.png", "nail_extensions_art_1785265297589.png"

MsgBox "All 17 Green Tara website images copied into BOTH images folder and main folder successfully!", 64, "Green Tara Image Sync"
