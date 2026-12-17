# MASTER OUTLINE & ACUAN KERJA SKRIPSI (SINGLE SOURCE OF TRUTH)

> **Status Dokumen:** Acuan Kerja Wajib (Single Source of Truth) untuk seluruh penyusunan naskah skripsi (`02_BAGIAN_AWAL/` s.d. `08_BAGIAN_AKHIR_DAFTAR_PUSTAKA_LAMPIRAN/`), pemetaan referensi (`00_REFERENSI_JURNAL/`), dan pengembangan sistem (`09_SISTEM_NODEJS/`).

- **Judul Skripsi:** Rancang Bangun Sistem Rekomendasi Learning Path Berbasis Knowledge Graph Menggunakan Algoritma Dijkstra pada Platform Pembelajaran Mandiri
- **Penulis:** Bayu Nurcahyo (NIM: `3012310007`) — Program Studi Informatika, Fakultas Teknologi Informasi dan Kreatif, Universitas Internasional Semen Indonesia (UISI)
- **Dosen Pembimbing:** Ruktin Handayani, S.Kom., M.Kom., MCE
- **Dosen Penguji 1:** Doni Setio Pambudi, S.Kom., M.Kom., MCE, CBROPS
- **Dosen Penguji 2:** Muhammad Zain Fawwaz Nuruddin Siswantoro, S.Kom., M.Kom., MCE
- **Subjek Pengguna:** Mahasiswa Program Studi Informatika pada platform pembelajaran mandiri (*self-paced learning*) dengan studi kasus satu mata kuliah resmi di lingkungan Prodi Informatika (`[Pilih 1 Mata Kuliah Resmi Prodi Informatika]`).

---

## Aturan Wajib Dosen Pembimbing (JANGAN DILANGGAR)

1. **Sistem TIDAK menggantikan silabus.** Silabus perkuliahan yang sudah ada dijadikan sebagai **Ground Truth** (acuan kebenaran urutan topik dan relasi prasyarat).
2. **Knowledge Graph** dibangun langsung untuk merepresentasikan struktur silabus *ground truth* beserta bobot materi dan relasi prasyaratnya.
3. **Algoritma Dijkstra** bekerja di atas *Knowledge Graph* silabus tersebut untuk mencari jalur belajar (*learning path*) paling optimal dan personal sesuai pemahaman awal mahasiswa tanpa melanggar aturan prasyarat silabus.

---

## Referensi Literatur Utama (15 Jurnal)

### A. 2 Jurnal Metode Rujukan Utama
1. **Li et al. (2026)** — *Knowledge Graph + Dijkstra*
2. **Nurjanah & Fiqri (2017)** — *Graf Silabus + Modifikasi Dijkstra*

### B. 13 Jurnal Pendukung (2021–2026)
3. **Li et al. (2026)** — *Survey*
4. **Hou et al. (2025)**
5. **Troussas & Krouska (2023)**
6. **Zhu et al. (2024)**
7. **Vultureanu-Albişi et al. (2025)**
8. **Xiao et al. (2024)**
9. **Li et al. (2024)** — *CourseKG*
10. **Agarwal et al. (2022)**
11. **Urdaneta-Ponte et al. (2021)**
12. **Ma et al. (2023)**
13. **Jiang et al. (2022)**
14. **Li et al. (2023)**
15. **Martínez-Martínez et al. (2025)**

---

## STRUKTUR OUTLINE BAB I – BAB V

### BAB I: PENDAHULUAN
- **1.1 Latar Belakang:**
  - Tantangan mahasiswa dalam pembelajaran mandiri (*self-paced learning*) yang memicu *cognitive overload* dan *learning trek* (kebingungan menentukan langkah belajar).
  - Keterbatasan penyajian silabus statis (*one-size-fits-all*) yang belum menyesuaikan tingkat pemahaman awal tiap mahasiswa.
  - Solusi integrasi **Knowledge Graph** (memodelkan silabus *ground truth* dan prasyarat secara eksplisit) dan **Algoritma Dijkstra** (pencarian rute belajar terpendek yang deterministik dan ringan).
- **1.2 Rumusan Masalah:**
  1. Bagaimana merepresentasikan struktur silabus mata kuliah sebagai *ground truth* ke dalam bentuk *Knowledge Graph* beserta relasi prasyarat dan bobot materinya?
  2. Bagaimana menerapkan Algoritma Dijkstra di atas *Knowledge Graph* silabus untuk menghasilkan rekomendasi jalur belajar (*learning path*) yang optimal dan sesuai kebutuhan mahasiswa?
  3. Bagaimana tingkat kesesuaian jalur rekomendasi yang dihasilkan terhadap *ground truth* silabus serta kelayakan fungsional sistem yang dibangun?
- **1.3 Batasan Masalah:**
  - Subjek pengguna adalah mahasiswa pada **Program Studi Informatika** dengan studi kasus satu mata kuliah resmi di lingkungan prodi tersebut (`[Pilih 1 Mata Kuliah Resmi Prodi Informatika]`) pada platform pembelajaran mandiri (*self-paced learning*).
  - Domain materi menggunakan silabus resmi mata kuliah terpilih sebagai *ground truth*.
  - Sistem berperan sebagai alat bantu rekomendasi rute belajar (bukan pengganti silabus/kurikulum resmi).
  - Implementasi berbasis web menggunakan Node.js.
