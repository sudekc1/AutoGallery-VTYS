USE [AutoGallery]
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Brands_Delete] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Brands_Delete]
    @Brand_id INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.Brands WHERE Brand_id = @Brand_id)
    BEGIN
        RAISERROR(N'Silinecek marka bulunamadı.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Cars WHERE Brand_id = @Brand_id)
    BEGIN
        RAISERROR(N'Bu markaya bağlı araçlar olduğu için silinemez.', 16, 1);
        RETURN;
    END

    DELETE FROM dbo.Brands
    WHERE Brand_id = @Brand_id;

    SELECT N'Marka başarıyla silindi.' AS Mesaj, @Brand_id AS Deleted_Brand_id;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Brands_Insert] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Brands_Insert]
    @Brand_name NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    SET @Brand_name = LTRIM(RTRIM(@Brand_name));

    IF @Brand_name IS NULL OR @Brand_name = N''
    BEGIN
        RAISERROR(N'Marka adı boş olamaz.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Brands WHERE Brand_name = @Brand_name)
    BEGIN
        RAISERROR(N'Bu marka zaten kayıtlı.', 16, 1);
        RETURN;
    END

    INSERT INTO dbo.Brands (Brand_name)
    VALUES (@Brand_name);

    SELECT CAST(SCOPE_IDENTITY() AS INT) AS New_Brand_id, @Brand_name AS Brand_name;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Brands_Select] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Brands_Select]
    @Brand_id INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF @Brand_id IS NULL
        SELECT Brand_id, Brand_name
        FROM dbo.Brands
        ORDER BY Brand_name;
    ELSE
        SELECT Brand_id, Brand_name
        FROM dbo.Brands
        WHERE Brand_id = @Brand_id;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Brands_Update] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Brands_Update]
    @Brand_id INT,
    @Brand_name NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    SET @Brand_name = LTRIM(RTRIM(@Brand_name));

    IF NOT EXISTS (SELECT 1 FROM dbo.Brands WHERE Brand_id = @Brand_id)
    BEGIN
        RAISERROR(N'Güncellenecek marka bulunamadı.', 16, 1);
        RETURN;
    END

    IF @Brand_name IS NULL OR @Brand_name = N''
    BEGIN
        RAISERROR(N'Marka adı boş olamaz.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Brands WHERE Brand_name = @Brand_name AND Brand_id <> @Brand_id)
    BEGIN
        RAISERROR(N'Bu marka adı başka bir kayıtta zaten var.', 16, 1);
        RETURN;
    END

    UPDATE dbo.Brands
    SET Brand_name = @Brand_name
    WHERE Brand_id = @Brand_id;

    SELECT Brand_id, Brand_name
    FROM dbo.Brands
    WHERE Brand_id = @Brand_id;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_CarDamageDetails_Delete] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_CarDamageDetails_Delete]
    @Car_damage_detail_id INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.CarDamageDetails WHERE Car_damage_detail_id = @Car_damage_detail_id)
    BEGIN
        RAISERROR(N'Silinecek hasar kaydı bulunamadı.', 16, 1);
        RETURN;
    END

    DELETE FROM dbo.CarDamageDetails
    WHERE Car_damage_detail_id = @Car_damage_detail_id;

    SELECT N'Hasar kaydı başarıyla silindi.' AS Mesaj, @Car_damage_detail_id AS Deleted_Car_damage_detail_id;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_CarDamageDetails_Insert] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_CarDamageDetails_Insert]
    @Car_id INT,
    @Part_name NVARCHAR(50),
    @Operation_type NVARCHAR(20),
    @Description NVARCHAR(250) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SET @Part_name = LTRIM(RTRIM(@Part_name));
    SET @Operation_type = LTRIM(RTRIM(@Operation_type));
    SET @Description = NULLIF(LTRIM(RTRIM(@Description)), N'');

    IF NOT EXISTS (SELECT 1 FROM dbo.Cars WHERE Car_id = @Car_id)
    BEGIN
        RAISERROR(N'Geçersiz araç ID. Belirtilen araç bulunamadı.', 16, 1);
        RETURN;
    END

    IF @Part_name IS NULL OR @Part_name = N'' OR @Operation_type IS NULL OR @Operation_type = N''
    BEGIN
        RAISERROR(N'Parça adı ve işlem türü boş olamaz.', 16, 1);
        RETURN;
    END

    INSERT INTO dbo.CarDamageDetails (
        Car_id, Part_name, Operation_type, [Description]
    )
    VALUES (
        @Car_id, @Part_name, @Operation_type, @Description
    );

    SELECT
        CAST(SCOPE_IDENTITY() AS INT) AS New_Car_damage_detail_id,
        @Car_id AS Car_id,
        @Part_name AS Part_name,
        @Operation_type AS Operation_type;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_CarDamageDetails_Select] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_CarDamageDetails_Select]
    @Car_damage_detail_id INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF @Car_damage_detail_id IS NULL
        SELECT
            d.Car_damage_detail_id,
            d.Car_id,
            c.Plate,
            b.Brand_name,
            c.Model,
            d.Part_name,
            d.Operation_type,
            d.[Description]
        FROM dbo.CarDamageDetails AS d
        INNER JOIN dbo.Cars AS c
            ON c.Car_id = d.Car_id
        INNER JOIN dbo.Brands AS b
            ON b.Brand_id = c.Brand_id
        ORDER BY d.Car_damage_detail_id DESC;
    ELSE
        SELECT
            d.Car_damage_detail_id,
            d.Car_id,
            c.Plate,
            b.Brand_name,
            c.Model,
            d.Part_name,
            d.Operation_type,
            d.[Description]
        FROM dbo.CarDamageDetails AS d
        INNER JOIN dbo.Cars AS c
            ON c.Car_id = d.Car_id
        INNER JOIN dbo.Brands AS b
            ON b.Brand_id = c.Brand_id
        WHERE d.Car_damage_detail_id = @Car_damage_detail_id;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_CarDamageDetails_Update] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_CarDamageDetails_Update]
    @Car_damage_detail_id INT,
    @Car_id INT,
    @Part_name NVARCHAR(50),
    @Operation_type NVARCHAR(20),
    @Description NVARCHAR(250) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SET @Part_name = LTRIM(RTRIM(@Part_name));
    SET @Operation_type = LTRIM(RTRIM(@Operation_type));
    SET @Description = NULLIF(LTRIM(RTRIM(@Description)), N'');

    IF NOT EXISTS (SELECT 1 FROM dbo.CarDamageDetails WHERE Car_damage_detail_id = @Car_damage_detail_id)
    BEGIN
        RAISERROR(N'Güncellenecek hasar kaydı bulunamadı.', 16, 1);
        RETURN;
    END

    IF NOT EXISTS (SELECT 1 FROM dbo.Cars WHERE Car_id = @Car_id)
    BEGIN
        RAISERROR(N'Geçersiz araç ID. Belirtilen araç bulunamadı.', 16, 1);
        RETURN;
    END

    IF @Part_name IS NULL OR @Part_name = N'' OR @Operation_type IS NULL OR @Operation_type = N''
    BEGIN
        RAISERROR(N'Parça adı ve işlem türü boş olamaz.', 16, 1);
        RETURN;
    END

    UPDATE dbo.CarDamageDetails
    SET
        Car_id = @Car_id,
        Part_name = @Part_name,
        Operation_type = @Operation_type,
        [Description] = @Description
    WHERE Car_damage_detail_id = @Car_damage_detail_id;

    EXEC dbo.sp_CarDamageDetails_Select @Car_damage_detail_id = @Car_damage_detail_id;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Cars_Delete] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Cars_Delete]
    @Car_id INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.Cars WHERE Car_id = @Car_id)
    BEGIN
        RAISERROR(N'Silinecek araç bulunamadı.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Sales WHERE Car_id = @Car_id)
    BEGIN
        RAISERROR(N'Bu araca ait satış kaydı olduğu için silinemez.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.CarDamageDetails WHERE Car_id = @Car_id)
    BEGIN
        RAISERROR(N'Bu araca ait hasar kaydı olduğu için silinemez.', 16, 1);
        RETURN;
    END

    DELETE FROM dbo.Cars
    WHERE Car_id = @Car_id;

    SELECT N'Araç başarıyla silindi.' AS Mesaj, @Car_id AS Deleted_Car_id;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Cars_Insert] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Cars_Insert]
    @Brand_id INT,
    @Model NVARCHAR(50),
    @Year INT,
    @Mileage INT,
    @Fuel_type NVARCHAR(20),
    @Transmission NVARCHAR(20),
    @Color NVARCHAR(20),
    @Purchase_price DECIMAL(18, 2),
    @Sale_price DECIMAL(18, 2),
    @Status NVARCHAR(20),
    @Plate NVARCHAR(15)
