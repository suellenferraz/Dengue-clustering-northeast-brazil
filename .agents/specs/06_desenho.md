# Desenho da solução

Como o pipeline atende aos [requisitos](04_requisitos.md). Detalhes de origem
estão nas specs de [fontes](01_fontes.md) e [banco](02_banco.md).

## Fluxo

```mermaid
flowchart TD
    db[(PostgreSQL da Unidade 2<br>SINAN e IBGE)]
    db --> q1[features_municipios.sql]
    db --> q2[incidencia_2024_municipios.sql]
    q1 --> base[features_municipios.csv]
    q2 --> c2024[incidencia_2024_municipios.csv]
    base --> n1[01 preparação]
    base --> n2[02 descrição]
    base --> n3[03 K-Means]
    n3 --> rot[kmeans_grupos_municipios.csv]
    n3 --> met[kmeans_metricas.csv]
    rot --> car[04 interpretação]
    base --> car
    c2024 --> car
```

A extração exige o banco. Do CSV em diante, tudo roda localmente.

## Componentes

| Componente | Entrada | Saída | Requisitos |
|---|---|---|---|
| [`features_municipios.sql`](../../src/clustering/features_municipios.sql) | Quatro tabelas da Unidade 2 | `data/processed/features_municipios.csv` | R01, R02 |
| [`incidencia_2024_municipios.sql`](../../src/clustering/incidencia_2024_municipios.sql) | Notificações, população, município e estado | `data/processed/incidencia_2024_municipios.csv` | R11 |
| [Notebook 01](../../notebooks/01_preparacao_features.ipynb) | Base municipal | Validação de chaves, cobertura e ausentes | R01, R15 |
| [Notebook 02](../../notebooks/02_descricao_variaveis.ipynb) | Base municipal | Distribuições, correlação e seleção dos atributos | R03, R04 |
| [Notebook 03](../../notebooks/03_kmeans.ipynb) | Base municipal | Métricas por k e rótulos em `reports/tables/` | R06 a R09 |
| [Notebook 04](../../notebooks/04_interpretacao.ipynb) | Rótulos, base municipal e 2024 | Perfis, tabelas e figuras em `reports/` | R10 a R14 |

## Modelo atual

| Item | Configuração |
|---|---|
| Amostra | 1.794 municípios, sem corte mínimo de casos (decisão do grupo) |
| Atributos | `inc_media`, `inc_cv`, `sazon_R`, `tendencia_inc` |
| Transformações | `log1p` em `inc_media` e `inc_cv`, depois `StandardScaler` nos quatro |
| Método | K-Means, k de 1 a 8 (silhueta a partir de 2), `n_init=30`, semente 42 |
| Escolha | Maior silhueta: k=2 (0,2465). Cotovelo: k=4, mantido para comparação |
| Grupos | 1. Estável, sem crescimento (1.150). 2. Em alta e concentrada (644). Numerados pela incidência média do centro |
| Estabilidade | ARI de 0,9799 a 0,9888 nas sementes 7, 13, 21, 71 e 99 |

A silhueta baixa indica separação limitada entre os grupos, mesmo com rótulos
estáveis entre sementes. Os perfis devem ser descritos com essa ressalva.

## Contratos entre etapas

- `cod_mun7` é a chave de todas as junções e é lido como texto.
- Variáveis externas não entram na matriz do modelo.
- Mudança na amostra ou nos atributos exige rodar o notebook 03 de novo e
  atualizar os rótulos, as métricas, esta spec e as [decisões](03_decisoes.md).
