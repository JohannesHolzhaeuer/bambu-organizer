# Repliziert Bambu Studios Pruefung "reversed faces" (MeshDiagnostics.cpp, 2.9.x)
# auf dem Mesh einer 3MF-Platte: Kanten-Diagnostik ueber Vertex-Indizes und
# Strahlentest (46 Strahlen von aussen, aeusster Treffer darf keine Rueckseite sein).
# -F32: Vertices wie beim Laden in Bambu Studio auf float32 runden (so wird getestet).
# Prueft jedes <object>-Mesh der Datei einzeln.
param([switch]$F32, [Parameter(Mandatory, ValueFromRemainingArguments)][string[]]$Paths)
Add-Type -AssemblyName System.IO.Compression.FileSystem
Add-Type -TypeDefinition @"
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text;
using System.Xml;

public static class BbsCheck {
  struct V { public double x, y, z; }
  struct Hit : IComparable<Hit> { public double t, u, v; public int face; public int CompareTo(Hit o) => t.CompareTo(o.t); }

  static V Sub(V a, V b) => new V { x = a.x - b.x, y = a.y - b.y, z = a.z - b.z };
  static V Add(V a, V b) => new V { x = a.x + b.x, y = a.y + b.y, z = a.z + b.z };
  static V Mul(V a, double s) => new V { x = a.x * s, y = a.y * s, z = a.z * s };
  static V Cross(V a, V b) => new V { x = a.y*b.z - a.z*b.y, y = a.z*b.x - a.x*b.z, z = a.x*b.y - a.y*b.x };
  static double Dot(V a, V b) => a.x*b.x + a.y*b.y + a.z*b.z;
  static double Len(V a) => Math.Sqrt(Dot(a, a));
  static string F(V a) => string.Format(CultureInfo.InvariantCulture, "({0:0.###}, {1:0.###}, {2:0.###})", a.x, a.y, a.z);