AS
BEGIN
    SET NOCOUNT ON;

    SET @Model = LTRIM(RTRIM(@Model));
    SET @Fuel_type = LTRIM(RTRIM(@Fuel_type));
    SET @Transmission = LTRIM(RTRIM(@Transmission));
    SET @Color = LTRIM(RTRIM(@Color));
    SET @Status = LTRIM(RTRIM(@Status));
    SET @Plate = UPPER(LTRIM(RTRIM(@Plate)));

    IF NOT EXISTS (SELECT 1 FROM dbo.Brands WHERE Brand_id = @Brand_id)
    BEGIN
        RAISERROR(N'Geçersiz marka ID. Belirtilen marka bulunamadı.', 16, 1);
        RETURN;
    END

    IF @Model IS NULL OR @Model = N'' OR @Fuel_type IS NULL OR @Fuel_type = N''
       OR @Transmission IS NULL OR @Transmission = N'' OR @Color IS NULL OR @Color = N''
       OR @Status IS NULL OR @Status = N'' OR @Plate IS NULL OR @Plate = N''
    BEGIN
        RAISERROR(N'Zorunlu metin alanları boş olamaz.', 16, 1);
        RETURN;
    END

    IF @Year < 1900 OR @Year > YEAR(GETDATE()) + 1
    BEGIN
        RAISERROR(N'Geçersiz model yılı.', 16, 1);
        RETURN;
    END

    IF @Mileage < 0 OR @Purchase_price < 0 OR @Sale_price < 0
    BEGIN
        RAISERROR(N'Kilometre ve fiyat değerleri negatif olamaz.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Cars WHERE Plate = @Plate)
    BEGIN
        RAISERROR(N'Bu plaka zaten kayıtlı.', 16, 1);
        RETURN;
    END

    INSERT INTO dbo.Cars (
        Brand_id, Model, [Year], Mileage, Fuel_type,
        Transmission, Color, Purchase_price, Sale_price, [Status], Plate
    )
    VALUES (
        @Brand_id, @Model, @Year, @Mileage, @Fuel_type,
        @Transmission, @Color, @Purchase_price, @Sale_price, @Status, @Plate
    );

    SELECT
        CAST(SCOPE_IDENTITY() AS INT) AS New_Car_id,
        @Plate AS Plate,
        @Model AS Model;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Cars_Select] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Cars_Select]
    @Car_id INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF @Car_id IS NULL
        SELECT
            c.Car_id,
            c.Brand_id,
            b.Brand_name,
            c.Model,
            c.[Year],
            c.Mileage,
            c.Fuel_type,
            c.Transmission,
            c.Color,
            c.Purchase_price,
            c.Sale_price,
            c.[Status],
            c.Plate
        FROM dbo.Cars AS c
        INNER JOIN dbo.Brands AS b
            ON b.Brand_id = c.Brand_id
        ORDER BY c.Car_id DESC;
    ELSE
        SELECT
            c.Car_id,
            c.Brand_id,
            b.Brand_name,
            c.Model,
            c.[Year],
            c.Mileage,
            c.Fuel_type,
            c.Transmission,
            c.Color,
            c.Purchase_price,
            c.Sale_price,
            c.[Status],
            c.Plate
        FROM dbo.Cars AS c
        INNER JOIN dbo.Brands AS b
            ON b.Brand_id = c.Brand_id
        WHERE c.Car_id = @Car_id;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Cars_Update] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Cars_Update]
    @Car_id INT,
    @Brand_id INT,
    @Model NVARCHAR(50),
    @Year INT,
    @Mileage INT,
    @Fuel_type NVARCHAR(20),
    @Transmission NVARCHAR(20),
    @Color NVARCHAR(20),
    @Purchase_price DECIMAL(18, 2),
    @Sale_price DECIMAL(18, 2),
    @Status NVARCHAR(20),
    @Plate NVARCHAR(15)
