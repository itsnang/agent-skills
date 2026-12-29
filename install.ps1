$ErrorActionPreference = 'Stop'

$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$Targets = @(
  (Join-Path $HOME '.gemini\config\skills'),
  (Join-Path $HOME '.agents\skills')
)

foreach ($target in $Targets) {
  New-Item -ItemType Directory -Force -Path $target | Out-Null
  Get-ChildItem -Directory (Join-Path $RepoDir 'skills') | ForEach-Object {
    $dest = Join-Path $target $_.Name
    if (Test-Path $dest) {
      $item = Get-Item $dest -Force
      if ($item.LinkType) {
        Remove-Item $dest -Force
      } else {
        Write-Warning "Skipping existing non-link directory: $dest (back up and remove it first to replace with a link)"
        return
      }
    }
    New-Item -ItemType Junction -Path $dest -Target $_.FullName | Out-Null
    Write-Host "Linked $($_.Name) -> $dest"
  }
}

Write-Host "Done."
