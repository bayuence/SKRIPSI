# BAB I: PENDAHULUAN

> Acuan wajib: [MASTER_OUTLINE.md](../01_OUTLINE_DAN_ACUAN/MASTER_OUTLINE.md) dan [ATURAN_BAB_1.md](./ATURAN_BAB_1.md)

## 1.1 Latar Belakang

*(Tuliskan narasi sesuai poin 1.1 pada `ATURAN_BAB_1.md`:)*
- Paragraf 1: Konteks pembelajaran mandiri (*self-paced learning*) bagi mahasiswa dan munculnya tantangan *cognitive overload* serta *learning trek* / disorientasi belajar (rujuk Hou et al., 2025; Li, Li, & Gao, 2026 Survey; serta data tren dan dominasi riset *recommender system* pendidikan formal/universitas 59,18% dan sasaran mahasiswa 78% pada Urdaneta-Ponte et al., 2021).
- Paragraf 2: Keterbatasan penyajian silabus statis (*one-size-fits-all*) yang belum mempertimbangkan perbedaan pemahaman awal tiap mahasiswa (rujuk Nurjanah & Fiqri, 2017; Li, Li, & Gao, 2026 Survey), serta urgensi mempertahankan silabus resmi sebagai **ground truth** sesuai aturan pembimbing.
- Paragraf 3: Solusi yang diusulkan — pemodelan silabus *ground truth* ke dalam **Knowledge Graph** beserta relasi prasyarat dan bobot materi, dipadukan dengan **Algoritma Dijkstra** murni yang deterministik, ringan, dan *explainable* pada aplikasi web Node.js (berbeda dari Li, Sukkamart, & Pimdee, 2026 yang menggunakan *Dijkstra-Seeded ACO* pada simulasi sintetik).

## 1.2 Rumusan Masalah

1. Bagaimana merepresentasikan struktur silabus mata kuliah sebagai *ground truth* ke dalam bentuk *Knowledge Graph* beserta relasi prasyarat dan bobot materinya?
2. Bagaimana menerapkan Algoritma Dijkstra di atas *Knowledge Graph* silabus untuk menghasilkan rekomendasi jalur belajar (*learning path*) yang optimal dan sesuai kebutuhan mahasiswa?
3. Bagaimana tingkat kesesuaian jalur rekomendasi yang dihasilkan terhadap *ground truth* silabus serta kelayakan fungsional sistem yang dibangun?

## 1.3 Batasan Masalah

1. Subjek pengguna sistem adalah mahasiswa pada **Program Studi Informatika** dengan studi kasus satu mata kuliah resmi di lingkungan prodi tersebut (`[Pilih 1 Mata Kuliah Resmi Prodi Informatika]`) dalam skenario pembelajaran mandiri (*self-paced learning*).
2. Domain materi pembelajaran menggunakan silabus resmi mata kuliah terpilih (`[Pilih 1 Mata Kuliah Resmi Prodi Informatika]`) yang ditetapkan sebagai *ground truth*.
3. Sistem berperan sebagai alat bantu rekomendasi rute belajar dan **tidak menggantikan silabus atau kurikulum perkuliahan resmi**.
4. Sistem dibangun berbasis web menggunakan **Node.js**.

## 1.4 Tujuan Penelitian

1. Memodelkan struktur silabus mata kuliah (*ground truth*), bobot materi, dan relasi prasyarat ke dalam bentuk *Knowledge Graph*.
2. Mengimplementasikan Algoritma Dijkstra di atas *Knowledge Graph* silabus untuk menghasilkan rekomendasi *learning path* yang personal sesuai pemahaman awal mahasiswa.
3. Menguji tingkat kesesuaian dan kepatuhan jalur rekomendasi terhadap prasyarat *ground truth* silabus serta kelayakan fungsional sistem berbasis Node.js.

## 1.5 Manfaat Penelitian

### 1.5.1 Manfaat Teoretis
*(Penerapan integrasi Knowledge Graph silabus dan Algoritma Dijkstra yang deterministik, ringan, dan explainable dalam bidang sistem rekomendasi pembelajaran).*

### 1.5.2 Manfaat Praktis
*(Membantu navigasi belajar mandiri mahasiswa agar lebih terarah sesuai kemampuan awal masing-masing tanpa melanggar urutan prasyarat silabus resmi).*
