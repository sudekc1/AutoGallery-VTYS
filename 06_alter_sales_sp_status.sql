SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO

ALTER PROCEDURE [dbo].[sp_Sales_Insert]
    @Car_id INT,
    @Customer_id INT,
    @Employee_id INT,
    @Sale_date DATE,
    @Sale_price DECIMAL(18, 2),
    @Payment_type NVARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;
    SET @Payment_type = LTRIM(RTRIM(@Payment_type));

    IF NOT EXISTS (SELECT 1 FROM dbo.Cars WHERE Car_id = @Car_id)
    BEGIN
        RAISERROR(N'Geçersiz araç ID. Belirtilen araç bulunamadı.', 16, 1);
        RETURN;
    END

    IF NOT EXISTS (SELECT 1 FROM dbo.Customers WHERE Customer_id = @Customer_id)
    BEGIN
        RAISERROR(N'Geçersiz müşteri ID. Belirtilen müşteri bulunamadı.', 16, 1);
        RETURN;
    END

    IF NOT EXISTS (SELECT 1 FROM dbo.Employees WHERE Employee_id = @Employee_id)
    BEGIN
        RAISERROR(N'Geçersiz çalışan ID. Belirtilen çalışan bulunamadı.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Sales WHERE Car_id = @Car_id)
    BEGIN
        RAISERROR(N'Bu araç için zaten bir satış kaydı bulunuyor.', 16, 1);
        RETURN;
    END

    IF @Sale_date IS NULL OR @Sale_price <= 0 OR @Payment_type IS NULL OR @Payment_type = N''
    BEGIN
        RAISERROR(N'Satış tarihi, fiyatı ve ödeme türü geçerli olmalıdır.', 16, 1);
        RETURN;
    END

    BEGIN TRY
        BEGIN TRANSACTION;

        INSERT INTO dbo.Sales (Car_id, Customer_id, Employee_id, Sale_date, Sale_price, Payment_type)
        VALUES (@Car_id, @Customer_id, @Employee_id, @Sale_date, @Sale_price, @Payment_type);

        DECLARE @NewSaleId INT = CAST(SCOPE_IDENTITY() AS INT);

        UPDATE dbo.Cars
        SET [Status] = N'Satıldı'
        WHERE Car_id = @Car_id;

        COMMIT TRANSACTION;

        SELECT @NewSaleId AS New_Sale_id, @Car_id AS Car_id, @Customer_id AS Customer_id,
               @Employee_id AS Employee_id, @Sale_date AS Sale_date, @Sale_price AS Sale_price,
               @Payment_type AS Payment_type, N'Satıldı' AS Car_Status;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

ALTER PROCEDURE [dbo].[sp_Sales_Delete]
    @Sale_id INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @Car_id INT;
    SELECT @Car_id = Car_id FROM dbo.Sales WHERE Sale_id = @Sale_id;

    IF @Car_id IS NULL
    BEGIN
        RAISERROR(N'Silinecek satış kaydı bulunamadı.', 16, 1);
        RETURN;
    END

    BEGIN TRY
        BEGIN TRANSACTION;

        DELETE FROM dbo.Sales WHERE Sale_id = @Sale_id;

        UPDATE dbo.Cars
        SET [Status] = N'Satılık'
        WHERE Car_id = @Car_id;

        COMMIT TRANSACTION;

        SELECT N'Satış kaydı başarıyla silindi.' AS Mesaj, @Sale_id AS Deleted_Sale_id, @Car_id AS Car_id;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO