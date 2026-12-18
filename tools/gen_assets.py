# Generates every sprite (PNG), the pixel font and the sound effects (WAV) into ../assets.
# Stdlib only. Run from the project folder:  python tools/gen_assets.py
import math, os, random, struct, wave, zlib

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "assets")
os.makedirs(OUT, exist_ok=True)

# Paleta "Inferno Cassino" (also documented in PALETA.md)
PAL = {
    "k": "1a1020", "n": "2b1830", "w": "f4f0e8", "q": "b8b0c8", "v": "e8dcef", "V": "b9a6c9",
    "r": "d6304a", "R": "8a1a30", "m": "ff6b6b", "g": "f5c542", "G": "b07a1e", "y": "fff6a0",
    "o": "f08a24", "O": "a04a12", "b": "3a3a5c", "B": "5a5a8a", "c": "6ad1e3", "C": "2a7fa8",
    "p": "9b5de5", "P": "5a2a8a", "e": "3fa34d", "E": "1f6b35",
}
RGB = {k: tuple(int(v[i:i + 2], 16) for i in (0, 2, 4)) for k, v in PAL.items()}


def png(path, w, h, px):
    raw = b"".join(b"\x00" + bytes(c for p in px[y * w:(y + 1) * w] for c in p) for y in range(h))
    def chunk(t, d):
        return struct.pack(">I", len(d)) + t + d + struct.pack(">I", zlib.crc32(t + d) & 0xffffffff)
    with open(path, "wb") as f:
        f.write(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", w, h, 8, 6, 0, 0, 0))
                + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b""))


def C(rows, size):
    """Center each row inside `size` columns and pad to `size` rows."""
    out = []
    for r in rows:
        assert len(r) <= size, f"row too long: '{r}'"
        left = (size - len(r)) // 2
        out.append("." * left + r + "." * (size - len(r) - left))
    return out + ["." * size] * (size - len(out))


def M(halves, size):
    """Mirror left halves into symmetric rows."""
    return C([h + h[::-1] for h in halves], size)


def sheet(name, frames, size):
    """Frames side by side; row 0 = normal, row 1 = white silhouette (hit flash)."""
    w, h = size * len(frames), size * 2
    px = [(0, 0, 0, 0)] * (w * h)
    for i, fr in enumerate(frames):
        assert len(fr) == size, f"{name} frame {i}: {len(fr)} rows"
        for y, row in enumerate(fr):
            assert len(row) == size, f"{name} frame {i} row {y}: '{row}' has {len(row)}"
            for x, ch in enumerate(row):
                if ch == ".":
                    continue
                px[y * w + i * size + x] = RGB[ch] + (255,)
                px[(y + size) * w + i * size + x] = (255, 255, 255, 255)
    png(os.path.join(OUT, name + ".png"), w, h, px)


# ---------------- Dante (16) ----------------
DANTE = [
    "",
    "kkkkkkkk",
    "knnnnnnnnk",
    "knnnnnnnnnnk",
    "knnnvvvvnnnk",
    "knvvvvvvvvnk",
    "kvvkkvvkkvvk",
    "kvvkwvvkwvvk",
    "kmvvvvvvvvmk",
    "kvvwkkwvvk",
    "kRkkvvvvkkRk",
    "kRrknnrrnnkrRk",
    "kRrknnnnnnkrRk",
    "kRkVnnnnVkRk",
]
sheet("dante", [C(DANTE + ["kknnkknnkk", "kkk..kkk"], 16),
                C(DANTE + ["kkknnnnkkk", "kkkkkk"], 16)], 16)

# ---------------- enemies (16) ----------------
IMP = ["", "", "k........k", "kGk....kGk", "kGkkkkkGk", "krrrrrrrk", "krryrrryrrk", "krrkrrrkrrk",
       "krrrrrrrrrk", "krrkwkwkrrk", "kRrrrrrRk", "kRkRRRRRkRk", "kkRRRRRkk"]
sheet("diabinho", [C(IMP + ["kRk.kRk", "kk...kk"], 16), C(IMP + ["kRk...kRk", "kk.....kk"], 16)], 16)

BAT1 = ["", "", "", "k............k", "kP..........Pk", "kPP..kkkk..PPk", "kPPPkppppkPPPk",
        "kPPkpyppypkPPk", "kPkppppppkPk", "kkpwppwpkk", "kkppppkk", "kkkk"]
BAT2 = ["", "", "", "", "", "kkkk", "kppppk", "kkkpyppypkkk", "kPPkppppppkPPk", "kPPkkpwppwpkkPPk",
        "kPk.kkppppkk.kPk", "kk....kkkk....kk"]
