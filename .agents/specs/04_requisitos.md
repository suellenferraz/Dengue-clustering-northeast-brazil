# Requisitos

O que a Unidade 3 precisa entregar e como conferir. O escopo está na
[spec do projeto](00_projeto.md) e as regras de método nas
[decisões](03_decisoes.md). O andamento fica nas [tarefas](07_tarefas.md).

## Pergunta de pesquisa

Como os municípios do Nordeste podem ser agrupados pela intensidade,
variabilidade, sazonalidade e evolução temporal da dengue?

## Preparação (CP1)

| ID | Requisito | Critério de aceite |
|---|---|---|
| R01 | Base com uma linha por município, ligada por `cod_mun7` | Códigos de sete dígitos, sem duplicatas, nove UFs |
| R02 | Recorte de 2000 a 2025 com casos prováveis | Ano de notificação. Ano com população válida e sem casos entra com incidência zero |
| R03 | Atributos do modelo documentados | Cada atributo está no [dicionário](../../docs/dicionario_dados.md), com a transformação |
| R04 | Descrição das variáveis | Cobertura, ausentes, assimetria, outliers, correlação e efeito das transformações |
| R05 | Amostra definida | Corte mínimo de casos e tratamento de ausências decididos e justificados |

## Modelagem e avaliação (CP2)

| ID | Requisito | Critério de aceite |
|---|---|---|
| R06 | Configuração registrada | Amostra, variáveis, transformações, método, parâmetros e semente |
| R07 | Comparação de configurações | Medidas de qualidade, tamanho dos grupos e interpretação dos perfis |
| R08 | Estabilidade avaliada | Mudanças de semente, amostra ou atributos, com as condições e a variação registradas |
| R09 | Rótulos reutilizáveis | Um grupo por `cod_mun7`, gravado em `reports/tables/` |
| R18 | Algoritmo justificado | Motivo da escolha do K-Means e os limites do método |

## Interpretação e entrega

| ID | Requisito | Critério de aceite |
|---|---|---|
| R10 | Perfis dos grupos | Tamanho, medianas e intervalos interquartis nas unidades originais, comparação com o geral, boxplots por grupo e frequência de anos de alta incidência |
| R11 | Destaque de 2024 | Incidência de 2024 comparada ao histórico de cada grupo, como comparação descritiva |
| R12 | Variáveis externas | Tabelas de contingência com proporções. Usadas só para contextualizar, com origem, período, cobertura e municípios sem correspondência |
| R13 | Evidências | Tabelas em `reports/tables/` e figuras em `reports/figures/` |
| R14 | Limitações e conclusões | Cobertura, exclusões, limites das notificações e do modelo, e leitura descritiva das diferenças |
| R19 | Nomes dos grupos | Compreensíveis para um leitor não especialista |
| R20 | Comparação com a Unidade 2 | O que o agrupamento mostrou que a análise exploratória não mostrava |
| R21 | Relatório técnico | Resultados, discussão, link do repositório, contribuições individuais (um parágrafo por integrante) e declaração de uso de IA |
| R22 | Apresentação oral | Slides para até 10 minutos, com os grupos, os perfis, as respostas ao problema e a metodologia |
| R23 | Repositório | `README.md` com instruções de execução e de como obter os dados, e `requirements.txt` completo |

A entrega (relatório, slides e link do repositório) vai até 16/12/2026, às 23h59.

## Requisitos transversais

| ID | Requisito | Critério de aceite |
|---|---|---|
| R15 | Reprodutibilidade | Os notebooks rodam em ordem a partir dos CSVs versionados, sem banco |
| R16 | Banco protegido | Acesso somente leitura e nenhuma credencial no repositório |
| R17 | Uso de IA declarado | Uma linha no [registro](05_uso_ia.md) por tarefa feita com IA |
