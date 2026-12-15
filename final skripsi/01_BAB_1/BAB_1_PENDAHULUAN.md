# BAB 1: PENDAHULUAN

Dokumen ini berisi panduan struktur dan isi utama yang harus ditulis pada **BAB 1 (Pendahuluan)** dalam naskah skripsi, beserta daftar referensi regulasi dan jurnal pendukung yang sudah disalin ke folder `referensi/`.

---

## Struktur & Isi Utama BAB 1

### 1.1 Latar Belakang
- **Konteks & Urgensi Masalah:** Kebutuhan peningkatan kompetensi tenaga kerja/peserta didik berdasarkan standar kompetensi (SKKNI) dan adanya *competency gap* (kesenjangan kompetensi).
- **Keterbatasan Sistem Saat Ini:** Learning Management System (LMS) konvensional umumnya belum memberikan rekomendasi *learning path* yang terpersonalisasi dengan mempertimbangkan batasan waktu, prasyarat materi (*prerequisite*), dan *skill gap* individu.
- **Solusi yang Diusulkan:** Pendekatan optimasi *Precedence-Constrained Knapsack Problem* (PCKP) berbasis *Directed Acyclic Graph* (DAG) / *Sequential Recommendation* untuk menyusun jalur pembelajaran optimal.

### 1.2 Rumusan Masalah
1. Bagaimana mengidentifikasi dan memetakan *competency gap* berdasarkan standar kompetensi (SKKNI)?
2. Bagaimana merancang model optimasi rekomendasi *learning path* dengan kendala prasyarat dan waktu menggunakan pendekatan PCKP?
3. Bagaimana mengukur kinerja/efektivitas sistem rekomendasi yang dibangun?

### 1.3 Tujuan Penelitian
- Menjawab setiap poin pada Rumusan Masalah secara spesifik dan terukur.

### 1.4 Batasan Masalah
- Ruang lingkup dataset/objek penelitian, standar kompetensi yang digunakan (SKKNI / Permenaker), serta batasan algoritma/metode yang diimplementasikan.

### 1.5 Manfaat Penelitian
- **Manfaat Teoritis:** Kontribusi pada bidang *Educational Data Mining*, *Recommender System*, dan optimasi kombinatorial (PCKP).
- **Manfaat Praktis:** Membantu pengguna/LMS menentukan jalur belajar yang efisien sesuai kebutuhan kompetensi dan waktu.

---

## Referensi Pendukung (Sudah Disalin ke `BAB 1/referensi/`)
- **Regulasi:**
  - `PERATURAN MENTERI KETENAGAKERJAAN.pdf`
  - `permenaker-3-2016-tata-cara-penetapan-skkni.pdf`
- **Jurnal Competency Gap & LMS Review:**
  - `13_CompetencyGap_2022_Kuswanto_TrainingNeedAnalysis.pdf.pdf`
  - `14_CompetencyGap_2025_Astria_TrainingNeedsAnalysisModel.pdf.pdf.pdf`
  - `15_CompetencyGap_2026_Handi_IntegratedCompetencySystem.pdf.pdf.pdf`
  - `16_LMSReview_2024_AlDhanhani_ReviewPersonalisasiLMS.pdf`
  - `18_CompetencyGap_2026_Rofahiyah_CompetencyGapNeeds.pdf.pdf.pdf`

---

## Checklist Perbaikan Teknis BAB 1
- [ ] **Perbaiki Judul Sub-bab 1.4:** Ubah `1.4 Batasan Masalah S` menjadi **`1.4 Manfaat Penelitian`** (karena isinya adalah `1.4.1 Manfaat Teoritis` dan `1.4.2 Manfaat Praktis`), agar tidak ganda dengan `1.5 Batasan Masalah`.
- [ ] **Rapikan Sitasi:** Hapus tanda kurung ganda pada sitasi, misalnya `((Astria dkk., 2025; Handi & Gustomo, 2026)` atau `((Tzafilkou, 2022; Handayani, 2026)` menjadi satu kurung `(...)`.