AS
BEGIN
    SET NOCOUNT ON;

    SET @Model = LTRIM(RTRIM(@Model));
    SET @Fuel_type = LTRIM(RTRIM(@Fuel_type));
    SET @Transmission = LTRIM(RTRIM(@Transmission));
    SET @Color = LTRIM(RTRIM(@Color));
    SET @Status = LTRIM(RTRIM(@Status));
    SET @Plate = UPPER(LTRIM(RTRIM(@Plate)));

    IF NOT EXISTS (SELECT 1 FROM dbo.Cars WHERE Car_id = @Car_id)
    BEGIN
        RAISERROR(N'Güncellenecek araç bulunamadı.', 16, 1);
        RETURN;
    END

    IF NOT EXISTS (SELECT 1 FROM dbo.Brands WHERE Brand_id = @Brand_id)
    BEGIN
        RAISERROR(N'Geçersiz marka ID. Belirtilen marka bulunamadı.', 16, 1);
        RETURN;
    END

    IF @Model IS NULL OR @Model = N'' OR @Fuel_type IS NULL OR @Fuel_type = N''
       OR @Transmission IS NULL OR @Transmission = N'' OR @Color IS NULL OR @Color = N''
       OR @Status IS NULL OR @Status = N'' OR @Plate IS NULL OR @Plate = N''
    BEGIN
        RAISERROR(N'Zorunlu metin alanları boş olamaz.', 16, 1);
        RETURN;
    END

    IF @Year < 1900 OR @Year > YEAR(GETDATE()) + 1
    BEGIN
        RAISERROR(N'Geçersiz model yılı.', 16, 1);
        RETURN;
    END

    IF @Mileage < 0 OR @Purchase_price < 0 OR @Sale_price < 0
    BEGIN
        RAISERROR(N'Kilometre ve fiyat değerleri negatif olamaz.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Cars WHERE Plate = @Plate AND Car_id <> @Car_id)
    BEGIN
        RAISERROR(N'Bu plaka başka bir araçta kayıtlı.', 16, 1);
        RETURN;
    END

    UPDATE dbo.Cars
    SET
        Brand_id = @Brand_id,
        Model = @Model,
        [Year] = @Year,
        Mileage = @Mileage,
        Fuel_type = @Fuel_type,
        Transmission = @Transmission,
        Color = @Color,
        Purchase_price = @Purchase_price,
        Sale_price = @Sale_price,
        [Status] = @Status,
        Plate = @Plate
    WHERE Car_id = @Car_id;

    EXEC dbo.sp_Cars_Select @Car_id = @Car_id;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Customers_Delete] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Customers_Delete]
    @Customer_id INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.Customers WHERE Customer_id = @Customer_id)
    BEGIN
        RAISERROR(N'Silinecek müşteri bulunamadı.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Sales WHERE Customer_id = @Customer_id)
    BEGIN
        RAISERROR(N'Bu müşteriye ait satış kaydı olduğu için silinemez.', 16, 1);
        RETURN;
    END

    DELETE FROM dbo.Customers
    WHERE Customer_id = @Customer_id;

    SELECT N'Müşteri başarıyla silindi.' AS Mesaj, @Customer_id AS Deleted_Customer_id;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Customers_Insert] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Customers_Insert]
    @First_name NVARCHAR(50),
    @Last_name NVARCHAR(50),
    @City NVARCHAR(50),
    @Phone NVARCHAR(11),
    @Email NVARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SET @First_name = LTRIM(RTRIM(@First_name));
    SET @Last_name = LTRIM(RTRIM(@Last_name));
    SET @City = LTRIM(RTRIM(@City));
    SET @Phone = LTRIM(RTRIM(@Phone));
    SET @Email = NULLIF(LOWER(LTRIM(RTRIM(@Email))), N'');

    IF @First_name IS NULL OR @First_name = N''
       OR @Last_name IS NULL OR @Last_name = N''
       OR @City IS NULL OR @City = N''
       OR @Phone IS NULL OR @Phone = N''
    BEGIN
        RAISERROR(N'Ad, soyad, şehir ve telefon alanları boş olamaz.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Customers WHERE Phone = @Phone)
    BEGIN
        RAISERROR(N'Bu telefon numarası başka bir müşteride kayıtlı.', 16, 1);
        RETURN;
    END

    IF @Email IS NOT NULL AND EXISTS (SELECT 1 FROM dbo.Customers WHERE Email = @Email)
    BEGIN
        RAISERROR(N'Bu e-posta adresi başka bir müşteride kayıtlı.', 16, 1);
        RETURN;
    END

    INSERT INTO dbo.Customers (
        First_name, Last_name, City, Phone, Email
    )
    VALUES (
        @First_name, @Last_name, @City, @Phone, @Email
    );

    SELECT
        CAST(SCOPE_IDENTITY() AS INT) AS New_Customer_id,
        @First_name AS First_name,
        @Last_name AS Last_name,
        @City AS City,
        @Phone AS Phone,
        @Email AS Email;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Customers_Select] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Customers_Select]
    @Customer_id INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF @Customer_id IS NULL
        SELECT
            Customer_id,
            First_name,
            Last_name,
            City,
            Phone,
            Email
        FROM dbo.Customers
        ORDER BY Customer_id DESC;
    ELSE
        SELECT
            Customer_id,
            First_name,
            Last_name,
            City,
            Phone,
            Email
        FROM dbo.Customers
        WHERE Customer_id = @Customer_id;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Customers_Update] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Customers_Update]
    @Customer_id INT,
    @First_name NVARCHAR(50),
    @Last_name NVARCHAR(50),
    @City NVARCHAR(50),
    @Phone NVARCHAR(11),
    @Email NVARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SET @First_name = LTRIM(RTRIM(@First_name));
    SET @Last_name = LTRIM(RTRIM(@Last_name));
    SET @City = LTRIM(RTRIM(@City));
    SET @Phone = LTRIM(RTRIM(@Phone));
    SET @Email = NULLIF(LOWER(LTRIM(RTRIM(@Email))), N'');

    IF NOT EXISTS (SELECT 1 FROM dbo.Customers WHERE Customer_id = @Customer_id)
    BEGIN
        RAISERROR(N'Güncellenecek müşteri bulunamadı.', 16, 1);
        RETURN;
    END

    IF @First_name IS NULL OR @First_name = N''
       OR @Last_name IS NULL OR @Last_name = N''
       OR @City IS NULL OR @City = N''
       OR @Phone IS NULL OR @Phone = N''
    BEGIN
        RAISERROR(N'Ad, soyad, şehir ve telefon alanları boş olamaz.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Customers WHERE Phone = @Phone AND Customer_id <> @Customer_id)
    BEGIN
        RAISERROR(N'Bu telefon numarası başka bir müşteride kayıtlı.', 16, 1);
        RETURN;
    END

    IF @Email IS NOT NULL AND EXISTS (SELECT 1 FROM dbo.Customers WHERE Email = @Email AND Customer_id <> @Customer_id)
    BEGIN
        RAISERROR(N'Bu e-posta adresi başka bir müşteride kayıtlı.', 16, 1);
        RETURN;
    END

    UPDATE dbo.Customers
    SET
        First_name = @First_name,
        Last_name = @Last_name,
        City = @City,
        Phone = @Phone,
        Email = @Email
    WHERE Customer_id = @Customer_id;

    EXEC dbo.sp_Customers_Select @Customer_id = @Customer_id;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Employees_Delete] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Employees_Delete]
    @Employee_id INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.Employees WHERE Employee_id = @Employee_id)
    BEGIN
        RAISERROR(N'Silinecek çalışan bulunamadı.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Sales WHERE Employee_id = @Employee_id)
    BEGIN
        RAISERROR(N'Bu çalışana ait satış kaydı olduğu için silinemez.', 16, 1);
        RETURN;
    END

    DELETE FROM dbo.Employees
    WHERE Employee_id = @Employee_id;

    SELECT N'Çalışan başarıyla silindi.' AS Mesaj, @Employee_id AS Deleted_Employee_id;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Employees_Insert] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Employees_Insert]
    @First_name NVARCHAR(50),
    @Last_name NVARCHAR(50),
    @Position NVARCHAR(50),
    @Salary DECIMAL(18, 2),
    @Phone NVARCHAR(11)
