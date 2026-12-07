param (
    [Parameter(Mandatory = $false)]
    [string]$Version = "1.0.0"
)

Import-Module -Name "PSAYX"

$Name             = "BoE Spot Rates"
$Author           = "Florian CARRIER"
$CategoryName     = "Connectors"
$Description      = "This macro fetches British Pound Sterling (GBP) foreign exchange spot rates from the Bank of England (BoE) database for a specified period, rate type, and list of currencies."
$Icon             = "icon.png"
$CompressionLevel = "Optimal"

$Root    = Split-Path -Parent $PSScriptRoot
$Package = Join-Path -Path $Root -ChildPath "YXI"
$Icon    = Join-Path -Path $Root -ChildPath "Resources\$Icon"
New-Item -Path $Package -ItemType "Directory" -Force | Out-Null

$ExcludeDirs  = @(".git", ".github", "Resources", "YXI")
$ExcludeExact = @("LICENSE")
$ExcludeLike  = @("*.bak", ".git*", "*.yxi", "*.md", "*.yxwz", "*.yxdb")

Get-ChildItem -Path $Root -Force |
  Where-Object {
    $ItemName = $PSItem.Name
    $ItemName -notin $ExcludeDirs -and
    $ItemName -notin $ExcludeExact -and
    -not ($ExcludeLike | Where-Object { $ItemName -like $PSItem })
  } |
  Copy-Item -Destination $Package -Recurse -Force

Copy-Item -Path $Icon -Destination "$Package\icon.png" -Force

$SampleFolder = Join-Path -Path $Package -ChildPath "Samples"
if (Test-Path -Path $SampleFolder) {
    foreach ($Language in @("de", "es", "fr", "it", "ja", "pt", "xx", "zh")) {
        if (-not (Test-Path -Path "$SampleFolder\$Language")) {
            Copy-Item -Path "$SampleFolder\en" -Destination "$SampleFolder\$Language" -Recurse -Force
        }
    }
}

$Path = Resolve-Path -Path $Package
New-AlteryxPackage -Path $Path -Name $Name -Author $Author -Version $Version `
  -CategoryName $CategoryName -Description $Description -Icon "icon.png" `
  -CompressionLevel $CompressionLevel -Unattended

Remove-Item -Path $Path -Recurse -Force
$GitDirectory = Join-Path -Path $Root -ChildPath ".git"
Get-ChildItem -Path $Root -Filter "*.bak" -File -Recurse -Force |
  Where-Object { $PSItem.FullName -notlike "${GitDirectory}*" } |
  ForEach-Object { Remove-Item -LiteralPath $PSItem.FullName -Force -ErrorAction Stop }
