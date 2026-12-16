# ATURAN PENULISAN BAB IV: HASIL DAN PEMBAHASAN

> **Acuan Utama:** [MASTER_OUTLINE.md](../01_OUTLINE_DAN_ACUAN/MASTER_OUTLINE.md)

## Poin-Poin Wajib (Sub-bab 4.1 – 4.5)
1. **4.1 Hasil Pemodelan *Knowledge Graph* dari Silabus *Ground Truth*:**
   - Menampilkan jumlah *node* topik, jumlah *edge* prasyarat (`PREREQUISITE_OF`), hasil verifikasi bebas siklus (DAG), serta struktur JSON/graf yang dihasilkan sesuai silabus resmi.
   - Simpan tangkapan layar visualisasi *Knowledge Graph* di `gambar/`.
2. **4.2 Implementasi Sistem Rekomendasi *Learning Path* (Node.js & UI):**
   - Menjelaskan realisasi kode backend Node.js (`09_SISTEM_NODEJS/`) dan antarmuka pengguna (asesmen awal, visualisasi graf silabus, rute rekomendasi, serta panel *explainability*).
   - Simpan seluruh *screenshot* UI sistem di `gambar/`.
3. **4.3 Hasil Pengujian Fungsional & Validasi *Ground Truth*:**
   - Menyajikan tabel hasil *Black-Box Testing* seluruh fitur sistem (simpan log pengujian di `pendukung/`).
   - Menyajikan hasil validasi kepatuhan prasyarat (*Prerequisite Compliance* = 100% sesuai silabus *ground truth*).
4. **4.4 Analisis Performa Algoritma Dijkstra pada Berbagai Profil Mahasiswa:**
   - Menyajikan tabel dan grafik perbandingan hasil rekomendasi untuk 3 profil mahasiswa (**Pemula**, **Menengah**, **Lanjutan**) dibandingkan rute silabus linear standar (jumlah topik dilewati/dipelajari, *Path Cost*, *Concept Sequence Degree*, dan waktu eksekusi).
   - Simpan log/tabel simulasi di `pendukung/` dan grafik perbandingan di `gambar/`.
5. **4.5 Pembahasan:**
   - Menginterpretasikan hasil temuan, kelebihan pendekatan KG + Dijkstra (*deterministik, ringan, explainable*, dan patuh silabus), perbandingan dengan penelitian terdahulu (Li et al., 2026; Nurjanah & Fiqri, 2017; Hou et al., 2025; Martínez-Martínez et al., 2025), serta keterbatasan sistem.

## Daftar Jurnal yang Dirujuk pada BAB IV (`jurnal_rujukan/`)
1. `01_DijkstraKG_2026_Li_PersonalizedLearningPathDijkstraACO.pdf` — Pembanding performa rute Dijkstra dan simulasi 3 profil mahasiswa.
2. `03_KnowledgeGraph_2025_Hou_PersonalLearningPathPlanning.pdf` — Pembanding metrik *Concept Sequence Degree* dan efisiensi belajar.
3. `04_DijkstraGraph_2017_Nurjanah_AdaptiveLearningPathDomainModel.pdf` — Pembanding adaptasi rute graf silabus terhadap penguasaan mahasiswa.
4. `15_FrameworkAdoption_2025_Martinez_OnlineEducationRecommender.pdf` — Acuan pembahasan adopsi & implementasi sistem rekomendasi pada platform edukasi daring.

## Larangan Penyimpangan Topik
- **DILARANG** melaporkan hasil simulasi/angka fiktif sebelum sistem di `09_SISTEM_NODEJS/` dijalankan dan diuji secara nyata.
- **WAJIB** menyertakan pembuktian bahwa rute rekomendasi tidak pernah melanggar aturan prasyarat silabus *ground truth*.
- **DILARANG** mencantumkan metrik atau istilah dari topik lama (*PCKP*, *Knapsack*, *SKKNI*, *Algoritma Kahn*).
