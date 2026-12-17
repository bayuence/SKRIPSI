# ATURAN PENULISAN BAB I: PENDAHULUAN

> **Acuan Utama:** [MASTER_OUTLINE.md](../01_OUTLINE_DAN_ACUAN/MASTER_OUTLINE.md)

## Poin-Poin Wajib (Sub-bab 1.1 – 1.5)
1. **1.1 Latar Belakang:**
   - Menjelaskan tantangan **mahasiswa** dalam pembelajaran mandiri (*self-paced learning*) yang berisiko memicu *cognitive overload* dan *learning trek* (kebingungan menentukan langkah belajar berikutnya).
   - Menjelaskan keterbatasan penyajian silabus statis (*one-size-fits-all*) yang belum menyesuaikan tingkat pemahaman awal masing-masing mahasiswa.
   - Menjelaskan solusi integrasi **Knowledge Graph** (memodelkan silabus *ground truth* beserta bobot dan relasi prasyarat secara eksplisit) dan **Algoritma Dijkstra** (pencarian rute belajar terpendek yang deterministik, ringan, dan *explainable*).
2. **1.2 Rumusan Masalah (3 Pertanyaan Wajib):**
   1. Bagaimana merepresentasikan struktur silabus mata kuliah sebagai *ground truth* ke dalam bentuk *Knowledge Graph* beserta relasi prasyarat dan bobot materinya?
   2. Bagaimana menerapkan Algoritma Dijkstra di atas *Knowledge Graph* silabus untuk menghasilkan rekomendasi jalur belajar (*learning path*) yang optimal dan sesuai kebutuhan mahasiswa?
   3. Bagaimana tingkat kesesuaian jalur rekomendasi yang dihasilkan terhadap *ground truth* silabus serta kelayakan fungsional sistem yang dibangun?
3. **1.3 Batasan Masalah:**
   - Subjek pengguna adalah **mahasiswa** pada platform pembelajaran mandiri (*self-paced learning*).
   - Domain materi menggunakan silabus mata kuliah tertentu sebagai *ground truth*.
   - Sistem berperan sebagai alat bantu rekomendasi rute belajar (**bukan pengganti silabus/kurikulum resmi**).
   - Implementasi berbasis web menggunakan **Node.js**.
4. **1.4 Tujuan Penelitian:**
   - Menjawab ketiga rumusan masalah: memodelkan silabus *ground truth* ke *Knowledge Graph*, mengimplementasikan Algoritma Dijkstra untuk *learning path* personal mahasiswa, serta menguji validitas kepatuhan prasyarat terhadap *ground truth* silabus dan kelayakan sistem.
5. **1.5 Manfaat Penelitian:**
   - **Manfaat Teoretis:** Penerapan kombinasi *Knowledge Graph* dan Algoritma Dijkstra yang *explainable* dan ringan pada rekomendasi pembelajaran.
   - **Manfaat Praktis:** Membantu navigasi belajar mandiri mahasiswa sesuai kemampuan awal masing-masing.

## Daftar Jurnal yang Dirujuk pada BAB I (`jurnal_rujukan/`)
1. `01_DijkstraKG_2026_Li_PersonalizedLearningPathDijkstraACO.pdf` — Li, Sukkamart, & Pimdee (2026): urgensi personalisasi *learning path* dan kombinasi KG + Dijkstra; **catatan wajib:** jurnal ini menggunakan *Dijkstra-Seeded ACO* pada simulasi sintetik (bukan Dijkstra tunggal dan bukan data mahasiswa nyata).
2. `02_KnowledgeGraph_2026_Li_SurveyLearningPathKG.pdf` — Li, Li, & Gao (2026 Survey): masalah *getting lost in the learning maze*, keterbatasan *one-size-fits-all*, dan pentingnya *explainability* KG.
3. `03_KnowledgeGraph_2025_Hou_PersonalLearningPathPlanning.pdf` — Hou et al. (2025): fenomena *learning trek* dan *cognitive overload* pada pembelajaran daring mandiri.
4. `11_RecommenderReview_2021_Urdaneta_EducationRecommenderSurvey.pdf` — Urdaneta-Ponte et al. (2021): gunakan **hanya** untuk data tren & dominasi riset *recommender system* pendidikan bagi mahasiswa di perguruan tinggi (59,18% pendidikan formal, 78% mahasiswa) — **jangan** digunakan untuk klaim *one-size-fits-all* maupun silabus sebagai *ground truth*.

## Larangan Penyimpangan Topik
- **ATURAN WAJIB DOSEN PEMBIMBING:**
  - Sistem **TIDAK menggantikan silabus**; silabus perkuliahan resmi wajib diposisikan sebagai **Ground Truth**.
  - Subjek pengguna wajib **mahasiswa** pada platform pembelajaran mandiri (*self-paced learning*), bukan pegawai perusahaan.
- **DILARANG** menyebut topik/metode lama (*PCKP*, *Knapsack*, *SKKNI*, *Kepmenaker*, *Algoritma Kahn*, *pelatihan pegawai*, atau *profil kepribadian*).
