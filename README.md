# Agrupamento dos municípios do Nordeste por perfil de dengue

Projeto da Unidade 3 da disciplina IMD1151, Ciência de Dados. O fluxo vai da
preparação dos atributos com SINAN e IBGE ao agrupamento, à validação e à
interpretação dos perfis municipais.

| Caminho | Conteúdo |
|---|---|
| `src/clustering/` | Consulta de extração dos atributos municipais |
| `notebooks/` | 01, preparação de atributos. 02, descrição das variáveis. 03, K-Means e seleção de k |
| `docs/` | Dicionário dos dados |
| `data/processed/features_municipios.csv` | Base municipal de referência para rodar os notebooks |
| `data/processed/incidencia_2024_municipios.csv` | Incidência municipal de 2024 para caracterizar os grupos |
| `reports/` | Destino de tabelas e figuras da análise |
| `.agents/specs/` | Escopo, fontes, banco, decisões e registro de IA |
| `.agents/skills/` | Orientação do projeto, extração, EDA, agrupamento e registro de IA |

## Como rodar

Na raiz do repositório, instale as dependências e abra o JupyterLab.

```sh
python -m pip install -r requirements.txt
python -m jupyter lab
```

Abra os notebooks 01, 02 e 03 nessa ordem. Os três leem o
[CSV municipal](data/processed/features_municipios.csv) diretamente e podem
ser executados sem configurar PostgreSQL. O notebook 01 confere a base e o
02 descreve, transforma e padroniza os atributos selecionados. O
[notebook 03](notebooks/03_kmeans.ipynb) compara cotovelo e silhueta e grava
as [métricas](reports/tables/kmeans_metricas.csv) e os
[grupos por município](reports/tables/kmeans_grupos_municipios.csv).
Para atualizar o CSV a partir da fonte, consulte a
[spec do banco](.agents/specs/02_banco.md).
