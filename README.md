# 🗄️ ZENOVA
### SQL Server Database Management System
**Relational Database Design · Data Integrity · SQL Querying & Reporting**

ZENOVA, örnek bir e-ticaret platformunun veri yönetimi ihtiyaçlarını karşılamak amacıyla geliştirilmiş ilişkisel veritabanı projesidir.

Proje kapsamında Microsoft SQL Server ve T-SQL kullanılarak veritabanı mimarisi oluşturulmuş; tablolar, ilişkiler, veri bütünlüğü kuralları, örnek veriler, SQL sorguları ve raporlama yapıları uygulanmıştır.

---

## 📑 İçindekiler

- [🎯 Proje Hakkında](#-proje-hakkında)
- [✨ Proje Kapsamı](#-proje-kapsamı)
- [🛠️ Teknolojiler](#️-teknolojiler)
- [🗄️ Veritabanı Mimarisi](#️-veritabanı-mimarisi)
- [🔗 Tablo İlişkileri](#-tablo-ilişkileri)
- [📊 SQL Uygulamaları](#-sql-uygulamaları)
- [📈 Veri Seti](#-veri-seti)
- [📂 Proje Yapısı](#-proje-yapısı)
- [⚙️ Kurulum ve Çalıştırma](#️-kurulum-ve-çalıştırma)
- [📸 Proje Ekran Görüntüleri](#-proje-ekran-görüntüleri)
- [✅ Veri Doğrulama](#-veri-doğrulama)
- [🎓 Kazanımlar](#-kazanımlar)
- [👩‍💻 Geliştirici](#-geliştirici)

---

## 🎯 Proje Hakkında

ZENOVA, e-ticaret senaryosuna dayalı bir ilişkisel veritabanı tasarımıdır.

Sistem; ürün kategorilerinin, ürün bilgilerinin, müşteri kayıtlarının, siparişlerin ve sipariş detaylarının birbiriyle ilişkili biçimde yönetilmesini sağlar.

Projenin temel hedefi, SQL Server üzerinde veri modelleme, ilişkisel veritabanı tasarımı, veri bütünlüğü ve sorgulama becerilerini uygulamalı olarak geliştirmektir.

## ✨ Proje Kapsamı

### 🗃️ Database Management
- NovaStoreDB veritabanının oluşturulması
- Beş temel tablonun tasarlanması
- Primary Key ve Foreign Key tanımlamaları
- IDENTITY ile otomatik anahtar üretimi
- NOT NULL, UNIQUE ve DEFAULT kısıtları
- CHECK constraint ile veri doğrulama

### 🔍 SQL Query Operations
- SELECT ile veri listeleme
- INNER JOIN ve çoklu JOIN ile ilişkili tabloları birleştirme
- LEFT JOIN ile kategori bazında ürün analizi
- GROUP BY ile gruplandırma
- COUNT() ve SUM() ile toplama işlemleri
- ORDER BY ile sonuçları sıralama
- DATEDIFF() ve GETDATE() ile tarih hesaplamaları
- Subquery ile alt sorgular oluşturma

### 📊 Reporting & Views
- Müşteri bazında sipariş analizleri
- Ürün ve kategori ilişkilerinin sorgulanması
- Sipariş tutarlarının raporlanması
- `vw_SiparisOzet` adlı SQL View oluşturulması

### 🔐 Data Integrity
- Primary Key ve Foreign Key ilişkileri
- Benzersiz müşteri e-posta adresleri
- Pozitif sipariş miktarı kontrolü
- Negatif ürün fiyatını engelleyen CHECK constraint
- Sipariş ve sipariş detayları arasında tutarlılık kontrolü

## 🛠️ Teknolojiler

| Teknoloji | Kullanım Amacı |
|---|---|
| Microsoft SQL Server | İlişkisel veritabanı yönetimi |
| T-SQL | Veritabanı işlemleri ve sorgulama |
| Docker Desktop | SQL Server container yönetimi |
| DBeaver Community Edition | Görsel veritabanı yönetimi |

## 🗄️ Veritabanı Mimarisi

**Database:** `NovaStoreDB`

Sistem beş ana tablodan oluşmaktadır.

| Table | Description |
|---|---|
| Categories | Ürün kategorilerini saklar. |
| Products | Ürün adı, fiyat, stok ve kategori bilgilerini saklar. |
| Customers | Müşteri bilgilerini saklar. |
| Orders | Müşterilerin sipariş kayıtlarını saklar. |
| OrderDetails | Siparişlerdeki ürün ve miktar bilgilerini saklar. |

## 🔗 Tablo İlişkileri

| Relationship | Type | Açıklama |
|---|---|---|
| Categories → Products | One-to-Many | Bir kategori birden fazla ürün içerebilir. |
| Customers → Orders | One-to-Many | Bir müşteri birden fazla sipariş oluşturabilir. |
| Orders → OrderDetails | One-to-Many | Bir sipariş birden fazla ürün satırı içerebilir. |
| Products → OrderDetails | One-to-Many | Bir ürün farklı siparişlerde yer alabilir. |

İlişkiler Foreign Key tanımlamalarıyla kurulmuştur.

## 📊 SQL Uygulamaları

Projede aşağıdaki SQL özellikleri uygulanmıştır:

| SQL Feature | Kullanım |
|---|---|
| CREATE DATABASE | Veritabanı oluşturma |
| CREATE TABLE | Tablo oluşturma |
| INSERT INTO | Veri ekleme |
| SELECT | Veri listeleme |
| INNER JOIN | İlişkili tabloları birleştirme |
| GROUP BY | Gruplandırma |
| COUNT() | Kayıt sayısını hesaplama |
| SUM() | Toplam tutar hesaplama |
| Subquery | Alt sorgu çalıştırma |
| LEFT JOIN | Eşleşmeyen kayıtları da listeleme |
| DATEDIFF() / GETDATE() | Tarih farkı hesaplama |
| ORDER BY | Sonuçları sıralama |
| CREATE OR ALTER VIEW | View oluşturma ve güncelleme |
| CHECK | Veri kısıtlamaları oluşturma |

### View: vw_SiparisOzet

Sipariş raporlaması için oluşturulan `vw_SiparisOzet` view'i aşağıdaki bilgileri bir araya getirir:

- CustomerName
- OrderDate
- ProductName
- Quantity

Bu yapı sayesinde müşteri, sipariş, ürün ve miktar bilgileri tek bir sorgu üzerinden görüntülenebilir.

## 📈 Veri Seti

Projede kullanılan örnek veri setinin son durumu:

| Table | Record Count |
|---|---:|
| Categories | 5 |
| Products | 11 |
| Customers | 6 |
| Orders | 10 |
| OrderDetails | 11 |
| **Total** | **43** |

## 📂 Proje Yapısı

```text
NovaStoreDB/
│
├── 01_CreateDatabase.sql
├── 02_CreateTables.sql
├── 03_InsertData.sql
├── 04_Queries.sql
├── 05_Views.sql
├── 06_AddOrders.sql
├── ZENOVA_FullDatabase.sql
├── NovaStoreDB.bacpac
│
├── README.md
│
└── screenshots/
    ├── database-tables.jpg
    ├── relationships.jpg
    ├── categories.jpg
    ├── products.jpg
    └── customers.jpg
```

### SQL Dosyalarının Açıklamaları

| File | Description |
|---|---|
| 01_CreateDatabase.sql | Veritabanını oluşturur. |
| 02_CreateTables.sql | Tabloları ve ilişkileri tanımlar. |
| 03_InsertData.sql | Başlangıç verilerini ekler. |
| 04_Queries.sql | SQL sorgularını içerir. |
| 05_Views.sql | Sipariş özetleme view'ini oluşturur. |
| 06_AddOrders.sql | Dört ek sipariş ve detaylarını ekler. |
| ZENOVA_FullDatabase.sql | Veritabanının bütünleşik SQL kurulum dosyasıdır. |
| NovaStoreDB.bacpac | Veritabanı şemasını ve verilerini içeren dışa aktarım dosyasıdır. |

## ⚙️ Kurulum ve Çalıştırma

### 1. Gereksinimler

- Docker Desktop
- Microsoft SQL Server
- DBeaver Community Edition
- SQL Server bağlantısı için `sqlcmd`

### 2. SQL Server Bağlantısı

SQL Server Docker container içerisinde çalıştırılır.

DBeaver bağlantı bilgileri:

| Setting | Value |
|---|---|
| Host | localhost |
| Port | 1433 |
| Database | NovaStoreDB |
| Authentication | SQL Server Authentication |
| Username | sa |

Password, SQL Server container kurulumu sırasında belirlenen paroladır.

### 3. SQL Dosyalarının Çalıştırılması

Dosyalar aşağıdaki sırayla uygulanır:

1. `01_CreateDatabase.sql`
2. `02_CreateTables.sql`
3. `03_InsertData.sql`
4. `06_AddOrders.sql`
5. `04_Queries.sql`
6. `05_Views.sql`

**Önemli:** `06_AddOrders.sql` dosyası dört ek sipariş oluşturur. Aynı veritabanında tekrar çalıştırılması yeni kayıtlar ekleyeceğinden yalnızca bir kez uygulanmalıdır.

### 4. Veritabanı Dışa Aktarımı

`NovaStoreDB.bacpac` dosyası Microsoft SqlPackage kullanılarak oluşturulmuştur. Bu dosya veritabanının şemasını ve verilerini birlikte içerir.

**Yedekleme notu:** Kullanılan Azure SQL Database uyumlu Docker ortamı klasik `BACKUP DATABASE` komutunu desteklemediğinden `.bak` yerine BACPAC dışa aktarımı alınmıştır. BACPAC, veritabanının başka bir SQL ortamına aktarılmasını sağlayan taşınabilir bir veri paketidir.

## 📸 Proje Ekran Görüntüleri

### Database Tables
Veritabanında oluşturulan beş temel tablonun genel görünümü.

![Database Tables](screenshots/database-tables.jpg)

### Entity Relationship Diagram
Primary Key ve Foreign Key bağlantılarıyla oluşturulan veritabanı ilişkileri.

![Database Relationships](screenshots/relationships.jpg)

### Categories
Ürün kategorilerine ait örnek kayıtlar.

![Categories](screenshots/categories.jpg)

### Products
Ürün bilgileri, fiyat ve stok kayıtları.

![Products](screenshots/products.jpg)

### Customers
Müşteri bilgileri ve örnek müşteri kayıtları.

![Customers](screenshots/customers.jpg)

## ✅ Veri Doğrulama

Proje tamamlanırken aşağıdaki kontroller gerçekleştirilmiştir:

- [x] Veritabanının oluşturulması
- [x] Beş tablonun oluşturulması
- [x] Primary Key ve Foreign Key ilişkilerinin kontrol edilmesi
- [x] Örnek verilerin eklenmesi
- [x] SQL JOIN ve çoklu JOIN sorgularının çalıştırılması
- [x] LEFT JOIN ile kategori analizinin yapılması
- [x] GROUP BY, COUNT ve SUM işlemlerinin çalıştırılması
- [x] DATEDIFF ve GETDATE işlemlerinin çalıştırılması
- [x] Subquery işleminin çalıştırılması
- [x] SQL sorgularının hatasız çalıştığının doğrulanması
- [x] BACPAC dışa aktarımının tamamlanması
- [x] `vw_SiparisOzet` view'inin oluşturulması
- [x] Toplam 10 sipariş kaydının doğrulanması
- [x] Toplam 11 sipariş detayının doğrulanması
- [x] Sipariş toplamları ile detay tutarlarının karşılaştırılması

Son tutar kontrolünde herhangi bir uyuşmazlık bulunmamıştır.

## 🎓 Kazanımlar

Bu proje kapsamında:

- İlişkisel veritabanı tasarımı
- SQL Server üzerinde veritabanı yönetimi
- T-SQL ile veri tanımlama ve manipülasyonu
- Primary Key ve Foreign Key kullanımı
- Veri bütünlüğü ve kısıtlamalar
- JOIN, GROUP BY ve Subquery işlemleri
- View oluşturma ve raporlama
- Docker ile veritabanı ortamı yönetimi

konularında uygulamalı çalışmalar gerçekleştirilmiştir.

## 👩‍💻 Geliştirici

**Meryem Doğan Kurt**

Full-Stack & Mobile Developer | React & React Native | SQL | AI & Automation