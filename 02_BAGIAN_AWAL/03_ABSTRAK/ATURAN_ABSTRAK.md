# ATURAN PENULISAN ABSTRAK & ABSTRACT

> **Acuan Utama:** [MASTER_OUTLINE.md](../../01_OUTLINE_DAN_ACUAN/MASTER_OUTLINE.md)

## Poin-Poin Wajib
1. **Bahasa & Panjang:** Disusun dalam dua bahasa (**ABSTRAK** Bahasa Indonesia dan **ABSTRACT** Bahasa Inggris), masing-masing **maksimal 200–250 kata** (1 paragraf ringkas, spasi 1,0).
2. **Struktur Wajib (5 Komponen):**
   - **Latar Belakang:** Masalah mahasiswa pada pembelajaran mandiri (*self-paced learning*) seperti *cognitive overload*, *learning trek*, dan keterbatasan silabus statis (*one-size-fits-all*).
   - **Tujuan:** Merancang dan membangun sistem rekomendasi *learning path* personal yang tetap mematuhi silabus sebagai *ground truth*.
   - **Metode:** Pemodelan silabus *ground truth* menjadi *Knowledge Graph* (DAG dengan relasi `PREREQUISITE_OF`) dan pencarian rute terpendek menggunakan **Algoritma Dijkstra** berbobot dinamis sesuai pemahaman awal mahasiswa pada sistem web **Node.js**.
   - **Hasil:** Hasil pemodelan KG, kepatuhan 100% terhadap prasyarat silabus *ground truth*, hasil pengujian fungsional (*Black-Box*), serta perbandingan rute untuk profil Pemula, Menengah, dan Lanjutan *(diisi angka aktual setelah Bab 4 selesai)*.
   - **Kata Kunci / Keywords:** Maksimal 5 kata kunci (misalnya: *Algorithm Dijkstra*, *Ground Truth*, *Knowledge Graph*, *Learning Path*, *Self-Paced Learning*).

## Daftar Jurnal yang Dirujuk
- Tidak ada sitasi pustaka di dalam teks Abstrak/Abstract.

## Larangan Penyimpangan Topik
- **DILARANG** menyebut metode/topik lama (*PCKP*, *Knapsack*, *SKKNI*, *Algoritma Kahn*, *pelatihan pegawai*).
- **WAJIB** menegaskan bahwa **sistem tidak menggantikan silabus**, melainkan menjadikan silabus sebagai *ground truth*, dan subjeknya adalah **mahasiswa**.
