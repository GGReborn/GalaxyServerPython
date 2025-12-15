$BaseUrl = "https://files.goodgamestudios.com/loader/galaxy"

$Urls = @(
  "itemAssets/BuildingUI/Production/Population/BuildingUI_Production_Population_1_2.swf",
  "itemAssets/BuildingUI/Resource/Titan/BuildingUI_Resource_Titan_1_3.swf",
  "itemAssets/BuildingUI/Resource/Silicon/BuildingUI_Resource_Silicon_1_3.swf",
  "itemAssets/BuildingUI/Resource/Energy/BuildingUI_Resource_Energy_1_2.swf",
  "itemAssets/BuildingUI/Storage/Resource/BuildingUI_Storage_Resource_1_4.swf",
  "itemAssets/BuildingUI/Basic/Spaceport/BuildingUI_Basic_Spaceport_1_2.swf"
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