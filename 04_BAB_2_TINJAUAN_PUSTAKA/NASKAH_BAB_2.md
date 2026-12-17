# BAB II: TINJAUAN PUSTAKA

> Acuan wajib: [MASTER_OUTLINE.md](../01_OUTLINE_DAN_ACUAN/MASTER_OUTLINE.md) dan [ATURAN_BAB_2.md](./ATURAN_BAB_2.md)

## 2.1 Penelitian Terdahulu

*(Sajikan Tabel 2.1 Matriks Pemetaan 15 Jurnal Referensi — file pendukung dapat disimpan di `pendukung/` — diikuti narasi Sintesis & Research Gap).*

### Tabel 2.1 Matriks Pemetaan Penelitian Terdahulu
| No | Penulis (Tahun) | Kategori | Metode Utama | Peran terhadap Penelitian |
| :--- | :--- | :--- | :--- | :--- |
| 1 | Li et al. (2026) | Metode Utama 1 | Knowledge Graph + Dijkstra-Seeded ACO | Acuan utama integrasi KG dan Dijkstra dengan kendala prasyarat |
| 2 | Nurjanah & Fiqri (2017) | Metode Utama 2 | Graf Domain Silabus + Modifikasi Dijkstra | Acuan utama pemodelan silabus mata kuliah sebagai graf & bobot dinamis Dijkstra |
| 3 | Li et al. (2026 Survey) | Pendukung | Systematic Survey KG Learning Path | Landasan taksonomi metode, *explainability*, dan tantangan skalabilitas |
| 4 | Hou et al. (2025) | Pendukung | KG-PLPPM & *Concept Sequence Degree* | Konsep *cognitive overload*, *learning trek*, dan metrik urutan konsep |
| 5 | Troussas & Krouska (2023) | Pendukung | *Path-Based Recommender* KG | Rujukan *explainability* berbasis jalur graf pada e-learning |
| 6 | Zhu et al. (2024) | Pendukung | *GCLTE* (*Graph Contrastive Learning* + *Transformer Encoder–Decoder*) pada dataset ulasan umum | Hanya sebagai rujukan konsep *explainability/reason generation*, bukan metode *Knowledge Graph* |
| 7 | Vultureanu-Albişi et al. (2025) | Pendukung | KG + RL & *Knowledge Distillation* | Pembanding kompleksitas model *reinforcement learning* pada KG |
| 8 | Xiao et al. (2024) | Pendukung | *Cross-Course Learning Path* KG | Pembanding perencanaan jalur lintas mata kuliah |
| 9 | Li et al. (2024 CourseKG) | Pendukung | *CourseKG* | Rujukan konstruksi *Knowledge Graph* berbasis informasi silabus mata kuliah |
| 10 | Agarwal et al. (2022) | Pendukung | *Semantic Web Rules* (MOOCs) | Pembanding aturan semantik dalam rekomendasi pembelajaran |
| 11 | Urdaneta-Ponte et al. (2021) | Pendukung | *Systematic Review* Sistem Rekomendasi | Konteks sistem rekomendasi di bidang pendidikan |
| 12 | Ma et al. (2023) | Pendukung | *Multi-Algorithm Learning Path* | Pembanding pendekatan gabungan multi-algoritma |
| 13 | Jiang et al. (2022) | Pendukung | *Cognitive Diagnosis* & Path Planning | Pembanding pemodelan diagnosis penguasaan materi mahasiswa |
| 14 | Li et al. (2023) | Pendukung | *Saltatory Evolution ACO* | Pembanding kelemahan konvergensi dan kompleksitas metaheuristik ACO |
| 15 | Martínez-Martínez et al. (2025) | Pendukung | *Framework Adoption* di Edukasi Daring | Acuan kerangka implementasi & adopsi sistem pada platform daring |

### Sintesis dan *Research Gap*
*(Bandingkan kerumitan metaheuristik ACO/RL dan ketergantungan dataset interaksi masif dengan keunggulan rute deterministik berbasis graf silabus + Algoritma Dijkstra yang ringan dan explainable).*

## 2.2 Pembelajaran Mandiri & *Personalized Learning Path*

*(Uraikan konsep self-paced learning bagi mahasiswa, masalah cognitive overload & learning trek, serta peran silabus resmi sebagai ground truth yang tidak digantikan oleh sistem).*

## 2.3 *Knowledge Graph* dan Pemodelan Silabus

*(Uraikan definisi Knowledge Graph, struktur Directed Acyclic Graph (DAG), serta pemetaan topik silabus menjadi node dan relasi prasyarat `PREREQUISITE_OF` menjadi edge. Sisipkan ilustrasi dari folder `gambar/`).*

## 2.4 Algoritma Dijkstra

*(Uraikan konsep Single-Source Shortest Path pada graf berbobot non-negatif dan formulasi pembobotan edge dinamis berdasarkan pemahaman awal mahasiswa. Sisipkan ilustrasi dari folder `gambar/`).*

## 2.5 Evaluasi Kualitas Jalur Belajar

*(Uraikan metrik evaluasi kesesuaian urutan rekomendasi terhadap ground truth silabus — seperti Concept Sequence Degree / Prerequisite Compliance — serta efisiensi rute berupa Path Cost).*
