# BAB 3: METODE PENELITIAN

Dokumen ini berisi panduan struktur dan isi utama yang harus ditulis pada **BAB 3 (Metode Penelitian)** dalam naskah skripsi, beserta flowchart sistem dan jurnal rujukan metode yang sudah disalin ke folder `gambar/` dan `referensi/`.

---

## Struktur & Isi Utama BAB 3

### 3.1 Alur Penelitian
- Tahapan penelitian secara sistematis: studi literatur, pengumpulan data/regulasi, analisis kebutuhan, perancangan model/sistem, implementasi, dan pengujian/evaluasi.

### 3.2 Analisis Kebutuhan & Dataset
- Kebutuhan fungsional dan non-fungsional sistem.
- Struktur data kompetensi (SKKNI), modul pembelajaran, bobot nilai/manfaat, durasi waktu, dan relasi prasyarat (*prerequisite*).

### 3.3 Perancangan Sistem (PCKP-DAG)
- Arsitektur dan alur kerja sistem rekomendasi *learning path* berbasis PCKP.
- **Gambar Pendukung:** `gambar/gambar_3_1_flowchart_sistem_pckp.png` (Flowchart sistem PCKP).

### 3.4 Metode Pengujian & Evaluasi
- Skenario pengujian algoritma optimasi (efisiensi waktu, nilai utilitas/kompetensi yang dicapai, kepatuhan terhadap prasyarat DAG) dan pengujian sistem.

---

## Gambar Pendukung (Sudah Disalin ke `BAB 3/gambar/`)
- `gambar_3_1_flowchart_sistem_pckp.png`

## Jurnal Rujukan Metode (Sudah Disalin ke `BAB 3/referensi/`)
- `01_Knapsack_2024_Gabriel_OptimasiWaktuDanSkillGap.pdf.pdf`
- `02_Knapsack_2023_Chen_OptimasiLearningPathPrasyarat.pdf.pdf`
- `03_Knapsack_2024_Daneshvaramoli_OnlineKnapsackLearning.pdf`
- `06_LSTM_2024_Wang_RekomendasiBerurutanLMS.pdf.pdf.pdf`

---

## Integrasi Aturan Prasyarat SKKNI (Kepmenaker No. 56 Tahun 2018) — Sub-bab 3.4.2

Pada **Kepmenaker No. 56 Tahun 2018** (SKKNI Pengoperasian Komputer), struktur unit kompetensi terbagi menjadi **Tingkat Dasar** (`J.63OPR00.001.2` s.d. `010.2`) dan **Tingkat Lanjut** (`011.2` s.d. `013.2`), serta unit-unit spesifik dengan **Persyaratan Kompetensi Eksplisit**. Aturan ini dimasukkan sebagai ***hard constraints* (sisi wajib pada graf DAG)** sebelum penggabungan dengan *Cosine Similarity* ($\theta = 0.55$):

| Unit Target | Nama / Kelompok Unit | Unit Prasyarat Wajib (*Hard Constraint*) |
| :--- | :--- | :--- |
| `J.63OPR00.007.2` | Unit Tingkat Dasar | `J.63OPR00.001.2` |
| `J.63OPR00.008.2` | Unit Tingkat Dasar | `J.63OPR00.001.2` |
| `J.63OPR00.009.2` | Unit Tingkat Dasar | `J.63OPR00.007.2` |
| `J.63OPR00.011.2` | Unit Tingkat Lanjut | `J.63OPR00.004.2` |
| `J.63OPR00.012.2` | Unit Tingkat Lanjut | `J.63OPR00.005.2` |
| `J.63OPR00.013.2` | Unit Tingkat Lanjut | `J.63OPR00.006.2` |
| `J.63OPR00.014.2` | Unit Spesifik | `J.63OPR00.001.2` & `J.63OPR00.002.2` |
| `J.63OPR00.015.2` | Unit Spesifik | `J.63OPR00.001.2` & `J.63OPR00.014.2` |
| `J.63OPR00.016.2` | Unit Spesifik | `J.63OPR00.001.2` & `J.63OPR00.002.2` |
| `J.63OPR00.017.1` | Unit Spesifik | `J.63OPR00.002.2` & `J.63OPR00.016.2` |

---

## Checklist Perbaikan Teknis BAB 3
- [ ] **Duplikasi Nomor Gambar:** Ubah grafik batang *Tahapan Pipeline Metodologi* (halaman 28) dari `Gambar 3.1` menjadi **`Gambar 3.2`**, lalu perbarui di Daftar Gambar (`Gambar 3.1` tetap untuk *Flowchart Alur Kerja*).
- [ ] **Penomoran Tabel:**
  - Lengkapi tabel pada **Sub-bab 3.3 (Deskripsi Dataset CRE)** agar sesuai dengan Daftar Tabel (`Tabel 3.1`).
  - Beri judul **`Tabel 3.2 Jadwal Pelaksanaan Penelitian`** pada tabel jadwal di **Sub-bab 3.6**.
- [ ] **Render Ulang Rumus (Sub-bab 3.4.2 & 3.4.3):** Perbaiki penulisan mentah `\frac{\vec{u}\cdot\vec{v}}{\|\vec{u}\|\|\vec{v}\|}` dan `w;^{pers}` menggunakan `Insert > Equation` di Word.