AS
BEGIN
    SET NOCOUNT ON;

    SET @First_name = LTRIM(RTRIM(@First_name));
    SET @Last_name = LTRIM(RTRIM(@Last_name));
    SET @Position = LTRIM(RTRIM(@Position));
    SET @Phone = LTRIM(RTRIM(@Phone));

    IF @First_name IS NULL OR @First_name = N''
       OR @Last_name IS NULL OR @Last_name = N''
       OR @Position IS NULL OR @Position = N''
       OR @Phone IS NULL OR @Phone = N''
    BEGIN
        RAISERROR(N'Ad, soyad, pozisyon ve telefon alanları boş olamaz.', 16, 1);
        RETURN;
    END

    IF @Salary < 0
    BEGIN
        RAISERROR(N'Maaş değeri negatif olamaz.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Employees WHERE Phone = @Phone)
    BEGIN
        RAISERROR(N'Bu telefon numarası başka bir çalışanda kayıtlı.', 16, 1);
        RETURN;
    END

    INSERT INTO dbo.Employees (
        First_name, Last_name, Position, Salary, Phone
    )
    VALUES (
        @First_name, @Last_name, @Position, @Salary, @Phone
    );

    SELECT
        CAST(SCOPE_IDENTITY() AS INT) AS New_Employee_id,
        @First_name AS First_name,
        @Last_name AS Last_name,
        @Position AS Position,
        @Salary AS Salary,
        @Phone AS Phone;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Employees_Select] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Employees_Select]
    @Employee_id INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF @Employee_id IS NULL
        SELECT
            Employee_id,
            First_name,
            Last_name,
            Position,
            Salary,
            Phone
        FROM dbo.Employees
        ORDER BY Employee_id DESC;
    ELSE
        SELECT
            Employee_id,
            First_name,
            Last_name,
            Position,
            Salary,
            Phone
        FROM dbo.Employees
        WHERE Employee_id = @Employee_id;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Employees_Update] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Employees_Update]
    @Employee_id INT,
    @First_name NVARCHAR(50),
    @Last_name NVARCHAR(50),
    @Position NVARCHAR(50),
    @Salary DECIMAL(18, 2),
    @Phone NVARCHAR(11)
