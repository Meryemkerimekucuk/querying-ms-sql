-- 1. Customers isimli bir veritabanı ve verilen veri setindeki değişkenleri içerecek FLO isimli bir tablo oluşturunuz.

-- 1. Customers Veritabanını Oluştur ve Seç
CREATE DATABASE Customers;
GO

SELECT TOP 10 * FROM FLO;




-- 2. Kaç farklı müşterinin alışveriş yaptığını gösterecek sorguyu yazınız.

SELECT
COUNT(DISTINCT master_id) benzersiz_musteri_sayisi
FROM FLO 



-- 3. Toplam yapılan alışveriş sayısı ve ciroyu getirecek sorguyu yazınız.
SELECT*FROM FLO

SELECT 
SUM(order_num_total_ever_offline) + SUM(order_num_total_ever_online) toplam_alisveris_sayisi,
SUM(customer_value_total_ever_offline) + SUM(customer_value_total_ever_online) toplam_ciro
FROM FLO


-- 4. Alışveriş başına ortalama ciroyu getirecek sorguyu yazınız.
SELECT*FROM FLO

SELECT master_id,
order_num_total_ever_offline + order_num_total_ever_online / 
customer_value_total_ever_offline + customer_value_total_ever_online ortalama_ciro
FROM FLO



-- 5. En son alışveriş yapılan kanal (last_order_channel) üzerinden yapılan alışverişlerin toplam ciro ve alışveriş sayılarını
-- getirecek sorguyu yazınız.
SELECT*FROM FLO

SELECT
last_order_channel,
SUM(order_num_total_ever_offline) + SUM(order_num_total_ever_online) toplam_alisveris_sayisi,
SUM(customer_value_total_ever_offline) + SUM(customer_value_total_ever_online) toplam_ciro


FROM FLO
GROUP BY last_order_channel


-- 6. Store type kırılımında elde edilen toplam ciroyu getiren sorguyu yazınız.

SELECT*FROM FLO

SELECT
store_type,
SUM(customer_value_total_ever_offline) + SUM(customer_value_total_ever_online) toplam_ciro
FROM FLO
GROUP BY store_type



-- 7. Yıl kırılımında alışveriş sayılarını getirecek sorguyu yazınız (Yıl olarak müşterinin ilk alışveriş tarihi (first_order_date) yılını baz alınız)
SELECT*FROM FLO

SELECT
first_order_date,
SUM(order_num_total_ever_offline) + SUM(order_num_total_ever_online) toplam_alisveris_sayisi
FROM FLO
GROUP BY first_order_date


-- 8. En son alışveriş yapılan kanal kırılımında alışveriş başına ortalama ciroyu hesaplayacak sorguyu yazınız.
SELECT*FROM FLO

SELECT
last_order_date,
AVG(customer_value_total_ever_offline) + AVG(customer_value_total_ever_online) ortalama_ciro
FROM FLO
GROUP BY last_order_date


-- 9. Son 12 ayda en çok ilgi gören kategoriyi getiren sorguyu yazınız.
SELECT*FROM FLO


SELECT 
    interested_in_categories_12 AS Kategori,
    COUNT(*) AS Musteri_Sayisi
FROM FLO
WHERE last_order_date >= last_order_date  
GROUP BY interested_in_categories_12
ORDER BY Musteri_Sayisi DESC;

-- 10. En çok tercih edilen store_type bilgisini getiren sorguyu yazınız.
SELECT*FROM FLO

SELECT
MAX(store_type)
FROM FLO


-- 11. En son alışveriş yapılan kanal (last_order_channel) bazında, en çok ilgi gören kategoriyi ve bu kategoriden ne kadarlık
-- alışveriş yapıldığını getiren sorguyu yazınız.
SELECT*FROM FLO

SELECT
last_order_channel,
interested_in_categories_12 en_cok_ilgi_gören_kategori ,

SUM(customer_value_total_ever_offline + customer_value_total_ever_online) toplam

FROM FLO
GROUP BY last_order_channel, interested_in_categories_12

-- 12. En çok alışveriş yapan kişinin ID’ sini getiren sorguyu yazınız.
SELECT*FROM FLO

SELECT
TOP 1
master_id,
(order_num_total_ever_offline + order_num_total_ever_online) toplam_alisveris_sayisi
FROM FLO
ORDER BY toplam_alisveris_sayisi DESC


-- 13. En çok alışveriş yapan kişinin alışveriş başına ortalama cirosunu ve alışveriş yapma gün ortalamasını (alışveriş sıklığını)
-- getiren sorguyu yazınız.

SELECT TOP 1 
master_id,
(order_num_total_ever_online + order_num_total_ever_offline)  Toplam_Alisveris_Sayisi,

(customer_value_total_ever_offline + customer_value_total_ever_online) / 
(order_num_total_ever_online + order_num_total_ever_offline)  Alisveris_Basina_Ortalama_Ciro,
        
DATEDIFF(DAY, first_order_date, last_order_date)  / 
(order_num_total_ever_online + order_num_total_ever_offline) Alisveris_Sikligi_Gun_Ortalamasi

FROM FLO
ORDER BY (order_num_total_ever_online + order_num_total_ever_offline) DESC;


-- 14. En çok alışveriş yapan (ciro bazında) ilk 100 kişinin alışveriş yapma gün ortalamasını (alışveriş sıklığını) getiren sorguyu yazınız.
SELECT*FROM FLO

SELECT
TOP 100
master_id,
(order_num_total_ever_online + order_num_total_ever_offline)  Toplam_Alisveris_Sayisi,

(customer_value_total_ever_offline + customer_value_total_ever_online) +
(order_num_total_ever_online + order_num_total_ever_offline)  toplam_ciro,
        
DATEDIFF(DAY, first_order_date, last_order_date)  / 
(order_num_total_ever_online + order_num_total_ever_offline) Alisveris_Sikligi_Gun_Ortalamasi

FROM FLO
ORDER BY (order_num_total_ever_online + order_num_total_ever_offline) DESC;

-- 15. En son alışveriş yapılan kanal (last_order_channel) kırılımında en çok alışveriş yapan müşteriyi getiren sorguyu yazınız.
SELECT*FROM FLO

SELECT
last_order_channel,
MAX(order_num_total_ever_offline + order_num_total_ever_online) en_cok_alisveris_yapan_musteri

FROM FLO
GROUP BY last_order_channel

-- 16. En son alışveriş yapan kişinin ID’ sini getiren sorguyu yazınız. (Max son tarihte birden fazla alışveriş yapan ID bulunmakta.
-- Bunları da getiriniz.)


SELECT 
    master_id,
    last_order_date
FROM FLO
WHERE last_order_date = (SELECT MAX(last_order_date) FROM FLO);