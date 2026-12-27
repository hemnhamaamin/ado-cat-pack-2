# TABELA DE APARÊNCIAS — Português

Modelo: `a_c_cat_01` · hash `0x573201B8` · origem do hash: **derivado offline**
(joaat), coincidindo com a lista comunitária de peds. Estado: `derived`,
**não observado** — confirme uma vez no build 1491.

Native de outfit: `_EQUIP_META_PED_OUTFIT_PRESET` `0x77FF8D35EEC6BBC4`,
lado do cliente, `void(Ped ped, int presetId, BOOL p2)`, `p2 = false`,
disponível desde o build 1207.

> **Índices não resolvidos.** `index_standalone` e `index_combined` estão
> intencionalmente vazios. A base comunitária informa 3 presets nativos (0–2)
> para `a_c_cat_01`; os doze novos presets só recebem número quando os
> metadados finais forem decodificados. Qualquer número citado em outro lugar
> para este pacote é suposição. Veja `docs/BUILD.md`, passo 5.

## As doze aparências (ordem de referência da fila da frente)

| Ordem | Chave ADO | Nome | Pelagem | Pelo | Modelo | Hash | Índice (standalone) | Índice (combinado) | Evidência |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | `salt_short` | Sal e Pimenta (Curto) | Sal e Pimenta | curto | `a_c_cat_01` | `0x573201B8` | *não resolvido* | *não resolvido* | pending-metadata |
| 2 | `salt_fluffy` | Sal e Pimenta (Fofo) | Sal e Pimenta | fofo | `a_c_cat_01` | `0x573201B8` | *não resolvido* | *não resolvido* | pending-metadata |
| 3 | `bengal_short` | Bengal (Curto) | Bengal | curto | `a_c_cat_01` | `0x573201B8` | *não resolvido* | *não resolvido* | pending-metadata |
| 4 | `bengal_fluffy` | Bengal (Fofo) | Bengal | fofo | `a_c_cat_01` | `0x573201B8` | *não resolvido* | *não resolvido* | pending-metadata |
| 5 | `cinnamon_short` | Canela (Curto) | Canela | curto | `a_c_cat_01` | `0x573201B8` | *não resolvido* | *não resolvido* | pending-metadata |
| 6 | `cinnamon_fluffy` | Canela (Fofo) | Canela | fofo | `a_c_cat_01` | `0x573201B8` | *não resolvido* | *não resolvido* | pending-metadata |
| 7 | `ghost_short` | Preto Fantasma (Curto) | Preto Fantasma | curto | `a_c_cat_01` | `0x573201B8` | *não resolvido* | *não resolvido* | pending-metadata |
| 8 | `ghost_fluffy` | Preto Fantasma (Fofo) | Preto Fantasma | fofo | `a_c_cat_01` | `0x573201B8` | *não resolvido* | *não resolvido* | pending-metadata |
| 9 | `calico_short` | Cálice Diluído (Curto) | Cálice Diluído | curto | `a_c_cat_01` | `0x573201B8` | *não resolvido* | *não resolvido* | pending-metadata |
| 10 | `calico_fluffy` | Cálice Diluído (Fofo) | Cálice Diluído | fofo | `a_c_cat_01` | `0x573201B8` | *não resolvido* | *não resolvido* | pending-metadata |
| 11 | `tuxedo_short` | Fraque (Curto) | Fraque | curto | `a_c_cat_01` | `0x573201B8` | *não resolvido* | *não resolvido* | pending-metadata |
| 12 | `tuxedo_fluffy` | Fraque (Fofo) | Fraque | fofo | `a_c_cat_01` | `0x573201B8` | *não resolvido* | *não resolvido* | pending-metadata |

## Assets de apoio

Os mapas de pelagem são compartilhados pelos dois comprimentos da mesma
pelagem (UVs e vínculo iguais). Apenas o mapa de controle de pelo muda.

| Pelagem | Albedo `_ab` | Normal `_n` | Empacotado `_ma` | Íris | Córnea | Pelo (curto) | Pelo (fofo) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Sal e Pimenta | `ado_cat2_salt_ab` | `ado_cat2_salt_n` | `ado_cat2_salt_ma` | `ado_cat2_salt_iris` | `ado_cat2_salt_cornea` | `ado_cat2_salt_short_fur` | `ado_cat2_salt_fluffy_fur` |
| Bengal | `ado_cat2_bengal_ab` | `ado_cat2_bengal_n` | `ado_cat2_bengal_ma` | `ado_cat2_bengal_iris` | `ado_cat2_bengal_cornea` | `ado_cat2_bengal_short_fur` | `ado_cat2_bengal_fluffy_fur` |
| Canela | `ado_cat2_cinnamon_ab` | `ado_cat2_cinnamon_n` | `ado_cat2_cinnamon_ma` | `ado_cat2_cinnamon_iris` | `ado_cat2_cinnamon_cornea` | `ado_cat2_cinnamon_short_fur` | `ado_cat2_cinnamon_fluffy_fur` |
| Preto Fantasma | `ado_cat2_ghost_ab` | `ado_cat2_ghost_n` | `ado_cat2_ghost_ma` | `ado_cat2_ghost_iris` | `ado_cat2_ghost_cornea` | `ado_cat2_ghost_short_fur` | `ado_cat2_ghost_fluffy_fur` |
| Cálice Diluído | `ado_cat2_calico_ab` | `ado_cat2_calico_n` | `ado_cat2_calico_ma` | `ado_cat2_calico_iris` | `ado_cat2_calico_cornea` | `ado_cat2_calico_short_fur` | `ado_cat2_calico_fluffy_fur` |
| Fraque | `ado_cat2_tuxedo_ab` | `ado_cat2_tuxedo_n` | `ado_cat2_tuxedo_ma` | `ado_cat2_tuxedo_iris` | `ado_cat2_tuxedo_cornea` | `ado_cat2_tuxedo_short_fur` | `ado_cat2_tuxedo_fluffy_fur` |

## Objetos

| Objeto | Arquétipo | Drawable | Dicionário | Definição | Tamanho |
| --- | --- | --- | --- | --- | --- |
| Tigela | `ado_cat2_bowl` | `ado_cat2_bowl.ydr` | `ado_cat2_bowl.ytd` | `ado_cat2_props.ytyp` | 18 × 18 × 5 cm |
| Poste de arranhar | `ado_cat2_post` | `ado_cat2_post.ydr` | `ado_cat2_post.ytd` | `ado_cat2_props.ytyp` | 36 × 36 × 58 cm |
| Cama | `ado_cat2_bed` | `ado_cat2_bed.ydr` | `ado_cat2_bed.ytd` | `ado_cat2_props.ytyp` | 56 × 43 × 11 cm |

Os três objetos são independentes. Nenhuma jogabilidade de alimentar, arranhar
ou dormir é exigida ou implicada, e nenhum deles influencia a seleção.

## Exemplo de seleção

```lua
local ped = <gato existente>
local ok, err = exports.ado_cat_pack_2:ApplyAppearance(ped, "bengal_fluffy")
assert(ok, err)
```
