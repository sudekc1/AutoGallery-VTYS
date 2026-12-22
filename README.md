# AutoGalleryTemiz (Oto Galeri Otomasyonu)

SQL Server üzerindeki **AutoGallery** veritabanı ile çalışan, **Windows Forms** ile geliştirilmiş masaüstü oto galeri otomasyonu. Uygulama; araç, marka, müşteri, çalışan, satış ve hasar kaydı yönetimi için ekranlar ile DML işlem kayıtlarının izlenmesi için salt okunur bir denetim paneli içerir.

---

## İçindekiler

- [Özellikler](#özellikler)
- [Kullanılan Teknolojiler](#kullanılan-teknolojiler)
- [Gereksinimler](#gereksinimler)
- [Veritabanı Bağlantısı](#veritabanı-bağlantısı)
- [Kurulum ve Çalıştırma](#kurulum-ve-çalıştırma)
- [Proje Yapısı](#proje-yapısı)
- [Ekranlar](#ekranlar)
- [Veritabanı Şeması](#veritabanı-şeması)
- [Uygulama Akışı ve Mimari](#uygulama-akışı-ve-mimari)
- [Notlar](#notlar)

---

## Özellikler

- **Giriş / bağlantı ekranı:** "Bağlantıyı Test Et" butonu SQL Server bağlantısını test eder; başarılı olursa ana menüyü açar.
- **Ana menü (shell):** Sol menü üzerinden tüm modüllere tek ekrandan erişim. Seçili menü butonu vurgulanır, içerik sağ panelde gösterilir.
- **Tablo yönetim ekranları (CRUD):** Araçlar, Markalar, Müşteriler, Çalışanlar, Satışlar ve Hasar Detayları için ekleme, güncelleme, silme, arama ve listeleme.
- **İlişkili açılır listeler:** Araç ekranında marka; Satış ekranında araç/müşteri/çalışan; Hasar Detayları ekranında araç listeleri ilgili tablolardan doldurulur.
- **Tablodan forma aktarma:** Grid'de satır seçildiğinde kayıt form alanlarına yüklenir; işlem sonrası liste yenilenir.
- **Filtreleme:** Araçlar ekranında "Sadece satılmayanlar" filtresi ve arama.
- **İşlem logları:** Veritabanı trigger'larının `DmlAuditLog` tablosuna yazdığı denetim kayıtları salt okunur olarak listelenir/aranır.
- **Kullanıcı geri bildirimi:** Doğrulama uyarıları ve veritabanı/trigger hataları mesaj kutusu ile kullanıcıya gösterilir (ör. markaya bağlı araç varken silme).
- **Tam ekran çalışma:** Ana pencere büyütülmüş açılır; çıkış işlemi onay ister.

---

## Kullanılan Teknolojiler

| Katman | Teknoloji |
|---|---|
| Dil | C# |
| Çatı | .NET Framework 4.7.2 |
| Arayüz | Windows Forms (WinForms) |
| Veri erişimi | ADO.NET (`SqlConnection`, `SqlCommand`, `SqlDataAdapter`) |
| Veritabanı | Microsoft SQL Server / `AutoGallery` |
| Tip edilmiş veri | `AutoGalleryDataSet.xsd` + TableAdapter tanımları |
| Çözüm biçimi | `.slnx` (Visual Studio 2022+) |
| NuGet | Guna.UI2.WinForms 2.0.4.7, System.Configuration.ConfigurationManager 10.0.5 |

---

## Gereksinimler

- Windows işletim sistemi
- Visual Studio 2022 veya üzeri (`.slnx` çözüm dosyasını destekleyen sürüm)
- .NET Framework 4.7.2 geliştirici paketi
- Yerel SQL Server örneği
- **AutoGallery** veritabanı (tablolar, stored procedure'ler ve trigger'lar ile)
- Windows Kimlik Doğrulaması ile SQL Server'a erişim yetkisi

---

## Veritabanı Bağlantısı

Bağlantı dizesi `AutoGalleryTemiz\App.config` içinde tanımlıdır:

```xml
<connectionStrings>
  <add name="AutoGalleryConnectionString"
       connectionString="Data Source=localhost;Initial Catalog=AutoGallery;Integrated Security=True;Encrypt=True;TrustServerCertificate=True"
       providerName="System.Data.SqlClient" />
</connectionStrings>
```

- `Data Source=localhost` — bilgisayardaki yerel SQL Server örneği.
- `Initial Catalog=AutoGallery` — hedef veritabanı.
- `Integrated Security=True` — Windows kimlik doğrulaması.
- Farklı bir sunucu kullanılıyorsa `Data Source` değerini değiştirmek yeterlidir.

Formlar bağlantı dizesini `ConfigurationManager.ConnectionStrings["AutoGalleryConnectionString"]` üzerinden okur.

---

## Kurulum ve Çalıştırma

1. `AutoGallery` veritabanının yerel SQL Server örneğinde mevcut olduğundan emin olun.
2. `AutoGalleryTemiz.slnx` dosyasını Visual Studio ile açın.
3. NuGet paketlerini geri yükleyin (solution açılırken otomatik yapılır).
4. Gerekirse `App.config` içindeki `Data Source` değerini kendi SQL Server örneğinize göre düzenleyin.
5. `F5` ile derleyip çalıştırın.
6. Açılan giriş ekranında **Bağlantıyı Test Et** butonuna tıklayın; bağlantı başarılıysa ana menü açılır.

---

## Proje Yapısı

```text
AutoGalleryTemiz/
├── AutoGalleryTemiz.slnx              # Visual Studio çözüm dosyası
└── AutoGalleryTemiz/
    ├── App.config                     # AutoGallery bağlantı dizesi
    ├── Program.cs                     # Uygulama giriş noktası (Form1)
    ├── Form1.cs / .Designer.cs        # Giriş / bağlantı testi ekranı
    ├── Form2.cs / .Designer.cs        # Ana menü (sidebar + içerik paneli)
    ├── Cars.cs / .Designer.cs         # Araç CRUD
    ├── Brands.cs / .Designer.cs       # Marka CRUD
    ├── Customers.cs / .Designer.cs    # Müşteri CRUD
    ├── Employees.cs / .Designer.cs    # Çalışan CRUD
    ├── Sales.cs / .Designer.cs        # Satış CRUD
    ├── CarDamageDetails.cs / .Designer.cs  # Hasar detayı CRUD
    ├── DmlAuditLog.cs / .Designer.cs  # Denetim logu (salt okunur)
    ├── AutoGalleryDataSet.xsd / .xsc / .xss
    ├── AutoGalleryDataSet.Designer.cs # Üretilen DataSet + TableAdapter kodları
    ├── packages.config                # NuGet paket listesi
    └── Properties/                    # AssemblyInfo, Resources, Settings
```

---

## Ekranlar

| Form | Dosya | Görev |
|---|---|---|
| Giriş ekranı | `Form1.cs` | SQL bağlantısını test eder; başarılıysa `Form2` ana menüsünü açar ve kendini gizler. |
| Ana menü | `Form2.cs` | Araçlar, Markalar, Müşteriler, Çalışanlar, Satışlar, Hasar Detayları ve İşlem Logları ekranlarını sol menüden açar; içerik panelinde gösterir. Çıkışta onay alır. |
| Araçlar | `Cars.cs` | Araç ekleme/güncelleme/silme/listeleme. Marka seçimi; arama ve "satılmayanlar" filtresi. |
| Markalar | `Brands.cs` | Marka ekleme/güncelleme/silme/listeleme. Silme, DB trigger davranışına tabidir. |
| Müşteriler | `Customers.cs` | Müşteri ekleme/güncelleme/silme/listeleme (ad/soyad/şehir/telefon/e-posta). |
| Çalışanlar | `Employees.cs` | Çalışan ekleme/güncelleme/silme/listeleme (pozisyon, maaş, telefon). |
| Satışlar | `Sales.cs` | Satış ekleme/güncelleme/silme/listeleme. Araç, müşteri ve çalışan açılır listeleri ilgili tablolardan doldurulur. |
| Hasar Detayları | `CarDamageDetails.cs` | Hasar kaydı ekleme/güncelleme/silme/listeleme. Araç seçimi, parça/işlem tipi/açıklama. |
| İşlem Logları | `DmlAuditLog.cs` | `DmlAuditLog` kayıtlarını salt okunur listeler; tablo/işlem/kullanıcı/detay alanlarında arama yapar. |

---

## Veritabanı Şeması

### Tablolar

| Tablo | Açıklama | Kayıt Sayısı* |
|---|---|---:|
| **Brands** | Marka bilgileri (`Brand_id`, `Brand_name`) | 98 |
| **Cars** | Araç bilgileri (marka, model, yıl, km, yakıt, vites, renk, fiyatlar, durum, plaka) | 76 |
| **Customers** | Müşteri bilgileri (ad, soyad, şehir, telefon, e-posta) | 52 |
| **Employees** | Çalışan bilgileri (ad, soyad, pozisyon, maaş, telefon) | 8 |
| **Sales** | Satış kayıtları (araç, müşteri, çalışan, tarih, fiyat, ödeme tipi) | 32 |
| **CarDamageDetails** | Araç hasar/parça işlem kayıtları (araç, parça, işlem tipi, açıklama) | 38 |
| **DmlAuditLog** | Trigger'ların yazdığı denetim kayıtları (tablo, işlem, kayıt id, zaman, kullanıcı, detay) | 2 |

\* Kayıt sayıları `localhost/AutoGallery` veritabanından alınan anlık değerlerdir.

### İlişkiler (Foreign Key)

- `Cars.Brand_id` → `Brands.Brand_id` (`FK_Cars_Brands`)
- `Sales.Car_id` → `Cars.Car_id` (`FK_Sales_Cars`)
- `Sales.Customer_id` → `Customers.Customer_id` (`FK_Sales_Customers`)
- `Sales.Employee_id` → `Employees.Employee_id` (`FK_Sales_Employees`)
- `CarDamageDetails.Car_id` → `Cars.Car_id` (`FK_CarDamageDetails_Cars`)

### İndeksler / Kısıtlar

- Birincil anahtarlar: `Brands`, `Cars`, `Customers`, `Employees`, `Sales`, `CarDamageDetails`, `DmlAuditLog`
- Benzersiz: `Cars.Plate` (`UQ_Cars_Plate`), `Sales.Car_id` (`UQ_Sales_Car_id`)
- Performans/arama: `Cars(Model)`, `Customers(LastName)`, `Sales(SaleDate)`

### Stored Procedure'ler

Uygulama CRUD işlemlerinde aşağıdaki prosedürleri kullanır:

| Grup | Prosedürler |
|---|---|
| Markalar | `sp_Brands_Insert`, `sp_Brands_Update`, `sp_Brands_Delete`, `sp_Brands_Select` |
| Araçlar | `sp_Cars_Insert`, `sp_Cars_Update`, `sp_Cars_Delete`, `sp_Cars_Select` |
| Müşteriler | `sp_Customers_Insert`, `sp_Customers_Update`, `sp_Customers_Delete`, `sp_Customers_Select` |
| Çalışanlar | `sp_Employees_Insert`, `sp_Employees_Update`, `sp_Employees_Delete`, `sp_Employees_Select` |
| Satışlar | `sp_Sales_Insert`, `sp_Sales_Update`, `sp_Sales_Delete`, `sp_Sales_Select` |
| Hasar Detayları | `sp_CarDamageDetails_Insert`, `sp_CarDamageDetails_Update`, `sp_CarDamageDetails_Delete`, `sp_CarDamageDetails_Select` |

### Trigger'lar

- `trg_Brands_InsteadOfDelete` — marka silme davranışını kontrol eder (ilişkili kayıt durumuna göre).
- `trg_Customers_AfterInsert` / `AfterUpdate` / `AfterDelete`
- `trg_Employees_AfterInsert` / `AfterUpdate` / `AfterDelete`
- `trg_Sales_AfterInsert` / `AfterUpdate` / `AfterDelete`

> `DmlAuditLog` ekranı, trigger'ların yazdığı denetim kayıtlarını görüntülemek için kullanılır.

---

## Örnek Veriler (AutoGallery)

### Markalar (ilk 10)

| Brand_id | Brand_name |
|---:|---|
| 1 | Abarth |
| 2 | Aion |
| 3 | Alfa Romeo |
| 4 | Alpine |
| 5 | Anadol |
| 6 | Arora |
| 7 | Aston Martin |
| 8 | Audi |
| 9 | Bajaj |
| 10 | Bentley |

### Araçlar (son 5)

| Car_id | Marka | Model | Yıl | Plaka | Durum | Satış Fiyatı |
|---:|---|---|---:|---|---|---:|
| 76 | XEV | Yuki Test Pro | 2025 | 35TEST01 | Stokta | 1150000.00 |
| 75 | Fiat | Egea Sedan 1.4 Fire Easy | 2023 | 16FIA083 | Satılık | 930000.00 |
| 74 | Toyota | Yaris 1.5 Hybrid Dream | 2023 | 34TYT082 | Satılık | 1460000.00 |
| 73 | Renault | Taliant 1.0 Turbo X-tronic Joy | 2023 | 06RNL081 | Satılık | 1100000.00 |
| 72 | Volkswagen | Polo 1.0 TSI Life | 2024 | 35VWG080 | Satılık | 1410000.00 |

### Müşteriler (son 5)

| Customer_id | Ad | Soyad | Şehir | Telefon |
|---:|---|---|---|---|
| 53 | Zeliha | Sağlık | Antalya | 05448758695 |
| 51 | Sude | Yılmaz | İzmir | 05551234567 |
| 50 | Levent | Özcan | İstanbul | 05554433556 |
| 49 | Meltem | Turan | Ankara | 05333322445 |
| 48 | Gökhan | Işık | Tekirdağ | 05052211334 |

### Çalışanlar

| Employee_id | Ad | Soyad | Pozisyon | Maaş |
|---:|---|---|---|---:|
| 9 | Buse | Eren | Müşteri İlişkileri ve Teslimat Sorumlusu | 72000.00 |
| 7 | Merve | Özkan | Kredi ve Finans Uzmanı | 88000.00 |
| 6 | Derya | Turan | Ekspertiz ve Kalite Sorumlusu | 92000.00 |
| 5 | Sinan | Bulut | Satış Danışmanı | 82000.00 |
| 4 | Kerem | Yalçın | Satış Danışmanı | 82000.00 |
| 3 | Emre | Arslan | Kıdemli Satış Danışmanı | 98000.00 |
| 2 | Selin | Aydın | Satış Müdürü | 125000.00 |
| 1 | Burak | Şahin | Genel Müdür | 165000.00 |

### Satışlar (son 5)

| Sale_id | Plaka | Müşteri | Çalışan | Tarih | Fiyat | Ödeme |
|---:|---|---|---|---|---:|---|
| 32 | 06FRD034 | Levent Özcan | Selin Aydın | 2026-11-30 | 2080000.00 | Havale |
| 31 | 35NSN033 | Gökhan Işık | Kerem Yalçın | 2026-11-24 | 1080000.00 | Nakit |
| 30 | 16DAC031 | Ece Sönmez | Burak Şahin | 2026-11-18 | 3020000.00 | Kredi |
| 29 | 34TSL029 | Tarık Bayram | Sinan Bulut | 2026-11-12 | 2450000.00 | Havale |
| 28 | 34SKD028 | Hande Güngör | Selin Aydın | 2026-11-05 | 1990000.00 | Havale |

### Hasar Detayları (son 5)

| Damage_id | Plaka | Parça | İşlem Tipi | Açıklama |
|---:|---|---|---|---|
| 38 | 16FIA083 | Sol Arka Kapı | Boyalı | Çizik boyası mevcut |
| 37 | 35VWG080 | Ön Tampon | Boyalı | Lokal boyalı |
| 36 | 34MZD077 | Sağ Arka Kapı | Değişen | Kasko kapsamında orijinal değişim |
| 35 | 35MGA074 | Bagaj Kapağı | Boyalı | Temizlik boyası uygulanmış |
| 34 | 35OPL071 | Sol Ön Çamurluk | Boyalı | Sürtme kaynaklı boyalı |

---

## Uygulama Akışı ve Mimari

1. `Program.Main` uygulamayı `Form1` ile başlatır.
2. `Form1`, `App.config`'ten bağlantı dizesini okur; bağlantı testi başarılı olursa `Form2` ana menüsünü açar.
3. `Form2`, seçilen modül formunu içerik panelinde (`TopLevel=false`, docked) gösterir.
4. CRUD formları veriyi `SqlDataAdapter` ile çeker, `DataGridView`'e bağlar; ekleme/güncelleme/silme işlemlerini ilgili `sp_*` stored procedure'leri üzerinden parametreli `SqlCommand` ile yürütür.
5. Veritabanı trigger'ları ilgili değişiklikleri `DmlAuditLog` tablosuna yazabilir; İşlem Logları ekranı bu kayıtları gösterir.

---

## Notlar

- Bağlantı dizesi `App.config` içindeki `AutoGalleryConnectionString` anahtarıyla yönetilir.
- `Brands` silme işlemi `trg_Brands_InsteadOfDelete` trigger'ına tabidir; veritabanından dönen hata mesajı uygulamada kullanıcıya gösterilir.
- `Sales.Car_id` üzerinde benzersiz indeks (`UQ_Sales_Car_id`) bulunduğu için aynı araç için birden fazla satış kaydı veritabanı kurallarına takılabilir.
- Proje ayrıca `AutoGalleryDataSet.xsd` (tip edilmiş DataSet/TableAdapter) içerir; mevcut formlar ADO.NET ile doğrudan SP/sorgu çalıştırmaktadır.
- Veritabanındaki örnek veriler geliştirme/test amacıyla girilmiştir.
