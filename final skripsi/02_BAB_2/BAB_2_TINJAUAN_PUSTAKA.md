# BAB 2: TINJAUAN PUSTAKA

Dokumen ini berisi panduan struktur dan isi utama yang harus ditulis pada **BAB 2 (Tinjauan Pustaka)** dalam naskah skripsi, beserta gambar ilustrasi dan jurnal pendukung yang sudah disalin ke folder `gambar/` dan `referensi/`.

---

## Struktur & Isi Utama BAB 2

### 2.1 Penelitian Sebelumnya (*State of the Art*)
- Rangkuman dan perbandingan penelitian terdahulu terkait:
  - Optimasi *Knapsack* untuk *learning path* dan *skill gap* (Gabriel 2024, Chen 2023, Daneshvaramoli 2024).
  - *Sequential Recommendation* & *Deep Learning* (LSTM, Graph, NCF, Reinforcement Learning, LLM).
- **Gambar Pendukung:** `gambar/gambar_2_1_komparatif_kapabilitas.png` (perbandingan kapabilitas metode-metode sebelumnya).

### 2.2 Landasan Teori
1. **Competency Gap & SKKNI:** Konsep analisis kebutuhan pelatihan (*Training Needs Analysis*) dan standar kompetensi kerja.
2. **Learning Management System (LMS) & Personalisasi Pembelajaran.**
3. **Precedence-Constrained Knapsack Problem (PCKP) & Directed Acyclic Graph (DAG):**
   - Formulasi matematis *Knapsack* dengan kendala prasyarat (*precedence constraint*).
   - **Gambar Pendukung:** `gambar/gambar_2_2_ilustrasi_pckp_dag.png` (ilustrasi graf prasyarat PCKP-DAG).
4. **Metode Pembanding / Pendukung:**
   - *Long Short-Term Memory* (LSTM) & *Session-Based Recommendation*.
   - *Neural Collaborative Filtering* (NCF), *Graph-based*, *Reinforcement Learning*, dan *Privacy-Preserving Learning Analytics*.

---

## Gambar Pendukung (Sudah Disalin ke `BAB 2/gambar/`)
- `gambar_2_1_komparatif_kapabilitas.png`
- `gambar_2_2_ilustrasi_pckp_dag.png`

## Jurnal Pendukung (Sudah Disalin ke `BAB 2/referensi/`)
- `01_Knapsack_2024_Gabriel_OptimasiWaktuDanSkillGap.pdf.pdf`
- `02_Knapsack_2023_Chen_OptimasiLearningPathPrasyarat.pdf.pdf`
- `03_Knapsack_2024_Daneshvaramoli_OnlineKnapsackLearning.pdf`
- `04_LearningPath_2024_Li_ReinforcementLearningPath.pdf.pdf`
- `05_Reinforcement_2024_Li_ReinforcementLearningPath.pdf`
- `06_LSTM_2024_Wang_RekomendasiBerurutanLMS.pdf.pdf.pdf`
- `07_LSTM_2023_Johnson_SessionBasedCourseRec.pdf`
- `08_LSTM_2022_Hou_SequenceRepresentationLearning.pdf`
- `09_Graph_2023_Zhou_BilayerGraphSequentialRec.pdf`
- `10_LLM_2025_Lin_LLMRecommenderSurvey.pdf`
- `11_NCF_2024_Mulyana_CourseRecNCF.pdf.pdf`
- `19_Privacy_2024_Khalil_PrivacyPreservingLearningAnalytics.pdf.pdf.pdf`

---

## Checklist Perbaikan Teknis BAB 2
- [ ] **Render Ulang Rumus Matematika (Gunakan `Insert > Equation` di Word):**
  - **Rumus (2.1):** Perbaiki dari `$G_{\_}\{i,j\}=\iota max(0,P\Box-E_{i})$` menjadi:
    $$G_{i,j} = \max(0, P_j - E_i)$$
  - **Persamaan (2.2) & (2.3):** Perbaiki simbol mentah `\in`, `\forall`, dan `$\backslash\{0,11\}$` menjadi notasi matematis bersih ($\in$, $\forall$, $\{0, 1\}$).
- [ ] **Rapikan Sitasi:** Hapus tanda kurung ganda `((...))` pada seluruh kutipan di BAB 2.
