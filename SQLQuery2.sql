SELECT
	COUNT(*) AS total_segmentos,
	SUM(avisos) AS total_avisos_mercado,
	COUNT(DISTINCT barrio) AS cantidad_barrios,
	MIN(venta_m2_mediana) AS precio_minimo_m2,
	MAX(venta_m2_mediana) AS precio_maximo_m2
FROM dbo.[venta-m2-casa_santa-marta];

SELECT
	estrato,
	tipo,
	SUM(avisos) AS total_avisos,
	ROUND(SUM(CAST(venta_m2_mediana AS FLOAT) * avisos) / SUM(avisos), 0) AS precio_m2_ponderado,
	ROUND(SUM(CAST(venta_m2_p75 - venta_m2_p25 AS FLOAT) * avisos) / SUM(avisos), 0) AS dispersion_p75_p25
FROM dbo.[venta-m2-casa_santa-marta]
WHERE avisos >= 3
GROUP BY estrato, tipo
ORDER BY estrato ASC, precio_m2_ponderado DESC;

SELECT TOP 10
	barrio,
	estrato,
	SUM(avisos) AS total_avisos,
	ROUND(SUM(CAST(venta_m2_mediana AS FLOAT) * avisos) / SUM(avisos), 0) AS precio_m2_ponderado,
	ROUND(
		(SUM(CAST(venta_m2_p75 - venta_m2_p25 AS FLOAT) * avisos) / SUM(avisos)) /
		NULLIF((SUM(CAST(venta_m2_mediana AS FLOAT) * avisos) / SUM(avisos)), 0) * 100,
	1) AS indice_volatilidad_pct
FROM dbo.[venta-m2-casa_santa-marta]
GROUP BY barrio, estrato
HAVING SUM(avisos) >= 10
ORDER BY precio_m2_ponderado DESC;

CREATE VIEW vw_mercado_inmob_sm AS
SELECT 
    ciudad,
    barrio,
    ISNULL(CAST(estrato AS VARCHAR(20)), 'No especificado') AS estrato_limpio,
    tipo,
    ISNULL(CAST(habitaciones AS VARCHAR(20)), 'No especificado') AS habitaciones_limpio,
    avisos,
    venta_m2_p25,
    venta_m2_mediana,
    venta_m2_p75,
    (venta_m2_p75 - venta_m2_p25) AS rango_intercuartilico,
    CASE 
        WHEN avisos >= 20 THEN 'Alta Liquidez'
        WHEN avisos BETWEEN 5 AND 19 THEN 'Liquidez Media'
        ELSE 'Baja Muestra (<5)'
    END AS nivel_confianza_muestra
FROM dbo.[venta-m2-casa_santa-marta]
WHERE venta_m2_mediana IS NOT NULL AND venta_m2_mediana > 0;