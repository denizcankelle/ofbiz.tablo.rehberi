-- Veritabanındaki tabloların sütunlarını listeler (yalnızca okuma, PostgreSQL).
-- Yalnızca tablo adı, sütun adı, tip ve uzunluk okur; belge, cari veya kullanıcı kaydı OKUMAZ.
-- Şema adınız public değilse değiştirin. Sonucu başlıklarıyla CSV olarak kaydedin.
SELECT UPPER(c.table_name) AS tablo, UPPER(c.column_name) AS alan, c.udt_name AS tip,
       COALESCE(CAST(c.character_maximum_length AS VARCHAR), CONCAT(c.numeric_precision, ',', c.numeric_scale)) AS uzunluk,
       c.ordinal_position AS sira
FROM information_schema.columns c
WHERE c.table_schema = 'public'
ORDER BY c.table_name, c.ordinal_position;
