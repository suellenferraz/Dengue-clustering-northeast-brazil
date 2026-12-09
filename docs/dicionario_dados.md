# Dicionário — tabela `features_municipios` (1 linha por município)

## Variáveis do modelo (candidatas)
| Variável | Descrição | Transformação prevista |
|---|---|---|
| inc_media | média das incidências anuais (casos prováveis/100 mil) | log1p + padronização |
| inc_cv | coeficiente de variação das incidências anuais | log1p + padronização |
| prop_anos_alta | fração dos anos com incidência ≥ 300/100 mil | padronização |
| pico_max_log | log1p da incidência máxima anual | padronização |
| sazon_sin, sazon_cos | mês médio circular (ângulo) codificado em seno/cosseno | padronização |
| sazon_R | concentração circular (0–1) | padronização |

## Variáveis externas (NÃO entram no modelo)
uf, populacao_media, porte (faixas), capital (bool), classe_funil, idade_mediana, pct_60mais,
pct_mulheres, pct_confirmados, anos_com_dado.

## Observações
- Diferenças entre grupos nas variáveis do modelo existem por construção; os achados vêm das externas.
- `populacao_media` fica de fora do modelo (evita redundância/ruído de municípios pequenos); entra na interpretação.
- Municípios com poucos casos: critério mínimo definido em `src/config.py` (`MIN_CASOS_TOTAL`).
