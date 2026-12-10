# Registro de uso de IA generativa

Exigência da disciplina: declarar ferramentas, etapas e como os resultados foram verificados.
Cada integrante adiciona suas linhas. O grupo responde por todo o conteúdo entregue.

| Data | Quem | Ferramenta | Etapa | O que foi gerado | Como foi verificado |
|---|---|---|---|---|---|
| 09/12/2026 | Rayani Gomes Bezerra | Codex (GPT-6) | CP1, banco e fontes | Specs de banco e fontes ajustadas para o PostgreSQL da Unidade 2. Consulta ao catálogo limitada às quatro tabelas de origem. | Busca por referências ao provedor anterior e leitura da consulta de catálogo. Execução no PostgreSQL pendente. |
| 09/12/2026 | Rayani Gomes Bezerra | Codex (GPT-6) | CP1, extração | `data/processed/features_municipios.csv` gerado no PostgreSQL temporário a partir do backup da Unidade 2 de 13/11/2026. | Contagens das quatro tabelas conferidas contra o backup. CSV validado com 1.794 códigos IBGE únicos, nove UFs, 17 colunas e 18 a 26 anos com população por município. Análise nos notebooks pendente. |
| 09/12/2026 | Rayani Gomes Bezerra | Codex (GPT-6) | CP1, reprodução local | CSV municipal liberado no Git, notebooks 01 e 02 adaptados para leitura local, dependências e instruções adicionadas. | Células executadas a partir da raiz e de `notebooks/` com 1.794 municípios e sem conexão ao banco. Exceção do Git e regras para outros dados e `.env` conferidas. |
| 09/12/2026 | Rayani Gomes Bezerra | Codex (GPT-6) | CP1 e CP2, recorte temporal | Specs atualizadas para incluir todos os anos de 2000 a 2025 no agrupamento e destacar 2024 na interpretação. | Recorte conferido na consulta SQL. Extração da incidência de 2024 por município e análise por grupo pendentes. |
| 09/12/2026 | Rayani Gomes Bezerra | Codex (GPT-6) | CP2, extração para caracterização | Consulta SQL e CSV de população, casos prováveis e incidência municipal de 2024. Dicionário, README e spec do banco atualizados. | Consulta executada em PostgreSQL temporário com dados do backup da Unidade 2. Conferidos os 1.794 códigos IBGE, as nove UFs, a população positiva e a fórmula da incidência. Total de 345.601 casos conciliado com a origem. |
| 10/12/2026 | Maria Clara | Codex (GPT-6) | CP1, tendência temporal | Tendência e cobertura dos dois blocos incorporadas à consulta e ao CSV municipal. Notebook 02, dicionário e decisões metodológicas atualizados. | CSV calculado a partir do backup da Unidade 2 e conciliado com a incidência média e a incidência de 2024 já publicadas no clone. Notebook 02 executado para os 1.794 municípios. SQL atualizado sem reexecução no PostgreSQL. |