AS
BEGIN
    SET NOCOUNT ON;

    SET @First_name = LTRIM(RTRIM(@First_name));
    SET @Last_name = LTRIM(RTRIM(@Last_name));
    SET @Position = LTRIM(RTRIM(@Position));
    SET @Phone = LTRIM(RTRIM(@Phone));

    IF NOT EXISTS (SELECT 1 FROM dbo.Employees WHERE Employee_id = @Employee_id)
    BEGIN
        RAISERROR(N'Güncellenecek çalışan bulunamadı.', 16, 1);
        RETURN;
    END

    IF @First_name IS NULL OR @First_name = N''
       OR @Last_name IS NULL OR @Last_name = N''
       OR @Position IS NULL OR @Position = N''
       OR @Phone IS NULL OR @Phone = N''
    BEGIN
        RAISERROR(N'Ad, soyad, pozisyon ve telefon alanları boş olamaz.', 16, 1);
        RETURN;
    END

    IF @Salary < 0
    BEGIN
        RAISERROR(N'Maaş değeri negatif olamaz.', 16, 1);
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Employees WHERE Phone = @Phone AND Employee_id <> @Employee_id)
    BEGIN
        RAISERROR(N'Bu telefon numarası başka bir çalışanda kayıtlı.', 16, 1);
        RETURN;
    END

    UPDATE dbo.Employees
    SET
        First_name = @First_name,
        Last_name = @Last_name,
        Position = @Position,
        Salary = @Salary,
        Phone = @Phone
    WHERE Employee_id = @Employee_id;

    EXEC dbo.sp_Employees_Select @Employee_id = @Employee_id;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Sales_Delete] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Sales_Delete]
    @Sale_id INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.Sales WHERE Sale_id = @Sale_id)
    BEGIN
        RAISERROR(N'Silinecek satış kaydı bulunamadı.', 16, 1);
        RETURN;
    END

    DELETE FROM dbo.Sales
    WHERE Sale_id = @Sale_id;

    SELECT N'Satış kaydı başarıyla silindi.' AS Mesaj, @Sale_id AS Deleted_Sale_id;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Sales_Insert] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Sales_Insert]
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

    IF @Sale_date IS NULL
    BEGIN
        RAISERROR(N'Satış tarihi boş olamaz.', 16, 1);
        RETURN;
    END

    IF @Sale_price <= 0
    BEGIN
        RAISERROR(N'Satış fiyatı sıfırdan büyük olmalıdır.', 16, 1);
        RETURN;
    END

    IF @Payment_type IS NULL OR @Payment_type = N''
    BEGIN
        RAISERROR(N'Ödeme türü boş olamaz.', 16, 1);
        RETURN;
    END

    INSERT INTO dbo.Sales (
        Car_id, Customer_id, Employee_id, Sale_date, Sale_price, Payment_type
    )
    VALUES (
        @Car_id, @Customer_id, @Employee_id, @Sale_date, @Sale_price, @Payment_type
    );

    SELECT
        CAST(SCOPE_IDENTITY() AS INT) AS New_Sale_id,
        @Car_id AS Car_id,
        @Customer_id AS Customer_id,
        @Employee_id AS Employee_id,
        @Sale_date AS Sale_date,
        @Sale_price AS Sale_price,
        @Payment_type AS Payment_type;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Sales_Select] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Sales_Select]
    @Sale_id INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF @Sale_id IS NULL
        SELECT
            s.Sale_id,
            s.Car_id,
            c.Plate,
            b.Brand_name,
            c.Model,
            s.Customer_id,
            cu.First_name + N' ' + cu.Last_name AS Customer_name,
            s.Employee_id,
            e.First_name + N' ' + e.Last_name AS Employee_name,
            s.Sale_date,
            s.Sale_price,
            s.Payment_type
        FROM dbo.Sales AS s
        INNER JOIN dbo.Cars AS c
            ON c.Car_id = s.Car_id
        INNER JOIN dbo.Brands AS b
            ON b.Brand_id = c.Brand_id
        INNER JOIN dbo.Customers AS cu
            ON cu.Customer_id = s.Customer_id
        INNER JOIN dbo.Employees AS e
            ON e.Employee_id = s.Employee_id
        ORDER BY s.Sale_id DESC;
    ELSE
        SELECT
            s.Sale_id,
            s.Car_id,
            c.Plate,
            b.Brand_name,
            c.Model,
            s.Customer_id,
            cu.First_name + N' ' + cu.Last_name AS Customer_name,
            s.Employee_id,
            e.First_name + N' ' + e.Last_name AS Employee_name,
            s.Sale_date,
            s.Sale_price,
            s.Payment_type
        FROM dbo.Sales AS s
        INNER JOIN dbo.Cars AS c
            ON c.Car_id = s.Car_id
        INNER JOIN dbo.Brands AS b
            ON b.Brand_id = c.Brand_id
        INNER JOIN dbo.Customers AS cu
            ON cu.Customer_id = s.Customer_id
        INNER JOIN dbo.Employees AS e
            ON e.Employee_id = s.Employee_id
        WHERE s.Sale_id = @Sale_id;
