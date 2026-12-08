
;WITH VentasFechas AS (
    SELECT
        Retailer_ID,
        TRY_CONVERT(date, Invoice_date) AS FechaCompra,
        Price_per_Unit,
        Units_Sold
    FROM dbo.Ventas
),
UltimaFecha AS (
    SELECT MAX(FechaCompra) AS FechaMaxima
    FROM VentasFechas
)
SELECT
    v.Retailer_ID AS [Identificador del minorista],
    v.FechaCompra AS [Fecha de compra],
    v.Price_per_Unit * v.Units_Sold AS [Total de la venta]
FROM VentasFechas v
CROSS JOIN UltimaFecha u
WHERE v.FechaCompra >= DATEADD(DAY, -29, u.FechaMaxima)
  AND v.FechaCompra <= u.FechaMaxima
ORDER BY v.FechaCompra DESC;
