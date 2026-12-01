# 🕷️ Amazon Web Scraping & ETL Pipeline to PostgreSQL - End-to-End Project

## 📌 Project Overview

Proyek ini merupakan implementasi alur kerja **ETL (Extract, Transform, Load)** sederhana untuk mengumpulkan data produk ritel dari situs web menggunakan teknik **Web Scraping**, melakukan pembersihan serta transformasi data menggunakan **Pandas**, dan memuat hasilnya ke dalam database relasional **PostgreSQL**. Proyek ini bertujuan mengubah data HTML yang tidak terstruktur menjadi dataset terstruktur yang bersih dan siap dianalisis.

## 🎯 Project Objectives

* **Automated Data Extraction:** Mengambil data produk dari halaman situs web ritel/e-commerce secara otomatis melalui metode *web scraping* di Python.
* **Data Cleaning & Type Standardization:** Mengolah data mentah (`data_kotor.csv`) menggunakan Pandas untuk memastikan konsistensi tipe data, menghapus karakter non-numerik pada atribut angka (seperti harga, rating, atau jumlah), serta menangani nilai kosong/duplikat menjadi data siap pakai (`data_bersih.csv`).
* **Relational Database Storage:** Merancang skema tabel SQL (DDL) dan memuat dataset bersih ke dalam database **PostgreSQL** (DML) melalui pgAdmin agar mudah diakses untuk kueri analitik.

## ⚙️ ETL Pipeline Workflow

1. **Extract (Web Scraping $\rightarrow$ Raw CSV):**
   * Melakukan *scraping* halaman web ritel/e-commerce menggunakan pustaka Python (`requests` / `BeautifulSoup` / `Selenium`) di dalam *notebook* `coda_P0M1_Guntur_Rizkiyana.ipynb`.
   * Mengekstrak informasi utama produk (minimal 50 baris dan 4 kolom) dan menyimpannya sebagai data mentah ke dalam file `data_kotor.csv`.

2. **Transform (Pandas Data Cleaning & Validation):**
   * Melakukan eksplorasi data awal untuk mengidentifikasi anomali format, karakter khusus, dan ketidakcocokan tipe data.
   * Membersihkan simbol mata uang, tanda baca, atau karakter non-numerik pada kolom numerik lalu mengonversinya ke tipe data numerik (`int` / `float`).
   * Menyimpan hasil dataset yang telah tervalidasi ke dalam file `data_bersih.csv`.

3. **Load (CSV $\rightarrow$ PostgreSQL):**
   * Membuat database dan struktur tabel yang sesuai dengan skema `data_bersih.csv` menggunakan skrip SQL DDL di `coda_P0M1_Guntur_Rizkiyana.sql`.
   * Mengimpor data bersih dari `data_bersih.csv` ke tabel PostgreSQL melalui skrip SQL DML / pgAdmin.

## 🛠️ Tech Stack

* **Language:** Python 3
* **Web Scraping & Data Manipulation:** Pandas, BeautifulSoup4 / Requests / Selenium
* **Database:** PostgreSQL
* **Tools:** Jupyter Notebook (VS Code), pgAdmin

## 📂 Repository Structure

```text
phase0-P0-M1-gunrizk/
├── coda_P0M1_Guntur_Rizkiyana.ipynb                         # Main notebook for Web Scraping (Extract) & Pandas Cleaning (Transform)
├── coda_P0M1_Guntur_Rizkiyana.sql                           # SQL DDL & DML script for PostgreSQL table creation and data loading
├── data_kotor.csv                                           # Raw scraped dataset before cleaning
├── data_kotor (not for submission-for my own archive).csv   # Backup archive of raw scraped data
├── data_bersih.csv                                          # Cleaned and formatted dataset ready for PostgreSQL
└── README.md                                                # Project portfolio documentation
```

## 🚀 How to Run Locally

1. **Install Dependencies:**
   * Pastikan Python 3 dan pustaka pendukung telah terinstal:
     ```bash
     pip install pandas beautifulsoup4 requests jupyter
     ```

2. **Jalankan Proses Extract & Transform:**
   * Buka `coda_P0M1_Guntur_Rizkiyana.ipynb` di Visual Studio Code atau Jupyter Notebook.
   * Jalankan seluruh *cell* dari awal hingga akhir untuk mengekstrak data dari situs web dan menghasilkan file `data_bersih.csv`.

3. **Load Data ke PostgreSQL:**
   * Buka **pgAdmin** dan buat database baru sesuai konfigurasi di skrip SQL.
   * Buka dan jalankan skrip `coda_P0M1_Guntur_Rizkiyana.sql` untuk membuat tabel dan mengimpor data dari `data_bersih.csv` ke dalam PostgreSQL.

## 👤 Author

**Guntur Rizkiyana Muhammad**  
**Hacktiv8 Graduate - CODA RMT 023**

*Aspiring Data Analyst & Data Engineer Enthusiast | Python • SQL • Machine Learning • Data Visualization*  
* 🔗 LinkedIn: [Guntur Rizkiyana Muhammad](https://linkedin.com)
* 💻 GitHub: [gunrizk](https://github.com/gunrizk?tab=repositories)
* 📧 Email: gunturrizkiyana@gmail.com