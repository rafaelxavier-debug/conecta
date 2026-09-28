# Tratamento dos renders da CPx (uma vez): recorta o ar lateral, apaga o piso
# cinza do estúdio Vmoto, rebaixa os decalques vermelhos para grafite.
import colorsys, sys
from PIL import Image, ImageEnhance

SRC = {
    'black': 'cpx800_BLACK.png', 'white': 'cpx800_WHITE.png', 'red': 'cpx800_RED.png',
}
SC = sys.argv[1]
OUT = sys.argv[2]
for name, f in SRC.items():
    im = Image.open(f"{SC}/{f}").convert('RGBA')
    im = im.crop((84, 24, 660, 412))  # 576x388
    px = im.load()
    w, h = im.size
    for y in range(h):
        for x in range(w):
            r, g, b, a = px[x, y]
            if a == 0:
                continue
            # piso do estúdio: cinza claro na base
            if y >= h - 14 and max(r, g, b) > 110:
                px[x, y] = (r, g, b, 0)
                continue
            if name != 'red':
                hh, s, v = colorsys.rgb_to_hsv(r / 255, g / 255, b / 255)
                deg = hh * 360
                if (deg <= 18 or deg >= 340) and s > 0.45:
                    nr, ng, nb = colorsys.hsv_to_rgb(hh, s * 0.15, v * 0.90)
                    px[x, y] = (int(nr * 255), int(ng * 255), int(nb * 255), a)
    im = ImageEnhance.Contrast(im).enhance(1.04)
    im.save(f"{OUT}/cpx-{name}.png")
    print(name, im.size)
