# ATURAN PENULISAN BAB III: METODOLOGI PENELITIAN

> **Acuan Utama:** [MASTER_OUTLINE.md](../01_OUTLINE_DAN_ACUAN/MASTER_OUTLINE.md)

## Poin-Poin Wajib (Sub-bab 3.1 – 3.6)
1. **3.1 Alur Penelitian:**
   - Menggambarkan tahapan sistematis: **Studi Literatur → Analisis Silabus (*Ground Truth*) → Konstruksi *Knowledge Graph* → Perancangan Pembobotan & Algoritma Dijkstra → Rancang Bangun Sistem (Node.js) → Pengujian & Evaluasi**.
   - Sertakan *flowchart* alur penelitian di folder `gambar/`.
2. **3.2 Analisis Silabus sebagai *Ground Truth*:**
   - Ekstraksi daftar topik mata kuliah resmi, estimasi durasi/bobot tingkat kesulitan, serta aturan ketergantungan prasyarat wajib.
   - Simpan dokumen/tabel silabus *ground truth* pada folder `pendukung/`.
3. **3.3 Perancangan *Knowledge Graph* Silabus:**
   - Spesifikasi skema JSON/Graph untuk *node* topik materi (ID, judul, level, bobot kesulitan/durasi) dan *edge* relasi prasyarat (`PREREQUISITE_OF`).
   - Validasi sifat asiklik (*acyclic* / DAG) agar graf silabus tidak memiliki siklus (*cycle*).
   - Sertakan skema ontologi KG silabus di folder `gambar/` dan tabel pemetaan *node* & *edge* di `pendukung/`.
4. **3.4 Perancangan Algoritma Dijkstra untuk *Learning Path*:**
   - Pemodelan input asesmen pemahaman awal mahasiswa dan topik target.
   - Formulasi fungsi pembobotan *edge* dinamis: topik yang sudah dikuasai diberi bobot *edge* $= 0$ agar tidak membebani perhitungan jalur biaya minimum pada Algoritma Dijkstra, lalu *node* yang sudah dikuasai disaring (*filter out*) dari daftar rekomendasi belajar akhir yang ditampilkan ke mahasiswa; topik yang belum dikuasai diberi bobot kesulitan penuh.
   - Mekanisme penegakan prasyarat (*prerequisite checking*) agar Dijkstra tidak melompati konsep dasar yang menjadi syarat wajib pada silabus *ground truth*.
   - **Spesifikasi Wajib Rancangan Algoritma Bab 3:** Bab 3 wajib mendefinisikan secara eksplisit: (a) persamaan matematis bobot *edge* non-negatif, dan (b) mekanisme penanganan multi-prasyarat (*multi-prerequisite checking*) pada DAG agar seluruh cabang prasyarat wajib terpenuhi sebelum topik tujuan dipelajari.
   - Sertakan *flowchart* Algoritma Dijkstra di folder `gambar/`.
5. **3.5 Perancangan Sistem (Node.js & UI):**
   - **Backend (`09_SISTEM_NODEJS/`):** Mesin pembaca graf JSON, validasi DAG, perhitungan bobot dinamis, dan implementasi Algoritma Dijkstra.
   - **Frontend (UI Pembelajaran Mandiri):** Halaman asesmen awal mahasiswa, visualisasi *Knowledge Graph* silabus, tampilan rute rekomendasi *learning path*, serta fitur *explainability* (alasan pemilihan tiap node/jalur).
   - Sertakan arsitektur sistem Node.js dan *wireframe* UI di folder `gambar/`.
6. **3.6 Skenario Pengujian & Evaluasi:**
   - ***Black-Box Testing*** untuk kelayakan fungsional seluruh fitur sistem.
   - **Pengujian Validitas *Ground Truth*** untuk memastikan 100% rute rekomendasi mematuhi prasyarat silabus resmi.
   - **Simulasi Perbandingan 3 Profil Mahasiswa** (**Pemula**, **Menengah**, **Lanjutan**) terhadap rute silabus linear standar berdasarkan metrik *Path Cost* dan *Concept Sequence Degree* / *Prerequisite Compliance*.
   - Simpan tabel skenario uji di `pendukung/`.

## Daftar Jurnal yang Dirujuk pada BAB III (`jurnal_rujukan/`)
1. `01_DijkstraKG_2026_Li_PersonalizedLearningPathDijkstraACO.pdf` — Rujukan Metode Utama 1 (integrasi KG + Dijkstra + kendala prasyarat + simulasi 3 profil).
2. `04_DijkstraGraph_2017_Nurjanah_AdaptiveLearningPathDomainModel.pdf` — Rujukan Metode Utama 2 (pemodelan graf domain silabus + modifikasi bobot Dijkstra berbasis penguasaan mahasiswa).
3. `03_KnowledgeGraph_2025_Hou_PersonalLearningPathPlanning.pdf` — Rujukan desain ontologi KG & metrik *Concept Sequence Degree*.
4. `09_KnowledgeGraph_2024_Li_CourseKGEducationalPrecisionTeaching.pdf` — Rujukan konstruksi *CourseKG* langsung dari informasi silabus mata kuliah.

## Larangan Penyimpangan Topik
- **ATURAN WAJIB DOSEN PEMBIMBING:**
  - Silabus mata kuliah adalah **Ground Truth**; sistem **dilarang** mengubah, menghapus, atau mengarang prasyarat di luar silabus resmi.
  - Wajib menggunakan **Algoritma Dijkstra** pada *Knowledge Graph* silabus untuk mahasiswa.
- **DILARANG** menggunakan *Knapsack/PCKP*, *PuLP/CBC*, *Algoritma Kahn* sebagai metode utama pengganti Dijkstra, *SKKNI*, atau *dataset karyawan/CRE*.