- **1.4 Tujuan Penelitian:**
  - Memodelkan silabus *ground truth* ke dalam *Knowledge Graph*.
  - Mengimplementasikan Algoritma Dijkstra untuk rekomendasi *learning path* personal mahasiswa.
  - Menguji validitas kepatuhan prasyarat terhadap *ground truth* silabus dan kelayakan sistem.
- **1.5 Manfaat Penelitian:**
  - **Manfaat Teoretis:** Penerapan kombinasi *Knowledge Graph* dan Algoritma Dijkstra yang *explainable* dan ringan pada rekomendasi pembelajaran.
  - **Manfaat Praktis:** Membantu navigasi belajar mandiri mahasiswa sesuai kemampuan awal masing-masing.

### BAB II: TINJAUAN PUSTAKA
- **2.1 Penelitian Terdahulu:**
  - Tabel Matriks Pemetaan 15 Jurnal Referensi (2 jurnal metode rujukan utama + 13 jurnal pendukung).
  - Narasi Sintesis & *Research Gap*: kompleksitas metaheuristik (ACO/RL) serta ketergantungan dataset interaksi masif dibandingkan rute deterministik berbasis graf silabus yang *explainable* dan ringan.
- **2.2 Pembelajaran Mandiri & Personalized Learning Path:**
  - *Self-paced learning*, *cognitive overload*, dan peran silabus sebagai *ground truth*.
- **2.3 Knowledge Graph dan Pemodelan Silabus:**
  - Definisi *Knowledge Graph* dan *Directed Acyclic Graph* (DAG).
  - Pemetaan topik silabus menjadi *node* dan relasi prasyarat (`PREREQUISITE_OF`) menjadi *edge*.
- **2.4 Algoritma Dijkstra:**
  - Konsep *Single-Source Shortest Path* pada graf berbobot non-negatif.
  - Formulasi pembobotan *edge* dinamis berdasarkan profil pemahaman awal mahasiswa.
- **2.5 Evaluasi Kualitas Jalur Belajar:**
  - Pengukuran kesesuaian urutan rekomendasi terhadap *ground truth* silabus (*Concept Sequence Degree* / *Prerequisite Compliance*) dan efisiensi rute (*Path Cost*).

### BAB III: METODOLOGI PENELITIAN
- **3.1 Alur Penelitian:**
  - Studi Literatur → Analisis Silabus (*Ground Truth*) → Konstruksi *Knowledge Graph* → Perancangan Pembobotan & Algoritma Dijkstra → Rancang Bangun Sistem (Node.js) → Pengujian & Evaluasi.
- **3.2 Analisis Silabus sebagai Ground Truth:**
  - Ekstraksi daftar topik, estimasi durasi/tingkat kesulitan, dan aturan ketergantungan prasyarat wajib.
- **3.3 Perancangan Knowledge Graph Silabus:**
  - Skema JSON/Graph untuk *node* materi dan *edge* prasyarat serta validasi sifat asiklik (*acyclic* / DAG).
- **3.4 Perancangan Algoritma Dijkstra untuk Learning Path:**
  - Pemodelan input asesmen awal mahasiswa dan target topik.
  - Fungsi pembobotan *edge* (topik yang sudah dikuasai diberi bobot *edge* $= 0$ agar tidak membebani perhitungan jalur biaya minimum pada Algoritma Dijkstra, lalu *node* yang sudah dikuasai disaring (*filter out*) dari daftar rekomendasi belajar akhir yang ditampilkan ke mahasiswa).
  - Mekanisme pengecekan prasyarat agar rekomendasi tidak melompati konsep dasar.
- **3.5 Perancangan Sistem:**
  - **Backend (Node.js):** Mesin rekomendasi graf silabus dan Algoritma Dijkstra.
  - **Frontend (UI Pembelajaran Mandiri):** Asesmen awal, visualisasi graf silabus, rute rekomendasi, dan alasan pemilihan jalur (*explainability*).
- **3.6 Skenario Pengujian & Evaluasi:**
  - *Black-Box Testing* kelayakan fungsional sistem.
  - Pengujian validitas *ground truth* (100% patuh prasyarat silabus).
  - Simulasi perbandingan 3 profil mahasiswa (**Pemula**, **Menengah**, **Lanjutan**) terhadap rute silabus linear standar.

### BAB IV: HASIL DAN PEMBAHASAN
- **4.1 Hasil Pemodelan Knowledge Graph dari Silabus Ground Truth**
- **4.2 Implementasi Sistem Rekomendasi Learning Path (Node.js & UI)**
- **4.3 Hasil Pengujian Fungsional & Validasi Ground Truth**
- **4.4 Analisis Performa Algoritma Dijkstra pada Berbagai Profil Mahasiswa**
- **4.5 Pembahasan**

### BAB V: PENUTUP
- **5.1 Kesimpulan**
- **5.2 Saran**