sheet("morcego", [C(BAT1, 16), C(BAT2, 16)], 16)

DADO = ["", "", "kkkkkkkkkk", "kwwwwwwwwwwk", "kwrwwwwwwrwk", "kwwkwwwwkwwk", "kwwwkwwkwwwk",
        "kwwwwwwwwwwk", "kwwkkkkkkwwk", "kwwkrrrrkwwk", "kwrwwwwwwrwk", "kwwwwwwwwwwk",
        "kqwwwwwwwwqk", "kqqqqqqqqk"]
sheet("dado", [C(DADO + ["kk....kk"], 16), C(DADO + ["kk......kk"], 16)], 16)

CAV = ["", "kkkkkk", "kwwwwwwk", "kwwwwwwwwk", "kwwwwwwwwwwk", "kwkkkwwkkkwk", "kwkrkwwkrkwk",
       "kwkkkwwkkkwk", "kwwwwkkwwwwk", "kqwwwwwwqk"]
sheet("caveira", [C(CAV + ["kwkwkwkk", "kwwwwwwk", "kkkkkk"], 16),
                  C(CAV + ["kkkkkkkk", "kwkwkwkk", "kwwwwwwk", "kkkkkk"], 16)], 16)

OLHO = ["", "", "kkkkkk", "kkwwwwwwkk", "kwwwwwwwwwwk", "kwwwwrrrrwwwwk", "kwwwrrkkrrwwwk",
        "kwwwrrkkrrwwwk", "kwwwwrrrrwwwwk", "kwmwwwwwwmwk", "kkwwwwwwkk", "kkkkkk"]
sheet("olho", [C(OLHO + ["kRRk", "kR..Rk", "kR....Rk"], 16), C(OLHO + ["kRRk", "kRRk", "kR..Rk"], 16)], 16)

# ---------------- bosses (24) ----------------
DEMON = [
    "",
    "kk................kk",
    "kGk..............kGk",
    "kGk............kGk",
    "kGkkkkkkkkkkkkGk",
    "krrrrrrrrrrrrrrk",
    "krrrrrrrrrrrrrrrrk",
    "krryyyrrrrrryyyrrk",
    "krrykyrrrrrrykyrrk",
    "krrrrrrrrrrrrrrrrk",
    "krrrkkkkkkkkkkrrrk",
    "krrrkwkwkwkwkkrrrk",
    "kRrrrrrrrrrrrrRk",
    "kkkRRRRRRRRRRRRkkk",
    "kbbbkwwwrrrrwwwkbbbk",
    "kbbbbbkwwwkkwwwkbbbbbk",
    "kbBbbbbkwwrrwwkbbbbBbk",
    "krrkbbbbbkwwkbbbbbkrrk",
    "krrkbbbbbbkkbbbbbbkrrk",
    "kk.kbbbbbbbbbbbbk.kk",
    "kbbbbbkkbbbbbk",
]
sheet("demonio", [C(DEMON + ["kbbbbk..kbbbbk", "kkkkkkk..kkkkkkk"], 24),
                  C(DEMON + ["kbbbbk....kbbbbk", "kkkkkkk....kkkkkkk"], 24)], 24)

DAMA = ["", "..........kg", ".........kgy", "........kkkk", ".......kcccc", "......kccccc",
        "......kckkkc", "......kckykc", "......kccccc", "......kcccck", ".....kCccccc", ".....kCccccc",
        "....kCcccccc", "....kCcmcccc", "...kCccccccc", "...kCccccccc", "..kCcccccccc", "..kCCccccccc",
        ".kCCcccccccc", ".kCCCcccCccc"]
sheet("dama", [M(DAMA + ["kCkCCcCCkCCc", "kk.kk.kk.kk."], 24),
               M(DAMA + [".kCkCCkCCcCk", ".kk.kk.kk.kk"], 24)], 24)

CONDE = ["", "........k.kg", "........kggg", "........kgrg", ".......knnnn", ".......knvvn",
         ".......kvvvv", ".......kvkkv", ".......kvkrv", ".......kvvvv", ".......kvvwk", "......kRkvvv",
         ".....kRRRkvv", "....kRrrRknn", "...kRrrrRknr", "..kRrrrrRknr", ".kRrrrrRkvnr", ".kRrrrrRknnn",
         "kRrrrrRk.knn", "kRrrrrk..knn"]
sheet("conde", [M(CONDE + ["kRrrrk...kkn", "kRRk.....kk.", "kkk........."], 24),
                M(CONDE + [".kRrrk...kkn", ".kRRk....kk.", ".kkk........"], 24)], 24)

