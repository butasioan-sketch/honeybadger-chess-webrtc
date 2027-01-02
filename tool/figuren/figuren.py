"""Honey Badger Chess – eigene 3D-Schachfiguren, gerendert als Bilder.

Aufruf (schwerer Job!):
  SCHWER_AGENT=claude-chess schwer blender -b -P tool/figuren/figuren.py -- AUSGABE [FIGUREN] [SAMPLES]

  AUSGABE  Ordner für PNGs (z. B. build/figuren)
  FIGUREN  z. B. "wK,bK" (Standard: alle 12)
  SAMPLES  Cycles-Samples (Standard 96)

Danach in WebP umwandeln (die App lädt assets/figuren/*.webp):
  python3 tool/figuren/nach_webp.py build/figuren assets/figuren

Alle Figuren nutzen dieselbe Kamera – dadurch stimmen die Größen
zueinander, und jede Figur steht im Bild auf derselben Grundlinie.
Die Formen sind eigene Drechsel-Profile im klassischen Stil; der Springer
ist eine eigene Silhouette. Keine fremden Modelle.
"""

import math
import os
import sys

import bmesh
import bpy
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
AUSGABE = os.path.abspath(argv[0] if argv else "figuren-render")
WAHL = set(argv[1].split(",")) if len(argv) > 1 and argv[1] else None
SAMPLES = int(argv[2]) if len(argv) > 2 else 96
os.makedirs(AUSGABE, exist_ok=True)


# ------------------------------------------------------------------ Szene
def leeren():
    bpy.ops.wm.read_factory_settings(use_empty=True)


def szene(schwarz=False):
    s = bpy.context.scene
    s.render.engine = "CYCLES"
    s.cycles.device = "CPU"
    s.cycles.samples = SAMPLES
    s.cycles.use_adaptive_sampling = True
    s.cycles.adaptive_threshold = 0.015
    try:
        s.cycles.use_denoising = True
        s.cycles.denoiser = "OPENIMAGEDENOISE"
    except Exception:
        s.cycles.use_denoising = False
    s.render.resolution_x = 384
    s.render.resolution_y = 384
    s.render.film_transparent = True
    s.render.image_settings.file_format = "PNG"
    s.render.image_settings.color_mode = "RGBA"
    s.view_settings.view_transform = "AgX" if "AgX" in [
        v.identifier for v in s.view_settings.bl_rna.properties["view_transform"].enum_items
    ] else "Filmic"
    s.view_settings.look = "None"
    s.view_settings.exposure = -0.3

    welt = bpy.data.worlds.new("Welt")
    s.world = welt
    welt.use_nodes = True
    bg = welt.node_tree.nodes["Background"]
    # Wenig Umgebungslicht: sonst spiegelt der Lack überall grau und
    # Ebenholz wirkt wie Nussbaum (Kontrast-Runde 02.01.2027).
    bg.inputs["Color"].default_value = (0.42, 0.40, 0.38, 1)
    bg.inputs["Strength"].default_value = 0.04 if schwarz else 0.10

    # Kamera: orthografisch, leicht von oben (wie am Tisch sitzend).
    cam_d = bpy.data.cameras.new("Kamera")
    cam_d.type = "ORTHO"
    cam_d.ortho_scale = 2.25
    cam = bpy.data.objects.new("Kamera", cam_d)
    s.collection.objects.link(cam)
    hoehe = math.radians(20)
    ziel = Vector((0, 0, 0.93))
    abstand = 10
    cam.location = ziel + Vector((0, -math.cos(hoehe), math.sin(hoehe))) * abstand
    richtung = ziel - cam.location
    cam.rotation_euler = richtung.to_track_quat("-Z", "Y").to_euler()
    s.camera = cam

    def flaeche(name, ort, staerke, groesse, farbe=(1, 1, 1)):
        d = bpy.data.lights.new(name, "AREA")
        d.energy = staerke
        d.size = groesse
        d.color = farbe
        o = bpy.data.objects.new(name, d)
        o.location = ort
        s.collection.objects.link(o)
        r = Vector((0, 0, 0.8)) - Vector(ort)
        o.rotation_euler = r.to_track_quat("-Z", "Y").to_euler()

    # Hauptlicht kleiner und stärker: klare Richtung, Tiefe in Rillen und
    # Sockelringen. Zwei Randlichter von hinten oben zeichnen eine helle
    # Kontur (wichtig für Schwarz auf dunklem Feld).
    flaeche("Haupt", (-3.4, -3.2, 4.2), 1500, 1.5, (1.0, 0.94, 0.85))
    # Elfenbein braucht wenig Randlicht (sonst flach), Ebenholz viel.
    rand = 1.0 if schwarz else 0.35
    flaeche("Kante", (3.0, 3.2, 3.0), 1300 * rand, 1.0, (0.92, 0.95, 1.0))
    flaeche("Rand", (-2.6, 3.4, 3.6), 1000 * rand, 0.9, (1.0, 0.96, 0.90))
    flaeche("Fuell", (3.6, -3.0, 1.2), 40, 3.0)

    # Schattenfänger: nur der weiche Schatten landet im Bild.
    bpy.ops.mesh.primitive_plane_add(size=8, location=(0, 0, 0))
    boden = bpy.context.active_object
    boden.is_shadow_catcher = True
    # Der Boden darf sich nicht im Lack spiegeln und kein Licht hochwerfen:
    # sonst wird Ebenholz grau (Spiegelung der hell beleuchteten Fläche)
    # und Elfenbein flach (Aufhellung von unten).
    boden.visible_glossy = False
    boden.visible_diffuse = False
    return s


