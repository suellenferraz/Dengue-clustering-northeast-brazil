# Agrupamento dos municípios do Nordeste por perfil de dengue

Projeto da Unidade 3 de Ciência de Dados (IMD1151).

**Pergunta:** como os municípios do Nordeste podem ser agrupados pela
intensidade, variabilidade, sazonalidade e evolução temporal da dengue?

## Resultado

O K-Means separou os 1.794 municípios em dois grupos.

| Grupo | Municípios | Perfil |
|---|---|---|
| 1. Estável, sem crescimento | 1.150 (64%) | Varia menos entre os anos, com casos mais espalhados |
| 2. Em alta e concentrada | 644 (36%) | Cresceu no período, com casos concentrados em poucos meses |

A separação entre os grupos é limitada (silhueta de 0,25). Detalhes e
limitações no [notebook 04](notebooks/04_interpretacao.ipynb).

## Como rodar

Na raiz do repositório:

```sh
python -m pip install -r requirements.txt
python -m jupyter lab
```

Abra os notebooks nesta ordem. Não é preciso configurar banco de dados.

| Notebook | O que faz |
|---|---|
| [01. Preparação](notebooks/01_preparacao_features.ipynb) | Confere a base municipal |
| [02. Variáveis](notebooks/02_descricao_variaveis.ipynb) | Descreve, transforma e padroniza as variáveis |
| [03. K-Means](notebooks/03_kmeans.ipynb) | Escolhe o número de grupos e forma os grupos |
| [04. Interpretação](notebooks/04_interpretacao.ipynb) | Descreve e nomeia os grupos |

## Dados

Notificações de dengue do SINAN e população municipal do IBGE, de 2000 a 2025,
tratadas no [projeto da Unidade 2](https://github.com/suellenferraz/Dengue-eda-northeast-brazil).

Os CSVs já estão em `data/processed/`. Para gerá-los de novo a partir do banco,
use as consultas de `src/clustering/` e siga as
[instruções do banco](.agents/specs/02_banco.md).

## Estrutura

| Pasta | Conteúdo |
|---|---|
| `data/processed/` | Bases municipais |
| `notebooks/` | Análise |
| `reports/` | Tabelas e figuras geradas |
| `src/clustering/` | Consultas SQL |
| `docs/` | [Dicionário dos dados](docs/dicionario_dados.md) |
| `.agents/` | [Especificações do projeto](.agents/specs/00_projeto.md), decisões e uso de IA |
