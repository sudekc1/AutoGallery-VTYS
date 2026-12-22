USE [AutoGallery]
GO

IF OBJECT_ID(N'[dbo].[trg_Sales_AfterUpdate]', N'TR') IS NOT NULL
    DROP TRIGGER [dbo].[trg_Sales_AfterUpdate];
GO
IF OBJECT_ID(N'[dbo].[trg_Sales_AfterInsert]', N'TR') IS NOT NULL
    DROP TRIGGER [dbo].[trg_Sales_AfterInsert];
GO
IF OBJECT_ID(N'[dbo].[trg_Sales_AfterDelete]', N'TR') IS NOT NULL
    DROP TRIGGER [dbo].[trg_Sales_AfterDelete];
GO
IF OBJECT_ID(N'[dbo].[trg_Employees_AfterUpdate]', N'TR') IS NOT NULL
    DROP TRIGGER [dbo].[trg_Employees_AfterUpdate];
GO
IF OBJECT_ID(N'[dbo].[trg_Employees_AfterInsert]', N'TR') IS NOT NULL
    DROP TRIGGER [dbo].[trg_Employees_AfterInsert];
GO
IF OBJECT_ID(N'[dbo].[trg_Employees_AfterDelete]', N'TR') IS NOT NULL
    DROP TRIGGER [dbo].[trg_Employees_AfterDelete];
GO
IF OBJECT_ID(N'[dbo].[trg_Customers_AfterUpdate]', N'TR') IS NOT NULL
    DROP TRIGGER [dbo].[trg_Customers_AfterUpdate];
GO
IF OBJECT_ID(N'[dbo].[trg_Customers_AfterInsert]', N'TR') IS NOT NULL
    DROP TRIGGER [dbo].[trg_Customers_AfterInsert];
GO
IF OBJECT_ID(N'[dbo].[trg_Customers_AfterDelete]', N'TR') IS NOT NULL
    DROP TRIGGER [dbo].[trg_Customers_AfterDelete];
GO
IF OBJECT_ID(N'[dbo].[trg_Brands_InsteadOfDelete]', N'TR') IS NOT NULL
    DROP TRIGGER [dbo].[trg_Brands_InsteadOfDelete];
GO

IF EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Sales_SaleDate' AND object_id = OBJECT_ID(N'[dbo].[Sales]'))
    DROP INDEX [IX_Sales_SaleDate] ON [dbo].[Sales];
GO
IF EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Customers_LastName' AND object_id = OBJECT_ID(N'[dbo].[Customers]'))
    DROP INDEX [IX_Customers_LastName] ON [dbo].[Customers];
GO
IF EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Cars_Model' AND object_id = OBJECT_ID(N'[dbo].[Cars]'))
    DROP INDEX [IX_Cars_Model] ON [dbo].[Cars];
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE NONCLUSTERED INDEX [IX_Cars_Model] ON [dbo].[Cars]
(
	[Model] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IX_Customers_LastName] ON [dbo].[Customers]
(
	[Last_name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

CREATE NONCLUSTERED INDEX [IX_Sales_SaleDate] ON [dbo].[Sales]
(
	[Sale_date] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Brands_InsteadOfDelete]
ON [dbo].[Brands]
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM deleted d
        INNER JOIN dbo.Cars c ON c.Brand_id = d.Brand_id
    )
    BEGIN
        RAISERROR(N'Silme engellendi (INSTEAD OF DELETE): Bu markaya bagli araclar oldugu icin silinemez.', 16, 1);
        RETURN;
    END

    DELETE b
    FROM dbo.Brands b
    INNER JOIN deleted d ON b.Brand_id = d.Brand_id;

    SELECT N'Marka(lar) INSTEAD OF DELETE trigger uzerinden basariyla silindi.' AS Mesaj,
           d.Brand_id AS Deleted_Brand_id, d.Brand_name AS Deleted_Brand_name
    FROM deleted d;
END;
GO
ALTER TABLE [dbo].[Brands] ENABLE TRIGGER [trg_Brands_InsteadOfDelete]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Customers_AfterDelete]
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
END;
GO
ALTER TABLE [dbo].[Customers] ENABLE TRIGGER [trg_Customers_AfterDelete]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Customers_AfterInsert]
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
END;
GO
ALTER TABLE [dbo].[Customers] ENABLE TRIGGER [trg_Customers_AfterInsert]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Customers_AfterUpdate]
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
END;
GO
ALTER TABLE [dbo].[Customers] ENABLE TRIGGER [trg_Customers_AfterUpdate]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Employees_AfterDelete]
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
END;
GO
ALTER TABLE [dbo].[Employees] ENABLE TRIGGER [trg_Employees_AfterDelete]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Employees_AfterInsert]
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
END;
GO
ALTER TABLE [dbo].[Employees] ENABLE TRIGGER [trg_Employees_AfterInsert]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Employees_AfterUpdate]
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
END;
GO
ALTER TABLE [dbo].[Employees] ENABLE TRIGGER [trg_Employees_AfterUpdate]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Sales_AfterDelete]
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
END;
GO
ALTER TABLE [dbo].[Sales] ENABLE TRIGGER [trg_Sales_AfterDelete]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Sales_AfterInsert]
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
END;
GO
ALTER TABLE [dbo].[Sales] ENABLE TRIGGER [trg_Sales_AfterInsert]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TRIGGER [dbo].[trg_Sales_AfterUpdate]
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
END;
GO
ALTER TABLE [dbo].[Sales] ENABLE TRIGGER [trg_Sales_AfterUpdate]
GO