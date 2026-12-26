<#
  make_3mf.ps1  –  erzeugt aus den STLs in .\stl fertige Bambu-Studio-Platten
  für das Stecksystem v6 (parametrisch, Zapfen unten / Taschen oben).

  Jede Platte enthält nur wenige, flach liegende Teile - kein Druck dauert
  damit länger als wenige Stunden. Ausgabe (Ordner .\plates, je eine Platte
  pro Datei, in Bambu Studio öffnen, slicen, drucken), hier für eine
  Schubladen-Ebene:
    plate_1.3mf    Bodenplatte (7 mm dick, unterste Platte: nur mit geschlossenen Taschen fuer die Zapfen
                    der untersten Waende)
    plate_2.3mf    Rückwand + Seitenwand links des Schubladen-Kastens
    plate_3.3mf    Seitenwand rechts des Schubladen-Kastens (Spiegelbild) + Blende der Schublade
    plate_4.3mf    Boden + Seitenwand links der Schublade
    plate_5.3mf    Rückwand + Seitenwand rechts der Schublade (Spiegelbild) + 4 Rollen
    plate_6.3mf    Platte (Netzteil-Fach)
    plate_7.3mf    4 Wände des Netzteil-Kastens (rechte Wand mit Kabel-Löchern)
    plate_8.3mf    Rack-Platte (Wabenschicht + Rillenschicht mit 15 durchgehenden Rillen,
                    mit Zapfen an der Unterseite, zum Drucken gewendet)
    plate_9.3mf    4 Fins
    plate_10.3mf   3 Fins (davon der hohe Tablet-Fin)
    plate_11.3mf   3 Uhrenhalter (Galaxy Watch 7, Withings ScanWatch, Xplora Kidzi), aufrecht,
                    Saeule mit offener U-Aufnahme (Band um die Saeule)

  Aufruf (im Projektordner):   pwsh -File .\make_3mf.ps1
  Optional:                    pwsh -File .\make_3mf.ps1 -Open   (öffnet Bambu Studio direkt)

  Zusaetzlich wird das Gesamtprojekt plates/smartphone-organizer_v6.5.3mf erzeugt (alle
  Platten in einer Bambu-Studio-Projektdatei): in Bambu Studio oeffnen, Drucker,
  Filament und Prozess waehlen, alle Platten slicen und das Projekt speichern -
  die gespeicherte Datei ist das Druckprofil (3mf) fuer den MakerWorld-Upload.
  Jede Datei enthaelt die Druckereinstellungen als Profil-IDs (Bambu Lab P1S 0.4,
  0.20mm Standard, Bambu PLA Basic); andere Profile mit -PrinterId/-ProcessId/-FilamentId.
  Platten-Namen duerfen keins der Zeichen <>:/\|?* enthalten (Bambu Studio lehnt sie sonst ab).

  Weitere Schubladen-Ebene(n) unten anstacken (jede Ebene = 5 Platten):
                                pwsh -File .\make_3mf.ps1 -DrawerLevels 2
#>
param(
  [string]$StlDir        = (Join-Path $PSScriptRoot 'stl'),
  [string]$PlateDir      = (Join-Path $PSScriptRoot 'plates'),
  [string]$BambuExe      = 'd:\app\bambu\bambu-studio.exe',
  [int]$DrawerLevels     = 1,      # Anzahl Schubladen-Ebenen (Kasten + Schublade je Ebene)
  [string]$PrinterId     = 'Bambu Lab P1S 0.4 nozzle',      # Drucker-Profil (Bambu Studio Systemprofil),
  [string]$ProcessId     = '0.20mm Standard @BBL X1C',      # Prozess-Profil (P1S nutzt die X1C-Profile),
  [string]$FilamentId    = 'Bambu PLA Basic @BBL P1S 0.4 nozzle',   # Filament-Profil
  [string]$Version       = '6.5',  # Version im Dateinamen des Gesamtprojekts (smartphone-organizer_v<Version>.3mf)
  [switch]$Open
)
$ErrorActionPreference = 'Stop'

# Druckbett Bambu Lab P1S / X1C: 256 x 256 mm. Bambu Studio rechnet mit
# Koordinaten ab der Bett-Ecke (0..256), die Bettmitte liegt bei (128, 128).
$bedSize = 256.0
$gap     = 6.0      # Abstand zwischen den Teilen auf der Platte

