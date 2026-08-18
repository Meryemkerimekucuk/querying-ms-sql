# 🗄️ Querying MS SQL - FLO E-Commerce Data Analysis

Bu depo, **MS SQL Server** kullanılarak bir e-ticaret/perakende veri seti (FLO) üzerinde gerçekleştirilen veri tabanı oluşturma, müşteri davranış analizi, ciro/sipariş metrikleri hesaplama ve ileri seviye SQL sorgulama çalışmalarını içermektedir.

---

## 📌 Proje Özeti ve Amacı

Projenin temel amacı; perakende sektöründeki OmniChannel (online + offline) müşteri verilerini ilişkisel veri tabanında yapılandırarak, karar vericilere yönelik pazarlama ve operasyonel içgörüler sunan SQL sorgularını geliştirmektir.

---

## 🗂️ Veri Seti Yapısı (`FLO` Tablosu)

| Kolon Adı | Açıklama |
| :--- | :--- |
| **`master_id`** | Eşsiz müşteri ID numarası |
| **`order_channel`** | İlk alışverişin yapıldığı kanal |
| **`last_order_channel`** | En son alışverişin yapıldığı kanal |
| **`first_order_date`** | Müşterinin ilk alışveriş tarihi |
| **`last_order_date`** | Müşterinin son alışveriş tarihi |
| **`order_num_total_ever_online`** | Online platformda yapılan toplam sipariş sayısı |
| **`order_num_total_ever_offline`** | Mağazada (offline) yapılan toplam sipariş sayısı |
| **`customer_value_total_ever_offline`** | Offline alışverişlerde harcanan toplam tutar |
| **`customer_value_total_ever_online`** | Online alışverişlerde harcanan toplam tutar |
| **`interested_in_categories_12`** | Son 12 ayda alışveriş yapılan kategoriler |
| **`store_type`** | Mağaza türü |

---

## 📊 Kapsanan SQL Konuları ve Analiz Başlıkları

Sorgu dosyasında (`.sql`) aşağıdaki analiz ve fonksiyonel adımlar yer almaktadır:

1. **Veri Tabanı ve Tablo Yönetimi:**
   * `CREATE DATABASE`, `GO` ve tablo yapılarının incelenmesi (`SELECT TOP`).
2. **Genel Metrikler & Sayımlar:**
   * Tekil müşteri sayısı (`COUNT(DISTINCT master_id)`).
   * OmniChannel toplam sipariş adedi ve toplam ciro hesaplamaları (`SUM`).
   * Alışveriş başına ortalama harcama ve sepet büyüklüğü analizleri.
3. **Kanal & Mağaza Kırılımlı Segment Analizleri:**
   * `GROUP BY` ile son alışveriş kanalı (`last_order_channel`) ve mağaza tipi (`store_type`) bazında toplam ciro ve sipariş dağılımları.
   * Kanal bazında en çok ilgi gören ürün kategorileri ve harcama hacimleri.
4. **Zaman Serisi & Davranışsal Metrikler:**
   * İlk alışveriş yılı ve son işlem tarihlerine göre sipariş dağılımları.
   * `DATEDIFF` fonksiyonu kullanılarak müşterilerin alışveriş sıklığının (gün ortalaması) hesaplanması.
5. **Müşteri Bazlı İleri Analizler (Lider Tabloları):**
   * Toplam sipariş ve ciro bazında en çok alışveriş yapan ilk 1 / ilk 100 müşterinin tespiti (`TOP`, `ORDER BY DESC`).
   * Alt sorgu (Subquery) ile en son güncel tarihte alışveriş yapan müşterilerin listelenmesi (`WHERE last_order_date = (SELECT MAX(...))`).

---

## 🛠️ Kullanılan Teknolojiler

* **Veri Tabanı Yönetim Sistemi:** Microsoft SQL Server (MS SQL)
* **Araçlar:** SQL Server Management Studio (SSMS) / Azure Data Studio
* **SQL Yetkinlikleri:** DDL, DQL, Aggregate Functions (`SUM`, `AVG`, `COUNT`, `MAX`), Grouping (`GROUP BY`), Sorting (`ORDER BY`), Date Functions (`DATEDIFF`), Subqueries.

---

## 🚀 Çalıştırma Talimatları

1. Microsoft SQL Server Management Studio (SSMS) veya tercih ettiğiniz SQL istemcisini açın.
2. Depodaki SQL scriptini (`.sql`) editörde açın.
3. Veri tabanını oluşturup veri setini ilgili tabloya aktardıktan sonra sorguları sırayla çalıştırabilirsiniz:

```sql
CREATE DATABASE Customers;
GO
USE Customers;
-- Devamında gelen analiz sorgularını çalıştırabilirsiniz.
