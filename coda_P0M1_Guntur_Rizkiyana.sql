/*
Milestone 1
Nama : Guntur Rizkiyana Muhammad
Batch : CODA-023-RMT
*/

--CREATE DATABASE

CREATE DATABASE m1_web_scrapping_amazon;

--CREATE TABLE
CREATE TABLE smartphone (
	Id_Listing SERIAL PRIMARY KEY,
	Nama_Produk TEXT,
	Harga_Produk INT,
	Banyaknya_Terjual INT,
	Rating_Produk FLOAT 
	);

--INSERT DATA
COPY smartphone (Nama_Produk, Harga_Produk, Banyaknya_Terjual, Rating_Produk)
FROM 'C:\tmp\data_bersih.csv'
DELIMITER ',' CSV HEADER;

--TEST LOAD DATA
SELECT *
FROM smartphone;