END;
GO
/****** Nesnesi: StoredProcedure [dbo].[sp_Sales_Update] Betik Tarihi: 19.12.2026 19:20:35 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Sales_Update]
    @Sale_id INT,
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

    IF NOT EXISTS (SELECT 1 FROM dbo.Sales WHERE Sale_id = @Sale_id)
    BEGIN
        RAISERROR(N'Güncellenecek satış kaydı bulunamadı.', 16, 1);
        RETURN;
    END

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

    IF EXISTS (SELECT 1 FROM dbo.Sales WHERE Car_id = @Car_id AND Sale_id <> @Sale_id)
    BEGIN
        RAISERROR(N'Bu araç başka bir satış kaydında bulunuyor.', 16, 1);
        RETURN;
    END

    IF @Sale_date IS NULL
    BEGIN
        RAISERROR(N'Satış tarihi boş olamaz.', 16, 1);
        RETURN;
    END

    IF @Sale_price <= 0
    BEGIN
        RAISERROR(N'Satış fiyatı sıfırdan büyük olmalıdır.', 16, 1);
        RETURN;
    END

    IF @Payment_type IS NULL OR @Payment_type = N''
    BEGIN
        RAISERROR(N'Ödeme türü boş olamaz.', 16, 1);
        RETURN;
    END

    UPDATE dbo.Sales
    SET
        Car_id = @Car_id,
        Customer_id = @Customer_id,
        Employee_id = @Employee_id,
        Sale_date = @Sale_date,
        Sale_price = @Sale_price,
        Payment_type = @Payment_type
    WHERE Sale_id = @Sale_id;

    EXEC dbo.sp_Sales_Select @Sale_id = @Sale_id;
END;
GO
