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
| tendencia_inc | incidência média anual de 2013–2025 menos a de 2000–2012, em casos prováveis por 100 mil habitantes | padronização |

`anos_com_dado_2000_2012` e `anos_com_dado_2013_2025` contam os anos com
população válida em cada bloco. Anos com população válida e zero casos
entram como incidência zero. A tendência fica ausente se um bloco não
tiver população válida em nenhum ano.

## Variáveis externas (NÃO entram no modelo)
uf, populacao_media, porte (faixas), capital (bool), classe_funil, idade_mediana, pct_60mais,
pct_mulheres, pct_confirmados, anos_com_dado.

## Observações
- Diferenças entre grupos nas variáveis do modelo existem por construção; os achados vêm das externas.
- `populacao_media` fica de fora do modelo (evita redundância/ruído de municípios pequenos); entra na interpretação.
- Municípios com poucos casos: critério mínimo definido em `src/config.py` (`MIN_CASOS_TOTAL`).

## Base complementar de 2024

O arquivo `data/processed/incidencia_2024_municipios.csv` tem uma linha por
município. Use `cod_mun7` para vinculá-lo à base municipal e aos grupos.

| Variável | Descrição |
|---|---|
| `cod_mun7`, `nome`, `uf` | Código IBGE de sete dígitos, nome do município e sigla da UF |
| `populacao_2024` | População municipal em 2024, em habitantes |
| `casos_provaveis_2024` | Notificações de casos prováveis em 2024 por município de residência |
| `incidencia_2024` | Casos prováveis em 2024 por 100 mil habitantes |
