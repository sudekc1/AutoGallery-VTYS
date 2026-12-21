SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO
ALTER TRIGGER dbo.trg_Brands_InsteadOfDelete
ON dbo.Brands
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
ALTER TRIGGER dbo.trg_Customers_AfterInsert
ON dbo.Customers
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
ALTER TRIGGER dbo.trg_Customers_AfterUpdate
ON dbo.Customers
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
ALTER TRIGGER dbo.trg_Customers_AfterDelete
ON dbo.Customers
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
ALTER TRIGGER dbo.trg_Employees_AfterInsert
ON dbo.Employees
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
ALTER TRIGGER dbo.trg_Employees_AfterUpdate
ON dbo.Employees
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
ALTER TRIGGER dbo.trg_Employees_AfterDelete
ON dbo.Employees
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
ALTER TRIGGER dbo.trg_Sales_AfterInsert
ON dbo.Sales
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
ALTER TRIGGER dbo.trg_Sales_AfterUpdate
ON dbo.Sales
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
ALTER TRIGGER dbo.trg_Sales_AfterDelete
ON dbo.Sales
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
