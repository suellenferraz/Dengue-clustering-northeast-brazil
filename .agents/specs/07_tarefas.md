# Tarefas

Andamento dos [requisitos](04_requisitos.md). Marque uma tarefa só com o
resultado gerado e conferido no repositório.

## CP1, preparação

- [x] Extrair a base municipal e a incidência de 2024 (R01, R02)
- [x] Documentar os atributos no dicionário (R03)
- [x] Descrever variáveis e selecionar os atributos do modelo (R04)
- [ ] Decidir o corte mínimo de casos e o tratamento de ausências (R05)
- [ ] Reexecutar no PostgreSQL o SQL atualizado com a tendência e conferir com o CSV (R15)

## CP2, modelagem e avaliação

- [x] Ajustar o K-Means e registrar a configuração (R06)
- [x] Testar a estabilidade com outras sementes (R08)
- [x] Gravar rótulos e métricas (R09)
- [ ] Comparar os perfis de k=2 e k=4 (R07)
- [ ] Testar a estabilidade sob mudança de amostra ou atributos, em especial após o corte mínimo (R08)

## Interpretação e entrega

- [x] Caracterizar os grupos nas unidades originais (R10)
- [x] Comparar a incidência de 2024 com o histórico de cada grupo (R11)
- [x] Cruzar os grupos com UF, porte, mês, sexo e idade (R12)
- [ ] Anexar capital e classe do funil pelo código IBGE, se o grupo quiser usar (R12)
- [ ] Comparar com a análise da Unidade 2 no notebook 04
- [x] Salvar as figuras em `reports/figures/` (R13)
- [ ] Redigir limitações e conclusões (R14)

## Ordem sugerida

O grupo seguiu com k=2 e sem corte mínimo de casos. Faltam a comparação com a
Unidade 2, o relatório e os slides. Um corte mínimo, se adotado, muda a amostra
e exige rodar de novo os notebooks 03 e 04.
