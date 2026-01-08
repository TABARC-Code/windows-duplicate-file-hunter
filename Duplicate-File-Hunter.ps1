# TABARC-Code
param(
  [Parameter(Mandatory=$true)][string]$Path,
  [string]$HashAlgorithm = "SHA256"
)

$Path = (Resolve-Path -LiteralPath $Path).Path
$files = Get-ChildItem -LiteralPath $Path -Recurse -File -Force

$bySize = $files | Group-Object Length | Where-Object { $_.Count -gt 1 }

$dupes = @()

foreach ($g in $bySize) {
  $hashed = $g.Group | ForEach-Object {
    $h = (Get-FileHash -LiteralPath $_.FullName -Algorithm $HashAlgorithm).Hash
    [pscustomobject]@{ Hash=$h; FullName=$_.FullName; Length=$_.Length }
  } | Group-Object Hash

  foreach ($hg in $hashed) {
    if ($hg.Count -gt 1) {
      $dupes += [pscustomobject]@{
        Hash  = $hg.Name
        Count = $hg.Count
        Size  = $hg.Group[0].Length
        Files = $hg.Group.FullName
      }
    }
  }
}

$dupes | ConvertTo-Json -Depth 6
