USE [AutoGallery]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE OR ALTER VIEW [dbo].[vw_Araclar]
AS
SELECT c.Car_id, b.Brand_name, c.Model, c.[Year], c.Plate, c.[Status], c.Purchase_price, c.Sale_price
FROM dbo.Cars AS c
INNER JOIN dbo.Brands AS b ON b.Brand_id = c.Brand_id;
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE OR ALTER VIEW [dbo].[vw_Calisanlar]
AS
SELECT Employee_id, First_name, Last_name, Position
FROM dbo.Employees;
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE OR ALTER VIEW [dbo].[vw_HasarDetaylari]
AS
SELECT Car_damage_detail_id, Car_id, Part_name, Operation_type, [Description]
FROM dbo.CarDamageDetails;
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE OR ALTER VIEW [dbo].[vw_Markalar]
AS
SELECT Brand_id, Brand_name
FROM dbo.Brands;
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE OR ALTER VIEW [dbo].[vw_Musteriler]
AS
SELECT Customer_id, First_name, Last_name, City
FROM dbo.Customers;
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE OR ALTER VIEW [dbo].[vw_Satislar]
AS
SELECT Sale_id, Car_id, Customer_id, Employee_id, Sale_date, Payment_type, Sale_price
FROM dbo.Sales;
GO

-- 1. Hic satilmamis / satista bekleyen araclar (Sales kaydi olmayanlar)
SELECT
    c.Car_id,
    b.Brand_name     AS [Marka],
    c.Model          AS [Model],
    c.[Year]         AS [Yil],
    c.Plate          AS [Plaka],
    c.[Status]       AS [Durum],
    c.Purchase_price AS [AlisFiyati],
    c.Sale_price     AS [SatisFiyati]
FROM dbo.Cars AS c
INNER JOIN dbo.Brands AS b
    ON b.Brand_id = c.Brand_id
LEFT JOIN dbo.Sales AS s
    ON s.Car_id = c.Car_id
WHERE s.Sale_id IS NULL
ORDER BY c.Sale_price DESC, b.Brand_name, c.Model;
GO

-- 2. Hasar / ekspertiz yogunlugu (en cok islem goren parcalar)
SELECT
    d.Part_name      AS [ParcaAdi],
    d.Operation_type AS [IslemTuru],
    COUNT(*)         AS [IslemSayisi],
    COUNT(DISTINCT d.Car_id) AS [EtkilenenAracSayisi]
FROM dbo.CarDamageDetails AS d
GROUP BY d.Part_name, d.Operation_type
ORDER BY [IslemSayisi] DESC, [ParcaAdi], [IslemTuru];
GO

-- 3. Danisman satis performansi (calisan bazinda satis adedi ve toplam ciro)
SELECT
    e.Employee_id,
    e.First_name + N' ' + e.Last_name AS [CalisanAdi],
    e.Position       AS [Pozisyon],
    COUNT(s.Sale_id) AS [SatisAdedi],
    COALESCE(SUM(s.Sale_price), 0) AS [ToplamCiro]
FROM dbo.Employees AS e
LEFT JOIN dbo.Sales AS s
    ON s.Employee_id = e.Employee_id
GROUP BY e.Employee_id, e.First_name, e.Last_name, e.Position
ORDER BY [ToplamCiro] DESC, [SatisAdedi] DESC, [CalisanAdi];
GO

-- 4. Son 25 DML denetim kaydi
SELECT TOP (25)
    Log_id,
    Table_name,
    Operation,
    Record_id,
    Action_time,
    Login_name,
    Details
FROM dbo.DmlAuditLog
ORDER BY Log_id DESC;
GO