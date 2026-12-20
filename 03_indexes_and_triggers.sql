USE [AutoGallery]
GO
/****** Nesnesi: Trigger [trg_Sales_AfterUpdate] Betik Tarihi: 20.12.2026 18:04:57 ******/
DROP TRIGGER [dbo].[trg_Sales_AfterUpdate]
GO
/****** Nesnesi: Trigger [trg_Sales_AfterInsert] Betik Tarihi: 20.12.2026 18:04:57 ******/
DROP TRIGGER [dbo].[trg_Sales_AfterInsert]
GO
/****** Nesnesi: Trigger [trg_Sales_AfterDelete] Betik Tarihi: 20.12.2026 18:04:57 ******/
DROP TRIGGER [dbo].[trg_Sales_AfterDelete]
GO
/****** Nesnesi: Trigger [trg_Employees_AfterUpdate] Betik Tarihi: 20.12.2026 18:04:57 ******/
DROP TRIGGER [dbo].[trg_Employees_AfterUpdate]
GO
/****** Nesnesi: Trigger [trg_Employees_AfterInsert] Betik Tarihi: 20.12.2026 18:04:57 ******/
DROP TRIGGER [dbo].[trg_Employees_AfterInsert]
GO
/****** Nesnesi: Trigger [trg_Employees_AfterDelete] Betik Tarihi: 20.12.2026 18:04:57 ******/
DROP TRIGGER [dbo].[trg_Employees_AfterDelete]
GO
/****** Nesnesi: Trigger [trg_Customers_AfterUpdate] Betik Tarihi: 20.12.2026 18:04:57 ******/
DROP TRIGGER [dbo].[trg_Customers_AfterUpdate]
GO
/****** Nesnesi: Trigger [trg_Customers_AfterInsert] Betik Tarihi: 20.12.2026 18:04:57 ******/
DROP TRIGGER [dbo].[trg_Customers_AfterInsert]
GO
/****** Nesnesi: Trigger [trg_Customers_AfterDelete] Betik Tarihi: 20.12.2026 18:04:57 ******/
DROP TRIGGER [dbo].[trg_Customers_AfterDelete]
GO
/****** Nesnesi: Trigger [trg_Brands_InsteadOfDelete] Betik Tarihi: 20.12.2026 18:04:57 ******/
DROP TRIGGER [dbo].[trg_Brands_InsteadOfDelete]
GO
ALTER TABLE [dbo].[DmlAuditLog] DROP CONSTRAINT [DF_DmlAuditLog_LoginName]
GO
ALTER TABLE [dbo].[DmlAuditLog] DROP CONSTRAINT [DF_DmlAuditLog_ActionTime]
GO
ALTER TABLE [dbo].[Cars] DROP CONSTRAINT [DF_Cars_Status]
GO
/****** Nesnesi: Index [IX_Sales_SaleDate] Betik Tarihi: 20.12.2026 18:04:57 ******/
DROP INDEX [IX_Sales_SaleDate] ON [dbo].[Sales]
GO
/****** Nesnesi: Index [IX_Customers_LastName] Betik Tarihi: 20.12.2026 18:04:57 ******/
DROP INDEX [IX_Customers_LastName] ON [dbo].[Customers]
GO
/****** Nesnesi: Index [IX_Cars_Model] Betik Tarihi: 20.12.2026 18:04:57 ******/
DROP INDEX [IX_Cars_Model] ON [dbo].[Cars]
GO
/****** Nesnesi: Table [dbo].[DmlAuditLog] Betik Tarihi: 20.12.2026 18:04:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DmlAuditLog](
	[Log_id] [int] IDENTITY(1,1) NOT NULL,
	[Table_name] [nvarchar](50) NOT NULL,
	[Operation] [nvarchar](10) NOT NULL,
	[Record_id] [nvarchar](100) NULL,
	[Action_time] [datetime2](0) NOT NULL,
	[Login_name] [nvarchar](128) NOT NULL,
	[Details] [nvarchar](400) NULL,
 CONSTRAINT [PK_DmlAuditLog] PRIMARY KEY CLUSTERED 
(
	[Log_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IX_Cars_Model] ON [dbo].[Cars]
(
	[Model] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Nesnesi: Index [IX_Customers_LastName] Betik Tarihi: 20.12.2026 18:04:57 ******/
