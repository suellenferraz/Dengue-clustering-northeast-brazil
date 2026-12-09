-- Casos prováveis por município de residência no ano de notificação de 2024.
WITH casos AS (
    SELECT cod_mun7, count(*) AS casos_provaveis_2024
    FROM notificacao_dengue_ne
    WHERE ano = 2024 AND caso_provavel
    GROUP BY cod_mun7
)
SELECT m.cod_mun7, m.nome, e.sigla AS uf,
       pop.populacao AS populacao_2024,
       coalesce(c.casos_provaveis_2024, 0) AS casos_provaveis_2024,
       100000.0 * coalesce(c.casos_provaveis_2024, 0) / pop.populacao
           AS incidencia_2024
FROM populacao_municipio_ano pop
JOIN municipio m USING (cod_mun7)
JOIN estado e ON e.uf_cod = m.uf_cod
LEFT JOIN casos c USING (cod_mun7)
WHERE pop.ano = 2024 AND pop.populacao > 0 AND m.uf_cod BETWEEN 21 AND 29
ORDER BY m.cod_mun7;