# ------------------------------------------------------------------ Material
def holz(name, farbe, dunkler, rau, lack, kante=(0.35, 0.30, 0.26),
         rille=(0.35, 0.25, 0.18)):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    nt = m.node_tree
    p = nt.nodes["Principled BSDF"]
    p.inputs["Roughness"].default_value = rau
    for k, v in (("Coat Weight", lack), ("Coat Roughness", 0.08),
                 ("Subsurface Weight", 0.04), ("Specular IOR Level", 0.5)):
        if k in p.inputs:
            p.inputs[k].default_value = v
    # Maserung: gestrecktes Rauschen entlang der Drehachse.
    tk = nt.nodes.new("ShaderNodeTexCoord")
    mp = nt.nodes.new("ShaderNodeMapping")
    mp.inputs["Scale"].default_value = (9, 9, 1.4)
    rs = nt.nodes.new("ShaderNodeTexNoise")
    rs.inputs["Scale"].default_value = 3.0
    rs.inputs["Detail"].default_value = 6
    rs.inputs["Distortion"].default_value = 2.2
    rp = nt.nodes.new("ShaderNodeValToRGB")
    rp.color_ramp.elements[0].position = 0.35
    rp.color_ramp.elements[0].color = (*farbe, 1)
    rp.color_ramp.elements[1].position = 0.75
    rp.color_ramp.elements[1].color = (*dunkler, 1)
    nt.links.new(tk.outputs["Object"], mp.inputs["Vector"])
    nt.links.new(mp.outputs["Vector"], rs.inputs["Vector"])
    nt.links.new(rs.outputs["Fac"], rp.inputs["Fac"])
    # Kanten dunkler (wie echtes Holz im Seitenlicht): klare Silhouette,
    # auch Elfenbein auf hellem Feld bleibt gut abgegrenzt.
    lw = nt.nodes.new("ShaderNodeLayerWeight")
    lw.inputs["Blend"].default_value = 0.42
    kr = nt.nodes.new("ShaderNodeValToRGB")
    kr.color_ramp.elements[0].position = 0.12
    kr.color_ramp.elements[0].color = (1, 1, 1, 1)
    kr.color_ramp.elements[1].position = 0.80
    kr.color_ramp.elements[1].color = (*kante, 1)
    mix = nt.nodes.new("ShaderNodeMixRGB")
    mix.blend_type = "MULTIPLY"
    mix.inputs["Fac"].default_value = 1.0
    nt.links.new(lw.outputs["Facing"], kr.inputs["Fac"])
    nt.links.new(rp.outputs["Color"], mix.inputs["Color1"])
    nt.links.new(kr.outputs["Color"], mix.inputs["Color2"])
    # Umgebungsverdeckung: Rillen, Sockelringe, Zinnen und Maul dunkler.
    ao = nt.nodes.new("ShaderNodeAmbientOcclusion")
    ao.samples = 16
    ao.inputs["Distance"].default_value = 0.12
    ar = nt.nodes.new("ShaderNodeValToRGB")
    ar.color_ramp.elements[0].position = 0.35
    ar.color_ramp.elements[0].color = (*rille, 1)
    ar.color_ramp.elements[1].position = 1.0
    ar.color_ramp.elements[1].color = (1, 1, 1, 1)
    nt.links.new(ao.outputs["AO"], ar.inputs["Fac"])
    mix2 = nt.nodes.new("ShaderNodeMixRGB")
    mix2.blend_type = "MULTIPLY"
    mix2.inputs["Fac"].default_value = 1.0
    nt.links.new(mix.outputs["Color"], mix2.inputs["Color1"])
    nt.links.new(ar.outputs["Color"], mix2.inputs["Color2"])
    nt.links.new(mix2.outputs["Color"], p.inputs["Base Color"])
    return m


