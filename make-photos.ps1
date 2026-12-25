$cats = 'entree','salon','corner','curtain','renew'
$exts = '.jpg','.jpeg','.png','.webp'
$root = $PSScriptRoot
$lines = New-Object System.Collections.Generic.List[string]

foreach ($c in $cats) {
  $dir = Join-Path $root "images\$c"
  if (Test-Path $dir) {
    Get-ChildItem $dir -File |
      Where-Object { $exts -contains $_.Extension.ToLower() } |
      Sort-Object Name |
      ForEach-Object {
        $n = [uri]::EscapeDataString($_.Name)
        $lines.Add("  {src:`"images/$c/$n`",cat:`"$c`"}")
      }
  }
}

$out = "window.PHOTOS_DATA = [`n" + ($lines -join ",`n") + "`n];"
[IO.File]::WriteAllText((Join-Path $root 'photos.js'), $out, (New-Object Text.UTF8Encoding($false)))
Write-Host ""
Write-Host "Done: $($lines.Count) photos written to photos.js"
