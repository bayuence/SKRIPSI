# ABSTRAK & ABSTRACT

## ABSTRAK

**RANCANG BANGUN SISTEM REKOMENDASI LEARNING PATH BERBASIS KNOWLEDGE GRAPH MENGGUNAKAN ALGORITMA DIJKSTRA PADA PLATFORM PEMBELAJARAN MANDIRI**

Nama : Bayu Nurcahyo  
NIM : 3012310007  
Dosen Pembimbing : Ruktin Handayani, S.Kom., M.Kom., MCE

*(Draf 200–250 kata — perbarui bagian hasil dengan angka aktual setelah pengujian Bab 4 selesai)*

Pembelajaran mandiri (*self-paced learning*) pada platform daring memberikan fleksibilitas bagi mahasiswa, namun penyajian silabus yang statis dan seragam (*one-size-fits-all*) tanpa mempertimbangkan pemahaman awal mahasiswa sering memicu *cognitive overload* serta kebingungan menentukan urutan belajar (*learning trek*). Penelitian ini bertujuan merancang dan membangun sistem rekomendasi *learning path* yang terpersonalisasi tanpa menggantikan silabus perkuliahan resmi, melainkan menjadikan silabus mata kuliah sebagai *ground truth*. Metode yang diterapkan memodelkan struktur topik, bobot materi, dan relasi prasyarat wajib pada silabus ke dalam bentuk *Knowledge Graph* berarah asiklik (*Directed Acyclic Graph*), kemudian menerapkan Algoritma Dijkstra dengan pembobotan *edge* dinamis berdasarkan hasil asesmen pemahaman awal mahasiswa untuk menemukan jalur belajar terpendek menuju topik target tanpa melanggar aturan prasyarat. Sistem diimplementasikan sebagai aplikasi web berbasis Node.js dengan fitur asesmen awal, visualisasi graf silabus, rute belajar rekomendasi, serta penjelasan alasan pemilihan jalur (*explainability*). Hasil pengujian direncanakan untuk memvalidasi kelayakan fungsional melalui *Black-Box Testing*, memastikan kepatuhan penuh terhadap aturan prasyarat *ground truth* silabus, serta membandingkan efisiensi *path cost* pada profil mahasiswa Pemula, Menengah, dan Lanjutan terhadap rute silabus linear standar.

**Kata Kunci:** Algoritma Dijkstra, *Ground Truth*, *Knowledge Graph*, *Learning Path*, Pembelajaran Mandiri.

---

## ABSTRACT

**DESIGN AND IMPLEMENTATION OF KNOWLEDGE GRAPH-BASED LEARNING PATH RECOMMENDATION SYSTEM USING DIJKSTRA ALGORITHM ON SELF-PACED LEARNING PLATFORM**

Name : Bayu Nurcahyo  
Student Identity Number : 3012310007  
Thesis Advisor : Ruktin Handayani, S.Kom., M.Kom., MCE

*(Draft 200–250 words — update result figures after Chapter 4 evaluation is completed)*

Self-paced learning platforms offer flexibility for university students, yet static and uniform syllabus delivery (*one-size-fits-all*) without accounting for individual prior knowledge often leads to cognitive overload and disorientation (*learning trek*). This research aims to design and implement a personalized learning path recommendation system that preserves the official course syllabus as the *ground truth* rather than replacing it. The proposed method models syllabus topics, learning weights, and mandatory prerequisite dependencies into a Directed Acyclic *Knowledge Graph*, and applies Dijkstra's Algorithm with dynamic edge weights derived from each student's initial mastery assessment to determine the optimal shortest learning path to a target topic while strictly enforcing prerequisite constraints. The system is built as a Node.js web application featuring diagnostic pre-assessment, syllabus graph visualization, recommended learning paths, and path explainability. Evaluation covers Black-Box functional testing, prerequisite compliance validation against the syllabus ground truth, and path-cost efficiency comparisons across Beginner, Intermediate, and Advanced student profiles against a standard linear syllabus.

**Keywords:** Dijkstra Algorithm, Ground Truth, Knowledge Graph, Learning Path, Self-Paced Learning.
