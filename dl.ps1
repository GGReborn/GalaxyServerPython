$BaseUrl = "https://files.goodgamestudios.com/loader/galaxy"

$Urls = @(
  "itemAssets/Tube/Building/With_Connection_To_Left/Size_1/Tube_Building_With_Connection_To_Left_Size_1_Tube_1.swf"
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