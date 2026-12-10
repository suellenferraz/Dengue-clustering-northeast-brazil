-- CP1: uma linha por município com população anual válida no período da Unidade 2.
WITH periodo AS (
    SELECT 2000 AS ano_inicio, 2025 AS ano_fim
),
notificacoes AS (
    SELECT n.cod_mun7, n.ano, n.mes_sintomas, n.idade_anos, n.sexo,
           n.caso_confirmado
    FROM notificacao_dengue_ne n
    CROSS JOIN periodo p
    WHERE n.caso_provavel
      AND n.ano BETWEEN p.ano_inicio AND p.ano_fim
),
casos_anuais AS (
    SELECT cod_mun7, ano, count(*) AS casos
    FROM notificacoes
    GROUP BY cod_mun7, ano
),
incidencias AS (
    SELECT pop.cod_mun7, pop.ano, pop.populacao,
           100000.0 * coalesce(c.casos, 0) / pop.populacao AS incidencia
    FROM populacao_municipio_ano pop
    CROSS JOIN periodo p
    LEFT JOIN casos_anuais c USING (cod_mun7, ano)
    WHERE pop.ano BETWEEN p.ano_inicio AND p.ano_fim
      AND pop.populacao > 0
),
resumo_anual AS (
    SELECT cod_mun7, avg(incidencia) AS inc_media,
           stddev_pop(incidencia) / nullif(avg(incidencia), 0) AS inc_cv,
           avg((incidencia >= 300)::int) AS prop_anos_alta,
           ln(1 + max(incidencia)) AS pico_max_log,
           avg(populacao) AS populacao_media, count(*) AS anos_com_dado,
           avg(incidencia) FILTER (WHERE ano BETWEEN 2013 AND 2025)
               - avg(incidencia) FILTER (WHERE ano BETWEEN 2000 AND 2012) AS tendencia_inc,
           count(*) FILTER (WHERE ano BETWEEN 2000 AND 2012) AS anos_com_dado_2000_2012,
           count(*) FILTER (WHERE ano BETWEEN 2013 AND 2025) AS anos_com_dado_2013_2025
    FROM incidencias
    GROUP BY cod_mun7
),
perfil AS (
    SELECT cod_mun7, count(*) AS casos_total,
           percentile_cont(0.5) WITHIN GROUP (ORDER BY idade_anos) AS idade_mediana,
           100 * avg((idade_anos >= 60)::int) AS pct_60mais,
           100 * avg((sexo = 'F')::int) FILTER (WHERE sexo IN ('M', 'F')) AS pct_mulheres,
           100 * avg(caso_confirmado::int) AS pct_confirmados,
           avg(sin(2 * pi() * (mes_sintomas - 1) / 12))
               FILTER (WHERE mes_sintomas BETWEEN 1 AND 12) AS media_sin,
           avg(cos(2 * pi() * (mes_sintomas - 1) / 12))
               FILTER (WHERE mes_sintomas BETWEEN 1 AND 12) AS media_cos
    FROM notificacoes
    GROUP BY cod_mun7
),
sazonalidade AS (
    SELECT perfil.*, sqrt(media_sin * media_sin + media_cos * media_cos) AS sazon_r
    FROM perfil
)
SELECT m.cod_mun7, m.nome, e.sigla AS uf,
       a.inc_media, a.inc_cv, a.prop_anos_alta, a.pico_max_log,
       CASE WHEN s.sazon_r > 1e-12 THEN s.media_sin / s.sazon_r END AS sazon_sin,
       CASE WHEN s.sazon_r > 1e-12 THEN s.media_cos / s.sazon_r END AS sazon_cos,
       s.sazon_r AS "sazon_R", a.populacao_media, a.anos_com_dado,
       coalesce(s.casos_total, 0) AS casos_total,
       s.idade_mediana, s.pct_60mais, s.pct_mulheres, s.pct_confirmados,
       a.tendencia_inc, a.anos_com_dado_2000_2012, a.anos_com_dado_2013_2025
FROM resumo_anual a
JOIN municipio m USING (cod_mun7)
JOIN estado e ON e.uf_cod = m.uf_cod
LEFT JOIN sazonalidade s USING (cod_mun7)
WHERE m.uf_cod BETWEEN 21 AND 29
ORDER BY m.cod_mun7;
