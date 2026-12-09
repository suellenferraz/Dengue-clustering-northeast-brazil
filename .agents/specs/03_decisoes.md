# Decisões metodológicas

## Dados e atributos

- A extração inicial segue a contagem de casos prováveis por ano de
  notificação da Unidade 2, com janela de 2000 a 2025.
- A incidência usa casos por 100 mil habitantes. O limiar anual de alta
  incidência é 300 por 100 mil.
- A sazonalidade usa a média circular do mês de sintomas. A direção média é
  representada por seno e cosseno e a concentração por `sazon_R`.
- A descrição das variáveis deve registrar cobertura, valores ausentes,
  assimetria, outliers, correlação e efeito das transformações.
- O corte mínimo de casos, o tratamento das ausências e a seleção final de
  atributos ficam pendentes até a inspeção da base real.

## Agrupamento e validação

- Registre a amostra, as variáveis, as transformações, o método, os parâmetros
  e a semente quando houver aleatoriedade.
- Compare configurações por medidas adequadas ao método e ao tamanho dos
  grupos. A escolha final deve considerar também a interpretação dos perfis.
- Avalie estabilidade sob mudanças relevantes de semente, amostra ou
  atributos. Registre as condições testadas e como os resultados variaram.
- Método final, número de grupos e critérios de seleção permanecem em aberto
  até a comparação com dados reais.

## Interpretação e comunicação

- Descreva os grupos nas unidades originais dos indicadores e use as
  variáveis externas para contextualizar os perfis.
- Informe cobertura, municípios excluídos e limitações das notificações e
  das comparações. Interprete diferenças entre grupos como padrões
  descritivos.