# ---------------- obstacles (16, grey so they can be tinted) ----------------
sheet("pilar", [M(["", "...kkkkk", "..kwwwww", "..kqqqqq"] + ["...kwqww"] * 8 +
                  ["..kqqqqq", ".kwwwwww", ".kqqqqqq", "..kkkkkk"], 16)], 16)
sheet("tumba", [M(["", "", ".....kkk", "...kkwww", "..kwwwww", "..kwwwwk", "..kwwwwk", "..kwwkkk",
                   "..kwwwwk", "..kwwwwk", "..kwwwww", "..kqwwww", "..kqqqqq", ".kbbbbbb", ".kkkkkkk"], 16)], 16)
sheet("cristal", [M(["", ".......k", "......kw", "......kw", ".....kww", "..k..kwq", ".kwk.kwq",
                     ".kwk.kwq", ".kwqkkwq", ".kwqkwwq", ".kwqkwqq", "..kqkwqq", "..kkkqqq",
                     ".kbbbbbb", "..kkkkkk"], 16)], 16)
sheet("portal", [M(["", "....kkkk", "...kgggg", "..kgkkkk", "..kgkyyy", ".kgkyyyy", ".kgkyyww",
                    ".kgkyyww", ".kgkyyww", ".kgkyyww", ".kgkyyww", ".kgkyyyy", ".kgkkkkk",
                    "kGGGGGGG", "kkkkkkkk"], 16)], 16)

# ---------------- small things (8) ----------------
sheet("pedra", [["........", "..kkk...", ".kqwwk..", "kqwwqqk.", "kqqqqbk.", ".kbbbk..", "..kkk...", "........"]], 8)
sheet("coin", [
    ["..kkkk..", ".kgggGk.", "kgyggGGk", "kgygggGk", "kgygggGk", "kggggGGk", ".kGGGGk.", "..kkkk.."],
    ["...kk...", "..kgGk..", "..kyGk..", "..kyGk..", "..kyGk..", "..kgGk..", "..kGGk..", "...kk..."],
], 8)
CHIP = ["..kkkk..", ".kXwwXk.", "kXDDDDXk", "kwDXXDwk", "kwDXXDwk", "kXDDDDXk", ".kXwwXk.", "..kkkk.."]
sheet("chip", [[r.replace("X", a).replace("D", b) for r in CHIP] for a, b in
               [("c", "C"), ("r", "R"), ("p", "P"), ("g", "G")]], 8)
HEART = [".kk.kk..", "krrkrrk.", "krwrrrk.", "krrrrRk.", ".krrRk..", "..kRk...", "...k....", "........"]
sheet("heart", [HEART, [r.replace("r", "n").replace("R", "n").replace("w", "b") for r in HEART]], 8)
GOTA = ["...k....", "..krk...", "..krk...", ".krrrk..", "krrmrrk.", "krrrmrk.", ".krrrk..", "..kkk..."]
sheet("gota", [GOTA, [r.replace("r", "n").replace("m", "b") for r in GOTA]], 8)
sheet("dice", [[".kkkkkk.", "kwwwwwwk", "kwrwwwwk", "kwwrrwwk", "kwwwwrwk", "kqwwwwqk", ".kkkkkk.", "........"]], 8)
sheet("power", [
    ["....kkk.", "...kyyk.", "..kyyk..", ".kyyyyk.", "..kkyyk.", "..kyyk..", ".kyk....", ".kk....."],  # frenesi
    ["kkk.kkk.", "kwk.kwk.", "krk.krk.", "krk.krk.", "krrkrrk.", "krrrrrk.", ".krrrk..", "..kkk..."],  # ima
    ["....kk..", "...kgk..", "..kkk...", ".kbbbk..", "kbBbbbk.", "kbbbbbk.", ".kbbbk..", "..kkk..."],  # bomba
    ["........", "kkkkkkk.", "krrrrrk.", "kwkrkwk.", "kwkrkwk.", ".k.k.k..", "........", "........"],  # mordida
], 8)
sheet("suits", [
    ["...w....", "..www...", ".wwwww..", "wwwwwww.", "wwwwwww.", ".w.w.w..", "...w....", "..www..."],
    ["........", ".ww.ww..", "wwwwwww.", "wwwwwww.", ".wwwww..", "..www...", "...w....", "........"],
    ["...w....", "..www...", ".wwwww..", "wwwwwww.", ".wwwww..", "..www...", "...w....", "........"],
    ["..www...", "..www...", "ww.w.ww.", "wwwwwww.", "ww.w.ww.", "...w....", "..www...", "........"],
], 8)

