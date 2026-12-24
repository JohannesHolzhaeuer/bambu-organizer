# Volumen und Bounding-Box einer ASCII-STL (mm / cm^3)
param([Parameter(Mandatory)][string]$Path)
$inv = [System.Globalization.CultureInfo]::InvariantCulture
$lo = @([double]::MaxValue, [double]::MaxValue, [double]::MaxValue)
$hi = @([double]::MinValue, [double]::MinValue, [double]::MinValue)
$vol = 0.0
$n = 0
$tri = New-Object 'double[,]' 3,3
foreach ($line in [System.IO.File]::ReadLines($Path)) {
  if ($line.StartsWith('      vertex ')) {
    $p = $line.Split(' ', [System.StringSplitOptions]::RemoveEmptyEntries)
    $i = $n % 3
    for ($k = 0; $k -lt 3; $k++) {
      $v = [double]::Parse($p[$k + 1], $inv)
      $tri[$i, $k] = $v
      if ($v -lt $lo[$k]) { $lo[$k] = $v }
      if ($v -gt $hi[$k]) { $hi[$k] = $v }
    }
    if ($i -eq 2) {
      $vol += ($tri[0,0] * ($tri[1,1] * $tri[2,2] - $tri[1,2] * $tri[2,1]) -
               $tri[0,1] * ($tri[1,0] * $tri[2,2] - $tri[1,2] * $tri[2,0]) +
               $tri[0,2] * ($tri[1,0] * $tri[2,1] - $tri[1,1] * $tri[2,0])) / 6.0
    }
    $n++
  }
}
if ($n -eq 0) { "LEER (kein Volumen): $Path"; exit 0 }
# Nur flaechenhafte Beruehrung (z. B. Blatt-Unterseite auf der Platte): kein Volumen, daher keine Kollision
if ([math]::Abs($vol) -lt 1) { "LEER (ok, nur Beruehrung, {0:N2} mm^3): {1}" -f $vol, [System.IO.Path]::GetFileName($Path); exit 0 }
if ($vol -lt 100) { "{0}: {1:N1} mm^3, X {2:N1}..{3:N1}  Y {4:N1}..{5:N1}  Z {6:N1}..{7:N1}" -f [System.IO.Path]::GetFileName($Path), $vol, $lo[0], $hi[0], $lo[1], $hi[1], $lo[2], $hi[2] }
else { "{0}: {1:N1} cm^3, X {2:N1}..{3:N1}  Y {4:N1}..{5:N1}  Z {6:N1}..{7:N1}" -f [System.IO.Path]::GetFileName($Path), ($vol / 1000), $lo[0], $hi[0], $lo[1], $hi[1], $lo[2], $hi[2] }
