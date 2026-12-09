# Banco e dados derivados da Unidade 3

A Unidade 3 consulta o PostgreSQL da Unidade 2 em modo somente leitura.
Confira no catálogo do banco o esquema das tabelas de origem.

```sql
SELECT table_schema, table_name, table_type
FROM information_schema.tables
WHERE table_name IN (
    'municipio', 'estado', 'populacao_municipio_ano',
    'notificacao_dengue_ne'
)
ORDER BY table_schema, table_name;
```

Execute [a consulta de atributos](../../src/clustering/features_municipios.sql) com acesso
de leitura e com as tabelas da Unidade 2 no caminho de busca da sessão. Exporte
o resultado para `data/processed/features_municipios.csv`.

- O recorte do agrupamento segue a Unidade 2, de 2000 a 2025, pelo ano da
  notificação. Para destacar 2024 nos resultados, use a
  [consulta anual](../../src/clustering/incidencia_2024_municipios.sql) e a
  [base complementar de 2024](../../data/processed/incidencia_2024_municipios.csv).
- A saída tem uma linha por município do Nordeste com pelo menos um ano de
  população positiva. Um ano com população válida e sem casos entra com
  incidência zero. O coeficiente de variação fica vazio se a média for zero.
- O cálculo inicial usa a contagem de casos prováveis da Unidade 2. A
  sazonalidade usa o mês de início dos sintomas, quando válido. O seno e o
  cosseno ficam vazios quando a direção média é indefinida.
- O resultado inclui o total de casos para definir e justificar o corte mínimo
  da amostra. Porte, capital e classe do funil podem ser anexados pelo código IBGE.
  O filtro da amostra e a padronização dos atributos ficam na preparação para
  o modelo.

Use `cod_mun7` para ligar a base municipal, os rótulos do agrupamento e as
variáveis externas. Registre período, filtros e configuração do modelo junto
às saídas para reproduzir a amostra e os resultados. Use `reports/tables/`
para tabelas de análise e `reports/figures/` para figuras.

## Extração de 09/12/2026

O PostgreSQL da Unidade 2 não respondeu na porta configurada. As quatro
tabelas do esquema `public` foram recuperadas do backup
`dengue-eda_completo_2026-11-13.dump` em uma instância temporária de
PostgreSQL, com as contagens conferidas contra o conteúdo do backup.
O CSV local reúne 1.794 municípios de nove UFs, sem códigos municipais
duplicados, com 17 colunas e cobertura de 18 a 26 anos por município.

A extração complementar usou o mesmo backup e recuperou 345.601 casos
prováveis de 2024. A base complementar contém exatamente os mesmos 1.794
códigos IBGE da base do agrupamento, todos com população positiva em 2024.