# Druckplan: jede Platte = Liste von Teilen (STL-Name ohne Endung, Anzeigename).
# Alle Teile liegen flach (Drucklage), die Platten sind in Y gestapelt.
# Grundbestand: 1 Schubladen-Ebene (5 Platten), Netzteil-Kasten (2), Rack (3);
# jede zusaetzliche Schubladen-Ebene (-DrawerLevels) haengt 5 Platten an.
$plates = [System.Collections.Generic.List[object]]::new()
for ($lvl = 1; $lvl -le $DrawerLevels; $lvl++) {
  $plates.Add(@{ name = ("Platte: Bodenplatte - Schubladen-Ebene {0}" -f $lvl); items = @(
      @{ stl = 'base_plate'; label = ("Bodenplatte {0}" -f $lvl) } ) })
  $plates.Add(@{ name = ("Platte: Waende Schubladen-Kasten {0} (Teil 1)" -f $lvl); items = @(
      @{ stl = 'wall_back'; label = ("Rueckwand Kasten {0}" -f $lvl) },
      @{ stl = 'wall_side'; label = ("Seitenwand Kasten {0} links" -f $lvl) } ) })
  $plates.Add(@{ name = ("Platte: Waende Schubladen-Kasten {0} (Teil 2) + Blende" -f $lvl); items = @(
      @{ stl = 'wall_side_r'; label = ("Seitenwand Kasten {0} rechts (Spiegelbild)" -f $lvl) },
      @{ stl = 'drawer_front'; label = ("Blende Schublade {0}" -f $lvl) } ) })
  $plates.Add(@{ name = ("Platte: Schublade {0} - Boden + Seitenwand" -f $lvl); items = @(
      @{ stl = 'drawer_bottom'; label = ("Boden Schublade {0}" -f $lvl) },
      @{ stl = 'drawer_side'; label = ("Seitenwand Schublade {0} links" -f $lvl) } ) })
  $plates.Add(@{ name = ("Platte: Schublade {0} - Rueckwand + Seitenwand + Rollen" -f $lvl); items = @(
      @{ stl = 'drawer_back'; label = ("Rueckwand Schublade {0}" -f $lvl) },
      @{ stl = 'drawer_side_r'; label = ("Seitenwand Schublade {0} rechts (Spiegelbild)" -f $lvl) },
      @{ stl = 'roller'; label = ("Rolle {0} 1" -f $lvl) },
      @{ stl = 'roller'; label = ("Rolle {0} 2" -f $lvl) },
      @{ stl = 'roller'; label = ("Rolle {0} 3" -f $lvl) },
      @{ stl = 'roller'; label = ("Rolle {0} 4" -f $lvl) } ) })
}
$plates.Add(@{ name = 'Platte: Platte - Netzteil-Fach'; items = @(
    @{ stl = 'plate'; label = 'Platte Netzteil-Fach' } ) })
$plates.Add(@{ name = 'Platte: Waende Netzteil-Kasten'; items = @(
    @{ stl = 'psu_wall_fb'; label = 'Netzteil-Wand vorn' },
    @{ stl = 'psu_wall_fb'; label = 'Netzteil-Wand hinten' },
    @{ stl = 'psu_wall_side'; label = 'Netzteil-Wand links' },
    @{ stl = 'psu_wall_cable'; label = 'Netzteil-Wand rechts (Kabel)' } ) })
$plates.Add(@{ name = 'Platte: Rack - Platte'; items = @(
    @{ stl = 'rack_plate'; label = 'Rack-Platte' } ) })
$plates.Add(@{ name = 'Platte: Rack - Fins (Teil 1)'; items = @(
    @{ stl = 'fin'; label = 'Fin 1' }, @{ stl = 'fin'; label = 'Fin 2' },
    @{ stl = 'fin'; label = 'Fin 3' }, @{ stl = 'fin'; label = 'Fin 4' } ) })
$plates.Add(@{ name = 'Platte: Rack - Fins (Teil 2)'; items = @(
    @{ stl = 'fin'; label = 'Fin 5' }, @{ stl = 'fin'; label = 'Fin 6' },
    @{ stl = 'fin_rear'; label = 'Fin 7 (Tablet, hoch)' } ) })
