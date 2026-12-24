# Analysiert ASCII-STLs: gespeicherte vs. geometrische Normalen, entartete Dreiecke,
# Kanten-Manigfaltigkeit, Orientierungskonsistenz, Schalen-Volumina (Vorzeichen).
param([Parameter(Mandatory, ValueFromRemainingArguments)][string[]]$Paths)
$inv = [System.Globalization.CultureInfo]::InvariantCulture
Add-Type -TypeDefinition @"
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text;

public static class StlCheck {
  struct V { public double x, y, z; }
  class Face { public V a, b, c; public double nx, ny, nz; }

  static V Sub(V p, V q) => new V { x = p.x - q.x, y = p.y - q.y, z = p.z - q.z };
  static V Cross(V p, V q) => new V { x = p.y*q.z - p.z*q.y, y = p.z*q.x - p.x*q.z, z = p.x*q.y - p.y*q.x };
  static double Dot(V p, V q) => p.x*q.x + p.y*q.y + p.z*q.z;
  static double Len(V p) => Math.Sqrt(Dot(p, p));

  static string S(V v) => string.Format(CultureInfo.InvariantCulture, "{0:F4},{1:F4},{2:F4}", v.x, v.y, v.z);

  public static string Analyze(string path) {
    var faces = new List<Face>();
    Face f = null; int vi = 0; bool inFacet = false;
    foreach (var raw in File.ReadLines(path)) {
      var line = raw.Trim();
      if (line.StartsWith("facet normal")) {
        var p = line.Split(new[]{' '}, StringSplitOptions.RemoveEmptyEntries);
        f = new Face { nx = double.Parse(p[2], CultureInfo.InvariantCulture),
                       ny = double.Parse(p[3], CultureInfo.InvariantCulture),
                       nz = double.Parse(p[4], CultureInfo.InvariantCulture) };
        vi = 0; inFacet = true;
      } else if (inFacet && line.StartsWith("vertex")) {
        var p = line.Split(new[]{' '}, StringSplitOptions.RemoveEmptyEntries);
        var v = new V { x = double.Parse(p[1], CultureInfo.InvariantCulture),
                        y = double.Parse(p[2], CultureInfo.InvariantCulture),
                        z = double.Parse(p[3], CultureInfo.InvariantCulture) };
        if (vi == 0) f.a = v; else if (vi == 1) f.b = v;
        else { f.c = v; faces.Add(f); inFacet = false; }
        vi++;
      }
    }
    int reversed = 0, degenerate = 0, zeroNormal = 0, intNormals = 0;
    foreach (var fc in faces) {
      if (fc.nx == Math.Round(fc.nx) && fc.ny == Math.Round(fc.ny) && fc.nz == Math.Round(fc.nz)) intNormals++;
      var n = Cross(Sub(fc.b, fc.a), Sub(fc.c, fc.a));
      double len = Len(n), sl = Math.Sqrt(fc.nx*fc.nx + fc.ny*fc.ny + fc.nz*fc.nz);
      if (len < 1e-9) { degenerate++; continue; }
      if (sl < 1e-9) { zeroNormal++; continue; }
      if (Dot(n, new V { x = fc.nx, y = fc.ny, z = fc.nz }) < 0) reversed++;
    }
    var edges = new Dictionary<string, List<Tuple<int, bool>>>();
    var parent = Enumerable.Range(0, faces.Count).ToArray();
    int Find(int i) { while (parent[i] != i) { parent[i] = parent[parent[i]]; i = parent[i]; } return i; }
    void Union(int i, int j) { int a = Find(i), b = Find(j); if (a != b) parent[a] = b; }
    Action<V, V, int> addEdge = (p, q, idx) => {
      string sp = S(p), sq = S(q);
      bool fwd = string.CompareOrdinal(sp, sq) <= 0;
      string k = fwd ? sp + "|" + sq : sq + "|" + sp;
      List<Tuple<int, bool>> l;
      if (!edges.TryGetValue(k, out l)) { l = new List<Tuple<int, bool>>(); edges[k] = l; }
      l.Add(Tuple.Create(idx, fwd));
    };
    for (int i = 0; i < faces.Count; i++) {
      var fc = faces[i];
      addEdge(fc.a, fc.b, i); addEdge(fc.b, fc.c, i); addEdge(fc.c, fc.a, i);
    }
    int boundary = 0, nonManifold = 0, inconsistent = 0;
    foreach (var kv in edges) {
      var l = kv.Value;
      if (l.Count == 1) boundary++;
      else if (l.Count > 2) nonManifold++;
      else {
        Union(l[0].Item1, l[1].Item1);
        if (l[0].Item2 == l[1].Item2) inconsistent++;
      }
    }
    var vol = new Dictionary<int, double>();
    for (int i = 0; i < faces.Count; i++) {
      var fc = faces[i];
      double v6 = Dot(fc.a, Cross(fc.b, fc.c)) / 6.0;
      int r = Find(i); double s; vol.TryGetValue(r, out s); vol[r] = s + v6;
    }
    var comps = vol.Values.OrderBy(v => v).ToList();
    double total = comps.Sum();
    var sb = new StringBuilder();
    sb.AppendFormat("{0}: {1} Dreiecke, gespeicherte Normale entgegengesetzt: {2}, entartet: {3}, Normale 0: {4}, ganzzahlige Normalen: {5}\n",
      Path.GetFileName(path), faces.Count, reversed, degenerate, zeroNormal, intNormals);
    sb.AppendFormat("   Kanten: offen {0}, nicht-manigfalt {1}, gleichgerichtet (invertiert) {2}; Schalen: {3} ({4}), Gesamtvolumen {5:F2} cm3",
      boundary, nonManifold, inconsistent, comps.Count,
      string.Join(", ", comps.Select(c => string.Format(CultureInfo.InvariantCulture, "{0:F2}", c / 1000.0))), total / 1000.0);
    return sb.ToString();
  }
}
"@
foreach ($p in $Paths) { [StlCheck]::Analyze((Resolve-Path $p).Path) }
