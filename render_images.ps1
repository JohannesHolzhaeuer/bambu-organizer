<#
  render_images.ps1  –  erzeugt die Bilder für die README (Ordner .\img, Namen v6_*)
  aus organizer.scad und joint_detail.scad im Vorschau-Modus (Farben, feste Kamera).
  Aufruf (im Projektordner):
      pwsh -File .\render_images.ps1
      pwsh -File .\render_images.ps1 -OpenScad 'D:\...\OpenSCAD-2026.11-RC1-x86-64\openscad.com'
      pwsh -File .\render_images.ps1 -Only v6_section,v6_stack      # einzelne Bilder
#>
param(
  [string]$OpenScad = 'openscad',
  [string]$Scad     = (Join-Path $PSScriptRoot 'organizer.scad'),
  [string]$ImgDir   = (Join-Path $PSScriptRoot 'img'),
  [string]$Detail   = (Join-Path $PSScriptRoot 'joint_detail.scad'),
  [string[]]$Only   = @()
)
$ErrorActionPreference = 'Stop'
if (-not (Test-Path $ImgDir)) { New-Item -ItemType Directory -Path $ImgDir | Out-Null }
$Only = @($Only | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ })

$iso   = @('--imgsize=1600,1200', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,66,0,32,0')
$top   = @('--imgsize=1600,1400', '--viewall', '--autocenter', '--projection=o', '--camera=0,0,0,0,0,0,0')
# Front- und Seitenansicht mit der Vektorform (Auge, Zentrum) ohne --viewall:
# Mit --viewall lieferte OpenSCAD 2021.01 fuer diese Blickrichtungen leere Bilder.
# Der Abstand Auge-Zentrum (567 mm) bestimmt in der Orthoprojektion den Bildausschnitt.
$side  = @('--imgsize=1600,1000', '--projection=o', '--camera=805,67,123,105,67,123')
$front = @('--imgsize=1600,1000', '--projection=o', '--camera=105,-633,123,105,67,123')
$cut   = @('--imgsize=1600,1200', '--viewall', '--autocenter', '--projection=o', '--camera=0,0,0,70,0,20,0', '-D', 'cut_y=70')
# Schnittbilder (Ortho, Blick von +x = von innen auf die linke Wand, vorn ist links):
# Bildhoehe in mm = 0,39782 x Abstand Auge-Zentrum (Kamera als Vektor Auge, Zentrum)
$secS  = @('--imgsize=2000,1000', '--projection=o')                       # Ausschnitte: 40 mm Bildhoehe, 80 mm Breite (Abstand 100,5)

function Shot([string]$name, [string[]]$opts, [string]$file = $Scad) {
  if ($Only.Count -gt 0 -and $Only -notcontains $name) { return }
  $out = Join-Path $ImgDir "$name.png"
  $t0 = Get-Date
  $log = & $OpenScad -o $out @opts $file 2>&1
  $err = $log | Select-String -Pattern '^\s*ERROR:|WARNING|Status:\s+(?!NoError)\S'
  if ($err) { Write-Host ($err -join "`n") }
  if (-not (Test-Path $out)) { throw "Kein Bild erzeugt: $name" }
  Write-Host ("{0,-22} {1,4} s  {2,7} KB" -f $name, [int]((Get-Date) - $t0).TotalSeconds, [int]((Get-Item $out).Length / 1KB))
}

# Zusammenbau (Vorschau-Modus, Farben)
Shot 'v6_iso'          $iso
Shot 'v6_front'        ($front + @('-D', 'show_devices=false'))
Shot 'v6_side'         ($side  + @('-D', 'show_devices=false'))
Shot 'v6_top'          ($top   + @('-D', 'show_devices=false'))
Shot 'v6_cut'          $cut
Shot 'v6_exploded'     ($iso + @('-D', 'explode=1', '-D', 'show_devices=false'))
Shot 'v6_iso_2drawers' ($iso + @('-D', 'drawer_levels=2', '-D', 'show_devices=false'))
Shot 'v6_parts'        ($top + @('-D', 'part="layout"'))
Shot 'v6_rack'         @('--imgsize=1600,1200', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,62,0,40,0', '-D', 'part="rack_only"')
Shot 'v6_psu'          @('--imgsize=1600,1200', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,62,0,55,0', '-D', 'part="psu_only"')
Shot 'v6_drawer_level' ($iso + @('-D', 'part="drawer_level_only"'))
Shot 'v6_drawer'       ($iso + @('-D', 'part="drawer_exploded"'))
Shot 'v6_cable_wall'   @('--imgsize=1600,700', '--projection=o', '--camera=67,25.5,170,67,25.5,0', '-D', 'part="psu_wall_cable"')

# Detailansichten der Steckverbindungen (Explosionsansichten, Vorschau-Modus = Farben je Teil, feste Kamera)
Shot 'v6_joint'       @('--imgsize=1200,1400', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,66,0,32,0',
                        '-D', 'which="tenon"', '-D', 'wall_style="solid"') $Detail
Shot 'v6_joint_rack' @('--imgsize=1200,900', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,62,0,40,0',
                        '-D', 'which="tenon_rack"', '-D', 'wall_style="solid"') $Detail
Shot 'v6_psu_walls'   @('--imgsize=1600,640', '--projection=o', '--camera=172,57,367,172,57,0',
                        '-D', 'which="psu_walls"') $Detail
# Rollen-Schublade: Uebersicht (Schublade mit Rollen auf der Platte), Rollen-Detail
# (hintere linke Gabel, hintere Rolle auseinandergezogen), Auszugssperre (Fanglasche vor dem Anschlagblock)
Shot 'v6_roller'        @('--imgsize=1200,900', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,60,0,35,0',
                         '-D', 'which="roller"') $Detail
Shot 'v6_roller_detail' @('--imgsize=1200,900', '--projection=o', '--camera=19,121,16,70,0,35,85',
                         '-D', 'which="roller_close"') $Detail
Shot 'v6_stop'          @('--imgsize=1200,900', '--projection=o', '--camera=13,82,16,65,0,125,55',
                         '-D', 'which="stop"') $Detail
# Kabelhalter: Uebersicht der Halter an den Fin-Enden mit Demokabeln, Nahaufnahme
Shot 'v6_holder'        @('--imgsize=1200,900', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,62,0,40,0',
                         '-D', 'which="holder"') $Detail
Shot 'v6_holder_detail' @('--imgsize=1200,900', '--projection=perspective', '--camera=186,121,189,62,0,50,120',
                         '-D', 'which="holder_close"') $Detail
# Uhrenhalter: drei Halter nebeneinander mit Ladeadaptern und Uhren, auf der Rack-Platte
Shot 'v6_watches'     @('--imgsize=1400,900', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,60,0,35,0',
                         '-D', 'which="watches"') $Detail
Shot 'v6_watch_rack'  @('--imgsize=1600,1100', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,62,0,40,0',
                         '-D', 'which="watch_rack"') $Detail

# Schnittbilder (Vorschau-Modus = Farben; Ortho-Kamera von +x = von innen, Blick auf die linke Wand,
# vorn ist links) und Stapelreihenfolge
Shot 'v6_section'        @('--imgsize=1300,1600', '--projection=o', '--camera=427.5,6,75,5.5,6,75',
                            '-D', 'which="section"') $Detail
Shot 'v6_stack'          @('--imgsize=1200,1500', '--camera=0,0,0,66,0,32,0', '--viewall', '--autocenter',
                            '--projection=o', '-D', 'which="stack"') $Detail
Shot 'v6_section_base'   ($secS + @('--camera=106,8,5.5,5.5,8,5.5', '-D', 'which="section_base"')) $Detail
Shot 'v6_section_back'   @('--imgsize=2360,720', '--projection=o', '--camera=78,149,5,14,149,5',
                            '-D', 'which="section_back"') $Detail
Shot 'v6_section_plate'  ($secS + @('--camera=106,8,103,5.5,8,103', '-D', 'which="section_plate"')) $Detail
Shot 'v6_section_rack'    ($secS + @('--camera=130.5,8,150,5.5,8,150', '-D', 'which="section_rack"')) $Detail
Shot 'v6_section_drawer' @('--imgsize=2400,1500', '--projection=o', '--camera=317.2,66,57,5.5,66,57',
                            '-D', 'which="section_drawer"') $Detail
