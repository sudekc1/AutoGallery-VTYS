USE [AutoGallery]
GO
/****** Nesnesi: Table [dbo].[Brands] Betik Tarihi: 19.12.2026 19:03:19 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Brands](
	[Brand_id] [int] IDENTITY(1,1) NOT NULL,
	[Brand_name] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_Brands] PRIMARY KEY CLUSTERED 
(
	[Brand_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Nesnesi: Table [dbo].[CarDamageDetails] Betik Tarihi: 19.12.2026 19:03:19 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CarDamageDetails](
	[Car_damage_detail_id] [int] IDENTITY(1,1) NOT NULL,
	[Car_id] [int] NOT NULL,
	[Part_name] [nvarchar](50) NOT NULL,
	[Operation_type] [nvarchar](20) NOT NULL,
	[Description] [nvarchar](250) NULL,
 CONSTRAINT [PK_CarDamageDetails] PRIMARY KEY CLUSTERED 
(
	[Car_damage_detail_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Nesnesi: Table [dbo].[Cars] Betik Tarihi: 19.12.2026 19:03:19 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Cars](
	[Car_id] [int] IDENTITY(1,1) NOT NULL,
	[Brand_id] [int] NOT NULL,
	[Model] [nvarchar](50) NOT NULL,
	[Year] [int] NOT NULL,
	[Mileage] [int] NOT NULL,
	[Fuel_type] [nvarchar](20) NOT NULL,
	[Transmission] [nvarchar](20) NOT NULL,
	[Color] [nvarchar](20) NOT NULL,
	[Purchase_price] [decimal](18, 2) NOT NULL,
	[Sale_price] [decimal](18, 2) NOT NULL,
	[Status] [nvarchar](20) NOT NULL,
	[Plate] [nvarchar](15) NOT NULL,
 CONSTRAINT [PK_Cars] PRIMARY KEY CLUSTERED 
(
	[Car_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Nesnesi: Table [dbo].[Customers] Betik Tarihi: 19.12.2026 19:03:19 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Customers](
	[Customer_id] [int] IDENTITY(1,1) NOT NULL,
	[First_name] [nvarchar](50) NOT NULL,
	[Last_name] [nvarchar](50) NOT NULL,
	[City] [nvarchar](50) NOT NULL,
	[Phone] [nvarchar](11) NOT NULL,
	[Email] [nvarchar](100) NULL,
 CONSTRAINT [PK_Customers] PRIMARY KEY CLUSTERED 
(
	[Customer_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Nesnesi: Table [dbo].[Employees] Betik Tarihi: 19.12.2026 19:03:19 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Employees](
	[Employee_id] [int] IDENTITY(1,1) NOT NULL,
	[First_name] [nvarchar](50) NOT NULL,
	[Last_name] [nvarchar](50) NOT NULL,
	[Position] [nvarchar](50) NOT NULL,
	[Salary] [decimal](18, 2) NOT NULL,
	[Phone] [nvarchar](11) NOT NULL,
 CONSTRAINT [PK_Employees] PRIMARY KEY CLUSTERED 
(
	[Employee_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Nesnesi: Table [dbo].[Sales] Betik Tarihi: 19.12.2026 19:03:19 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Sales](
	[Sale_id] [int] IDENTITY(1,1) NOT NULL,
	[Car_id] [int] NOT NULL,
	[Customer_id] [int] NOT NULL,
	[Employee_id] [int] NOT NULL,
	[Sale_date] [date] NOT NULL,
	[Sale_price] [decimal](18, 2) NOT NULL,
	[Payment_type] [nvarchar](20) NOT NULL,
 CONSTRAINT [PK_Sales] PRIMARY KEY CLUSTERED 
(
	[Sale_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Brands] ON 

INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (1, N'Abarth')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (2, N'Aion ')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (3, N'Alfa Romeo')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (4, N'Alpine')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (5, N'Anadol ')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (6, N'Arora')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (7, N'Aston Martin')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (8, N'Audi')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (9, N'Bajaj')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (10, N'Bentley')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (11, N'BMW')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (12, N'Buick')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (13, N'BYD')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (14, N'Cadillac')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (15, N'Chery')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (16, N'Chevrolet')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (17, N'Chrysler')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (18, N'Citroen')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (19, N'Cupra')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (20, N'Dacia')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (21, N'Daewoo')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (22, N'Daihatsu')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (23, N'Dodge')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (24, N'DS Automobiles')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (25, N'Eagle')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (26, N'Ferrari')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (27, N'Fiat')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (28, N'Ford')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (29, N'Forever')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (30, N'Gelly')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (31, N'Honda')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (32, N'Hyundai')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (33, N'I-GO')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (34, N'Ikco')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (35, N'Infiniti')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (36, N'Jaguar')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (37, N'Jinpeng')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (38, N'Karea')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (39, N'Kia')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (40, N'Kuba')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (41, N'Lada')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (42, N'Lamborghini')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (43, N'Lancia')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (44, N'Leapmotor')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (45, N'Lexus')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (46, N'Lincoln')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (47, N'Lotus')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (48, N'Luqi')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (49, N'Marcos')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (50, N'Maserati')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (51, N'Mazda')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (52, N'McLaren')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (53, N'Mercedes-Benz')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (54, N'Mercury')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (55, N'MG')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (56, N'Micro')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (57, N'Mini')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (58, N'Mitsubishi')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (59, N'Morgan')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (60, N'Motolux')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (61, N'Nieve')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (62, N'Niğmer')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (63, N'Nissan')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (64, N'Opel')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (65, N'Ortimobil')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (66, N'Peugeot')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (67, N'Plymouth')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (68, N'Polestar')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (69, N'Pontiac')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (70, N'Porsche')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (71, N'Proton')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (72, N'Rainwoll')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (73, N'Reeder')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (74, N'Regal Raptor')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (75, N'Relive')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (76, N'Renault')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (77, N'RKS')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (78, N'Rolls-Royce')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (79, N'Rover')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (80, N'Saab')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (81, N'Seat ')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (82, N'Skoda')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (83, N'Smart ')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (84, N'Subaru')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (85, N'Suzuki')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (86, N'Tata')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (87, N'Tesla')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (88, N'The London Taxi')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (89, N'Tofaş')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (90, N'TOGG')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (91, N'Toyota')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (92, N'Vanderhall')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (93, N'Volkswagen')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (94, N'Volta')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (95, N'Volvo')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (96, N'XEV')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (97, N'Yuki')
INSERT [dbo].[Brands] ([Brand_id], [Brand_name]) VALUES (98, N'Zlin Motors')
SET IDENTITY_INSERT [dbo].[Brands] OFF
GO
SET IDENTITY_INSERT [dbo].[CarDamageDetails] ON 

INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (1, 76, N'Sağ Ön Çamurluk', N'Boya', N'Lokal çizik giderildi.')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (2, 3, N'Sağ Ön Çamurluk', N'Değişen', N'Yetkili serviste orijinal parça ile değişti')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (3, 4, N'Arka Bagaj Kapağı', N'Boyalı', N'Çizik nedeniyle temizlik boyası')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (4, 6, N'Sol Ön Kapı', N'Boyalı', N'Sürtme kaynaklı yüzeysel boya mevcut')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (5, 7, N'Sağ Arka Kapı', N'Değişen', N'Kasko kapsamında orijinal değişim')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (6, 10, N'Ön Kaput', N'Boyalı', N'Taş sekmesi kaynaklı ince mikron boya')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (7, 10, N'Sol Ön Çamurluk', N'Boyalı', N'Sürtme kaynaklı lokal boya')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (8, 12, N'Arka Tampon', N'Değişen', N'Plastik aksam yetkili serviste yenilendi')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (9, 14, N'Sağ Ön Kapı', N'Boyalı', N'Kapı açılırken sürtme sonucu boyandı')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (10, 15, N'Sol Arka Çamurluk', N'Boyalı', N'Lokal boya işlemi uygulanmış')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (11, 18, N'Bagaj Kapağı', N'Değişen', N'Arkadan hafif çarpma sonrası orijinal değişim')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (12, 21, N'Arka Tampon', N'Boyalı', N'Lokal rötuş ve boya işlemi')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (13, 22, N'Sol Ön Kapı', N'Boyalı', N'Sürtme nedeniyle lokal boyalı')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (14, 24, N'Sol Arka Çamurluk', N'Değişen', N'Orijinal parça ile değişmiş, şasi işlemsiz')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (15, 24, N'Sol Arka Kapı', N'Boyalı', N'Çamurluk ile birlikte lokal boyandı')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (16, 26, N'Ön Tampon', N'Boyalı', N'Plastik aksam lokal boyalı')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (17, 27, N'Sağ Ön Çamurluk', N'Değişen', N'Yetkili serviste yenilendi')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (18, 30, N'Arka Bagaj Kapağı', N'Boyalı', N'Park sensörü montajı sonrası lokal boya')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (19, 31, N'Sağ Arka Çamurluk', N'Boyalı', N'Çizik giderme amaçlı boya')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (20, 34, N'Arka Tampon', N'Boyalı', N'Lokal rötuş ve boya işlemi')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (21, 37, N'Kaput', N'Boyalı', N'Taş izleri sebebiyle boyalı')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (22, 38, N'Sol Arka Çamurluk', N'Değişen', N'Orijinal parça ile değişmiş, şasi işlemsiz')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (23, 38, N'Sol Arka Kapı', N'Boyalı', N'Çamurluk ile birlikte lokal boyandı')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (24, 41, N'Ön Tampon', N'Boyalı', N'Plastik aksam lokal boyalı')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (25, 45, N'Sağ Arka Çamurluk', N'Boyalı', N'Çizik giderme amaçlı boya')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (26, 46, N'Sol Ön Kapı', N'Değişen', N'Kaskodan orijinal parça ile değişti')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (27, 46, N'Sol Arka Kapı', N'Boyalı', N'Renk uyumu için vernik ve lokal boya')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (28, 49, N'Ön Tampon', N'Boyalı', N'Alt kısımda sürtme boyası mevcut')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (29, 51, N'Sağ Ön Çamurluk', N'Boyalı', N'Park yeri sürtmesi kaynaklı boyalı')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (30, 52, N'Arka Bagaj Kapağı', N'Boyalı', N'Lokal boya mevcut')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (31, 55, N'Sol Arka Kapı', N'Değişen', N'Orijinal parça ile değişim yapılmış')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (32, 58, N'Sağ Ön Kapı', N'Boyalı', N'Çizik kaynaklı lokal boya')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (33, 60, N'Arka Tampon', N'Boyalı', N'Lokal boya mevcut')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (34, 63, N'Sol Ön Çamurluk', N'Boyalı', N'Sürtme kaynaklı boyalı')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (35, 66, N'Bagaj Kapağı', N'Boyalı', N'Temizlik boyası uygulanmış')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (36, 69, N'Sağ Arka Kapı', N'Değişen', N'Kasko kapsamında orijinal değişim')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (37, 72, N'Ön Tampon', N'Boyalı', N'Lokal boyalı')
INSERT [dbo].[CarDamageDetails] ([Car_damage_detail_id], [Car_id], [Part_name], [Operation_type], [Description]) VALUES (38, 75, N'Sol Arka Kapı', N'Boyalı', N'Çizik boyası mevcut')
SET IDENTITY_INSERT [dbo].[CarDamageDetails] OFF
GO
SET IDENTITY_INSERT [dbo].[Cars] ON 

INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (1, 11, N'320i M Sport', 2023, 38000, N'Benzin', N'Otomatik', N'Siyah', CAST(2950000.00 AS Decimal(18, 2)), CAST(3350000.00 AS Decimal(18, 2)), N'Satıldı', N'34BMW101')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (2, 53, N'C200 AMG', 2024, 21000, N'Benzin', N'Otomatik', N'Beyaz', CAST(3650000.00 AS Decimal(18, 2)), CAST(4100000.00 AS Decimal(18, 2)), N'Satıldı', N'35MRC202')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (3, 93, N'Passat 1.5 TSI Elegance', 2022, 64000, N'Benzin', N'Otomatik', N'Gri', CAST(1950000.00 AS Decimal(18, 2)), CAST(2240000.00 AS Decimal(18, 2)), N'Satıldı', N'06VWG303')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (4, 27, N'Egea 1.6 Multijet Lounge', 2024, 29000, N'Dizel', N'Otomatik', N'Beyaz', CAST(1120000.00 AS Decimal(18, 2)), CAST(1280000.00 AS Decimal(18, 2)), N'Satıldı', N'16FIA404')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (5, 90, N'T10X V2 Uzun Menzil', 2025, 11000, N'Elektrik', N'Otomatik', N'Anadolu Kırmızısı', CAST(1820000.00 AS Decimal(18, 2)), CAST(2050000.00 AS Decimal(18, 2)), N'Satıldı', N'35TOG505')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (6, 8, N'A4 40 TDI Quattro', 2023, 45000, N'Dizel', N'Otomatik', N'Lacivert', CAST(2800000.00 AS Decimal(18, 2)), CAST(3180000.00 AS Decimal(18, 2)), N'Satıldı', N'34AUD606')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (7, 76, N'Megane 1.3 TCe Icon', 2023, 42000, N'Benzin', N'Otomatik', N'Füme', CAST(1380000.00 AS Decimal(18, 2)), CAST(1560000.00 AS Decimal(18, 2)), N'Satıldı', N'35RNL707')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (8, 95, N'XC60 B5 Inscription', 2023, 33000, N'Hibrit', N'Otomatik', N'Siyah', CAST(4100000.00 AS Decimal(18, 2)), CAST(4650000.00 AS Decimal(18, 2)), N'Satıldı', N'34VLV808')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (9, 91, N'Corolla 1.8 Hybrid Dream', 2023, 31000, N'Hibrit', N'Otomatik', N'Beyaz', CAST(1390000.00 AS Decimal(18, 2)), CAST(1580000.00 AS Decimal(18, 2)), N'Satıldı', N'35TYT109')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (10, 31, N'Civic 1.5 VTEC Elegance', 2022, 52000, N'Benzin', N'Otomatik', N'Gümüş', CAST(1480000.00 AS Decimal(18, 2)), CAST(1690000.00 AS Decimal(18, 2)), N'Satıldı', N'07HND210')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (11, 66, N'2008 1.5 BlueHDi Allure', 2023, 27000, N'Dizel', N'Otomatik', N'Turuncu', CAST(1420000.00 AS Decimal(18, 2)), CAST(1620000.00 AS Decimal(18, 2)), N'Satıldı', N'35PGT311')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (12, 32, N'Tucson 1.6 T-GDI Elite', 2024, 19500, N'Benzin', N'Otomatik', N'Gri', CAST(2100000.00 AS Decimal(18, 2)), CAST(2390000.00 AS Decimal(18, 2)), N'Satıldı', N'34HYN412')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (13, 39, N'Sportage 1.6 T-GDI Prestige', 2023, 34000, N'Hibrit', N'Otomatik', N'Siyah', CAST(1980000.00 AS Decimal(18, 2)), CAST(2250000.00 AS Decimal(18, 2)), N'Satıldı', N'06KIA513')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (14, 64, N'Astra 1.2 Turbo GS', 2024, 16000, N'Benzin', N'Otomatik', N'Sarı', CAST(1450000.00 AS Decimal(18, 2)), CAST(1660000.00 AS Decimal(18, 2)), N'Satıldı', N'35OPL614')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (15, 82, N'Superb 1.5 TSI Prestige', 2023, 47000, N'Benzin', N'Otomatik', N'Lacivert', CAST(2150000.00 AS Decimal(18, 2)), CAST(2450000.00 AS Decimal(18, 2)), N'Satıldı', N'34SKD715')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (16, 13, N'Seal U DM-i', 2025, 8500, N'Hibrit', N'Otomatik', N'Mavi', CAST(1920000.00 AS Decimal(18, 2)), CAST(2190000.00 AS Decimal(18, 2)), N'Satıldı', N'35BYD816')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (17, 15, N'Tiggo 8 Pro Avantgarde', 2024, 22000, N'Benzin', N'Otomatik', N'Beyaz', CAST(1750000.00 AS Decimal(18, 2)), CAST(1990000.00 AS Decimal(18, 2)), N'Satıldı', N'01CHR917')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (18, 28, N'Puma 1.0 EcoBoost ST-Line', 2023, 28000, N'Hibrit', N'Otomatik', N'Kırmızı', CAST(1290000.00 AS Decimal(18, 2)), CAST(1470000.00 AS Decimal(18, 2)), N'Satıldı', N'16FRD018')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (19, 11, N'X3 sDrive20i M Sport', 2023, 34000, N'Benzin', N'Otomatik', N'Füme', CAST(3850000.00 AS Decimal(18, 2)), CAST(4350000.00 AS Decimal(18, 2)), N'Satıldı', N'34BMW019')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (20, 53, N'CLA 200 AMG', 2024, 15000, N'Benzin', N'Otomatik', N'Siyah', CAST(2890000.00 AS Decimal(18, 2)), CAST(3280000.00 AS Decimal(18, 2)), N'Satıldı', N'35MRC020')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (21, 93, N'Golf 1.5 eTSI Style', 2023, 29000, N'Hibrit', N'Otomatik', N'Beyaz', CAST(1620000.00 AS Decimal(18, 2)), CAST(1850000.00 AS Decimal(18, 2)), N'Satıldı', N'06VWG021')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (22, 76, N'Clio 1.0 TCe Techno Esprit Alpine', 2024, 12000, N'Benzin', N'Otomatik', N'Turuncu', CAST(1080000.00 AS Decimal(18, 2)), CAST(1240000.00 AS Decimal(18, 2)), N'Satıldı', N'35RNL022')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (23, 8, N'A3 Sportback 35 TFSI S Line', 2024, 18000, N'Hibrit', N'Otomatik', N'Gri', CAST(2350000.00 AS Decimal(18, 2)), CAST(2680000.00 AS Decimal(18, 2)), N'Satıldı', N'34AUD023')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (24, 91, N'C-HR 1.8 Hybrid Passion X-Sport', 2024, 14000, N'Hibrit', N'Otomatik', N'Gümüş', CAST(1780000.00 AS Decimal(18, 2)), CAST(2040000.00 AS Decimal(18, 2)), N'Satıldı', N'35TYT024')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (25, 66, N'408 1.2 PureTech GT', 2024, 19000, N'Benzin', N'Otomatik', N'Mavi', CAST(1920000.00 AS Decimal(18, 2)), CAST(2180000.00 AS Decimal(18, 2)), N'Satıldı', N'34PGT025')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (26, 32, N'i20 1.4 MPI Style', 2023, 33000, N'Benzin', N'Otomatik', N'Kırmızı', CAST(960000.00 AS Decimal(18, 2)), CAST(1100000.00 AS Decimal(18, 2)), N'Satıldı', N'35HYN026')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (27, 64, N'Mokka 1.2 Turbo Ultimate', 2023, 26000, N'Benzin', N'Otomatik', N'Yeşil', CAST(1390000.00 AS Decimal(18, 2)), CAST(1590000.00 AS Decimal(18, 2)), N'Satıldı', N'06OPL027')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (28, 82, N'Octavia 1.5 TSI e-Tec Premium', 2024, 21000, N'Hibrit', N'Otomatik', N'Beyaz', CAST(1760000.00 AS Decimal(18, 2)), CAST(2010000.00 AS Decimal(18, 2)), N'Satıldı', N'34SKD028')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (29, 87, N'Model 3 Highland', 2025, 7000, N'Elektrik', N'Otomatik', N'Siyah', CAST(2150000.00 AS Decimal(18, 2)), CAST(2460000.00 AS Decimal(18, 2)), N'Satıldı', N'34TSL029')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (30, 20, N'Sandero Stepway 1.0 TCe', 2023, 31000, N'Benzin', N'Otomatik', N'Mavi', CAST(950000.00 AS Decimal(18, 2)), CAST(1090000.00 AS Decimal(18, 2)), N'Satıldı', N'16DAC031')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (31, 63, N'Juke 1.0 DIG-T Platinum', 2023, 35000, N'Benzin', N'Otomatik', N'Bordo', CAST(1320000.00 AS Decimal(18, 2)), CAST(1510000.00 AS Decimal(18, 2)), N'Satıldı', N'35NSN033')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (32, 28, N'Kuga 1.5 EcoBoost Vignale', 2023, 39000, N'Benzin', N'Otomatik', N'Siyah', CAST(1890000.00 AS Decimal(18, 2)), CAST(2160000.00 AS Decimal(18, 2)), N'Satıldı', N'06FRD034')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (33, 11, N'520i Special Edition', 2024, 19000, N'Benzin', N'Otomatik', N'Siyah', CAST(4250000.00 AS Decimal(18, 2)), CAST(4780000.00 AS Decimal(18, 2)), N'Satılık', N'35BMW110')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (34, 53, N'E220d Exclusive', 2023, 41000, N'Dizel', N'Otomatik', N'Lacivert', CAST(4600000.00 AS Decimal(18, 2)), CAST(5150000.00 AS Decimal(18, 2)), N'Satılık', N'06MRC211')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (35, 91, N'Corolla 1.8 Hybrid Passion', 2024, 24000, N'Hibrit', N'Otomatik', N'Gümüş', CAST(1520000.00 AS Decimal(18, 2)), CAST(1740000.00 AS Decimal(18, 2)), N'Satılık', N'35TYT312')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (36, 31, N'Civic 1.5 VTEC Executive+', 2023, 36000, N'Benzin', N'Otomatik', N'Beyaz', CAST(1680000.00 AS Decimal(18, 2)), CAST(1920000.00 AS Decimal(18, 2)), N'Satılık', N'07HND413')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (37, 28, N'Focus 1.5 EcoBlue Titanium', 2023, 48000, N'Dizel', N'Otomatik', N'Mavi', CAST(1350000.00 AS Decimal(18, 2)), CAST(1540000.00 AS Decimal(18, 2)), N'Satılık', N'34FRD514')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (38, 66, N'3008 1.5 BlueHDi GT', 2024, 22000, N'Dizel', N'Otomatik', N'Bakır', CAST(1980000.00 AS Decimal(18, 2)), CAST(2260000.00 AS Decimal(18, 2)), N'Satılık', N'35PGT615')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (39, 87, N'Model Y Long Range', 2025, 9500, N'Elektrik', N'Otomatik', N'Beyaz', CAST(2450000.00 AS Decimal(18, 2)), CAST(2790000.00 AS Decimal(18, 2)), N'Satılık', N'34TSL716')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (40, 93, N'Tiguan 1.5 eTSI R-Line', 2024, 17000, N'Hibrit', N'Otomatik', N'Siyah', CAST(2650000.00 AS Decimal(18, 2)), CAST(3020000.00 AS Decimal(18, 2)), N'Satılık', N'06VWG817')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (41, 20, N'Duster 1.3 TCe Journey', 2023, 39000, N'Benzin', N'Otomatik', N'Haki Yeşil', CAST(1180000.00 AS Decimal(18, 2)), CAST(1340000.00 AS Decimal(18, 2)), N'Satılık', N'48DAC918')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (42, 8, N'A6 45 TFSI Quattro', 2024, 18000, N'Benzin', N'Otomatik', N'Siyah', CAST(4500000.00 AS Decimal(18, 2)), CAST(5050000.00 AS Decimal(18, 2)), N'Satılık', N'34AUD119')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (43, 95, N'XC90 B5 Ultimate', 2024, 15000, N'Hibrit', N'Otomatik', N'Füme', CAST(6100000.00 AS Decimal(18, 2)), CAST(6850000.00 AS Decimal(18, 2)), N'Satılık', N'35VLV220')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (44, 90, N'T10X V1 Standart Menzil', 2025, 6000, N'Elektrik', N'Otomatik', N'Gemlik Mavisi', CAST(1520000.00 AS Decimal(18, 2)), CAST(1720000.00 AS Decimal(18, 2)), N'Satılık', N'16TOG321')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (45, 76, N'Austral 1.3 Mild Hybrid Techno', 2024, 21000, N'Hibrit', N'Otomatik', N'Sedef Beyaz', CAST(1850000.00 AS Decimal(18, 2)), CAST(2120000.00 AS Decimal(18, 2)), N'Satılık', N'35RNL422')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (46, 19, N'Formentor 1.5 TSI', 2024, 25000, N'Benzin', N'Otomatik', N'Mat Gri', CAST(2180000.00 AS Decimal(18, 2)), CAST(2480000.00 AS Decimal(18, 2)), N'Satılık', N'34CUP523')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (47, 3, N'Tonale 1.6 Diesel Veloce', 2023, 32000, N'Dizel', N'Otomatik', N'Kırmızı', CAST(2250000.00 AS Decimal(18, 2)), CAST(2560000.00 AS Decimal(18, 2)), N'Satılık', N'35ALF624')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (48, 63, N'Qashqai 1.3 DIG-T Skypack', 2023, 44000, N'Hibrit', N'Otomatik', N'Bordo', CAST(1690000.00 AS Decimal(18, 2)), CAST(1930000.00 AS Decimal(18, 2)), N'Satılık', N'06NSN725')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (49, 81, N'Leon 1.5 eTSI FR', 2023, 37000, N'Hibrit', N'Otomatik', N'Beyaz', CAST(1540000.00 AS Decimal(18, 2)), CAST(1760000.00 AS Decimal(18, 2)), N'Satılık', N'35SET826')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (50, 57, N'Cooper S Countryman', 2023, 29000, N'Benzin', N'Otomatik', N'İngiliz Yeşili', CAST(2120000.00 AS Decimal(18, 2)), CAST(2420000.00 AS Decimal(18, 2)), N'Satılık', N'34MNI927')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (51, 27, N'Egea Cross 1.4 Fire Street', 2023, 41000, N'Benzin', N'Manuel', N'Turuncu', CAST(940000.00 AS Decimal(18, 2)), CAST(1080000.00 AS Decimal(18, 2)), N'Satılık', N'42FIA028')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (52, 18, N'C5 Aircross 1.5 BlueHDi Shine', 2023, 35000, N'Dizel', N'Otomatik', N'Mavi', CAST(1640000.00 AS Decimal(18, 2)), CAST(1870000.00 AS Decimal(18, 2)), N'Satılık', N'35CTR129')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (53, 11, N'420i Gran Coupe M Sport', 2024, 14000, N'Benzin', N'Otomatik', N'Brooklyn Gri', CAST(3450000.00 AS Decimal(18, 2)), CAST(3920000.00 AS Decimal(18, 2)), N'Satılık', N'35BMW061')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (54, 53, N'GLC 220d 4MATIC AMG', 2024, 18000, N'Dizel', N'Otomatik', N'Beyaz', CAST(4850000.00 AS Decimal(18, 2)), CAST(5420000.00 AS Decimal(18, 2)), N'Satılık', N'34MRC062')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (55, 8, N'Q5 40 TDI Quattro S Line', 2023, 34000, N'Dizel', N'Otomatik', N'Siyah', CAST(3750000.00 AS Decimal(18, 2)), CAST(4220000.00 AS Decimal(18, 2)), N'Satılık', N'06AUD063')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (56, 93, N'T-Roc 1.5 TSI R-Line', 2024, 21000, N'Benzin', N'Otomatik', N'Mavi', CAST(1880000.00 AS Decimal(18, 2)), CAST(2140000.00 AS Decimal(18, 2)), N'Satılık', N'35VWG064')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (57, 91, N'RAV4 2.5 Hybrid Flame', 2023, 39000, N'Hibrit', N'Otomatik', N'Gümüş', CAST(2650000.00 AS Decimal(18, 2)), CAST(2990000.00 AS Decimal(18, 2)), N'Satılık', N'07TYT065')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (58, 31, N'HR-V 1.5 e:HEV Advance', 2024, 16000, N'Hibrit', N'Otomatik', N'Kırmızı', CAST(1790000.00 AS Decimal(18, 2)), CAST(2040000.00 AS Decimal(18, 2)), N'Satılık', N'34HND066')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (59, 39, N'Sorento 1.6 T-GDI Hybrid Prestige', 2023, 31000, N'Hibrit', N'Otomatik', N'Füme', CAST(2950000.00 AS Decimal(18, 2)), CAST(3340000.00 AS Decimal(18, 2)), N'Satılık', N'34KIA067')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (60, 32, N'Ioniq 5 Progressive', 2024, 12000, N'Elektrik', N'Otomatik', N'Mat Gümüş', CAST(2280000.00 AS Decimal(18, 2)), CAST(2590000.00 AS Decimal(18, 2)), N'Satılık', N'35HYN068')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (61, 82, N'Kodiaq 1.5 TSI Prestige', 2024, 23000, N'Benzin', N'Otomatik', N'Lacivert', CAST(2520000.00 AS Decimal(18, 2)), CAST(2860000.00 AS Decimal(18, 2)), N'Satılık', N'06SKD069')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (62, 66, N'508 1.5 BlueHDi GT', 2023, 33000, N'Dizel', N'Otomatik', N'Siyah', CAST(1940000.00 AS Decimal(18, 2)), CAST(2210000.00 AS Decimal(18, 2)), N'Satılık', N'34PGT070')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (63, 64, N'Grandland 1.5 Diesel Ultimate', 2023, 37000, N'Dizel', N'Otomatik', N'Beyaz', CAST(1720000.00 AS Decimal(18, 2)), CAST(1960000.00 AS Decimal(18, 2)), N'Satılık', N'35OPL071')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (64, 13, N'Atto 3 Design', 2024, 15000, N'Elektrik', N'Otomatik', N'Yeşil', CAST(1580000.00 AS Decimal(18, 2)), CAST(1790000.00 AS Decimal(18, 2)), N'Satılık', N'34BYD072')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (65, 15, N'Tiggo 7 Pro Excellence', 2024, 19000, N'Benzin', N'Otomatik', N'Siyah', CAST(1540000.00 AS Decimal(18, 2)), CAST(1750000.00 AS Decimal(18, 2)), N'Satılık', N'01CHR073')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (66, 55, N'HS 1.5 T-GDI Luxury', 2024, 14000, N'Benzin', N'Otomatik', N'Kırmızı', CAST(1620000.00 AS Decimal(18, 2)), CAST(1840000.00 AS Decimal(18, 2)), N'Satılık', N'35MGA074')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (67, 84, N'Forester 2.0i e-Boxer Xtreme', 2023, 35000, N'Hibrit', N'Otomatik', N'Yeşil', CAST(2380000.00 AS Decimal(18, 2)), CAST(2710000.00 AS Decimal(18, 2)), N'Satılık', N'34SBR075')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (68, 85, N'Vitara 1.4 Boosterjet GLX', 2023, 28000, N'Hibrit', N'Otomatik', N'Turkuaz', CAST(1340000.00 AS Decimal(18, 2)), CAST(1530000.00 AS Decimal(18, 2)), N'Satılık', N'35SZK076')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (69, 51, N'CX-5 2.0 Skyactiv-G Power', 2022, 46000, N'Benzin', N'Otomatik', N'Kristal Kırmızı', CAST(2150000.00 AS Decimal(18, 2)), CAST(2450000.00 AS Decimal(18, 2)), N'Satılık', N'34MZD077')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (70, 36, N'F-Pace 2.0 D200 R-Dynamic', 2022, 41000, N'Dizel', N'Otomatik', N'Siyah', CAST(3950000.00 AS Decimal(18, 2)), CAST(4480000.00 AS Decimal(18, 2)), N'Satılık', N'34JGR078')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (71, 45, N'NX 350h Business Plus', 2023, 24000, N'Hibrit', N'Otomatik', N'Titanyum', CAST(3850000.00 AS Decimal(18, 2)), CAST(4360000.00 AS Decimal(18, 2)), N'Satılık', N'34LXS079')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (72, 93, N'Polo 1.0 TSI Life', 2024, 14000, N'Benzin', N'Otomatik', N'Beyaz', CAST(1240000.00 AS Decimal(18, 2)), CAST(1410000.00 AS Decimal(18, 2)), N'Satılık', N'35VWG080')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (73, 76, N'Taliant 1.0 Turbo X-tronic Joy', 2023, 38000, N'Benzin', N'Otomatik', N'Gümüş', CAST(960000.00 AS Decimal(18, 2)), CAST(1100000.00 AS Decimal(18, 2)), N'Satılık', N'06RNL081')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (74, 91, N'Yaris 1.5 Hybrid Dream', 2023, 22000, N'Hibrit', N'Otomatik', N'Kırmızı', CAST(1280000.00 AS Decimal(18, 2)), CAST(1460000.00 AS Decimal(18, 2)), N'Satılık', N'34TYT082')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (75, 27, N'Egea Sedan 1.4 Fire Easy', 2023, 45000, N'Benzin', N'Manuel', N'Beyaz', CAST(810000.00 AS Decimal(18, 2)), CAST(930000.00 AS Decimal(18, 2)), N'Satılık', N'16FIA083')
INSERT [dbo].[Cars] ([Car_id], [Brand_id], [Model], [Year], [Mileage], [Fuel_type], [Transmission], [Color], [Purchase_price], [Sale_price], [Status], [Plate]) VALUES (76, 96, N'Yuki Test Pro', 2025, 120, N'Elektrik', N'Otomatik', N'Gri', CAST(960000.00 AS Decimal(18, 2)), CAST(1150000.00 AS Decimal(18, 2)), N'Stokta', N'35TEST01')
SET IDENTITY_INSERT [dbo].[Cars] OFF
GO
SET IDENTITY_INSERT [dbo].[Customers] ON 

INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (1, N'Ahmet', N'Yılmaz', N'İstanbul', N'05321112233', N'ahmet.yilmaz@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (2, N'Ayşe', N'Kaya', N'İzmir', N'05422223344', N'ayse.kaya@hotmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (3, N'Mehmet', N'Demir', N'Ankara', N'05053334455', N'mehmet.demir@outlook.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (4, N'Zeynep', N'Çelik', N'Bursa', N'05334445566', N'zeynep.celik@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (5, N'Can', N'Öztürk', N'Antalya', N'05556667788', N'can.ozturk@yahoo.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (6, N'Elif', N'Yıldız', N'İzmir', N'05357778899', N'elif.yildiz@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (7, N'Murat', N'Korkmaz', N'İstanbul', N'05418889900', N'murat.korkmaz@icloud.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (8, N'Selma', N'Acar', N'Muğla', N'05369990011', NULL)
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (9, N'Hakan', N'Polat', N'Ankara', N'05071234567', N'hakan.polat@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (10, N'Deniz', N'Koç', N'İzmir', N'05387654321', N'deniz.koc@hotmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (11, N'Burcu', N'Özdemir', N'İstanbul', N'05324567890', N'burcu.ozdemir@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (12, N'Serkan', N'Aksoy', N'Adana', N'05435678901', N'serkan.aksoy@outlook.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (13, N'Gizem', N'Şen', N'Eskişehir', N'05066789012', NULL)
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (14, N'Tolga', N'Yavuz', N'İzmir', N'05377890123', N'tolga.yavuz@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (15, N'Melis', N'Erdoğan', N'İstanbul', N'05448901234', N'melis.erdogan@icloud.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (16, N'Okan', N'Güneş', N'Kocaeli', N'05539012345', N'okan.gunes@hotmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (17, N'Pınar', N'Bozkurt', N'Antalya', N'05310123456', N'pinar.bozkurt@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (18, N'Volkan', N'Çetin', N'Bursa', N'05451234560', NULL)
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (19, N'Seda', N'Keskin', N'Ankara', N'05052345671', N'seda.keskin@yahoo.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (20, N'Kaan', N'Uysal', N'İzmir', N'05393456782', N'kaan.uysal@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (21, N'Derya', N'Tekin', N'Mersin', N'05464567893', N'derya.tekin@outlook.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (22, N'Onur', N'Kılıç', N'İstanbul', N'05345678904', N'onur.kilic@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (23, N'Ebru', N'Sarı', N'Gaziantep', N'05546789015', NULL)
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (24, N'Cem', N'Karaca', N'Aydın', N'05327890126', N'cem.karaca@hotmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (25, N'Aslı', N'Doğan', N'Manisa', N'05418901237', N'asli.dogan@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (26, N'Barış', N'Aslan', N'İstanbul', N'05329012348', N'baris.aslan@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (27, N'İrem', N'Kurt', N'İzmir', N'05430123459', N'irem.kurt@hotmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (28, N'Tamer', N'Koçak', N'Ankara', N'05051239876', N'tamer.kocak@outlook.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (29, N'Nihan', N'Yüksel', N'Bursa', N'05332348765', N'nihan.yuksel@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (30, N'Alper', N'Taş', N'Antalya', N'05553457654', NULL)
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (31, N'Berna', N'Özer', N'İzmir', N'05354566543', N'berna.ozer@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (32, N'Umut', N'Güler', N'İstanbul', N'05415675432', N'umut.guler@icloud.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (33, N'Ceren', N'Ateş', N'Muğla', N'05366784321', N'ceren.ates@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (34, N'Erhan', N'Soylu', N'Kocaeli', N'05077893210', N'erhan.soylu@hotmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (35, N'Tuğçe', N'Kalkan', N'Samsun', N'05388902109', NULL)
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (36, N'Mert', N'Akın', N'İstanbul', N'05329011098', N'mert.akin@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (37, N'Sinem', N'Başaran', N'İzmir', N'05420120987', N'sinem.basaran@outlook.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (38, N'Koray', N'Duman', N'Ankara', N'05051122334', N'koray.duman@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (39, N'Ezgi', N'Çakır', N'Denizli', N'05332233445', N'ezgi.cakir@yahoo.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (40, N'Furkan', N'Avcı', N'Konya', N'05553344556', NULL)
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (41, N'Damla', N'Şimşek', N'İstanbul', N'05354455667', N'damla.simsek@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (42, N'Yusuf', N'Karahan', N'Trabzon', N'05415566778', N'yusuf.karahan@hotmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (43, N'Hande', N'Güngör', N'İzmir', N'05366677889', N'hande.gungor@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (44, N'Berkay', N'Erdem', N'Kayseri', N'05077788990', N'berkay.erdem@outlook.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (45, N'Nazlı', N'Ünal', N'Balıkesir', N'05388899001', NULL)
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (46, N'Tarık', N'Bayram', N'İstanbul', N'05329900112', N'tarik.bayram@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (47, N'Ece', N'Sönmez', N'İzmir', N'05430011223', N'ece.sonmez@icloud.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (48, N'Gökhan', N'Işık', N'Tekirdağ', N'05052211334', N'gokhan.isik@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (49, N'Meltem', N'Turan', N'Ankara', N'05333322445', N'meltem.turan@hotmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (50, N'Levent', N'Özcan', N'İstanbul', N'05554433556', N'levent.ozcan@gmail.com')
INSERT [dbo].[Customers] ([Customer_id], [First_name], [Last_name], [City], [Phone], [Email]) VALUES (51, N'Sude', N'Yılmaz', N'İzmir', N'05551234567', N'sude@example.com')
SET IDENTITY_INSERT [dbo].[Customers] OFF
GO
SET IDENTITY_INSERT [dbo].[Employees] ON 

INSERT [dbo].[Employees] ([Employee_id], [First_name], [Last_name], [Position], [Salary], [Phone]) VALUES (1, N'Burak', N'Şahin', N'Genel Müdür', CAST(165000.00 AS Decimal(18, 2)), N'05309998877')
INSERT [dbo].[Employees] ([Employee_id], [First_name], [Last_name], [Position], [Salary], [Phone]) VALUES (2, N'Selin', N'Aydın', N'Satış Müdürü', CAST(125000.00 AS Decimal(18, 2)), N'05448887766')
INSERT [dbo].[Employees] ([Employee_id], [First_name], [Last_name], [Position], [Salary], [Phone]) VALUES (3, N'Emre', N'Arslan', N'Kıdemli Satış Danışmanı', CAST(98000.00 AS Decimal(18, 2)), N'05067776655')
INSERT [dbo].[Employees] ([Employee_id], [First_name], [Last_name], [Position], [Salary], [Phone]) VALUES (4, N'Kerem', N'Yalçın', N'Satış Danışmanı', CAST(82000.00 AS Decimal(18, 2)), N'05525554433')
INSERT [dbo].[Employees] ([Employee_id], [First_name], [Last_name], [Position], [Salary], [Phone]) VALUES (5, N'Sinan', N'Bulut', N'Satış Danışmanı', CAST(82000.00 AS Decimal(18, 2)), N'05423332211')
INSERT [dbo].[Employees] ([Employee_id], [First_name], [Last_name], [Position], [Salary], [Phone]) VALUES (6, N'Derya', N'Turan', N'Ekspertiz ve Kalite Sorumlusu', CAST(92000.00 AS Decimal(18, 2)), N'05396665544')
INSERT [dbo].[Employees] ([Employee_id], [First_name], [Last_name], [Position], [Salary], [Phone]) VALUES (7, N'Merve', N'Özkan', N'Kredi ve Finans Uzmanı', CAST(88000.00 AS Decimal(18, 2)), N'05334443322')
INSERT [dbo].[Employees] ([Employee_id], [First_name], [Last_name], [Position], [Salary], [Phone]) VALUES (8, N'Zehra', N'Aktaş', N'Sigorta ve Kasko Uzmanı', CAST(78000.00 AS Decimal(18, 2)), N'05334447766')
INSERT [dbo].[Employees] ([Employee_id], [First_name], [Last_name], [Position], [Salary], [Phone]) VALUES (9, N'Buse', N'Eren', N'Müşteri İlişkileri ve Teslimat Sorumlusu', CAST(72000.00 AS Decimal(18, 2)), N'05072221100')
SET IDENTITY_INSERT [dbo].[Employees] OFF
GO
SET IDENTITY_INSERT [dbo].[Sales] ON 

INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (1, 1, 1, 2, CAST(N'2026-01-14' AS Date), CAST(3320000.00 AS Decimal(18, 2)), N'Havale')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (2, 2, 1, 1, CAST(N'2026-02-05' AS Date), CAST(4080000.00 AS Decimal(18, 2)), N'Kredi')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (3, 3, 2, 2, CAST(N'2026-02-21' AS Date), CAST(2200000.00 AS Decimal(18, 2)), N'Nakit')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (4, 4, 3, 3, CAST(N'2026-03-10' AS Date), CAST(1270000.00 AS Decimal(18, 2)), N'Kredi')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (5, 5, 1, 2, CAST(N'2026-03-28' AS Date), CAST(2050000.00 AS Decimal(18, 2)), N'Havale')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (6, 6, 4, 1, CAST(N'2026-04-14' AS Date), CAST(3150000.00 AS Decimal(18, 2)), N'Kredi')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (7, 7, 2, 4, CAST(N'2026-04-30' AS Date), CAST(1540000.00 AS Decimal(18, 2)), N'Nakit')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (8, 8, 7, 1, CAST(N'2026-05-11' AS Date), CAST(4600000.00 AS Decimal(18, 2)), N'Havale')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (9, 9, 5, 3, CAST(N'2026-05-24' AS Date), CAST(1560000.00 AS Decimal(18, 2)), N'Kredi')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (10, 10, 6, 2, CAST(N'2026-06-03' AS Date), CAST(1670000.00 AS Decimal(18, 2)), N'Havale')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (11, 11, 1, 5, CAST(N'2026-06-15' AS Date), CAST(1600000.00 AS Decimal(18, 2)), N'Nakit')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (12, 12, 9, 4, CAST(N'2026-06-27' AS Date), CAST(2360000.00 AS Decimal(18, 2)), N'Kredi')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (13, 13, 11, 2, CAST(N'2026-07-04' AS Date), CAST(2230000.00 AS Decimal(18, 2)), N'Havale')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (14, 14, 14, 3, CAST(N'2026-07-12' AS Date), CAST(1640000.00 AS Decimal(18, 2)), N'Kredi')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (15, 15, 2, 1, CAST(N'2026-07-19' AS Date), CAST(2420000.00 AS Decimal(18, 2)), N'Havale')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (16, 16, 15, 5, CAST(N'2026-07-28' AS Date), CAST(2180000.00 AS Decimal(18, 2)), N'Kredi')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (17, 17, 20, 4, CAST(N'2026-08-04' AS Date), CAST(1970000.00 AS Decimal(18, 2)), N'Nakit')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (18, 18, 22, 2, CAST(N'2026-08-12' AS Date), CAST(1450000.00 AS Decimal(18, 2)), N'Kredi')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (19, 19, 26, 3, CAST(N'2026-08-22' AS Date), CAST(4300000.00 AS Decimal(18, 2)), N'Havale')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (20, 20, 27, 2, CAST(N'2026-09-02' AS Date), CAST(3250000.00 AS Decimal(18, 2)), N'Kredi')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (21, 21, 28, 5, CAST(N'2026-09-11' AS Date), CAST(1830000.00 AS Decimal(18, 2)), N'Nakit')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (22, 22, 31, 4, CAST(N'2026-09-19' AS Date), CAST(1230000.00 AS Decimal(18, 2)), N'Kredi')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (23, 23, 32, 3, CAST(N'2026-09-28' AS Date), CAST(2650000.00 AS Decimal(18, 2)), N'Havale')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (24, 24, 36, 2, CAST(N'2026-10-05' AS Date), CAST(2020000.00 AS Decimal(18, 2)), N'Kredi')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (25, 25, 37, 5, CAST(N'2026-10-14' AS Date), CAST(2150000.00 AS Decimal(18, 2)), N'Havale')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (26, 26, 41, 4, CAST(N'2026-10-21' AS Date), CAST(1090000.00 AS Decimal(18, 2)), N'Nakit')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (27, 27, 42, 3, CAST(N'2026-10-29' AS Date), CAST(1570000.00 AS Decimal(18, 2)), N'Kredi')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (28, 28, 43, 2, CAST(N'2026-11-05' AS Date), CAST(1990000.00 AS Decimal(18, 2)), N'Havale')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (29, 29, 46, 5, CAST(N'2026-11-12' AS Date), CAST(2450000.00 AS Decimal(18, 2)), N'Havale')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (30, 30, 47, 1, CAST(N'2026-11-18' AS Date), CAST(3020000.00 AS Decimal(18, 2)), N'Kredi')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (31, 31, 48, 4, CAST(N'2026-11-24' AS Date), CAST(1080000.00 AS Decimal(18, 2)), N'Nakit')
INSERT [dbo].[Sales] ([Sale_id], [Car_id], [Customer_id], [Employee_id], [Sale_date], [Sale_price], [Payment_type]) VALUES (32, 32, 50, 2, CAST(N'2026-11-30' AS Date), CAST(2080000.00 AS Decimal(18, 2)), N'Havale')
SET IDENTITY_INSERT [dbo].[Sales] OFF
GO
SET ANSI_PADDING ON
GO
/****** Nesnesi: Index [UQ_Cars_Plate] Betik Tarihi: 19.12.2026 19:03:19 ******/
ALTER TABLE [dbo].[Cars] ADD  CONSTRAINT [UQ_Cars_Plate] UNIQUE NONCLUSTERED 
(
	[Plate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Nesnesi: Index [UQ_Sales_Car_id] Betik Tarihi: 19.12.2026 19:03:19 ******/
ALTER TABLE [dbo].[Sales] ADD  CONSTRAINT [UQ_Sales_Car_id] UNIQUE NONCLUSTERED 
(
	[Car_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Cars] ADD  CONSTRAINT [DF_Cars_Status]  DEFAULT (N'Satılık') FOR [Status]
GO
ALTER TABLE [dbo].[CarDamageDetails]  WITH CHECK ADD  CONSTRAINT [FK_CarDamageDetails_Cars] FOREIGN KEY([Car_id])
REFERENCES [dbo].[Cars] ([Car_id])
GO
ALTER TABLE [dbo].[CarDamageDetails] CHECK CONSTRAINT [FK_CarDamageDetails_Cars]
GO
ALTER TABLE [dbo].[Cars]  WITH CHECK ADD  CONSTRAINT [FK_Cars_Brands] FOREIGN KEY([Brand_id])
REFERENCES [dbo].[Brands] ([Brand_id])
GO
ALTER TABLE [dbo].[Cars] CHECK CONSTRAINT [FK_Cars_Brands]
GO
ALTER TABLE [dbo].[Sales]  WITH CHECK ADD  CONSTRAINT [FK_Sales_Customers] FOREIGN KEY([Customer_id])
REFERENCES [dbo].[Customers] ([Customer_id])
GO
ALTER TABLE [dbo].[Sales] CHECK CONSTRAINT [FK_Sales_Customers]
GO
ALTER TABLE [dbo].[Sales]  WITH CHECK ADD  CONSTRAINT [FK_Sales_Employees] FOREIGN KEY([Employee_id])
REFERENCES [dbo].[Employees] ([Employee_id])
GO
ALTER TABLE [dbo].[Sales] CHECK CONSTRAINT [FK_Sales_Employees]
GO
ALTER TABLE [dbo].[Sales]  WITH CHECK ADD  CONSTRAINT [FK_Sales_Sales] FOREIGN KEY([Car_id])
REFERENCES [dbo].[Cars] ([Car_id])
GO
ALTER TABLE [dbo].[Sales] CHECK CONSTRAINT [FK_Sales_Sales]
GO
