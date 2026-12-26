<#
  export_stl.ps1  –  exportiert alle Druckteile des Stecksystems (v6, parametrisch)
  aus organizer.scad als STL in .\stl (jedes Teil in Drucklage) – 20 Druckteile,
  davon die Bodenplatte (base_plate, 7 mm dick, unterste Platte, nur mit Taschen), die Platte
  (plate, Netzteil-Fach und obere Schubladen-Ebenen, nur mit Löchern) und die Rack-Platte
  (rack_plate, zweischichtig mit Waben- und Rillenschicht, 15 durchgehende schmale Rillen
  von vorn nach hinten, mit Zapfen, zum Drucken gewendet).
  Die drei Uhrenhalter (watch_galaxy, watch_withings, watch_xplora) stehen zum Drucken
  aufrecht auf ihrem Rillen-Fuss (Rippen + Fussplatte, Druckhöhe 99,9 mm); die
  Saeule nimmt das geschlossene Uhrenband auf, der Lade-Puck sitzt vorn in der U-Aufnahme.

  Aufruf (im Projektordner):   pwsh -File .\export_stl.ps1
  Einzelne Teile:              pwsh -File .\export_stl.ps1 -Parts fin,fin_rear
  Massive Variante (ohne Waben): pwsh -File .\export_stl.ps1 -Solid

  OpenSCAD muss im Suchpfad liegen (openscad) oder via -OpenScad angegeben werden.
#>
param(
  [string]$OpenScad = 'openscad',
  [string]$Scad     = (Join-Path $PSScriptRoot 'organizer.scad'),
  [string]$OutDir   = (Join-Path $PSScriptRoot 'stl'),
  [string[]]$Parts  = @('base_plate', 'plate', 'rack_plate', 'wall_back', 'wall_side', 'wall_side_r',
                       'psu_wall_fb', 'psu_wall_side', 'psu_wall_cable',
                       'fin', 'fin_rear',
                       'watch_galaxy', 'watch_withings', 'watch_xplora',
                        'drawer_front', 'drawer_bottom', 'drawer_side', 'drawer_side_r', 'drawer_back', 'roller'),
  [switch]$Solid
)
$ErrorActionPreference = 'Stop'
# Per Komma übergebene Teileliste zulassen (-Parts a,b,c)
$Parts = @($Parts | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ })
if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory -Path $OutDir | Out-Null }

foreach ($p in $Parts) {
  $out = Join-Path $OutDir "$p.stl"
  $t0  = Get-Date
  # OpenSCAD 2026, Backend je Teil (geprueft mit stlcheck.ps1: geschlossen, konsistent verwindet):
  # CGAL: saubere Netze fuer alle Teile ausser der Blende (Manifold hinterlaesst an den tangential
  #       beruehrten Rundungsrohren der Fins, der Rack-Platte und der rechten Waende entartete Dreiecke).
  # Manifold: nur die Blende (mit der CGAL-Version von OpenSCAD 2026 entstehen dort Null-Volumen-Schalen;
  #       mit OpenSCAD 2021.01 war CGAL auch hier sauber).
  $backend = if ($p -eq 'drawer_front') { 'Manifold' } else { 'CGAL' }
  $args = @('-o', $out, '--render', "--backend=$backend", '-D', ('part="{0}"' -f $p))
  if ($Solid) { $args += @('-D', 'wall_style="solid"') }
  $args += $Scad
  $log = & $OpenScad @args 2>&1
  $err = $log | Select-String -Pattern '^\s*ERROR:|WARNING|Status:\s+(?!NoError)\S'
  if ($err) { Write-Host ($err -join "`n") }
  $dt = [int]((Get-Date) - $t0).TotalSeconds
  $sz = if (Test-Path $out) { [int]((Get-Item $out).Length / 1KB) } else { 0 }
  Write-Host ("{0,-16} {1,5} s  {2,6} KB" -f $p, $dt, $sz)
}