def gold(leuchten=0.35):
    m = bpy.data.materials.new("Gold")
    m.use_nodes = True
    p = m.node_tree.nodes["Principled BSDF"]
    p.inputs["Base Color"].default_value = (0.86, 0.62, 0.22, 1)
    p.inputs["Metallic"].default_value = 1.0
    p.inputs["Roughness"].default_value = 0.20
    # Seit der Boden nicht mehr spiegelt und die Umgebung dunkler ist, hätte
    # Gold kaum etwas zu spiegeln und wirkte bronzen: leichtes Eigenleuchten
    # hält König und Dame golden.
    p.inputs["Emission Color"].default_value = (0.86, 0.60, 0.18, 1)
    p.inputs["Emission Strength"].default_value = leuchten
    return m


# ------------------------------------------------------------------ Formen
def bogen(cx, cz, r, von, bis, n=14):
    """Punkte eines Kreisbogens im Profil (Winkel in Grad, 0 = außen)."""
    return [(cx + r * math.cos(math.radians(von + (bis - von) * i / n)),
             cz + r * math.sin(math.radians(von + (bis - von) * i / n)))
            for i in range(n + 1)]


SOCKEL = [(0, 0), (0.43, 0), (0.45, 0.015), (0.455, 0.05), (0.445, 0.085),
          (0.42, 0.10), (0.39, 0.108), (0.385, 0.125), (0.40, 0.145),
          (0.39, 0.165), (0.35, 0.175)]


def drehen(name, profil, mat, stufen=96):
    """Drechseln: Profil (Radius, Höhe) um die Z-Achse drehen."""
    me = bpy.data.meshes.new(name)
    bm = bmesh.new()
    ringe = []
    for i in range(stufen):
        w = 2 * math.pi * i / stufen
        ring = [bm.verts.new((max(r, 0.0) * math.cos(w), max(r, 0.0) * math.sin(w), z))
                for r, z in profil]
        ringe.append(ring)
    for i in range(stufen):
        a, b = ringe[i], ringe[(i + 1) % stufen]
        for j in range(len(profil) - 1):
            try:
                bm.faces.new((a[j], b[j], b[j + 1], a[j + 1]))
            except ValueError:
                pass
    bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-5)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bm.to_mesh(me)
    bm.free()
    o = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(o)
    glatt(o, 40)
    o.data.materials.append(mat)
    return o


def glatt(o, winkel):
    for p in o.data.polygons:
        p.use_smooth = True
    if hasattr(o.data, "use_auto_smooth"):
        o.data.use_auto_smooth = True
        o.data.auto_smooth_angle = math.radians(winkel)


def abziehen(o, schneider):
    mod = o.modifiers.new("Schnitt", "BOOLEAN")
    mod.operation = "DIFFERENCE"
    mod.solver = "EXACT"
    mod.object = schneider
    bpy.context.view_layer.objects.active = o
    bpy.ops.object.modifier_apply(modifier=mod.name)
    bpy.data.objects.remove(schneider, do_unlink=True)


def quader(groesse, ort, drehung=(0, 0, 0)):
    bpy.ops.mesh.primitive_cube_add(size=1, location=ort, rotation=drehung)
    q = bpy.context.active_object
    q.scale = groesse
    bpy.ops.object.transform_apply(scale=True)
    return q


def kugel(r, ort, mat):
    bpy.ops.mesh.primitive_uv_sphere_add(radius=r, location=ort, segments=48, ring_count=24)
    k = bpy.context.active_object
    bpy.ops.object.shade_smooth()
    k.data.materials.append(mat)
    return k


def bauer(m, g):
    p = SOCKEL + [(0.27, 0.22), (0.19, 0.33), (0.145, 0.46), (0.125, 0.56),
                  (0.205, 0.595), (0.215, 0.615), (0.205, 0.635), (0.12, 0.655)]
    p += bogen(0, 0.80, 0.17, -58, 90, 20)
    drehen("Bauer", p, m)


def turm(m, g):
    p = SOCKEL + [(0.31, 0.21), (0.27, 0.33), (0.245, 0.55), (0.24, 0.74),
                  (0.265, 0.79), (0.30, 0.82), (0.32, 0.845), (0.32, 1.06),
                  (0.235, 1.06), (0.235, 0.99), (0.0, 0.99)]
    o = drehen("Turm", p, m)
    for i in range(4):
        w = math.radians(45 * i + 22.5)
        abziehen(o, quader((0.9, 0.085, 0.16), (0, 0, 1.06), (0, 0, w)))
    glatt(o, 40)


