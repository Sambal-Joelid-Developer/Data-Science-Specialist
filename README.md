# 🌶️ Sambal Joelid — Business Analytics Dashboard

## 📌 Deskripsi Proyek

Sambal Joelid Business Analytics merupakan aplikasi dashboard interaktif berbasis **Python dan Streamlit** yang digunakan untuk menganalisis data operasional dan performa bisnis UMKM Sambal Joelid.

Aplikasi ini **hanya berfokus pada Business Analytics** dan menyajikan analisis berdasarkan data pemakaian stok, menu, hari operasional, serta estimasi omzet dan laba. Dashboard dikembangkan untuk membantu pemilik usaha atau PIC memahami kondisi operasional dan mendukung pengambilan keputusan berbasis data.

## 🎯 Pertanyaan Bisnis

Dashboard menjawab empat pertanyaan bisnis yang berasal dari notebook `3_eda_visualisasi.ipynb`:

1. Bagaimana tren pemakaian stok dari waktu ke waktu?
2. Menu apa yang paling banyak dan paling sedikit digunakan?
3. Apakah terdapat pola pemakaian berdasarkan hari?
4. Bagaimana estimasi omzet dan margin kontribusi setiap menu?

## 📊 Dataset

Dataset utama yang digunakan adalah `master_cervino_long.csv`, dengan struktur data berbentuk *long format*. Setiap baris merepresentasikan data satu menu pada satu tanggal.

Berdasarkan file dataset yang disediakan, data mencakup:
- **5 Mei 2026–31 Oktober 2026** (184 tanggal).
- **30 jenis menu**.
- **5.520 baris data**.
- **5.040 baris data asli** (`is_synthetic = 0`).
- **480 baris data sintetis** (`is_synthetic = 1`).

## 📈 Dashboard Streamlit

Dashboard menyediakan analisis berikut:

| Halaman | Deskripsi |
| --- | --- |
| Overview | Ringkasan kondisi pemakaian stok dan indikator bisnis utama. |
| Tren Pemakaian Stok | Melihat perubahan jumlah pemakaian stok dari waktu ke waktu. |
| Performa Menu | Mengidentifikasi menu dengan pemakaian tertinggi dan terendah. |
| Pola Hari Operasional | Membandingkan pola pemakaian stok berdasarkan hari dalam seminggu. |
| Kinerja Keuangan Menu | Menampilkan estimasi omzet, laba, dan margin kontribusi setiap menu. |

## 📖 Data Dictionary

Data dictionary berikut menjelaskan seluruh kolom yang tersedia pada `master_cervino_long.csv`.

| Kolom | Deskripsi |
| --- | --- |
| `date` | Tanggal pencatatan operasional. |
| `item` | Nama atau kode menu/komoditas yang dicatat. |
| `dayofweek` | Nomor hari dalam seminggu dengan format Python: 0 = Senin hingga 6 = Minggu. |
| `stok_awal` | Jumlah stok yang tersedia pada awal hari. |
| `tambahan` | Jumlah stok tambahan selama hari operasional. |
| `online` | Jumlah yang tercatat pada kanal penjualan online. |
| `makan` | Jumlah yang tercatat untuk konsumsi/makan karyawan |
| `stok_akhir` | Jumlah stok pada akhir hari. |
| `pemakaian_raw` | Nilai pemakaian stok sebelum penyesuaian/pembulatan pada proses pengolahan data. |
| `pemakaian` | Nilai pemakaian stok yang digunakan dalam analisis dashboard. |
| `harga` | Harga satuan yang digunakan dalam estimasi nilai keuangan. |
| `fix_stok` | Penanda baris yang mengalami penyesuaian nilai pemakaian stok pada proses pengolahan data. |
| `is_spike` | Penanda data pemakaian yang teridentifikasi sebagai nilai lonjakan (*spike*). |
| `is_synthetic` | Penanda data sintetis: 0 = data asli, 1 = data sintetis. |
| `synthetic_note` | Keterangan metode atau alasan pembentukan data sintetis. Kosong untuk data asli. |
| `is_weekend` | Penanda akhir pekan: 1 = Sabtu/Minggu, 0 = hari kerja. |
| `split` | Penanda pembagian data, yaitu `train` atau `test`. |
| `day_status` | Status kelengkapan data operasional pada tanggal dan menu terkait. |
| `omzet_est` | Estimasi omzet yang terkait dengan pemakaian menu. |
| `laba_est` | Estimasi laba yang terkait dengan pemakaian menu. |

### Keterangan Nilai Penting

**`day_status`**
- `valid`: data memiliki status pencatatan valid.
- `tanpa_stok_awal`: data tidak memiliki nilai stok awal.
- `tanpa_stok_akhir`: data tidak memiliki nilai stok akhir.
- `kosong`: data pencatatan kosong.
- `tidak_ada_sheet`: tidak terdapat sheet pencatatan untuk data tersebut.

**`is_synthetic`**
- `0`: data asli.
- `1`: data sintetis yang dibuat untuk melengkapi data historis.

## 📝 Catatan

- Dashboard ini berfokus pada **Business Analytics**, bukan halaman prediksi stok.
- Analisis pemakaian stok menggunakan kolom `pemakaian`.
- Analisis keuangan menggunakan kolom estimasi `omzet_est` dan `laba_est`.
- Data sintetis (`is_synthetic = 1`) harus dibedakan dari data asli (`is_synthetic = 0`) saat menyajikan hasil analisis.
- Dataset yang tersedia merupakan data historis cabang Cervino, tidak mewakili seluruh cabang Sambal Joelid.
- Hasil analisis menggambarkan data yang tersedia dan tidak otomatis membuktikan hubungan sebab-akibat.