$plates.Add(@{ name = 'Platte: Rack - Uhrenhalter'; items = @(
    @{ stl = 'watch_galaxy'; label = 'Uhrenhalter Galaxy Watch 7' },
    @{ stl = 'watch_withings'; label = 'Uhrenhalter Withings ScanWatch' },
    @{ stl = 'watch_xplora'; label = 'Uhrenhalter Xplora Kidzi' } ) })

# ---------- ASCII-STL einlesen, Vertices zusammenfassen ----------
function Read-Stl([string]$path) {
  $verts = [System.Collections.Generic.List[string]]::new()
  $tris  = [System.Collections.Generic.List[int]]::new()
  $idx   = [System.Collections.Generic.Dictionary[string,int]]::new([System.StringComparer]::Ordinal)
  $lo = @( [double]::MaxValue, [double]::MaxValue, [double]::MaxValue )
  $hi = @( [double]::MinValue, [double]::MinValue, [double]::MinValue )
  foreach ($line in [System.IO.File]::ReadLines($path)) {
    if ($line -match 'vertex\s+([-\d.eE+]+)\s+([-\d.eE+]+)\s+([-\d.eE+]+)') {
      $key = '{0} {1} {2}' -f $matches[1], $matches[2], $matches[3]
      $i = 0
      if (-not $idx.TryGetValue($key, [ref]$i)) {
        $i = $verts.Count
        $idx.Add($key, $i)
        $verts.Add($key)
        for ($k = 0; $k -lt 3; $k++) {
          $v = [double]$matches[$k + 1]
          if ($v -lt $lo[$k]) { $lo[$k] = $v }
          if ($v -gt $hi[$k]) { $hi[$k] = $v }
        }
      }
      $tris.Add($i)
    }
  }
  [pscustomobject]@{ Verts = $verts; Tris = $tris; Lo = $lo; Hi = $hi }
}

$meshCache = @{}
function Get-Mesh([string]$name) {
  if (-not $meshCache.ContainsKey($name)) {
    $meshCache[$name] = Read-Stl (Join-Path $StlDir "$name.stl")
  }
  return $meshCache[$name]
}

# ---------- Layout: Teile einer Platte in Y-Stapeln, mittig aufs Bett ----------
# Gibt pro Teil die Mitte relativ zur Plattenmitte (Cx, Cy) zurück.
function Get-PlateLayout($items) {
  $sizes = foreach ($it in $items) { $m = Get-Mesh $it.stl; ($m.Hi[1] - $m.Lo[1]) }
  $total = ($sizes | Measure-Object -Sum).Sum
  $free  = $bedSize - $total
  if ($free -lt 0) { throw "Platte zu voll: $total mm > $bedSize mm" }
  $n     = $sizes.Count
  $g     = [Math]::Min($gap, $free / ($n + 1))          # gleicher Abstand überall
  $edge  = ($free - ($n - 1) * $g) / 2                  # Rand oben/unten
  $y     = -$bedSize/2 + $edge                          # Unterkante des ersten Teils
  # Teil-Mitte relativ zur Plattenmitte (Bett-Mitte kommt in Write-3mf dazu)
  $res = [System.Collections.Generic.List[object]]::new()
  for ($i = 0; $i -lt $n; $i++) {
    $cy = $y + $sizes[$i]/2
    $res.Add([pscustomobject]@{ Stl = $items[$i].stl; Label = $items[$i].label; Cx = 0; Cy = $cy })
    $y += $sizes[$i] + $g
  }
  return $res
}

