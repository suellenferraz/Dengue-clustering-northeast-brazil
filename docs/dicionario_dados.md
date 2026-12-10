# Dicionário — tabela `features_municipios` (1 linha por município)

## Variáveis do modelo principal
| Variável | Descrição | Transformação prevista |
|---|---|---|
| inc_media | média das incidências anuais (casos prováveis/100 mil) | log1p + padronização |
| inc_cv | coeficiente de variação das incidências anuais | log1p + padronização |
| sazon_R | concentração circular (0–1) | padronização |
| tendencia_inc | incidência média anual de 2013–2025 menos a de 2000–2012, em casos prováveis por 100 mil habitantes | padronização |

`anos_com_dado_2000_2012` e `anos_com_dado_2013_2025` contam os anos com
população válida em cada bloco. Anos com população válida e zero casos
entram como incidência zero. A tendência fica ausente se um bloco não
tiver população válida em nenhum ano.

## Indicadores para caracterização dos grupos

`prop_anos_alta` é a fração dos anos com incidência de pelo menos 300 casos
por 100 mil habitantes. Serve para descrever a recorrência de anos de alta
incidência. Sua correlação de Pearson com `log1p(inc_media)` é 0,83 na base
municipal. O CSV também contém `pico_max_log`, o log1p da incidência máxima
anual, e `sazon_sin` e `sazon_cos`, as coordenadas do mês médio circular.

## Variáveis externas (NÃO entram no modelo)
uf, populacao_media, porte (faixas), capital (bool), classe_funil, idade_mediana, pct_60mais,
pct_mulheres, pct_confirmados, anos_com_dado.

## Observações
- Diferenças entre grupos nas variáveis do modelo existem por construção; os achados vêm das externas.
- `populacao_media` fica de fora do modelo (evita redundância/ruído de municípios pequenos); entra na interpretação.
- O critério para lidar com municípios com poucos casos segue em aberto.

## Base complementar de 2024

O arquivo `data/processed/incidencia_2024_municipios.csv` tem uma linha por
município. Use `cod_mun7` para vinculá-lo à base municipal e aos grupos.

| Variável | Descrição |
|---|---|
| `cod_mun7`, `nome`, `uf` | Código IBGE de sete dígitos, nome do município e sigla da UF |
| `populacao_2024` | População municipal em 2024, em habitantes |
| `casos_provaveis_2024` | Notificações de casos prováveis em 2024 por município de residência |
| `incidencia_2024` | Casos prováveis em 2024 por 100 mil habitantes |
