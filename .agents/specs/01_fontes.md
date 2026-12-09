# Fontes e entradas

A Unidade 3 usa a camada tratada da Unidade 2 para formar a base municipal,
ajustar o agrupamento e interpretar os perfis resultantes.

| Fonte | Entrada | Uso |
|---|---|---|
| SINAN | `notificacao_dengue_ne` | Casos prováveis, município de residência, mês de sintomas e perfil das notificações |
| IBGE | `populacao_municipio_ano` | Denominador da incidência anual |
| IBGE | `municipio`, `estado` | Código, nome e UF |
| EDA da Unidade 2 | `reports/tables/classificacao_municipios.csv` | Classe do funil, quando integrada pelo código IBGE |

O dicionário descreve os [atributos candidatos](../../docs/dicionario_dados.md).

Ao adicionar uma fonte para caracterizar os grupos, registre origem, período,
unidade de análise e cobertura. Cruze pelo código IBGE de sete dígitos e
documente municípios sem correspondência. Classifique cada variável pelo
papel que ela tem na análise, como atributo do modelo, controle de qualidade ou
descritor externo.