  // Ein Objekt-Mesh pruefen (Kanten + Strahlen), Rueckgabe: Text
  static string Check(List<V> verts, List<int[]> tris, string name) {
    var sb = new StringBuilder();
    sb.AppendFormat("{0}: {1} Vertices, {2} Dreiecke\n", name, verts.Count, tris.Count);

    // ---- Kanten-Diagnostik (indexbasiert, wie its_edge_diagnostics) ----
    var edges = new Dictionary<ulong, List<int>>();
    for (int f = 0; f < tris.Count; f++) {
      var t = tris[f];
      for (int i = 0; i < 3; i++) {
        int a = t[i], b = t[(i + 1) % 3];
        if (a == b) continue;
        int fwd = a < b ? 1 : -1;
        ulong key = (ulong)Math.Min(a, b) << 32 | (uint)Math.Max(a, b);
        List<int> l; if (!edges.TryGetValue(key, out l)) { l = new List<int>(); edges[key] = l; }
        l.Add(fwd);
      }
    }
    int open = 0, nm = 0, same = 0;
    foreach (var l in edges.Values) {
      if (l.Count == 1) open++; else if (l.Count > 2) nm++;
      if (l.Count(x => x > 0) >= 2 || l.Count(x => x < 0) >= 2) same++;
    }
    sb.AppendFormat("   open_edges={0} non_manifold_edges={1} same_direction_edges={2}\n", open, nm, same);
    if (open != 0) { sb.Append("   -> Strahlentest wird von BBS uebersprungen (nicht waasserdicht)\n"); return sb.ToString(); }
    if (nm != 0 || same != 0) { sb.Append("   -> FLAG ueber Kanten\n"); return sb.ToString(); }

    // ---- Strahlentest (detect_visible_backfaces) ----
    V bmin = verts[0], bmax = verts[0];
    foreach (var v in verts) {
      bmin = new V { x = Math.Min(bmin.x, v.x), y = Math.Min(bmin.y, v.y), z = Math.Min(bmin.z, v.z) };
      bmax = new V { x = Math.Max(bmax.x, v.x), y = Math.Max(bmax.y, v.y), z = Math.Max(bmax.z, v.z) };
    }
    V center = Mul(Add(bmin, bmax), 0.5), extent = Sub(bmax, bmin);
    double radius = 0.5 * Len(extent);
    double maxExt = Math.Max(extent.x, Math.Max(extent.y, extent.z));
    double standoff = radius + Math.Max(maxExt * 0.05, 1.0);
    sb.AppendFormat("   AABB {0} .. {1}, radius {2:0.0}, standoff {3:0.0}\n", F(bmin), F(bmax), radius, standoff);

    var dirs = new List<V>();
    for (int x = -1; x <= 1; x++) for (int y = -1; y <= 1; y++) for (int z = -1; z <= 1; z++)
      if (x != 0 || y != 0 || z != 0) dirs.Add(new V { x = x, y = y, z = z });
    double golden = 2.399963229728653;
    for (int i = 0; i < 20; i++) {
      double y = 1.0 - 2.0 * (i + 0.5) / 20, r = Math.Sqrt(Math.Max(0, 1 - y * y)), phi = i * golden;
      dirs.Add(new V { x = r * Math.Cos(phi), y = y, z = r * Math.Sin(phi) });
    }

    int nRay = 0, nMiss = 0, nOdd = 0, nCoincident = 0, nBoundary = 0, nGraze = 0, nSliver = 0, nFront = 0, nBack = 0, nCoplanar = 0;
    foreach (var d0 in dirs) {
      V dir = Mul(d0, 1.0 / Len(d0));
      nRay++;
      V origin = Add(center, Mul(dir, standoff)), ray = Mul(dir, -1);
      var hits = new List<Hit>();
      for (int f = 0; f < tris.Count; f++) {
        var t = tris[f];
        V v0 = verts[t[0]], v1 = verts[t[1]], v2 = verts[t[2]];
        // Moeller-Trumbore wie intersect_triangle(): u/v-Bounds gegen det, eps relativ zur Ausdehnung
        V e1 = Sub(v1, v0), e2 = Sub(v2, v0);
        V pvec = Cross(ray, e2);
        double det = Dot(e1, pvec);
        double eps = 1e-6 / (maxExt * maxExt);
        if (Math.Abs(det) < eps) { nCoplanar++; continue; }
        V s = Sub(origin, v0);
        double u, v, tt;
        V q;
        if (det > 0) {
          u = Dot(s, pvec); if (u < 0.0 || u > det) continue;
          q = Cross(s, e1); v = Dot(ray, q); if (v < 0.0 || u + v > det) continue;
        } else {
          u = Dot(s, pvec); if (u > 0.0 || u < det) continue;
          q = Cross(s, e1); v = Dot(ray, q); if (v > 0.0 || u + v < det) continue;
        }
        double inv = 1.0 / det;
        tt = Dot(e2, q) * inv; u *= inv; v *= inv;
        if (tt < 1e-6) continue;
        hits.Add(new Hit { t = tt, u = u, v = v, face = f });
      }
      hits.Sort();
      if (hits.Count == 0) { nMiss++; continue; }
      if (hits.Count % 2 == 1) { nOdd++; continue; }
      if (hits[1].t - hits[0].t < radius * 1e-4) { nCoincident++; continue; }
      var hit = hits[0];
      var ti = tris[hit.face];
      V A = verts[ti[0]], B = verts[ti[1]], C = verts[ti[2]];
      V N = Cross(Sub(B, A), Sub(C, A));
      double nlen = Len(N);
      if (nlen < 2.0 * radius * radius * 1e-12) { nSliver++; continue; }
      N = Mul(N, 1.0 / nlen);
      double w = 1.0 - hit.u - hit.v;
      if (Math.Min(hit.u, Math.Min(hit.v, w)) <= 0.02) { nBoundary++; continue; }
      double nRayDot = Dot(N, ray);
      if (Math.Abs(nRayDot) < 0.08) { nGraze++; continue; }
      V hitPt = Add(origin, Mul(ray, hit.t));
      V Vv = Sub(origin, hitPt);
      double ndot = Dot(N, Vv);
      if (ndot < -1e-4) {
        nBack++;
        sb.AppendFormat("   RUECKSEITE: dir={0} Treffer face {1} bei {2} uvw=({3:0.###},{4:0.###},{5:0.###}) N={6} ndot={7:0.###}\n      Dreieck {8} {9} {10}\n",
          F(dir), hit.face, F(hitPt), hit.u, hit.v, w, F(N), ndot, F(A), F(B), F(C));
      } else nFront++;
    }
    sb.AppendFormat("   Strahlen: {0} miss={1} odd={2} coplanar={3} coincident={4} sliver={5} boundary={6} graze={7} front={8} back={9}\n",
      nRay, nMiss, nOdd, nCoplanar, nCoincident, nSliver, nBoundary, nGraze, nFront, nBack);
    sb.AppendFormat("   ERGEBNIS: {0}\n", nBack > 0 ? "FLAG (Umgekehrte Flaechen erkannt)" : "ok (keine sichtbare Rueckseite)");
    return sb.ToString();
  }

  static double Num(string s, bool f32) {
    double d = double.Parse(s, CultureInfo.InvariantCulture);
    return f32 ? (double)(float)d : d;
  }

  public static string Run(string path, bool f32) {
    var sb = new StringBuilder();
    var verts = new List<V>(); var tris = new List<int[]>();
    int obj = 0;
    Action flush = () => {
      if (tris.Count > 0) { obj++; sb.Append(Check(verts, tris, Path.GetFileName(path) + " Objekt " + obj)); }
      verts = new List<V>(); tris = new List<int[]>();
    };
    using (var zip = System.IO.Compression.ZipFile.OpenRead(path)) {
      var entry = zip.GetEntry("3D/3dmodel.model");
      using (var stream = entry.Open()) {
        using (var xr = XmlReader.Create(stream)) {
          while (xr.Read()) {
            if (xr.NodeType != XmlNodeType.Element) continue;
            if (xr.Name == "object") flush();
            else if (xr.Name == "vertex") {
              verts.Add(new V { x = Num(xr.GetAttribute("x"), f32), y = Num(xr.GetAttribute("y"), f32), z = Num(xr.GetAttribute("z"), f32) });
            } else if (xr.Name == "triangle") {
              tris.Add(new[] { int.Parse(xr.GetAttribute("v1")), int.Parse(xr.GetAttribute("v2")), int.Parse(xr.GetAttribute("v3")) });
            }
          }
        }
      }
    }
    flush();
    return sb.ToString();
  }
}
"@
foreach ($p in $Paths) { [BbsCheck]::Run((Resolve-Path $p).Path, $F32.IsPresent) }