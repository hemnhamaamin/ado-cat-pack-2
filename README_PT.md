# ado_cat_pack_2

Doze aparências selecionáveis para o gato doméstico padrão (`a_c_cat_01`):
seis pelagens, cada uma em versão **curta** e **fofa**, mais três objetos
decorativos independentes.

* Alvo: **RedM build 1491**
* Modelo: `a_c_cat_01` — hash `0x573201B8`
* Native de outfit: `_EQUIP_META_PED_OUTFIT_PRESET` `0x77FF8D35EEC6BBC4`,
  do lado do cliente, `void(Ped ped, int presetId, BOOL p2)`, `p2 = false`
* Linha de início: **`ensure ado_cat_pack_2`**
* Framework: nenhum. Não precisa de VORP, inventário, loja ou dependência.

---

## 1. Leia primeiro: em que estado está esta build

O pacote é dividido **com honestidade em duas metades**.

**Pronto e verificado offline**

| Entregue | Detalhe |
| --- | --- |
| Conjunto de texturas | 6 atlas de pelagem (2048²), normais, mapas empacotados, 6 mapas de íris + córnea, todos comprimidos em BC1/BC3 DDS com cadeia completa de mips — 54 arquivos, 34,26 MiB, PSNR 38,2–52,4 dB nos mapas de cor |
| Controle de pelo | 12 mapas (um por aparência): R cobertura / G comprimento / B agrupamento, 512² BC1 |
| Dois comprimentos | dados realmente diferentes, não um corpo escalado: máscaras próprias de cobertura/comprimento/agrupamento e regiões de pelo longo definidas (bochecha, garganta, peito, flanco, traseira das patas, cauda) |
| Geometria dos objetos | `ado_cat2_bowl`, `ado_cat2_post`, `ado_cat2_bed` — malhas originais, UVs reais, limites reais, pivô no chão (z = 0), perfis de colisão simples |
| Materiais dos objetos | conjunto de quatro mapas por objeto, incluindo `_mb` 4×4 com payload idêntico ao perfil (`0F 00 10 00 AA AA AA AA`) |
| Camada de seleção | tabela autoritativa, caminhos de recusa, exports |
| Helper de teste | recurso separado, com permissão, 50/50 asserções offline aprovadas |
| Relatórios | `checks/*.csv`, `checks/inspection.log`, `checks/lua_tests.log` |

**Bloqueado — e por quê**

As doze aparências **ainda não são selecionáveis**, porque os binários RDR3
que as carregam não existem nesta build. Faltam duas coisas que não podem ser
fabricadas aqui:

1. o drawable base autorizado de `a_c_cat_01` (esqueleto, bind pose, matrizes
   inversas, paleta de pesos) — necessário para componentes *skinned*, e
   explicitamente algo que não podemos extrair;
2. um exportador RDR3 (CodeWalker / classe Sollumz, Windows) e os metadados do
   ped base — necessários para compilar `.ydd`, `.ytd`, `.ymt`, `.ytyp`.

A lista comunitária de peds informa **3 presets (0–2)** para `a_c_cat_01`.
Acrescentar doze exige **metadados estendidos** desse modelo, não linhas
adicionais numa lista. Veja `stream/BUILD_BLOCKER.md` e `docs/BUILD.md`.

Nada é falsificado para esconder a lacuna: `index_standalone` e
`index_combined` ficam **vazios** e o seletor recusa em vez de adivinhar.

---

## Arquivos de stream: sete prontos, três que precisam do seu jogo

`stream/` **não está mais vazio**. Compilados aqui, sem o jogo: `ado_cat2_cat.ytd`
(42 texturas do gato, 4,94 MB), `ado_cat2_bowl.ytd` / `_post.ytd` / `_bed.ytd`
(149–295 kB cada) e `ado_cat2_bowl.ydr` / `_post.ydr` / `_bed.ydr` (18–80 kB
cada). São containers `RSC8` de verdade (drawables v162, dicionários v2), lidos
de volta e conferidos depois de escritos:
`python3 source/tools/check_stream_files.py --dir ado_cat_pack_2/stream`.

Também já vai o `ado_cat2_props.ytyp` (3 kB, três arquétipos com as caixas
delimitadoras lidas dos cabeçalhos `.ydr`), em XML puro — a forma que o RedM lê —
e ligado no `fxmanifest.lua` por `DLC_ITYP_REQUEST`. Se alguma build não
registrar os arquétipos, salve o arquivo de novo pelo editor de YTYP do
CodeWalker: são três itens, nada para redigitar. Os props não têm colisão, então
são decorativos.

Faltam dois, cada um por um motivo concreto: `a_c_cat_01.ydd` (as doze variações
precisam ser pesadas no esqueleto do jogo) e `peds.ymt` (metadados RDR2 são
escritos a partir de um template original, e só o seu `peds.ymt` descreve as
presets 0–2 do gato). Os índices não são digitados à mão: `decode_ymt.py` mostra
a evidência tirada do dump dos metadados, `apply_indices.py` preenche as duas
tabelas e `finalize_stream.py` só ativa `PED_METADATA_FILE` depois disso.
`stream/MAKING_THE_STREAM.md` explica como terminar em uma hora, no Windows,
com o CodeWalker.

