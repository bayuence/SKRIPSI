# ATURAN PENULISAN BAB II: TINJAUAN PUSTAKA

> **Acuan Utama:** [MASTER_OUTLINE.md](../01_OUTLINE_DAN_ACUAN/MASTER_OUTLINE.md)

## Poin-Poin Wajib (Sub-bab 2.1 – 2.5)
1. **2.1 Penelitian Terdahulu:**
   - Wajib menyertakan **Tabel Matriks Pemetaan 15 Jurnal Referensi** (2 jurnal metode rujukan utama + 13 jurnal pendukung 2021–2026) yang disimpan salinan pendukungnya di `pendukung/`.
   - Wajib menyertakan **Narasi Sintesis & *Research Gap*** yang menyoroti: tingginya kompleksitas komputasi metode metaheuristik (ACO/GA/RL) serta ketergantungan pada dataset interaksi masif dibandingkan pendekatan rute deterministik berbasis *Knowledge Graph* silabus + **Algoritma Dijkstra** yang ringan dan *explainable*.
2. **2.2 Pembelajaran Mandiri & *Personalized Learning Path*:**
   - Membahas konsep *self-paced learning*, fenomena *cognitive overload* dan *learning trek* pada mahasiswa, serta posisi krusial **silabus sebagai *ground truth***.
3. **2.3 *Knowledge Graph* dan Pemodelan Silabus:**
   - Definisi formal *Knowledge Graph* ($KG = \{(h, r, t)\}$) dan *Directed Acyclic Graph* (DAG).
   - Pemetaan topik silabus menjadi *node* (simpul) dan relasi prasyarat (`PREREQUISITE_OF`) menjadi *edge* (sisi berarah).
   - Sertakan diagram ilustrasi di `gambar/`.
4. **2.4 Algoritma Dijkstra:**
   - Konsep *Single-Source Shortest Path* pada graf berbobot non-negatif.
   - Formulasi pembobotan *edge* dinamis berdasarkan profil pemahaman awal mahasiswa: topik yang sudah dikuasai diberi bobot *edge* $= 0$ agar tidak membebani perhitungan jalur biaya minimum pada Algoritma Dijkstra, lalu *node* yang sudah dikuasai disaring (*filter out*) dari daftar rekomendasi belajar akhir yang ditampilkan ke mahasiswa (sedangkan topik yang belum dikuasai diberi bobot penuh).
   - Sertakan ilustrasi alur Dijkstra di `gambar/`.
5. **2.5 Evaluasi Kualitas Jalur Belajar:**
   - Pengukuran kesesuaian urutan rekomendasi terhadap *ground truth* silabus (*Concept Sequence Degree* / *Prerequisite Compliance*) dan efisiensi rute (*Path Cost*).

## Daftar Jurnal yang Dirujuk pada BAB II (`jurnal_rujukan/` — Seluruh 15 PDF)
- **2 Jurnal Metode Rujukan Utama:**
  1. `01_DijkstraKG_2026_Li_PersonalizedLearningPathDijkstraACO.pdf` (Li et al., 2026)
  2. `04_DijkstraGraph_2017_Nurjanah_AdaptiveLearningPathDomainModel.pdf` (Nurjanah & Fiqri, 2017)
- **13 Jurnal Pendukung (2021–2026):**
  3. `02_KnowledgeGraph_2026_Li_SurveyLearningPathKG.pdf` (Li et al., 2026 Survey)
  4. `03_KnowledgeGraph_2025_Hou_PersonalLearningPathPlanning.pdf` (Hou et al., 2025)
  5. `05_KnowledgeGraph_2022_Troussas_PathBasedRecommenderKG.pdf` (Troussas & Krouska, 2023)
  6. `06_KnowledgeGraph_2024_Zhu_ExplainableRecommendationsKG.pdf` (Zhu et al., 2024)
  7. `07_KnowledgeGraph_2025_Vultureanu_ExplainableRecommenderKG.pdf` (Vultureanu-Albişi et al., 2025)
  8. `08_KnowledgeGraph_2024_Xiao_CrossCourseLearningPathPlanning.pdf` (Xiao et al., 2024)
  9. `09_KnowledgeGraph_2024_Li_CourseKGEducationalPrecisionTeaching.pdf` (Li et al., 2024 CourseKG)
  10. `10_SemanticWeb_2022_Agarwal_KnowledgeBasedRecommenderMOOCs.pdf` (Agarwal et al., 2022)
  11. `11_RecommenderReview_2021_Urdaneta_EducationRecommenderSurvey.pdf` (Urdaneta-Ponte et al., 2021)
  12. `12_LearningPath_2023_Ma_MultiAlgorithmLearningPath.pdf` (Ma et al., 2023)
  13. `13_CognitiveDiagnosis_2022_Jiang_DataDrivenLearningPathMOOC.pdf` (Jiang et al., 2022)
  14. `14_EvolutionaryACO_2023_Li_SaltatoryEvolutionACOPath.pdf` (Li et al., 2023)
  15. `15_FrameworkAdoption_2025_Martinez_OnlineEducationRecommender.pdf` (Martínez-Martínez et al., 2025)

## Larangan Penyimpangan Topik
- **DILARANG** membahas teori topik lama (*0-1 Knapsack*, *PCKP*, *SKKNI*, *Algoritma Kahn*, atau *Employee Competency Gap*).
- **WAJIB** menjaga posisi metode penelitian ini: **Knowledge Graph berbasis silabus *ground truth* + Algoritma Dijkstra** (bukan *Black-Box Deep Learning* atau metaheuristik murni).