# ---------- 3MF schreiben ----------
# Bambu Studio rechnet mit Koordinaten ab Bett-Ecke (0..256); die Bettmitte
# liegt bei (128, 128). Die Teile werden deshalb um die halbe Bettgroesse
# verschoben, damit sie mittig liegen.
function Write-3mf([string]$path, $plateList) {
  $inv   = [System.Globalization.CultureInfo]::InvariantCulture
  $model = [System.Text.StringBuilder]::new()
  $cfg   = [System.Text.StringBuilder]::new()      # model_settings.config (Objekte + Platten)
  $c     = $bedSize / 2

  # Aufbau wie eine von Bambu Studio gespeicherte Projektdatei (3mf-Version 1, alle Netze in 3D/3dmodel.model).
  # Jedes Teil besteht aus zwei 3MF-Objekten: das Netz (ungerade ID) und ein Huellen-Objekt mit
  # <components> (gerade ID). <item> in <build>, model_settings.config und die Platten-Zuordnung
  # (object_id in <model_instance>) verweisen auf die Huellen-ID.
  #
  # Mehrere Platten: Bambu Studio speichert die Teile in WELT-Koordinaten und legt die Platten
  # nach PartPlateList::compute_origin nebeneinander (cols = ceil(sqrt(n)); Platte i (0-basiert)
  # bei x = (i mod cols) * Bett * 1,2, y = -(i div cols) * Bett * 1,2, Luecke 1/5 der Bettgroesse).
  # Die Platten-Zugehoerigkeit wird beim Laden rein geometrisch aus der Position bestimmt
  # (PartPlateList::reload_all_objects) - ohne diesen Versatz landen alle Teile auf Platte 1.
  $plateCount = @($plateList).Count
  $plateCols  = [int][math]::Ceiling([math]::Sqrt($plateCount))
  $plateGap   = $bedSize * 1.2
  [void]$model.AppendLine('<?xml version="1.0" encoding="UTF-8"?>')
  [void]$model.AppendLine('<model xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02" unit="millimeter" xml:lang="en-US" xmlns:BambuStudio="http://schemas.bambulab.com/package/2021">')
  [void]$model.AppendLine(' <metadata name="Application">BambuStudio-02.03.00.70</metadata>')
  [void]$model.AppendLine(' <metadata name="BambuStudio:3mfVersion">1</metadata>')
  [void]$model.AppendLine(' <resources>')

  [void]$cfg.AppendLine('<?xml version="1.0" encoding="UTF-8"?>')
  [void]$cfg.AppendLine('<config>')

  $placed = [System.Collections.Generic.List[object]]::new()   # alle Instanzen
  $id = 0
  foreach ($pl in $plateList) {
    $inst = [System.Collections.Generic.List[object]]::new()   # Objekte dieser Platte
    foreach ($it in (Get-PlateLayout $pl.items)) {
      $id++
      $meshId = 2 * $id - 1
      $objId  = 2 * $id
      $mesh   = Get-Mesh $it.Stl
      $label  = ConvertTo-XmlText $it.Label
      $faces  = [int]($mesh.Tris.Count / 3)

      # Netz-Objekt
      [void]$model.AppendLine(('  <object id="{0}" type="model">' -f $meshId))
      [void]$model.AppendLine('   <mesh>')
      [void]$model.AppendLine('    <vertices>')
      foreach ($v in $mesh.Verts) {
        $parts = $v.Split(' ')
        [void]$model.AppendLine(('     <vertex x="{0}" y="{1}" z="{2}"/>' -f $parts[0], $parts[1], $parts[2]))
      }
      [void]$model.AppendLine('    </vertices>')
      [void]$model.AppendLine('    <triangles>')
      for ($t = 0; $t -lt $mesh.Tris.Count; $t += 3) {
        [void]$model.AppendLine(('     <triangle v1="{0}" v2="{1}" v3="{2}"/>' -f $mesh.Tris[$t], $mesh.Tris[$t+1], $mesh.Tris[$t+2]))
      }
      [void]$model.AppendLine('    </triangles>')
      [void]$model.AppendLine('   </mesh>')
      [void]$model.AppendLine('  </object>')
      # Huellen-Objekt (Verweis auf das Netz, Einheitsmatrix)
      [void]$model.AppendLine(('  <object id="{0}" type="model">' -f $objId))
      [void]$model.AppendLine('   <components>')
      [void]$model.AppendLine(('    <component objectid="{0}" transform="1 0 0 0 1 0 0 0 1 0 0 0"/>' -f $meshId))
      [void]$model.AppendLine('   </components>')
      [void]$model.AppendLine('  </object>')

      # Objekt-Metadaten (wie von Bambu Studio geschrieben)
      [void]$cfg.AppendLine(('  <object id="{0}">' -f $objId))
      [void]$cfg.AppendLine(('   <metadata key="name" value="{0}"/>' -f $label))
      [void]$cfg.AppendLine('   <metadata key="extruder" value="1"/>')
      [void]$cfg.AppendLine(('   <metadata face_count="{0}"/>' -f $faces))
      [void]$cfg.AppendLine(('   <part id="{0}" subtype="normal_part">' -f $objId))
      [void]$cfg.AppendLine(('    <metadata key="name" value="{0}"/>' -f $label))
      [void]$cfg.AppendLine('    <metadata key="matrix" value="1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1"/>')
      [void]$cfg.AppendLine('    <metadata key="source_object_id" value="0"/>')
      [void]$cfg.AppendLine('    <metadata key="source_volume_id" value="0"/>')
      [void]$cfg.AppendLine('    <metadata key="source_offset_x" value="0"/>')
      [void]$cfg.AppendLine('    <metadata key="source_offset_y" value="0"/>')
      [void]$cfg.AppendLine('    <metadata key="source_offset_z" value="0"/>')
      [void]$cfg.AppendLine(('    <mesh_stat face_count="{0}" edges_fixed="0" degenerate_facets="0" facets_removed="0" facets_reversed="0" backwards_edges="0"/>' -f $faces))
      [void]$cfg.AppendLine('   </part>')
      [void]$cfg.AppendLine('  </object>')

      # Verschiebung: Fußabdruck-Mitte auf (x, y) der Platte, Unterseite auf z = 0;
      # bei mehreren Platten kommt der Platten-Ursprung dazu (Welt-Koordinaten).
      $pi = $pl.plateIndex - 1
      $ox = ($pi % $plateCols) * $plateGap
      $oy = -[math]::Floor($pi / $plateCols) * $plateGap
      $placed.Add([pscustomobject]@{
        Id = $objId; Plate = $pl.plateIndex; Label = $it.Label; Identify = 10000 + 11 * $objId
        Tx = $ox + $c + $it.Cx - ($mesh.Lo[0] + $mesh.Hi[0]) / 2
        Ty = $oy + $c + $it.Cy - ($mesh.Lo[1] + $mesh.Hi[1]) / 2
        Tz = -$mesh.Lo[2]
        Cx = $ox + $c + $it.Cx; Cy = $oy + $c + $it.Cy
      })
      $inst.Add($placed[$placed.Count - 1])
    }
    # Platte: Name (ohne Vorspann "Platte:"), Sperr-Flagge, Filament-Zuordnung und Liste ihrer Objekte
    $pname = ($pl.name -replace '^Platte:\s*', '')
    [void]$cfg.AppendLine('  <plate>')
    [void]$cfg.AppendLine(('   <metadata key="plater_id" value="{0}"/>' -f $pl.plateIndex))
    [void]$cfg.AppendLine(('   <metadata key="plater_name" value="{0}"/>' -f (ConvertTo-XmlText $pname)))
    [void]$cfg.AppendLine('   <metadata key="locked" value="false"/>')
    [void]$cfg.AppendLine('   <metadata key="filament_map_mode" value="Auto For Flush"/>')
    [void]$cfg.AppendLine('   <metadata key="filament_maps" value="1 1 1"/>')
    foreach ($o in $inst) {
      [void]$cfg.AppendLine('   <model_instance>')
      [void]$cfg.AppendLine(('    <metadata key="object_id" value="{0}"/>' -f $o.Id))
      [void]$cfg.AppendLine('    <metadata key="instance_id" value="0"/>')
      [void]$cfg.AppendLine(('    <metadata key="identify_id" value="{0}"/>' -f $o.Identify))
      [void]$cfg.AppendLine('   </model_instance>')
    }
    [void]$cfg.AppendLine('  </plate>')
  }

  [void]$model.AppendLine(' </resources>')
  [void]$model.AppendLine(' <build>')
  foreach ($o in $placed) {
    $ts = '{0} {1} {2}' -f $o.Tx.ToString('0.###', $inv), $o.Ty.ToString('0.###', $inv), $o.Tz.ToString('0.###', $inv)
    [void]$model.AppendLine(('  <item objectid="{0}" transform="1 0 0 0 1 0 0 0 1 {1}" printable="1"/>' -f $o.Id, $ts))
  }
  [void]$model.AppendLine(' </build>')
  [void]$model.AppendLine('</model>')
  [void]$cfg.AppendLine('</config>')

  $contentTypes = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
 <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
 <Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/>
 <Default Extension="png" ContentType="image/png"/>
 <Default Extension="txt" ContentType="text/plain"/>
 <Default Extension="json" ContentType="application/json"/>
 <Default Extension="xml" ContentType="text/xml"/>
 <Default Extension="config" ContentType="application/octet-stream"/>
</Types>
'@
  $rels = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
 <Relationship Target="/3D/3dmodel.model" Id="rel-1" Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>
</Relationships>
'@

  # Druckereinstellungen: nur die Profil-IDs. Bambu Studio laedt die Systemprofile dazu;
  # ohne diese Datei wuerde die Datei nur als Geometrie (eine Platte) geladen.
  $pcfg = [ordered]@{
    printer_settings_id  = $PrinterId
    print_settings_id    = $ProcessId
    filament_settings_id = @($FilamentId)
    filament_type        = @('PLA')
    filament_colour      = @('#FFFFFFFF')
    nozzle_diameter      = '0.4'
    layer_height         = '0.2'
    print_sequence       = 'by layer'
  }
  $projectConfig = $pcfg | ConvertTo-Json -Compress
  Add-Type -AssemblyName System.IO.Compression
  Add-Type -AssemblyName System.IO.Compression.FileSystem
  if (Test-Path $path) { Remove-Item $path }
  $dir = Split-Path $path -Parent
  if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
  $zip  = [System.IO.Compression.ZipFile]::Open($path, [System.IO.Compression.ZipArchiveMode]::Create)
  $utf8 = [System.Text.UTF8Encoding]::new($false)
  $entries = [ordered]@{
    '[Content_Types].xml'               = $contentTypes
    '_rels/.rels'                       = $rels
    '3D/3dmodel.model'                  = $model.ToString()
    'Metadata/model_settings.config'    = $cfg.ToString()
    'Metadata/project_settings.config'   = $projectConfig
  }
  foreach ($name in $entries.Keys) {
    $entry  = $zip.CreateEntry($name, [System.IO.Compression.CompressionLevel]::Optimal)
    $stream = $entry.Open()
    $bytes  = $utf8.GetBytes($entries[$name])
    $stream.Write($bytes, 0, $bytes.Length)
    $stream.Dispose()
  }
  $zip.Dispose()
  return $placed
}

