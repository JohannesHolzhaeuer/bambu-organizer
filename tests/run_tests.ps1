<#
  run_tests.ps1  -  prueft die Steckverbindungen des Stecksystems (v6, Zapfen unten / Taschen oben)

  Jeder Test rendert die Schnittmenge zweier benachbarter Baugruppen mit OpenSCAD:
  eine leere Schnittmenge ("LEER (ok)") heisst, die Teile kollidieren nicht.
  Die engage_*-Tests messen, wie viel Zapfenvolumen in dem Teil darunter steckt (unter der
  darunter steckt (erwartet: engage_base ca. 1,8 cm^3, engage_stack ca. 1,2 cm^3, engage_rack ca. 0,7 cm^3,
  engage_fin > 0); drawer_pushed prueft den Anschlag (Blende an den Wandvorderkanten, ca. 3,8 cm^3);
  drawer_stop die Auszugssperre (Fanglaschen an den Anschlagbloecken, erwartet > 0);
  cable_wall prueft, dass die Kabel-Langloecher frei durch die Netzteil-Kabel-Wand gehen (leer);
  pocket_closed prueft, dass die Taschen der Netzteil-Waende an beiden Wandflaechen Material haben (> 0);
  fin_free prueft, dass Fin und Uhrenhalter auch ausserhalb des Standardrasters in die durchgehenden
  Rillen passen (leer).

  Aufruf (im Projektordner):
      pwsh -File .\tests\run_tests.ps1
      pwsh -File .\tests\run_tests.ps1 -OpenScad 'D:\...\OpenSCAD-2026.11-RC1-x86-64\openscad.com'   # OpenSCAD 2026 (Manifold)
      pwsh -File .\tests\run_tests.ps1 -Tests stack,rack      # nur einzelne Tests
      pwsh -File .\tests\run_tests.ps1 -Tests devices,fins -Variant 'n_slots=4,slot_4="tablet"' -Tag _v4
          # Variante: zusaetzliche Modellparameter per -D (siehe organizer.scad)
  Die Testliste und ihre Erklaerung stehen in .\tests\joint_test.scad.
  Sonderpruefungen (eigene Skripte, Aufruf im Dateikopf):
    mirror_check.scad  rechte Waende (Spiegelbild-Teile) starr montiert = modellierte Wand
    skin_side.scad / stl_skin.scad  Waben-Haut liegt innen (Modell) bzw. in Drucklage auf dem Bett (STLs, wo moeglich)
#>
param(
  [string]$OpenScad = 'openscad',
  [string[]]$Tests = @('level1','engage_base','corners','corners_open','stack','rack','fins','fin_free','engage_fin',
                        'drawer','drawer_pushed','drawer_parts','roller_parts','drawer_pulled','drawer_stop','two_levels','engage_stack','engage_rack',
                        'devices','holder_cable','holder_pad','cable_wall','pocket_closed',
                        'watch_fit','watch_cases','watch_rack','watch_foot','watch_fins','watch_side_by_side'),
  # Variante: zusaetzliche -D-Setzungen (durch Komma getrennt), z. B. 'n_slots=4,slot_4="tablet",n_usb=4'
  [string]$Variant = '',
  [string]$Tag = ''
)
$ErrorActionPreference = 'Stop'
# Per Komma übergebene Testliste zulassen (-Tests a,b,c)
$Tests = @($Tests | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ })
$varArgs = @()
if ($Variant) { $varArgs = @($Variant -split ',' | ForEach-Object { '-D'; $_.Trim() }) }
$here = $PSScriptRoot
$outDir = Join-Path $here 'out'
New-Item -ItemType Directory -Path $outDir -Force | Out-Null

$jobs = foreach ($t in $Tests) {
  Start-ThreadJob -ArgumentList $t, $OpenScad, $here, $outDir, $varArgs, $Tag -ScriptBlock {
    param($t, $OpenScad, $here, $outDir, $varArgs, $Tag)
    $out = Join-Path $outDir ("jt_{0}{1}.stl" -f $t, $Tag)
    if (Test-Path $out) { Remove-Item $out -Force }
    $t0 = Get-Date
    $log = & $OpenScad --render -o $out '-D' ('which="{0}"' -f $t) @varArgs (Join-Path $here 'joint_test.scad') 2>&1
    $empty = [bool]($log | Select-String 'Top level object is empty')
    # OpenSCAD 2021: "ERROR:" / "Ignoring unknown"; ab 2026 zusaetzlich "Status: <Fehler>" (NoError = ok)
    $err   = $log | Select-String '^\s*ERROR:|Ignoring unknown|Status:\s+(?!NoError)\S'
    $vol = if (Test-Path $out) { & (Join-Path $here 'measure_stl.ps1') -Path $out } else { '' }
    $res = if ($err) { "FEHLER: $($err -join ' | ')" } elseif ($empty) { 'LEER (ok)' } else { $vol }
    "{0,-14} {1,4} s  {2}" -f $t, [int]((Get-Date) - $t0).TotalSeconds, $res
  }
}
$jobs | Receive-Job -Wait -AutoRemoveJob
