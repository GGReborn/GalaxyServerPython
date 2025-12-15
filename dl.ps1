$BaseUrl = "https://files.goodgamestudios.com/loader/galaxy"

$Urls = @(
  "itemAssets/Tube/Building/On_Building_To_Left/4To4/Tube_Building_On_Building_To_Left_4To4_Tube_1.swf",
  "itemAssets/Tube/Building/On_Building_To_Right/4To4/Tube_Building_On_Building_To_Right_4To4_Tube_1.swf"
)

foreach ($path in $Urls) {
  Write-Host "Downloading: $path"

  $dir = Split-Path -Parent $path
  if ($dir -and !(Test-Path $dir)) {
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
  }

  $url = "$BaseUrl/$path"

  try {
    Invoke-WebRequest -Uri $url -OutFile $path -UseBasicParsing
    Write-Host "SUCCESS: $path"
  } catch {
    Write-Host "FAILED: $url ($_)"
  }
}

Write-Host "Done!"