## 2. Instalação

```
resources/
  ado_cat_pack_2/          <- recurso de produção
  ado_cat_pack_2_devtools/ <- teste opcional, fora da produção
```

`server.cfg`:

```
ensure ado_cat_pack_2
```

Instalação combinada (Cat Pack 1 v1.0.2) tem procedimento próprio e **não foi
testada aqui**. Leia `docs/COEXISTENCE.md`.

---

## 3. As doze aparências

| # | Chave | Nome | Pelagem | Pelo |
| --- | --- | --- | --- | --- |
| 1 | `salt_short` | Sal e Pimenta (Curto) | Sal e Pimenta | curto |
| 2 | `salt_fluffy` | Sal e Pimenta (Fofo) | Sal e Pimenta | fofo |
| 3 | `bengal_short` | Bengal (Curto) | Bengal | curto |
| 4 | `bengal_fluffy` | Bengal (Fofo) | Bengal | fofo |
| 5 | `cinnamon_short` | Canela (Curto) | Canela | curto |
| 6 | `cinnamon_fluffy` | Canela (Fofo) | Canela | fofo |
| 7 | `ghost_short` | Preto Fantasma (Curto) | Preto Fantasma | curto |
| 8 | `ghost_fluffy` | Preto Fantasma (Fofo) | Preto Fantasma | fofo |
| 9 | `calico_short` | Cálice Diluído (Curto) | Cálice Diluído | curto |
| 10 | `calico_fluffy` | Cálice Diluído (Fofo) | Cálice Diluído | fofo |
| 11 | `tuxedo_short` | Fraque (Curto) | Fraque | curto |
| 12 | `tuxedo_fluffy` | Fraque (Fofo) | Fraque | fofo |

Índices numéricos de outfit: **não resolvidos nos dois modos** (ver §1).
A ordem acima é a ordem de referência da fila da frente e deve ser preservada.

---

## 4. Selecionar uma aparência

```lua
-- lado do cliente, num gato já existente
local ok, err = exports.ado_cat_pack_2:ApplyAppearance(gato, "bengal_fluffy")
if not ok then print("ado_cat_pack_2:", err) end
```

Validação, nesta ordem: entidade válida → chave conhecida → modelo realmente
`a_c_cat_01` (`0x573201B8`) → índice numérico resolvido para o modo → entidade
visível dentro de um tempo limite. Nunca altera o ped do jogador, nunca escolhe
o gato mais próximo, nunca sorteia depois da escolha.

### Helper de teste

```
/adocat list
/adocat show bengal_short
/adocat show bengal_fluffy
/adocat lineup short
/adocat lineup fluffy
/adocat pair ghost
/adocat props
/adocat clear
```

Hoje `show`, `lineup` e `pair` **recusam** com o motivo impresso, porque nenhum
índice está verificado. É o comportamento correto.

---

## 5. Pelo: o que realmente difere

Mesmo esqueleto, mesmo rosto, mesmas marcações, mesmos pontos de contato.

| Canal | Curto | Fofo |
| --- | --- | --- |
| cobertura (R) | 0,52–0,72 | 0,60–0,95 conforme orçamento por região |
| comprimento (G) | 0,10–0,20 | 0,16–1,00 (peito e cauda 1,0; flanco 0,66; rosto 0,16) |
| agrupamento (B) | 0,18–0,34 | 0,55–0,90 |

As marcações ficam no albedo, não na máscara de pelo: as pontas do pelo podem
suavizar uma borda, nunca mover uma mancha. O albedo é compartilhado entre os
dois comprimentos porque as UVs e o vínculo coincidem — esse é o único
compartilhamento do conjunto.

---

## 6. Remoção

1. `stop ado_cat_pack_2` (e `stop ado_cat_pack_2_devtools`).
2. Apague as duas pastas.
3. Remova as linhas `ensure` e a ace `adocat.admin`.

Nada mais é modificado: o pacote não altera `a_c_cat_01`, não toca o Cat Pack 1
nem a coleção de acessórios, e não grava dados persistentes. Depois da remoção
o jogo volta a ter exatamente os presets originais do gato.

---

## 7. Verificação offline já executada

Veja `checks/`. As verificações provam: estrutura de cada DDS, cadeia de mips,
tamanho de cada nível, zero bytes excedentes, decodificação com PSNR 38,2–52,4 dB
(nos 51 mapas não constantes),
payload `_mb` idêntico ao perfil, quatro arquivos Lua interpretados por um Lua
5.5 real (lupa) e 50 asserções de comportamento.

O que **não** pode ser provado sem o jogo: animação, deformação, renderização,
streaming, LOD, seleção ao vivo e coexistência — todos marcados
**PENDING LIVE** em `docs/TEST_PLAN.md`, com checklist para o build 1491.

---

## 8. Créditos

Arte das pelagens, máscaras, íris/córnea, malhas e materiais dos objetos,
scripts e documentação são trabalho original criado para a ADO a partir das
descrições escritas e das imagens de referência do proprietário. Nenhum
arquivo da Rockstar é extraído ou redistribuído; nenhum texto de captura de tela
é gravado em qualquer asset.
