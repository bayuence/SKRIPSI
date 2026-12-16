# BAB III: METODOLOGI PENELITIAN

> Acuan wajib: [MASTER_OUTLINE.md](../01_OUTLINE_DAN_ACUAN/MASTER_OUTLINE.md) dan [ATURAN_BAB_3.md](./ATURAN_BAB_3.md)

## 3.1 Alur Penelitian

*(Uraikan tahapan: Studi Literatur → Analisis Silabus Ground Truth → Konstruksi Knowledge Graph → Perancangan Pembobotan & Algoritma Dijkstra → Rancang Bangun Sistem Node.js → Pengujian & Evaluasi. Sisipkan Gambar 3.1 Flowchart Alur Penelitian dari `gambar/`).*

## 3.2 Analisis Silabus sebagai *Ground Truth*

*(Jelaskan mata kuliah yang dijadikan domain, ekstraksi daftar topik, estimasi durasi/tingkat kesulitan, serta aturan ketergantungan prasyarat wajib. Rujuk dokumen silabus dan Tabel 3.1 di `pendukung/`).*

## 3.3 Perancangan *Knowledge Graph* Silabus

*(Uraikan skema representasi graf/JSON untuk node materi dan edge `PREREQUISITE_OF`, serta algoritma validasi sifat asiklik DAG. Sisipkan Gambar 3.2 Skema Ontologi KG Silabus dari `gambar/` dan Tabel 3.2 di `pendukung/`).*

## 3.4 Perancangan Algoritma Dijkstra untuk *Learning Path*

### 3.4.1 Pemodelan Input Asesmen Awal & Target Topik
*(Jelaskan format input pemahaman awal mahasiswa dan topik tujuan).*

### 3.4.2 Formulasi Pembobotan *Edge* Dinamis
*(Tuliskan rumus pembobotan non-negatif: bobot minimal/nol untuk materi yang sudah dikuasai dan bobot penuh untuk materi yang belum dikuasai, mengacu pada Nurjanah & Fiqri, 2017 dan Li et al., 2026).*

### 3.4.3 Mekanisme Penegakan Prasyarat (*Prerequisite Checking*)
*(Jelaskan aturan penelusuran graf agar Algoritma Dijkstra tidak pernah melompati konsep dasar yang dipersyaratkan silabus ground truth. Sisipkan Gambar 3.3 Flowchart Algoritma Dijkstra).*

## 3.5 Perancangan Sistem

### 3.5.1 Arsitektur Backend (Node.js)
*(Jelaskan modul pembaca KG silabus, mesin perhitungan Dijkstra, dan API endpoint pada `09_SISTEM_NODEJS/`. Sisipkan Gambar 3.4 Arsitektur Sistem Node.js).*

### 3.5.2 Perancangan Antarmuka (UI Pembelajaran Mandiri)
*(Jelaskan rancangan halaman asesmen awal, visualisasi graf silabus, tampilan rute rekomendasi, dan penjelasan alasan pemilihan jalur / explainability. Sisipkan Gambar 3.5 Wireframe UI).*

## 3.6 Skenario Pengujian & Evaluasi

*(Uraikan rancangan:*
1. ***Black-Box Testing*** *untuk seluruh fungsi sistem.*
2. ***Validasi Ground Truth*** *(100% kepatuhan urutan prasyarat terhadap silabus resmi).*
3. ***Simulasi 3 Profil Mahasiswa*** *(Pemula, Menengah, Lanjutan) dibandingkan terhadap rute silabus linear standar. Simpan skenario di `pendukung/`).*
