# Decisões metodológicas

## Dados e atributos

- Por orientação do professor, os atributos do agrupamento usam todos os
  anos do recorte da Unidade 2, de 2000 a 2025, incluindo 2024. A contagem
  usa casos prováveis por ano de notificação.
- A incidência usa casos por 100 mil habitantes. O limiar anual de alta
  incidência é 300 por 100 mil.
- A sazonalidade usa a média circular do mês de sintomas. A direção média é
  representada por seno e cosseno e a concentração por `sazon_R`.
- A tendência é a diferença entre as médias anuais de incidência de
  2013–2025 e 2000–2012. Registre a cobertura populacional de cada bloco.
- A descrição das variáveis deve registrar cobertura, valores ausentes,
  assimetria, outliers, correlação e efeito das transformações.
- O modelo principal usa incidência média, CV, concentração sazonal e
  tendência temporal. A frequência de anos de alta incidência serve para
  caracterizar os grupos. Sua correlação de Pearson com a incidência média
  após log1p é 0,83.
- Em 13/12/2026, o grupo decidiu não aplicar corte mínimo de casos: os 1.794
  municípios entram no modelo, para cobrir toda a região. A instabilidade das
  taxas em municípios pequenos é registrada como limitação.
- A base não tem valores ausentes nos atributos do modelo, então não houve
  imputação nem exclusão.
- Os outliers foram mantidos, por representarem situações reais de surto ou
  queda. O `log1p` reduz os da incidência média e do CV.

## Agrupamento e validação

- Registre a amostra, as variáveis, as transformações, o método, os parâmetros
  e a semente quando houver aleatoriedade.
- Compare configurações por medidas adequadas ao método e ao tamanho dos
  grupos. A escolha final deve considerar também a interpretação dos perfis.
- Avalie estabilidade sob mudanças relevantes de semente, amostra ou
  atributos. Registre as condições testadas e como os resultados variaram.
- Na CP2, o K-Means inicial avaliou k de 2 a 8 com 30 inicializações por
  ajuste e semente 42. Adotou k=2 por ter a maior silhueta média (0,2465).
  O cotovelo apontou k=4, mantido como alternativa para comparação dos perfis.
- Em 13/12/2026, o grupo manteve k=2 para a entrega.
- O K-Means foi escolhido porque as variáveis são numéricas e cada grupo pode
  ser explicado pelo seu centro. É sensível à escala e a outliers e supõe
  grupos de formato arredondado.

## Interpretação e comunicação

- O notebook 04 usa os nomes "Estável, sem crescimento" (grupo 1) e "Em alta e
  concentrada" (grupo 2).
- Destaque 2024 na caracterização dos grupos. Compare a incidência de 2024
  com o histórico de cada perfil e interprete essa comparação como descritiva,
  pois 2024 também contribui para os atributos do agrupamento.

- Descreva os grupos nas unidades originais dos indicadores e use as
  variáveis externas para contextualizar os perfis.
- Informe cobertura, municípios excluídos e limitações das notificações e
  das comparações. Interprete diferenças entre grupos como padrões
  descritivos.
