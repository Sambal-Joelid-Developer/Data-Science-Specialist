# Sambal Joelid — Business Analytics (CSV Historis + Neon)

Aplikasi Streamlit ini **hanya untuk Business Analytics** dan menjawab empat pertanyaan bisnis dari notebook `3_eda_visualisasi.ipynb`:

1. Bagaimana tren pemakaian stok dari waktu ke waktu?
2. Menu apa yang paling banyak dan paling sedikit digunakan?
3. Apakah terdapat pola pemakaian berdasarkan hari?
4. Bagaimana estimasi omzet dan margin kontribusi setiap menu?

## 6. Deploy Streamlit Community Cloud

1. Push folder aplikasi ke repository GitHub.
2. Tambahkan dua CSV ke folder `data/` (pastikan ukuran file sesuai batas repository/deployment).
3. Buat aplikasi Streamlit Community Cloud dari repository tersebut.
4. Tambahkan `NEON_DATABASE_URL` pada App settings → Secrets.
5. Deploy.

Jangan masukkan file `.streamlit/secrets.toml` yang berisi password ke GitHub.

## 7. Jika nama tabel/kolom berbeda

Jangan mengubah database tanpa koordinasi. Minta tim Fullstack mengirimkan DDL/schema terbaru atau hasil `information_schema.columns`. Sesuaikan SELECT pada fungsi `load_neon_data()` di `app.py` dengan schema final.

## 8. Batasan dan catatan interpretasi

- Dashboard ini hanya Business Analytics; tidak mengubah website operasional.
- Dashboard tidak menulis ke Neon.
- Data historis saat ini hanya untuk cabang Cervino.
- Data sintetis historis dikecualikan mengikuti notebook (`is_synthetic == 0`).
- Tanggal 17 Oktober 2026 dikecualikan dari analisis historis karena catatan pesanan besar tahu, mengikuti notebook.
- Perbandingan Q1–Q3 menggunakan pemakaian stok, bukan target prediksi stok awal.
- Q4 historis dan operasional dipisahkan karena definisi omzetnya belum sama.
- Filter cabang pada UI bukan mekanisme keamanan. Hak akses database tetap harus read-only.