function ConvertTo-XmlText([string]$s) {
  return $s.Replace('&','&amp;').Replace('<','&lt;').Replace('>','&gt;').Replace('"','&quot;')
}

# ---------- Platten-Nummern vergeben ----------
for ($i = 0; $i -lt $plates.Count; $i++) { $plates[$i].plateIndex = $i + 1 }

# ---------- Einzelne Platten (Standard-3MF, je eine Platte pro Datei) ----------
# Alte Ausgaben entfernen, damit keine Platten einer frueheren Konfiguration uebrig bleiben
if (Test-Path $PlateDir) {
  Get-ChildItem $PlateDir -Filter 'plate_*.3mf' | Remove-Item
}
foreach ($pl in $plates) {
  $file = Join-Path $PlateDir ('plate_{0}.3mf' -f $pl.plateIndex)
  $single = @(@{ name = $pl.name; items = $pl.items; plateIndex = 1 })
  $placed = Write-3mf $file $single
  Write-Host ("Platte {0} erzeugt: {1}  ({2})" -f $pl.plateIndex, $file, $pl.name)
  foreach ($o in $placed) {
    Write-Host ("   {0,-20} Mitte ({1,6:0.0}, {2,6:0.0}) mm" -f $o.Label, $o.Cx, $o.Cy)
  }
}

# ---------- Gesamtprojekt: alle Platten in einer Bambu-Studio-Projektdatei ----------
# Zum Oeffnen in Bambu Studio (Drucker, Filament und Prozess waehlen, alle Platten slicen,
# Projekt speichern): die gespeicherte Datei ist das Druckprofil fuer MakerWorld.
$project = Join-Path $PlateDir ('smartphone-organizer_v{0}.3mf' -f $Version)
Write-3mf $project $plates | Out-Null
Write-Host ("Projekt erzeugt: {0}  ({1} Platten)" -f $project, $plates.Count)

if ($Open) {
  $first = Join-Path $PlateDir 'plate_1.3mf'
  if (Test-Path $BambuExe) {
    Start-Process -FilePath $BambuExe -ArgumentList ('"{0}"' -f $first)
    Write-Host "Bambu Studio wird geöffnet ..."
  } else {
    Write-Warning "Bambu Studio nicht gefunden: $BambuExe"
  }
}