def laeufer(m, g):
    p = SOCKEL + [(0.28, 0.21), (0.20, 0.34), (0.155, 0.52), (0.13, 0.74),
                  (0.215, 0.785), (0.225, 0.81), (0.215, 0.835), (0.13, 0.86),
                  (0.165, 0.91), (0.19, 0.99), (0.195, 1.06), (0.18, 1.13),
                  (0.14, 1.21), (0.085, 1.28), (0.045, 1.315), (0.0, 1.325)]
    o = drehen("Laeufer", p, m)
    abziehen(o, quader((0.5, 0.042, 0.3), (0.13, 0, 1.15), (0, math.radians(-38), 0)))
    glatt(o, 40)
    kugel(0.058, (0, 0, 1.37), m)


def dame(m, g):
    p = SOCKEL + [(0.31, 0.21), (0.22, 0.36), (0.17, 0.58), (0.14, 0.95),
                  (0.235, 1.0), (0.245, 1.025), (0.235, 1.05), (0.15, 1.075),
                  (0.18, 1.16), (0.235, 1.30), (0.27, 1.385), (0.255, 1.405),
                  (0.20, 1.385), (0.15, 1.40), (0.13, 1.45), (0.09, 1.50),
                  (0.0, 1.515)]
    drehen("Dame", p, m)
    for i in range(9):
        w = 2 * math.pi * i / 9
        kugel(0.036, (0.262 * math.cos(w), 0.262 * math.sin(w), 1.43), g)
    kugel(0.062, (0, 0, 1.57), g)


def koenig(m, g):
    p = SOCKEL + [(0.315, 0.21), (0.225, 0.37), (0.175, 0.62), (0.15, 1.02),
                  (0.245, 1.07), (0.255, 1.095), (0.245, 1.12), (0.16, 1.145),
                  (0.20, 1.27), (0.245, 1.43), (0.225, 1.46), (0.13, 1.48),
                  (0.11, 1.54), (0.06, 1.58), (0.0, 1.585)]
    drehen("Koenig", p, m)
    q = quader((0.075, 0.075, 0.30), (0, 0, 1.72))
    quer = quader((0.23, 0.075, 0.075), (0, 0, 1.76))
    u = q.modifiers.new("Eins", "BOOLEAN")
    u.operation = "UNION"
    u.solver = "EXACT"
    u.object = quer
    bpy.context.view_layer.objects.active = q
    bpy.ops.object.modifier_apply(modifier=u.name)
    bpy.data.objects.remove(quer, do_unlink=True)
    b = q.modifiers.new("Fase", "BEVEL")
    b.width = 0.016
    b.segments = 4
    b.limit_method = "ANGLE"
    bpy.ops.object.shade_smooth()
    glatt(q, 50)
    q.data.materials.append(g)


# Eigene Springer-Silhouette (x nach vorn/links, z nach oben).
SPRINGER = [(0.23, 0.20), (0.27, 0.42), (0.285, 0.66), (0.25, 0.90),
            (0.17, 1.08), (0.10, 1.19), (0.075, 1.31), (0.035, 1.345),
            (0.0, 1.27), (-0.05, 1.205), (-0.13, 1.16), (-0.23, 1.06),
            (-0.32, 0.95), (-0.375, 0.875), (-0.37, 0.83), (-0.33, 0.795),
            (-0.24, 0.80), (-0.15, 0.755), (-0.10, 0.66), (-0.14, 0.50),
            (-0.22, 0.34), (-0.25, 0.20)]


