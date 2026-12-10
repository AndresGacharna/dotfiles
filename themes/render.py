#!/usr/bin/env python3
"""Pinta las plantillas de matugen con una paleta fija (sin generar colores del fondo).

Uso: python3 -I render.py <paleta.json>
Lee ~/.config/matugen/config.toml, rellena cada plantilla con los roles Material 3
derivados de la paleta y escribe en su output_path. {{image}} se reemplaza por el fondo
actual de Quickshell (background.wallpaperPath).
"""
import json, os, re, sys, tomllib

def rgb(h): h = h.lstrip("#"); return [int(h[i:i+2], 16) for i in (0, 2, 4)]
def hexc(c): return "#%02x%02x%02x" % tuple(max(0, min(255, round(v))) for v in c)
def mix(a, b, t):  # t=0 -> a, t=1 -> b
    a, b = rgb(a), rgb(b); return hexc([a[i] + (b[i] - a[i]) * t for i in range(3)])

def roles(p):
    c, m, b = p["crust"], p["mantle"], p["base"]
    s0, s1, s2, ov, sub, tx = p["surface0"], p["surface1"], p["surface2"], p["overlay"], p["subtext"], p["text"]
    r = {
        "background": b, "on_background": tx,
        "surface": b, "surface_dim": b, "surface_bright": s1, "on_surface": tx,
        "surface_variant": s0, "on_surface_variant": sub,
        "surface_container_lowest": c, "surface_container_low": m,
        "surface_container": mix(b, s0, 0.45), "surface_container_high": s0, "surface_container_highest": s1,
        "outline": ov, "outline_variant": s1,
        "inverse_surface": tx, "inverse_on_surface": b,
        "shadow": "#000000", "scrim": "#000000",
    }
    for name in ("primary", "secondary", "tertiary", "error"):
        col = p[name]
        r[name] = col
        r["on_" + name] = c
        r[name + "_container"] = mix(b, col, 0.35)
        r["on_" + name + "_container"] = mix(col, "#ffffff", 0.7)
        if name != "error":
            r[name + "_fixed"] = mix(col, "#ffffff", 0.55)
            r[name + "_fixed_dim"] = col
            r["on_" + name + "_fixed"] = c
            r["on_" + name + "_fixed_variant"] = mix(b, col, 0.35)
    r["inverse_primary"] = mix(b, p["primary"], 0.6)
    r["surface_tint"] = r["source_color"] = p["primary"]
    return r

def render(text, r):
    def sub(mt):
        role, _variant, fmt = mt.group(1), mt.group(2), mt.group(3)
        h = r[role]
        if fmt == "hex": return h
        if fmt == "hex_stripped": return h[1:]
        if fmt in ("red", "green", "blue"): return str(rgb(h)[("red", "green", "blue").index(fmt)])
        raise KeyError(fmt)
    return re.sub(r"\{\{\s*colors\.([a-z_]+)\.(default|light|dark)\.([a-z_]+)\s*\}\}", sub, text)

def main():
    p = json.load(open(sys.argv[1])); r = roles(p)
    try:
        ii = json.load(open(os.path.expanduser("~/.config/illogical-impulse/config.json")))
        image = ii["background"]["wallpaperPath"]
    except Exception:
        image = ""
    cfg = tomllib.load(open(os.path.expanduser("~/.config/matugen/config.toml"), "rb"))
    for name, t in cfg.get("templates", {}).items():
        src = os.path.expanduser(t["input_path"]); dst = os.path.expanduser(t["output_path"])
        text = open(src).read().replace("{{image}}", image)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        tmp = dst + ".tmp"; open(tmp, "w").write(render(text, r)); os.replace(tmp, dst)

if __name__ == "__main__":
    main()
