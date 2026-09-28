# -*- coding: utf-8 -*-
"""Gera assets/modelos/<pasta>.webp a partir de Downloads/fotos-modelos-motochefe.

Idempotente: rode quantas vezes quiser. Para cada modelo do modelos.json usa o
arquivo `principal` (o recorte com fundo transparente) quando ele existe na
pasta; senao escolhe a melhor foto disponivel (recorte RGBA grande, ou a maior
foto de produto sem ser detalhe/painel/farol/amostra de cor). Quando os
recortes que faltam forem colocados nas pastas com o nome do JSON, rodar de
novo troca os provisorios pelos definitivos.

Saida: assets/modelos/<pasta>.webp (max 640px de largura, q=82, alpha mantido)
       e o bloco `const FOTOS = {...}` entre marcadores dentro do index.html.
"""
import io, json, os, re, sys
from PIL import Image

BASE = r'C:\Users\kayke\Downloads\fotos-modelos-motochefe'
OUT = 'assets/modelos'
INDEX = 'index.html'
MAXW = 640
EXCLUIR = ('painel', 'farol', 'bau', 'detal', 'cores', 'color', 'conf', 'suporte',
           'plataforma', '_mob', '_tab', 'mob.', 'campo', 'banco', 'traseira', 'frame')

def candidatos(pasta):
    d = os.path.join(BASE, pasta)
    out = []
    for f in os.listdir(d):
        p = os.path.join(d, f)
        try:
            im = Image.open(p)
        except Exception:
            continue
        w, h = im.size
        alpha = im.mode in ('RGBA', 'LA') or (im.mode == 'P' and 'transparency' in im.info)
        detalhe = any(k in f.lower() for k in EXCLUIR)
        out.append(dict(f=f, p=p, w=w, h=h, alpha=alpha, detalhe=detalhe))
    return out

def escolher(m):
    pasta = m['pasta']
    # 0) pasta unica `recortes/`. Casamento tolerante: ignora maiusculas,
    #    espacos, hifens e underscores ("Big Tri.webp" -> big-tri,
    #    "Jetmax.webp" -> jet-max) e aceita apelidos que o catalogo usa.
    rec = os.path.join(BASE, 'recortes')
    if os.path.isdir(rec):
        norm = lambda n: re.sub(r'[^a-z0-9]', '', n.lower())
        alias = {'joy': 'joyzinha', 'x12pop1': 'x12', 'jetmax': 'jet-max'}
        alvo = norm(pasta)
        for f in sorted(os.listdir(rec)):
            base, ext = os.path.splitext(f)
            if ext.lower() not in ('.png', '.webp', '.jpg', '.jpeg'): continue
            n = norm(base)
            if n == alvo or alias.get(n) == pasta or norm(alias.get(n, '')) == alvo:
                return os.path.join(rec, f), 'recortes/'
    princ = m.get('principal')
    if princ and os.path.exists(os.path.join(BASE, pasta, princ)):
        return os.path.join(BASE, pasta, princ), 'principal'
    cs = candidatos(pasta)
    # 1) recorte com alpha e tamanho decente
    rec = [c for c in cs if c['alpha'] and max(c['w'], c['h']) >= 300 and not c['detalhe']]
    if rec:
        c = max(rec, key=lambda c: c['w'] * c['h']); return c['p'], 'recorte provisorio'
    # 2) GIGA: a pasta so tem painel/banner; a landing ja tem a foto oficial
    #    (aprovada na secao "Conheca a GIGA").
    if pasta == 'giga' and os.path.exists('assets/giga.jpg'):
        return 'assets/giga.jpg', 'foto da secao GIGA (fundo opaco)'
    # Sem recorte confiavel: fica o ICONE. Foto opaca ou de detalhe (farol,
    # painel, bau) como miniatura engana — o nome do arquivo nao denuncia o
    # que e detalhe (grid_-1.webp era o painel; ride_the_future era o farol).
    return None, 'sem recorte: fica o icone'

def converter(src, dst):
    im = Image.open(src)
    alpha = im.mode in ('RGBA', 'LA') or (im.mode == 'P' and 'transparency' in im.info)
    im = im.convert('RGBA' if alpha else 'RGB')
    if alpha:
        # recorta a margem transparente para a moto encher o quadro
        bbox = im.getchannel('A').getbbox()
        if bbox: im = im.crop(bbox)
    w, h = im.size
    if w > MAXW:
        im = im.resize((MAXW, round(h * MAXW / w)), Image.LANCZOS)
    im.save(dst, 'WEBP', quality=82, method=6)
    return im.size, alpha

def main():
    os.makedirs(OUT, exist_ok=True)
    modelos = json.load(io.open(os.path.join(BASE, 'modelos.json'), encoding='utf-8'))
    fotos, total, prov = {}, 0, []
    for m in modelos:
        pasta = m['pasta']
        src, origem = escolher(m)
        if not src:
            print(f'  {pasta:12} SEM IMAGEM'); continue
        dst = f'{OUT}/{pasta}.webp'
        (w, h), alpha = converter(src, dst)
        kb = os.path.getsize(dst) // 1024; total += kb
        fotos[pasta] = dict(src=dst, w=w, h=h, opaca=(not alpha))
        if origem != 'principal': prov.append(pasta)
        print(f'  {pasta:12} {w:4}x{h:<4} {kb:4} KB  {"alpha" if alpha else "opaca"}  <- {origem}: {os.path.basename(src)}')
    # miniatura de execucao anterior que deixou de ser escolhida sai do disco
    for f in os.listdir(OUT):
        if f.endswith('.webp') and f[:-5] not in fotos:
            os.remove(os.path.join(OUT, f)); print(f'  removida (sem recorte confiavel): {f}')
    print(f'\n{len(fotos)} miniaturas, {total} KB no total; provisorias: {len(prov)}; sem foto: {len(modelos)-len(fotos)}')

    # injeta o bloco FOTOS no index.html entre marcadores (recriado a cada execucao)
    s = io.open(INDEX, encoding='utf-8').read()
    bloco = ('/* @@FOTOS-INICIO@@ — gerado por build-fotos-modelos.py, nao editar a mao */\n'
             'const FOTOS = ' + json.dumps(fotos, ensure_ascii=False, separators=(',', ':')) + ';\n'
             '/* @@FOTOS-FIM@@ */\n')
    if '@@FOTOS-INICIO@@' in s:
        s = re.sub(r'/\* @@FOTOS-INICIO@@.*?@@FOTOS-FIM@@ \*/\n', bloco, s, flags=re.S)
    else:
        anc = 'const PRODUCTS = {'
        assert s.count(anc) == 1, 'ancora PRODUCTS'
        s = s.replace(anc, bloco + anc, 1)
    io.open(INDEX, 'w', encoding='utf-8', newline='').write(s)
    print('bloco FOTOS gravado no index.html')

if __name__ == '__main__':
    main()