# floor tile, light grey noise: tinted per circle in game
rnd = random.Random(7)
floor = []
for i in range(16 * 16):
    v = rnd.random()
    g = 235 if v < 0.78 else 255 if v < 0.9 else 205
    floor.append((g, g, g, 255))
png(os.path.join(OUT, "floor.png"), 16, 16, floor)

# palette swatch
sw = []
keys = list(PAL)
for y in range(16):
    for x in range(16 * len(keys)):
        sw.append(RGB[keys[x // 16]] + (255,))
png(os.path.join(OUT, "paleta.png"), 16 * len(keys), 16, sw)

# ---------------- pixel font: 3x5 glyphs in 4x8 cells (row 0-1 accents, 7 cedilla) ----------------
GL = {
    "0": "### #.# #.# #.# ###", "1": ".#. ##. .#. .#. ###", "2": "### ..# ### #.. ###", "3": "### ..# .## ..# ###",
    "4": "#.# #.# ### ..# ..#", "5": "### #.. ### ..# ###", "6": "### #.. ### #.# ###", "7": "### ..# .#. .#. .#.",
    "8": "### #.# ### #.# ###", "9": "### #.# ### ..# ###", "A": ".#. #.# ### #.# #.#", "B": "##. #.# ##. #.# ##.",
    "C": ".## #.. #.. #.. .##", "D": "##. #.# #.# #.# ##.", "E": "### #.. ##. #.. ###", "F": "### #.. ##. #.. #..",
    "G": ".## #.. #.# #.# .##", "H": "#.# #.# ### #.# #.#", "I": "### .#. .#. .#. ###", "J": "..# ..# ..# #.# .#.",
    "K": "#.# #.# ##. #.# #.#", "L": "#.. #.. #.. #.. ###", "M": "#.# ### ### #.# #.#", "N": "##. #.# #.# #.# #.#",
    "O": ".#. #.# #.# #.# .#.", "P": "##. #.# ##. #.. #..", "Q": ".#. #.# #.# ##. .##", "R": "##. #.# ##. #.# #.#",
    "S": ".## #.. .#. ..# ##.", "T": "### .#. .#. .#. .#.", "U": "#.# #.# #.# #.# ###", "V": "#.# #.# #.# #.# .#.",
    "W": "#.# #.# ### ### #.#", "X": "#.# #.# .#. #.# #.#", "Y": "#.# #.# .#. .#. .#.", "Z": "### ..# .#. #.. ###",
    " ": "... ... ... ... ...", "!": ".#. .#. .#. ... .#.", "?": "##. ..# .#. ... .#.", ".": "... ... ... ... .#.",
    ":": "... .#. ... .#. ...", "%": "#.# ..# .#. #.. #.#", "+": "... .#. ### .#. ...", "-": "... ... ### ... ...",
    "/": "..# ..# .#. #.. #..", "'": ".#. .#. ... ... ...", "(": ".#. #.. #.. #.. .#.", ")": ".#. ..# ..# ..# .#.",
    ",": "... ... ... .#. #..", '"': "#.# #.# ... ... ...", ">": "#.. .#. ..# .#. #..", "<": "..# .#. #.. .#. ..#",
    "=": "... ### ... ### ...", "*": "... #.# .#. #.# ...",
}
ACC = {"acute": ("..#", ".#."), "grave": ("#..", ".#."), "circ": (".#.", "#.#"), "tilde": (".##", "##.")}
ACCENTED = {"Á": ("A", "acute"), "À": ("A", "grave"), "Â": ("A", "circ"), "Ã": ("A", "tilde"), "É": ("E", "acute"),
            "Ê": ("E", "circ"), "Í": ("I", "acute"), "Ó": ("O", "acute"), "Ô": ("O", "circ"), "Õ": ("O", "tilde"),
            "Ú": ("U", "acute"), "Ç": ("C", None)}
ORDER = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ !?.:%+-/'(),\"><=*ÁÀÂÃÉÊÍÓÔÕÚÇ"
fw = len(ORDER) * 4
font = [(0, 0, 0, 0)] * (fw * 8)


def put(i, row, pattern):
    for x, c in enumerate(pattern):
        if c == "#":
            font[row * fw + i * 4 + x] = (255, 255, 255, 255)


for i, ch in enumerate(ORDER):
    base, acc = ACCENTED.get(ch, (ch, None))
    rows = GL[base].split(" ")
    assert len(rows) == 5 and all(len(r) == 3 for r in rows), ch
    for y, r in enumerate(rows):
        put(i, y + 2, r)
    if acc:
        put(i, 0, ACC[acc][0]); put(i, 1, ACC[acc][1])
    if ch == "Ç":
        put(i, 7, ".#.")
png(os.path.join(OUT, "font.png"), fw, 8, font)
with open(os.path.join(OUT, "font_order.txt"), "w", encoding="utf-8") as f:
    f.write(ORDER)

# ---------------- sounds ----------------
SR = 22050
random.seed(3)


def wav(name, samples):
    with wave.open(os.path.join(OUT, name + ".wav"), "wb") as f:
        f.setnchannels(1); f.setsampwidth(2); f.setframerate(SR)
        f.writeframes(b"".join(struct.pack("<h", int(max(-1, min(1, s)) * 30000)) for s in samples))


def tone(f0, f1, dur, kind="sq", vol=0.5, decay=1.5):
    n = int(SR * dur); out = []; ph = 0.0
    for i in range(n):
        t = i / n; f = f0 + (f1 - f0) * t; ph += f / SR
        if kind == "sq": v = 1 if (ph % 1) < 0.5 else -1
        elif kind == "tri": v = 4 * abs((ph % 1) - 0.5) - 1
        elif kind == "saw": v = 2 * (ph % 1) - 1
        elif kind == "noise": v = random.uniform(-1, 1)
        else: v = math.sin(ph * math.tau)
        out.append(v * vol * (1 - t) ** decay)
    return out


def seq(notes, dur, kind="sq", vol=0.35):
    return [s for n in notes for s in tone(n, n, dur, kind, vol)]


def mix(a, b):
    n = max(len(a), len(b))
    return [(a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0) for i in range(n)]


wav("shoot", tone(500, 900, 0.06, "tri", 0.35))
wav("hit", tone(400, 100, 0.06, "noise", 0.35))
wav("coin", tone(1568, 1568, 0.03, "sine", 0.4) + tone(2093, 2093, 0.09, "sine", 0.4))
wav("tick", tone(2500, 2000, 0.015, "sq", 0.3))
wav("levelup", seq([523, 659, 784, 1047], 0.07) + tone(1047, 1047, 0.25, "sq", 0.35))
wav("jackpot", seq([523, 659, 784, 1047, 784, 1047, 1319, 1568] * 2, 0.055, "sq", 0.3) + tone(2093, 2093, 0.5, "sq", 0.3))
wav("hurt", tone(600, 80, 0.25, "saw", 0.5))
wav("kill", tone(900, 300, 0.06, "sq", 0.18))
wav("heal", [s for f in (523, 659, 784, 1047, 1319) for s in tone(f, f * 1.01, 0.06, "sine", 0.4, 0.5)])
wav("power", seq([392, 523, 784, 1047, 1568], 0.05, "sq", 0.3))
wav("select", tone(880, 880, 0.04, "sq", 0.2))
wav("buy", tone(1319, 1319, 0.05, "sq", 0.3) + tone(1760, 1760, 0.12, "sq", 0.3))
wav("horde", [s for _ in range(3) for s in tone(300, 600, 0.2, "saw", 0.35, 0.2) + tone(600, 300, 0.2, "saw", 0.35, 0.2)])
wav("boss", [s for _ in range(4) for s in tone(110, 80, 0.3, "saw", 0.5, 0.3)] + tone(55, 40, 0.8, "sq", 0.5))
wav("boom", tone(200, 30, 0.4, "noise", 0.6, 1.0))
wav("win", seq([392, 523, 659, 784, 659, 784, 1047], 0.12, "sq", 0.3) + tone(1047, 1047, 0.6, "sq", 0.3))

# music: 8 bars, A minor, 140 bpm. bass (square) + arpeggio (triangle) + noise hat
beat = 60 / 140
prog = [(220, [440, 523, 659]), (174.6, [349, 440, 523]), (196, [392, 494, 587]), (164.8, [330, 415, 494])] * 2
bass, arp, hat = [], [], []
for root, chord in prog:
    for b in range(4):
        bass += tone(root / 2, root / 2, beat / 2, "sq", 0.16, 0.6) + tone(root, root, beat / 2, "sq", 0.12, 0.6)
        for s in range(4):
            arp += tone(chord[(b * 4 + s) % 3] * (2 if s == 3 else 1), chord[(b * 4 + s) % 3], beat / 4, "tri", 0.12, 1.0)
        hat += tone(0, 0, beat / 2, "noise", 0.04 if b % 2 else 0.07, 6) + tone(0, 0, beat / 2, "noise", 0.03, 6)
wav("music", mix(mix(bass, arp), hat))
print("assets ok")