CREATE NONCLUSTERED INDEX [IX_Customers_LastName] ON [dbo].[Customers]
(
	[Last_name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Nesnesi: Index [IX_Sales_SaleDate] Betik Tarihi: 20.12.2026 18:04:57 ******/
CREATE NONCLUSTERED INDEX [IX_Sales_SaleDate] ON [dbo].[Sales]
(
	[Sale_date] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Cars] ADD  CONSTRAINT [DF_Cars_Status]  DEFAULT (N'Satılık') FOR [Status]
GO
ALTER TABLE [dbo].[DmlAuditLog] ADD  CONSTRAINT [DF_DmlAuditLog_ActionTime]  DEFAULT (sysdatetime()) FOR [Action_time]
GO
ALTER TABLE [dbo].[DmlAuditLog] ADD  CONSTRAINT [DF_DmlAuditLog_LoginName]  DEFAULT (suser_sname()) FOR [Login_name]
GO
/****** Nesnesi: Trigger [dbo].[trg_Brands_InsteadOfDelete] Betik Tarihi: 20.12.2026 18:04:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

/* =========================================================
   C) 1 TABLO ICIN INSTEAD OF DELETE TRIGGER
      Secilen tablo: dbo.Brands
      - Markaya bagli arac varsa silme engellenir (acik mesaj).
      - Bagli arac yoksa gercek silme yapilir.
   ========================================================= */

CREATE   TRIGGER [dbo].[trg_Brands_InsteadOfDelete]
ON [dbo].[Brands]
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- Bagli araci olan markalar silinemez
    IF EXISTS (
        SELECT 1
        FROM deleted d
        INNER JOIN dbo.Cars c ON c.Brand_id = d.Brand_id
    )
    BEGIN
        RAISERROR(N'Silme engellendi (INSTEAD OF DELETE): Bu markaya bagli araclar oldugu icin silinemez.', 16, 1);
        RETURN;
    END

    -- Bagli arac yoksa gercek silmeyi yap
    DELETE b
    FROM dbo.Brands b
    INNER JOIN deleted d ON b.Brand_id = d.Brand_id;

    SELECT N'Marka(lar) INSTEAD OF DELETE trigger uzerinden basariyla silindi.' AS Mesaj,
           d.Brand_id AS Deleted_Brand_id, d.Brand_name AS Deleted_Brand_name
    FROM deleted d;
END

GO
ALTER TABLE [dbo].[Brands] ENABLE TRIGGER [trg_Brands_InsteadOfDelete]
GO
/****** Nesnesi: Trigger [dbo].[trg_Customers_AfterDelete] Betik Tarihi: 20.12.2026 18:04:58 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE   TRIGGER [dbo].[trg_Customers_AfterDelete]
ON [dbo].[Customers]
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.DmlAuditLog (Table_name, Operation, Record_id, Details)
    SELECT
        N'Customers',
        N'DELETE',
        CAST(d.Customer_id AS NVARCHAR(100)),
        CONCAT(N'AdSoyad=', d.First_name, N' ', d.Last_name, N'; Phone=', d.Phone)
    FROM deleted d;
END

GO
ALTER TABLE [dbo].[Customers] ENABLE TRIGGER [trg_Customers_AfterDelete]
GO
/****** Nesnesi: Trigger [dbo].[trg_Customers_AfterInsert] Betik Tarihi: 20.12.2026 18:04:59 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

/* =========================================================
   A) 3 TABLO ICIN AFTER INSERT, UPDATE, DELETE TRIGGERLARI
      Secilen tablolar: dbo.Customers, dbo.Employees, dbo.Sales
   ========================================================= */

-- 1) CUSTOMERS
CREATE   TRIGGER [dbo].[trg_Customers_AfterInsert]
ON [dbo].[Customers]
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.DmlAuditLog (Table_name, Operation, Record_id, Details)
    SELECT
        N'Customers',
        N'INSERT',
        CAST(i.Customer_id AS NVARCHAR(100)),
        CONCAT(N'AdSoyad=', i.First_name, N' ', i.Last_name, N'; Phone=', i.Phone)
    FROM inserted i;
END

GO
ALTER TABLE [dbo].[Customers] ENABLE TRIGGER [trg_Customers_AfterInsert]
GO
/****** Nesnesi: Trigger [dbo].[trg_Customers_AfterUpdate] Betik Tarihi: 20.12.2026 18:04:59 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE   TRIGGER [dbo].[trg_Customers_AfterUpdate]
ON [dbo].[Customers]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.DmlAuditLog (Table_name, Operation, Record_id, Details)
    SELECT
        N'Customers',
        N'UPDATE',
        CAST(i.Customer_id AS NVARCHAR(100)),
        CONCAT(N'AdSoyad=', i.First_name, N' ', i.Last_name, N'; Phone=', i.Phone)
    FROM inserted i;
END

GO
ALTER TABLE [dbo].[Customers] ENABLE TRIGGER [trg_Customers_AfterUpdate]
GO
/****** Nesnesi: Trigger [dbo].[trg_Employees_AfterDelete] Betik Tarihi: 20.12.2026 18:04:59 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE   TRIGGER [dbo].[trg_Employees_AfterDelete]
ON [dbo].[Employees]
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.DmlAuditLog (Table_name, Operation, Record_id, Details)
    SELECT
        N'Employees',
        N'DELETE',
        CAST(d.Employee_id AS NVARCHAR(100)),
        CONCAT(N'AdSoyad=', d.First_name, N' ', d.Last_name, N'; Position=', d.Position)
    FROM deleted d;
END

GO
ALTER TABLE [dbo].[Employees] ENABLE TRIGGER [trg_Employees_AfterDelete]
GO
/****** Nesnesi: Trigger [dbo].[trg_Employees_AfterInsert] Betik Tarihi: 20.12.2026 18:04:59 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

-- 2) EMPLOYEES
CREATE   TRIGGER [dbo].[trg_Employees_AfterInsert]
ON [dbo].[Employees]
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.DmlAuditLog (Table_name, Operation, Record_id, Details)
    SELECT
        N'Employees',
        N'INSERT',
        CAST(i.Employee_id AS NVARCHAR(100)),
        CONCAT(N'AdSoyad=', i.First_name, N' ', i.Last_name, N'; Position=', i.Position)
    FROM inserted i;
END

GO
ALTER TABLE [dbo].[Employees] ENABLE TRIGGER [trg_Employees_AfterInsert]
GO
/****** Nesnesi: Trigger [dbo].[trg_Employees_AfterUpdate] Betik Tarihi: 20.12.2026 18:04:59 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE   TRIGGER [dbo].[trg_Employees_AfterUpdate]
ON [dbo].[Employees]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.DmlAuditLog (Table_name, Operation, Record_id, Details)
    SELECT
        N'Employees',
        N'UPDATE',
        CAST(i.Employee_id AS NVARCHAR(100)),
        CONCAT(N'AdSoyad=', i.First_name, N' ', i.Last_name, N'; Position=', i.Position)
    FROM inserted i;
END

GO
ALTER TABLE [dbo].[Employees] ENABLE TRIGGER [trg_Employees_AfterUpdate]
GO
/****** Nesnesi: Trigger [dbo].[trg_Sales_AfterDelete] Betik Tarihi: 20.12.2026 18:04:59 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE   TRIGGER [dbo].[trg_Sales_AfterDelete]
ON [dbo].[Sales]
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.DmlAuditLog (Table_name, Operation, Record_id, Details)
    SELECT
        N'Sales',
        N'DELETE',
        CAST(d.Sale_id AS NVARCHAR(100)),
        CONCAT(N'Car_id=', d.Car_id, N'; Customer_id=', d.Customer_id, N'; Price=', d.Sale_price)
    FROM deleted d;
END

GO
ALTER TABLE [dbo].[Sales] ENABLE TRIGGER [trg_Sales_AfterDelete]
GO
/****** Nesnesi: Trigger [dbo].[trg_Sales_AfterInsert] Betik Tarihi: 20.12.2026 18:04:59 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

-- 3) SALES
CREATE   TRIGGER [dbo].[trg_Sales_AfterInsert]
ON [dbo].[Sales]
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.DmlAuditLog (Table_name, Operation, Record_id, Details)
    SELECT
        N'Sales',
        N'INSERT',
        CAST(i.Sale_id AS NVARCHAR(100)),
        CONCAT(N'Car_id=', i.Car_id, N'; Customer_id=', i.Customer_id, N'; Price=', i.Sale_price)
    FROM inserted i;
END

GO
ALTER TABLE [dbo].[Sales] ENABLE TRIGGER [trg_Sales_AfterInsert]
GO
/****** Nesnesi: Trigger [dbo].[trg_Sales_AfterUpdate] Betik Tarihi: 20.12.2026 18:04:59 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE   TRIGGER [dbo].[trg_Sales_AfterUpdate]
ON [dbo].[Sales]
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.DmlAuditLog (Table_name, Operation, Record_id, Details)
    SELECT
        N'Sales',
        N'UPDATE',
        CAST(i.Sale_id AS NVARCHAR(100)),
        CONCAT(N'Car_id=', i.Car_id, N'; Customer_id=', i.Customer_id, N'; Price=', i.Sale_price)
    FROM inserted i;
END

GO
ALTER TABLE [dbo].[Sales] ENABLE TRIGGER [trg_Sales_AfterUpdate]
GO