def springer(m, g):
    p = SOCKEL + [(0.31, 0.205), (0.30, 0.24), (0.0, 0.24)]
    drehen("SpringerSockel", p, m)
    me = bpy.data.meshes.new("Kopf")
    bm = bmesh.new()
    vs = [bm.verts.new((x, 0, z)) for x, z in SPRINGER]
    bm.faces.new(vs)
    bm.to_mesh(me)
    bm.free()
    o = bpy.data.objects.new("Kopf", me)
    bpy.context.scene.collection.objects.link(o)
    bpy.context.view_layer.objects.active = o
    o.select_set(True)
    s = o.modifiers.new("Dicke", "SOLIDIFY")
    s.thickness = 0.25
    s.offset = 0
    b = o.modifiers.new("Fase", "BEVEL")
    b.width = 0.055
    b.segments = 5
    b.limit_method = "ANGLE"
    u = o.modifiers.new("Glatt", "SUBSURF")
    u.levels = 2
    u.render_levels = 2
    # Modifikatoren anwenden, dann Kopf formen: Maul schmal, Hals kräftig.
    for mod in list(o.modifiers):
        bpy.ops.object.modifier_apply(modifier=mod.name)
    for v in o.data.vertices:
        x, z = v.co.x, v.co.z
        vorn = min(max((x + 0.38) / 0.62, 0.0), 1.0)      # 0 = Maul, 1 = Nacken
        oben = min(max((z - 1.15) / 0.2, 0.0), 1.0)       # Ohren schmal
        f = (0.52 + 0.48 * vorn ** 0.8) * (1 - 0.45 * oben)
        # Wangen: leichte Wölbung unterhalb der Augen
        f *= 1 + 0.12 * math.exp(-((x + 0.10) ** 2 + (z - 0.95) ** 2) / 0.02)
        v.co.y *= f
    bpy.ops.object.shade_smooth()
    o.data.materials.append(m)
    # Augen auf der Oberfläche (Strahl von der Seite).
    for seite in (1, -1):
        ok, ort, normale, _ = o.ray_cast(Vector((-0.11, 2 * seite, 1.06)),
                                         Vector((0, -seite, 0)))
        if ok:
            k = kugel(0.026, ort, g)
            k.parent = o
    # 3/4-Drehung, damit der Kopf räumlich wirkt.
    o.rotation_euler = (0, 0, math.radians(-32))


FIGUREN = {"K": koenig, "Q": dame, "R": turm, "B": laeufer, "N": springer, "P": bauer}


# Wie viele Blickwinkel (je 22,5°) eine Figur braucht: drehsymmetrische
# Figuren sehen von überall gleich aus (Licht bleibt an der Kamera).
WINKEL = {"K": 8, "Q": 1, "R": 2, "B": 8, "N": 16, "P": 1}
# Drehschritt je Rahmen in Grad (muss zu lib/widgets/chess_board_view.dart
# figurSchritt passen).
SCHRITT = {"K": 45.0, "Q": 0.0, "R": 22.5, "B": 45.0, "N": 22.5, "P": 0.0}


def main():
    liste = [f + t for f in "wb" for t in "KQRBNP"]
    nur_winkel = os.environ.get("HBC_WINKEL")
    for code in liste:
        if WAHL and code not in WAHL:
            continue
        for i in range(WINKEL[code[1]]):
            if nur_winkel is not None and str(i) not in nur_winkel.split(","):
                continue
            leeren()
            s = szene(schwarz=code[0] == "b")
            if code[0] == "w":
                # Wärmeres Elfenbein, Kanten nur leicht dunkler (die feine
                # dunkle Kontur kommt in nach_webp.py dazu), Rillen deutlich.
                m = holz("Elfenbein", (0.62, 0.43, 0.20), (0.47, 0.30, 0.12),
                         0.38, 0.25, kante=(0.42, 0.32, 0.22),
                         rille=(0.30, 0.19, 0.10))
                s.view_settings.exposure = -0.85
            else:
                # Tieferes Ebenholz: fast schwarz, Glanz nur an den Kanten.
                m = holz("Ebenholz", (0.008, 0.005, 0.0035), (0.024, 0.013, 0.007),
                         0.26, 0.5, kante=(0.9, 0.9, 0.9),
                         rille=(0.4, 0.4, 0.4))
                p = m.node_tree.nodes["Principled BSDF"]
                p.inputs["Specular IOR Level"].default_value = 0.35
            # Weiß wird dunkler belichtet (-0,85): Gold dort stärker leuchten.
            FIGUREN[code[1]](m, gold(0.8 if code[0] == "w" else 0.35))
            # Alles an einen Dreh-Anker hängen: Rahmen i = Brett um i·Schritt
            # gedreht. Schwarz schaut zur anderen Seite (Springer sehen sich an).
            anker = bpy.data.objects.new("Anker", None)
            s.collection.objects.link(anker)
            for ob in list(s.objects):
                if ob.type == "MESH" and not ob.is_shadow_catcher and ob.parent is None:
                    ob.parent = anker
            basis = 0 if code[0] == "w" else 180
            anker.rotation_euler = (0, 0, math.radians(basis - SCHRITT[code[1]] * i))
            s.render.filepath = os.path.join(AUSGABE, "%s_%02d.png" % (code, i))
            bpy.ops.render.render(write_still=True)
            print("FIGUR FERTIG", code, i, flush=True)


main()
