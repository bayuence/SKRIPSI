# BAB III: METODOLOGI PENELITIAN

> Acuan wajib: [MASTER_OUTLINE.md](../01_OUTLINE_DAN_ACUAN/MASTER_OUTLINE.md) dan [ATURAN_BAB_3.md](./ATURAN_BAB_3.md)

## 3.1 Alur Penelitian

*(Uraikan tahapan: Studi Literatur → Analisis Silabus Ground Truth → Konstruksi Knowledge Graph → Perancangan Pembobotan & Algoritma Dijkstra → Rancang Bangun Sistem Node.js → Pengujian & Evaluasi. Sisipkan Gambar 3.1 Flowchart Alur Penelitian dari `gambar/`).*

## 3.2 Analisis Silabus sebagai *Ground Truth*

*(Jelaskan mata kuliah yang dijadikan domain `[Pilih 1 Mata Kuliah & Lampirkan RPS]`, ekstraksi daftar topik, estimasi durasi/tingkat kesulitan, serta aturan ketergantungan prasyarat wajib. Rujuk dokumen silabus dan Tabel 3.1 di `pendukung/`).*

- **Spesifikasi 3 Kelompok Data Penelitian:**
  1. **Data Struktur Materi / Silabus (*Ground Truth* KG/DAG):**
     - `id` & `name` topik materi;
     - Relasi prasyarat berarah (`PREREQUISITE_OF`, wajib bebas siklus/DAG);
     - Atribut beban topik (estimasi durasi belajar dan/atau tingkat kesulitan).
     - Catatan placeholder: `[Pilih 1 Mata Kuliah & Lampirkan RPS]`.
  2. **Data Profil Kemampuan Awal Mahasiswa (Input):**
     - Status penguasaan awal per topik dari asesmen/*pre-test* (biner: `1` = sudah dikuasai, `0` = belum dikuasai);
     - Topik target (*goal node*) yang dipilih mahasiswa.
  3. **Data Evaluasi / Validasi (untuk Bab 4):**
     - Uji validitas DAG & kepatuhan prasyarat (*black-box testing*);
     - Uji perbandingan jalur pada variasi profil (**Pemula**, **Menengah**, **Lanjutan**) berdasarkan *Path Cost* dan *Concept Sequence Degree*;
     - Rencana validasi ahli/pengguna nyata di lingkungan Program Studi Informatika.

## 3.3 Perancangan *Knowledge Graph* Silabus

*(Uraikan skema representasi graf/JSON untuk node materi dan edge `PREREQUISITE_OF`, serta algoritma validasi sifat asiklik DAG. Sisipkan Gambar 3.2 Skema Ontologi KG Silabus dari `gambar/` dan Tabel 3.2 di `pendukung/`).*

- **Alur Kerja Sistem *End-to-End* (5 Langkah Operasional):**
  1. Membangun *Knowledge Graph* (DAG) dari JSON silabus *ground truth* dan melakukan pemeriksaan bebas siklus (*cycle check*).
  2. Menerima input topik target (*goal*) dan status penguasaan awal mahasiswa ($M(v) \in \{0, 1\}$).
  3. Pembobotan dinamis (*dynamic edge weighting*): bobot *edge* masuk ke node $v$ bernilai `0` jika $v$ sudah dikuasai, dan bernilai beban topik $v$ (durasi/kesulitan) jika $v$ belum dikuasai.
  4. Penelusuran jalur menggunakan **Algoritma Dijkstra** + validasi multi-prasyarat (memastikan seluruh cabang prasyarat paralel yang belum dikuasai terpenuhi sebelum topik tujuan).
  5. Penyaringan akhir (*filter out*) seluruh node berstatus sudah dikuasai (bobot `0`) dari daftar rekomendasi belajar akhir yang ditampilkan ke mahasiswa.

- **Rancangan Skema JSON Minimal (Kontrak Data untuk `09_SISTEM_NODEJS/`):**
```json
{
  "course_meta": {
    "course_id": "[KODE_MK]",
    "course_name": "[Pilih 1 Mata Kuliah Resmi Prodi Informatika]"
  },
  "nodes": [
    {
      "id": "T01",
      "name": "Topik Dasar 1",
      "duration_minutes": 45,
      "difficulty": 1.0
    },
    {
      "id": "T02",
      "name": "Topik Lanjutan 1",
      "duration_minutes": 60,
      "difficulty": 2.0
    }
  ],
  "edges": [
    {
      "from": "T01",
      "to": "T02",
      "relation": "PREREQUISITE_OF"
    }
  ],
  "learner_profile": {
    "student_id": "3012310007",
    "target_topic": "T02",
    "mastery": {
      "T01": 1,
      "T02": 0
    }
  }
}
```

## 3.4 Perancangan Algoritma Dijkstra untuk *Learning Path*

### 3.4.1 Pemodelan Input Asesmen Awal & Target Topik
*(Jelaskan format input pemahaman awal mahasiswa dan topik tujuan).*

### 3.4.2 Formulasi Pembobotan *Edge* Dinamis
*(Tuliskan rumus pembobotan non-negatif mengacu pada Nurjanah & Fiqri, 2017 dan Li et al., 2026).*

- **Kerangka Persamaan Bobot *Edge* Non-Negatif:**
  $$w(u, v) = \begin{cases} 0, & \text{jika } M(v) = 1 \text{ (topik } v \text{ sudah dikuasai)} \\ B(v) > 0, & \text{jika } M(v) = 0 \text{ (topik } v \text{ belum dikuasai)} \end{cases}$$
  - $M(v) \in \{0, 1\}$: status penguasaan awal mahasiswa pada topik $v$.
  - $B(v) > 0$: skor beban/kesulitan/durasi topik $v$ dari silabus *ground truth*.
  - Seluruh node dengan $M(v) = 1$ disaring (*filter out*) dari daftar rekomendasi akhir.

### 3.4.3 Mekanisme Penegakan Prasyarat (*Prerequisite Checking*)
*(Jelaskan aturan penelusuran graf agar Algoritma Dijkstra tidak pernah melompati konsep dasar yang dipersyaratkan silabus ground truth. Sisipkan Gambar 3.3 Flowchart Algoritma Dijkstra).*

- **Logika Konseptual Penanganan Multi-Prasyarat DAG (Ekspansi Subgraf Leluhur):**
```text
Input : DAG G = (V, E), status penguasaan M(v) in {0, 1}, target t in V
1. Validasi G bebas siklus (DAG).
2. Ekspansi subgraf leluhur Anc(t) dari semua edge prasyarat (u -> v) menuju t.
3. Identifikasi himpunan wajib W = { v in Anc(t) U {t} | M(v) == 0 }.
4. Untuk setiap node v in W dengan prasyarat jamak (u1 -> v, u2 -> v, ...):
   - Pastikan seluruh u_i in W dijadwalkan sebelum v.
   - Jalankan Dijkstra berbobot dinamis w(u, v) pada subgraf W untuk menentukan urutan biaya minimum tervalidasi.
5. Filter out node dengan M(v) == 1 dan kembalikan urutan belajar yang 100% patuh prasyarat silabus.
```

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
