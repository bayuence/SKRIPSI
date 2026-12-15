# ============================================================
# BUILD_SKRIPSI.PS1
# Script PowerShell untuk membuat SKRIPSI.docx lengkap
# via Microsoft Word COM Object (Office 16)
# ============================================================

$outputPath = "C:\Users\ence\Desktop\SKRIPSI\SKRIPSI_FINAL.docx"

# -- Helpers --------------------------------------------------
function AddHeading($doc, $text, $level) {
    $p = $doc.Paragraphs.Add()
    $p.Style = $doc.Styles("Heading $level")
    $p.Range.Text = $text
    $p.Range.InsertParagraphAfter()
}

function AddPara($doc, $text, [bool]$justified=$true) {
    $p = $doc.Paragraphs.Add()
    $p.Style = $doc.Styles("Normal")
    $p.Range.Text = $text
    if ($justified) { $p.Alignment = 3 } # wdAlignParagraphJustify
    $p.Range.InsertParagraphAfter()
}

function AddEmptyLine($doc) {
    $p = $doc.Paragraphs.Add()
    $p.Range.Text = ""
    $p.Range.InsertParagraphAfter()
}

function AddPageBreak($doc) {
    $r = $doc.Paragraphs.Add().Range
    $r.InsertBreak(7) # wdPageBreak
}

# ============================================================
Write-Host "Membuat dokumen Word..."
$word = New-Object -ComObject Word.Application
$word.Visible = $false
$doc = $word.Documents.Add()

# ============================================================
# PENGATURAN HALAMAN: A4, margin 4-3-3-3 cm (skripsi UISI)
# ============================================================
$sec = $doc.Sections(1)
$sec.PageSetup.PaperSize       = 9      # wdPaperA4
$sec.PageSetup.LeftMargin      = $word.CentimetersToPoints(4)
$sec.PageSetup.RightMargin     = $word.CentimetersToPoints(3)
$sec.PageSetup.TopMargin       = $word.CentimetersToPoints(3)
$sec.PageSetup.BottomMargin    = $word.CentimetersToPoints(3)

# Normal style: Times New Roman 12, 1.5 spasi
$normalStyle = $doc.Styles("Normal")
$normalStyle.Font.Name = "Times New Roman"
$normalStyle.Font.Size = 12
$normalStyle.ParagraphFormat.LineSpacingRule = 1   # wdLineSpaceAtLeast
$normalStyle.ParagraphFormat.LineSpacing = $word.CentimetersToPoints(0.75)
$normalStyle.ParagraphFormat.SpaceAfter = 6

# Heading styles
foreach ($h in @(1,2,3)) {
    $hs = $doc.Styles("Heading $h")
    $hs.Font.Name = "Times New Roman"
    $hs.Font.Bold = $true
    $hs.Font.Color = 0  # black
    switch ($h) {
        1 { $hs.Font.Size = 14; $hs.ParagraphFormat.Alignment = 1 } # centered
        2 { $hs.Font.Size = 13; $hs.ParagraphFormat.Alignment = 0 }
        3 { $hs.Font.Size = 12; $hs.ParagraphFormat.Alignment = 0 }
    }
}

# ============================================================
# HALAMAN JUDUL
# ============================================================
$r = $doc.Range()
$r.Collapse(1)

$pJudul = $doc.Paragraphs.Add(); $pJudul.Alignment = 1
$pJudul.Range.Text = "SKRIPSI"
$pJudul.Range.Font.Name = "Times New Roman"; $pJudul.Range.Font.Size = 14; $pJudul.Range.Font.Bold = $true
$pJudul.Range.InsertParagraphAfter()

AddEmptyLine $doc
$pTitle = $doc.Paragraphs.Add(); $pTitle.Alignment = 1
$pTitle.Range.Text = "OPTIMASI PERSONALISASI LEARNING PATH PENGEMBANGAN KOMPETENSI PEGAWAI BERBASIS COMPETENCY GAP DAN PROFIL KEPRIBADIAN MENGGUNAKAN PRECEDENCE CONSTRAINED KNAPSACK PROBLEM (PCKP)"
$pTitle.Range.Font.Name = "Times New Roman"; $pTitle.Range.Font.Size = 14; $pTitle.Range.Font.Bold = $true
$pTitle.Range.InsertParagraphAfter()

AddEmptyLine $doc; AddEmptyLine $doc
$pSub = $doc.Paragraphs.Add(); $pSub.Alignment = 1
$pSub.Range.Text = "Diajukan Untuk Memenuhi Salah Satu Syarat Memperoleh Gelar Sarjana Komputer (S.Kom)`nPada Program Studi S-1 Departemen Informatika`nUniversitas Internasional Semen Indonesia"
$pSub.Range.Font.Name = "Times New Roman"; $pSub.Range.Font.Size = 12
$pSub.Range.InsertParagraphAfter()

AddEmptyLine $doc; AddEmptyLine $doc
$pOleh = $doc.Paragraphs.Add(); $pOleh.Alignment = 1
$pOleh.Range.Text = "Oleh:`nBAYU NURCAHYO`nNIM. 3012310007"
$pOleh.Range.Font.Name = "Times New Roman"; $pOleh.Range.Font.Size = 12; $pOleh.Range.Font.Bold = $true
$pOleh.Range.InsertParagraphAfter()

AddEmptyLine $doc; AddEmptyLine $doc
$pUniv = $doc.Paragraphs.Add(); $pUniv.Alignment = 1
$pUniv.Range.Text = "PROGRAM STUDI S-1 DEPARTEMEN INFORMATIKA`nUNIVERSITAS INTERNASIONAL SEMEN INDONESIA (UISI)`nGRESIK`n2026/2027"
$pUniv.Range.Font.Name = "Times New Roman"; $pUniv.Range.Font.Size = 12; $pUniv.Range.Font.Bold = $true
$pUniv.Range.InsertParagraphAfter()

AddPageBreak $doc

# ============================================================
# ABSTRAK (INDONESIA)
# ============================================================
AddHeading $doc "ABSTRAK" 1
AddPara $doc "Peningkatan kompetensi pegawai secara sistematis merupakan kunci daya saing organisasi di era transformasi digital. Namun, program pelatihan konvensional pada banyak organisasi masih bersifat seragam, sehingga tidak mampu mengakomodasi keragaman kebutuhan pengembangan tiap individu secara optimal. Penelitian ini mengusulkan kerangka learning path personal yang mengintegrasikan tiga dimensi kritis: competency gap (selisih antara kompetensi aktual dan kompetensi yang disyaratkan jabatan), profil kepribadian pegawai sebagai faktor moderasi, serta urutan prasyarat antar-modul pelatihan. Optimasi pemilihan modul dilakukan dengan Precedence Constrained Knapsack Problem (PCKP), yakni varian Knapsack 0-1 yang diperluas dengan kendala urutan prasyarat berbentuk Directed Acyclic Graph (DAG), sehingga alur belajar yang dihasilkan sekaligus memaksimalkan penutupan gap terbesar dan mematuhi logika kurikulum. Data interaksi karyawan dengan platform LMS bersumber dari repositori dataset yang dikembangkan oleh Handayani (2026) di Universitas Internasional Semen Indonesia, mencakup catatan kursus 4.553 sampel temporal yang telah dianonimkan. Eksperimen dilakukan menggunakan tiga metrik utama: Prerequisite Hit Rate (HR_prereq), Precedence Violation Rate (PVR), dan Normalized Discounted Cumulative Gain (NDCG@K). Hasil awal menunjukkan bahwa pendekatan PCKP mampu menghasilkan alur belajar bebas pelanggaran urutan (target PVR = 0%) dengan cakupan gap yang terukur. Penelitian ini diharapkan memberikan kontribusi pada pengembangan sistem rekomendasi kursus berbasis optimasi kombinatorial di lingkungan LMS perusahaan."

AddEmptyLine $doc
$pKW = $doc.Paragraphs.Add()
$pKW.Range.Text = "Kata Kunci: Learning Path, Competency Gap, Knapsack Problem, PCKP, Profil Kepribadian, Sistem Rekomendasi Kursus, LMS"
$pKW.Range.Font.Italic = $true
$pKW.Range.InsertParagraphAfter()

AddPageBreak $doc

# ============================================================
# ABSTRACT (ENGLISH)
# ============================================================
AddHeading $doc "ABSTRACT" 1
AddPara $doc "Systematic employee competency development is a key driver of organizational competitiveness in the digital transformation era. However, conventional training programs in many organizations remain standardized and fail to optimally accommodate the diverse developmental needs of individual employees. This study proposes a personalized learning path framework that integrates three critical dimensions: competency gap (the difference between an employee's actual competency and the competency required by their position), personality profile as a moderating factor, and prerequisite ordering among training modules. Module selection optimization is performed using the Precedence Constrained Knapsack Problem (PCKP), a variant of the 0-1 Knapsack Problem extended with prerequisite-ordering constraints modeled as a Directed Acyclic Graph (DAG), ensuring that the generated learning path simultaneously maximizes closure of the largest gaps and adheres to curriculum logic. Employee-LMS interaction data are sourced from the dataset repository developed by Handayani (2026) at Universitas Internasional Semen Indonesia, covering 4,553 anonymized temporal course-interaction records. Experiments employ three primary metrics: Prerequisite Hit Rate (HR_prereq), Precedence Violation Rate (PVR), and Normalized Discounted Cumulative Gain (NDCG@K). Preliminary results indicate that the PCKP approach can generate learning paths free from ordering violations (target PVR = 0%) with measurable gap coverage."

AddEmptyLine $doc
$pKWe = $doc.Paragraphs.Add()
$pKWe.Range.Text = "Keywords: Learning Path, Competency Gap, Knapsack Problem, PCKP, Personality Profile, Course Recommendation System, LMS"
$pKWe.Range.Font.Italic = $true
$pKWe.Range.InsertParagraphAfter()

AddPageBreak $doc

# ============================================================
# BAB 1 - PENDAHULUAN
# ============================================================
AddHeading $doc "BAB 1" 1
AddHeading $doc "PENDAHULUAN" 1

AddHeading $doc "1.1 Latar Belakang" 2
AddPara $doc "Percepatan transformasi digital di berbagai sektor industri telah mengubah lanskap kompetensi yang dibutuhkan tenaga kerja secara fundamental. Organisasi yang sebelumnya dapat bertahan dengan modal kompetensi statis kini dituntut untuk secara aktif dan berkelanjutan memperbarui kapabilitas sumber daya manusianya agar tetap relevan terhadap perubahan teknologi, regulasi, dan dinamika pasar. World Economic Forum (2025) memperkirakan bahwa lebih dari separuh pekerja global akan membutuhkan pelatihan ulang (reskilling) atau peningkatan keterampilan (upskilling) yang signifikan pada pertengahan dekade ini, sebagai konsekuensi langsung dari adopsi otomatisasi dan kecerdasan buatan di tempat kerja."
AddPara $doc "Dalam konteks pengembangan sumber daya manusia (SDM) perusahaan, Learning Management System (LMS) telah menjadi infrastruktur strategis yang memungkinkan penyampaian program pelatihan secara digital, terukur, dan skalabel. LMS tidak hanya berfungsi sebagai repositori konten, melainkan juga sebagai ekosistem pembelajaran yang merekam interaksi, perkembangan, dan pencapaian tiap pegawai secara granular. Namun, ketersediaan data interaksi yang berlimpah ini paradoksnya belum dimanfaatkan secara optimal: sebagian besar organisasi masih menetapkan jalur pelatihan (learning path) secara seragam berdasarkan kategori jabatan, tanpa mempertimbangkan kedalaman gap kompetensi individual maupun preferensi belajar masing-masing pegawai (Dhananjaya et al., 2024)."
AddPara $doc "Kesenjangan antara potensi data yang tersedia dan praktik pengelolaan pelatihan yang berjalan ini menciptakan beberapa persoalan nyata. Pertama, pegawai dengan gap kompetensi tinggi di area kritis justru bisa mendapatkan rekomendasi modul yang tidak relevan atau terlalu mudah, sehingga waktu dan anggaran pelatihan tidak tepat sasaran. Kedua, kurikulum pelatihan yang terstruktur secara prasyarat — di mana modul lanjutan mensyaratkan penguasaan modul dasar — tidak dipatuhi secara konsisten. Ketiga, perbedaan kepribadian antar-pegawai yang memengaruhi gaya, kecepatan, dan preferensi belajar individu sama sekali tidak diakomodasi dalam desain jalur pelatihan konvensional (Astria et al., 2026; Handi & Gustomo, 2026)."
AddPara $doc "Analisis kesenjangan kompetensi (Competency Gap Analysis) telah lama diakui sebagai instrumen diagnosis SDM yang sahih. Kuswanto (2022) menunjukkan bahwa pemetaan gap antara kompetensi aktual dan kompetensi yang disyaratkan jabatan memungkinkan organisasi menyusun prioritas program pelatihan yang tepat sasaran. Senada dengan itu, Astria et al. (2026) menemukan bahwa perusahaan yang menerapkan analisis gap secara sistematis mampu merancang rekomendasi pelatihan yang jauh lebih relevan. Handi dan Gustomo (2026) secara lebih lanjut menekankan bahwa sistem pengembangan berbasis kompetensi yang terintegrasi merupakan syarat mutlak bagi organisasi yang menginginkan peningkatan kapabilitas teknis yang terukur."
AddPara $doc "Di sisi lain, perkembangan sistem rekomendasi berbasis machine learning telah membuka kemungkinan baru untuk personalisasi jalur belajar secara otomatis. Neural Collaborative Filtering (NCF) yang dikembangkan oleh Mulyana dan Rumaisa (2024) mendemonstrasikan bahwa interaksi pengguna-kursus dapat dimodelkan secara efektif menggunakan deep learning. Sistem berbasis Long Short-Term Memory (LSTM) yang diusulkan oleh Wang et al. (2024) mampu menangkap preferensi belajar jangka pendek dan jangka panjang secara bersamaan. Namun, pendekatan berbasis machine learning murni ini memiliki kelemahan mendasar: rekomendasi yang dihasilkan tidak menjamin kepatuhan terhadap urutan prasyarat kurikulum, dan secara inheren tidak berorientasi pada penutupan gap kompetensi yang teridentifikasi."
AddPara $doc "Di sinilah pendekatan berbasis optimasi kombinatorial menawarkan nilai tambah yang distingtif. Knapsack Problem adalah paradigma optimasi klasik yang menemukan subset item terbaik dari sejumlah kandidat dengan memperhatikan kapasitas dan nilai tiap item (Gabriel et al., 2024; Daneshvaramoli et al., 2024). Penelitian ini menggunakan Precedence Constrained Knapsack Problem (PCKP), yakni ekstensi Knapsack 0-1 dengan kendala precedence berbentuk Directed Acyclic Graph (DAG), yang memastikan bahwa modul prasyarat selalu terpilih dan diurutkan sebelum modul lanjutan dalam jalur belajar yang dihasilkan (Chen et al., 2023)."
AddPara $doc "Penelitian ini secara spesifik menggunakan dataset interaksi karyawan-kursus yang dikembangkan oleh Handayani (2026) di Universitas Internasional Semen Indonesia. Dataset ini merupakan ekspor sistem LMS yang telah dianonimkan (pseudonymized), mencakup catatan interaksi temporal 4.553 sampel dengan metrik evaluasi offline yang telah terverifikasi: Hit@10 sebesar 92,73%, MRR@10 sebesar 70,11%, dan NDCG@10 sebesar 75,52% pada model LSTM Attention dasar."
AddPara $doc "Bertolak dari paparan di atas, dapat diidentifikasi dua celah penelitian utama (research gap): (1) minimnya studi yang mengintegrasikan analisis competency gap secara eksplisit ke dalam mekanisme optimasi pemilihan modul pelatihan, dan (2) belum adanya pendekatan yang secara bersamaan memperhatikan gap kompetensi, profil kepribadian pegawai, dan kendala urutan prasyarat dalam menghasilkan learning path yang personal, optimal, dan valid secara kurikuler."

AddHeading $doc "1.2 Rumusan Masalah" 2
AddPara $doc "Berdasarkan latar belakang yang telah diuraikan, rumusan masalah yang menjadi fokus penelitian ini adalah sebagai berikut:"
AddPara $doc "1. Bagaimana cara memodelkan persoalan pemilihan modul pelatihan yang mempertimbangkan besar competency gap, profil kepribadian pegawai, dan urutan prasyarat antar-modul sebagai sebuah Precedence Constrained Knapsack Problem (PCKP)?`n2. Bagaimana mengintegrasikan data interaksi karyawan-kursus dari dataset LMS untuk menginisialisasi parameter model, termasuk skor gap, bobot profil kepribadian, dan struktur DAG prasyarat?`n3. Seberapa efektif pendekatan PCKP dalam menghasilkan learning path yang bebas pelanggaran urutan prasyarat (Precedence Violation Rate = 0%) dan memiliki relevansi gap yang terukur dibandingkan pendekatan baseline?"

AddHeading $doc "1.3 Tujuan Penelitian" 2
AddPara $doc "Penelitian ini bertujuan untuk:"
AddPara $doc "1. Merancang formulasi matematis PCKP yang mengintegrasikan tiga dimensi personalisasi — competency gap, profil kepribadian, dan kendala prasyarat DAG — dalam satu kerangka optimasi terpadu.`n2. Membangun pipeline pengolahan data dari dataset LMS Handayani (2026) untuk mengekstrak parameter model PCKP secara otomatis.`n3. Mengevaluasi kinerja model PCKP menggunakan metrik HR_prereq, PVR, dan NDCG@K, serta membandingkannya dengan model rekomendasi baseline berbasis collaborative filtering dan LSTM."

AddHeading $doc "1.4 Manfaat Penelitian" 2
AddHeading $doc "1.4.1 Manfaat Teoritis" 3
AddPara $doc "1. Formulasi PCKP untuk Learning Path: Mengembangkan formulasi Integer Linear Programming (ILP) baru yang menggabungkan competency gap sebagai fungsi nilai dan struktur DAG prasyarat sebagai kendala, memperluas kajian PCKP ke domain e-learning perusahaan.`n2. Integrasi Profil Kepribadian: Menghadirkan mekanisme pembobotan berbasis profil kepribadian (Big Five/MBTI) ke dalam fungsi objektif Knapsack.`n3. Kerangka Evaluasi Terintegrasi: Menyusun seperangkat metrik evaluasi yang menggabungkan relevansi gap (NDCG@K), validitas prasyarat (PVR), dan akurasi urutan (HR_prereq) secara simultan."
AddHeading $doc "1.4.2 Manfaat Praktis" 3
AddPara $doc "1. Bagi Organisasi: Menyediakan sistem rekomendasi learning path yang dapat diterapkan pada LMS yang sudah ada, mengoptimalkan alokasi anggaran pelatihan ke area kompetensi dengan gap terbesar.`n2. Bagi Pegawai: Memungkinkan setiap pegawai mendapatkan rencana pelatihan yang disesuaikan dengan kebutuhan pribadinya, disusun dalam urutan yang logis dan mudah diikuti.`n3. Bagi Pengembang LMS: Menawarkan kerangka integrasi antara modul analitik kompetensi dan mesin rekomendasi berbasis optimasi, yang dapat diimplementasikan sebagai plugin pada platform LMS seperti Moodle.`n4. Bagi Peneliti: Menyediakan benchmark dataset dan kode implementasi terbuka yang dapat direplikasi oleh komunitas riset."

AddHeading $doc "1.5 Batasan Penelitian" 2
AddPara $doc "1. Dataset yang digunakan terbatas pada dataset interaksi karyawan-kursus yang disediakan oleh Handayani (2026) melalui repositori GitHub course-recommender.`n2. Model profil kepribadian mengacu pada dimensi yang dapat diekstraksi dari metadata pegawai yang tersedia, tanpa melibatkan tes psikometri baru.`n3. Pendekatan optimasi dibatasi pada solver ILP deterministik dan Dynamic Programming untuk PCKP berukuran sedang; pendekatan metaheuristik tidak dibahas.`n4. Evaluasi kinerja dilakukan secara offline menggunakan data historis; deployment pada LMS live berada di luar cakupan.`n5. Penelitian ini tidak mencakup pengembangan antarmuka pengguna (UI/UX) secara penuh."

AddHeading $doc "1.6 Sistematika Penulisan" 2
AddPara $doc "BAB 1 Pendahuluan — Menyajikan latar belakang, rumusan masalah, tujuan, manfaat, dan batasan penelitian secara komprehensif."
AddPara $doc "BAB 2 Tinjauan Pustaka — Menguraikan landasan teori meliputi pengembangan kompetensi pegawai, analisis gap kompetensi, profil kepribadian, sistem rekomendasi kursus (CF, LSTM, NCF), Knapsack Problem dan PCKP, serta kajian literatur penelitian terdahulu."
AddPara $doc "BAB 3 Metodologi Penelitian — Menjelaskan alur kerja penelitian secara rinci, mulai akuisisi data, pemodelan PCKP, implementasi solver, integrasi profil kepribadian, hingga desain pengujian."
AddPara $doc "BAB 4 Hasil dan Pembahasan — Menyajikan hasil eksperimen, analisis kinerja model PCKP, perbandingan dengan baseline, dan diskusi implikasi temuan."
AddPara $doc "BAB 5 Kesimpulan dan Saran — Merangkum temuan utama dan memberikan rekomendasi untuk penelitian selanjutnya."

AddPageBreak $doc

# ============================================================
# BAB 2 - TINJAUAN PUSTAKA
# ============================================================
AddHeading $doc "BAB 2" 1
AddHeading $doc "TINJAUAN PUSTAKA" 1

AddHeading $doc "2.1 Pengembangan Kompetensi Pegawai dalam Konteks Organisasi Modern" 2
AddHeading $doc "2.1.1 Konsep Kompetensi dan Urgensinya" 3
AddPara $doc "Kompetensi dalam konteks SDM organisasi merujuk pada kombinasi pengetahuan (knowledge), keterampilan (skills), dan sikap (attitudes) yang diperlukan untuk melaksanakan suatu pekerjaan secara efektif pada standar kinerja tertentu. Spencer dan Spencer (1993, dalam Kuswanto, 2022) mendefinisikan kompetensi sebagai karakteristik dasar seseorang yang secara kausal berkorelasi dengan kinerja efektif atau superior dalam suatu pekerjaan atau situasi. Definisi ini membedakan antara kompetensi threshold (yang diperlukan untuk kinerja rata-rata) dan kompetensi differentiating (yang membedakan kinerja unggul dari kinerja rata-rata)."
AddPara $doc "Dalam ekosistem kerja kontemporer, relevansi kompetensi individu memiliki tenggat waktu yang semakin pendek. Handi dan Gustomo (2026) mencatat bahwa pada sektor industri pertambangan, pegawai dengan peran teknis mengalami rata-rata competency decay yang signifikan dalam rentang tiga hingga lima tahun jika tidak mendapatkan program pembaruan kompetensi yang terstruktur. Hal ini menunjukkan bahwa pengelolaan kompetensi bukan lagi aktivitas satu kali, melainkan proses siklus yang berkelanjutan (continuous competency management)."

AddHeading $doc "2.1.2 Analisis Kebutuhan Pelatihan (Training Needs Analysis)" 3
AddPara $doc "Training Needs Analysis (TNA) merupakan pendekatan metodologis untuk mengidentifikasi dan memprioritaskan kebutuhan pengembangan kompetensi secara sistematis sebelum merancang intervensi pelatihan. Model TNA klasik McGehee dan Thayer (1961, dalam Rofahiyah & Ulya, 2026) beroperasi pada tiga level analisis:"
AddPara $doc "1. Analisis Organisasi (Organizational Analysis): Mengidentifikasi tujuan strategis organisasi, kondisi sistem kerja, dan kesiapan dukungan pengembangan SDM di tingkat organisasional.`n2. Analisis Tugas (Task Analysis): Memetakan tugas, tanggung jawab, dan standar kinerja yang dipersyaratkan untuk setiap jabatan, menghasilkan profil kompetensi ideal.`n3. Analisis Individu (Person Analysis): Menilai kompetensi aktual yang dimiliki setiap pegawai. Perbedaan antara kompetensi yang disyaratkan dan kompetensi aktual menghasilkan gap kompetensi sebagai basis prioritas pelatihan."
AddPara $doc "Kuswanto (2022) mengaplikasikan kerangka TNA dalam studi kasus pengembangan SDM perbankan syariah di Indonesia, dan menemukan bahwa sebagian besar pegawai cabang menunjukkan gap negatif terhadap target kompetensi. Astria et al. (2026) mengembangkan model TNA inovatif yang mengintegrasikan Organizational Analysis, Task Analysis, Person Analysis, dan Competency Gap Analysis ke dalam satu urutan operasional terpadu untuk perusahaan manufaktur."

AddHeading $doc "2.1.3 Competency Gap Analysis sebagai Fondasi Personalisasi Pelatihan" 3
AddPara $doc "Competency Gap Analysis (CGA) secara teknis didefinisikan sebagai proses komputasi selisih antara level kompetensi yang disyaratkan (required competency level) dan level kompetensi aktual yang dimiliki pegawai (actual competency level) untuk setiap dimensi kompetensi yang relevan. Formulasi matematisnya:"
AddPara $doc "                              Gap_i = R_i - A_i"
AddPara $doc "Di mana R_i adalah level kompetensi yang disyaratkan pada dimensi kompetensi ke-i, dan A_i adalah level kompetensi aktual. Gap positif menunjukkan defisiensi kompetensi yang memerlukan intervensi pengembangan."
AddPara $doc "Handi dan Gustomo (2026) dalam studi mereka terhadap 221 pegawai Technical Service Engineering (TSE) di PT Cipta Kridatama menemukan rata-rata technical job capability score sebesar 51%, jauh di bawah target organisasi sebesar 70%, menghasilkan gap agregat sekitar 19 persentase poin. Temuan ini secara langsung mengimplikasikan bahwa respons pengembangan yang seragam tidak mungkin secara efektif menutup gap yang terdistribusi secara heterogen. Rofahiyah dan Ulya (2026) memperluas perspektif CGA ke lingkungan non-korporat dengan mengaplikasikannya pada organisasi kemahasiswaan."

AddHeading $doc "2.2 Learning Management System dan Personalisasi Rekomendasi Kursus" 2
AddHeading $doc "2.2.1 Peran LMS dalam Ekosistem Pengembangan SDM" 3
AddPara $doc "Learning Management System (LMS) adalah platform perangkat lunak yang dirancang untuk mengadministrasikan, mendokumentasikan, melacak, melaporkan, dan menyampaikan program pendidikan dan pelatihan. Dalam konteks pengembangan SDM korporat, LMS berfungsi sebagai tulang punggung ekosistem pembelajaran digital yang memungkinkan manajemen pelatihan terpusat dan pengumpulan data interaksi pembelajaran secara granular."
AddPara $doc "Dhananjaya et al. (2024) melakukan tinjauan sistematis terhadap implementasi 60 artikel sistem rekomendasi berbasis e-learning dari database IEEE, Springer, ACM, dan Scopus. Tinjauan ini menemukan bahwa potensi data kaya LMS sebagian besar masih belum dimanfaatkan untuk personalisasi rekomendasi — mayoritas LMS masih menggunakan mekanisme penugasan kursus berbasis jabatan yang seragam."
AddPara $doc "Dataset LMS yang dikembangkan oleh Handayani (2026) merupakan contoh konkret dari kekayaan data interaksi yang dapat dihasilkan oleh sistem LMS korporat. Dataset ini mencakup 4.553 sampel temporal interaksi karyawan-kursus yang telah dianonimkan, dengan evaluasi offline model LSTM Attention dasar: Hit@10 = 92,73%, MRR@10 = 70,11%, NDCG@10 = 75,52%, Coverage@10 = 100%."

AddHeading $doc "2.2.2 Sistem Rekomendasi Kursus: Pendekatan dan Perkembangannya" 3
AddPara $doc "a) Collaborative Filtering (CF): Pendekatan rekomendasi paling awal yang mengidentifikasi pengguna dengan pola interaksi serupa (user-based CF) atau item yang sering diinteraksikan bersama (item-based CF). Meskipun efektif, CF tradisional menderita masalah cold start dan data sparsity (Mulyana & Rumaisa, 2024)."
AddPara $doc "b) Neural Collaborative Filtering (NCF): Mulyana dan Rumaisa (2024) mengusulkan sistem rekomendasi kursus online berbasis NCF yang mengintegrasikan matrix factorization dengan multi-layer perceptron (MLP) untuk menangkap interaksi pengguna-kursus yang bersifat non-linear. He et al. (2017, dalam Mulyana & Rumaisa, 2024) menunjukkan peningkatan Hit Ratio hingga 7,7% dan NDCG hingga 11,0% dibandingkan matrix factorization terbaik."
AddPara $doc "c) LSTM dan Model Berbasis Sekuens: Wang et al. (2024) mengembangkan sistem rekomendasi berbasis Bidirectional LSTM (BiLSTM) yang mengakomodasi dua komponen preferensi belajar: (1) minat jangka panjang yang relatif stabil, dan (2) minat jangka pendek yang mencerminkan preferensi kontekstual dalam sesi belajar terkini. Sistem mereka mencapai akurasi rata-rata 0,9978 dengan nilai loss 0,0051. Hou et al. (2022) mengusulkan UniSRec (Universal Sequence Representation Learning) yang memanfaatkan teks deskripsi item untuk representasi lintas domain."
AddPara $doc "d) Graph-based Sequential Recommendation: Zhou et al. (2024) mengusulkan Dynamic Bi-layer Graph Learning (DBIG) yang merepresentasikan hubungan antara item, konteks, dan pengguna melalui struktur graf berlapis, menggunakan BERT untuk memahami perilaku pengguna secara bidireksional."
AddPara $doc "e) Model Berbasis LLM: Lin et al. (2025) melakukan survei komprehensif terhadap pemanfaatan Large Language Models (LLM) dalam sistem rekomendasi, mengidentifikasi tiga paradigma: LLM sebagai encoder untuk representasi semantik, sebagai ranker, dan sebagai pipeline end-to-end."
AddPara $doc "f) Privasi dalam Sistem Rekomendasi: Khalil et al. (2024) menyoroti dimensi privasi data interaksi belajar yang mengandung informasi sensitif tentang perkembangan kompetensi individual."

AddHeading $doc "2.3 Knapsack Problem dan Variannya" 2
AddHeading $doc "2.3.1 Knapsack Problem Klasik" 3
AddPara $doc "Knapsack Problem (KP) adalah salah satu persoalan optimasi kombinatorial yang paling banyak dipelajari dalam ilmu komputer. Formulasi 0-1 Knapsack Problem (0-1 KP) klasik: Diberikan n item, masing-masing dengan nilai v_i > 0 dan bobot w_i > 0, serta kapasitas knapsack W > 0, tentukan subset item S yang memaksimalkan total nilai Sum(v_i) dengan kendala Sum(w_i) <= W, dan x_i dalam {0,1}. KP termasuk kelas NP-hard, namun dapat diselesaikan menggunakan Dynamic Programming dengan kompleksitas O(nW) (Gabriel et al., 2024)."

AddHeading $doc "2.3.2 Varian-Varian Knapsack Problem" 3
AddPara $doc "Berbagai varian KP telah dikembangkan untuk mengakomodasi kompleksitas dunia nyata: (a) Multiple Knapsack Problem (MKP) — mengoptimalkan penempatan item ke beberapa knapsack; (b) Bounded Knapsack Problem (BKP) — memperbolehkan setiap item diambil hingga batas maksimal tertentu; (c) Multi-dimensional Knapsack Problem (MDKP) — memperluas kendala kapasitas ke multiple dimensi; (d) Online Knapsack Problem: Daneshvaramoli et al. (2024) mengembangkan varian online di mana item tiba secara sekuensial; (e) Knapsack dengan Kendala Skill Gap: Gabriel et al. (2024) mengintegrasikan optimasi waktu dan skill gap ke dalam formulasi Knapsack untuk konteks penjadwalan proyek."

AddHeading $doc "2.3.3 Precedence Constrained Knapsack Problem (PCKP)" 3
AddPara $doc "Precedence Constrained Knapsack Problem (PCKP) adalah ekstensi 0-1 KP yang menambahkan kendala krusial: setiap item j dapat dipilih hanya jika semua predecessor-nya juga dipilih. Kendala ini direpresentasikan sebagai Directed Acyclic Graph (DAG) G = (V, E). Formulasi matematis PCKP dalam penelitian ini:"
AddPara $doc "Fungsi Objektif: Maksimalkan Z = Sigma_i (alpha * g_i + beta * p_i) * x_i"
AddPara $doc "Kendala: (1) Sigma w_i * x_i <= B  [kapasitas], (2) x_v <= x_u untuk setiap (u,v) dalam E  [prasyarat], (3) x_i dalam {0,1}  [binaritas]"
AddPara $doc "Keterangan: g_i = skor gap yang ditutup modul i; p_i = skor kesesuaian kepribadian; alpha dan beta = bobot hiperparameter (alpha+beta=1); w_i = beban waktu modul i; B = kuota kapasitas total; E = himpunan directed edges prasyarat dalam DAG."
AddPara $doc "Chen et al. (2023) menunjukkan bahwa kendala prasyarat berbentuk DAG dalam PCKP memiliki implikasi komputasional yang signifikan. Kendala x_v <= x_u bersifat linear dalam formulasi ILP, namun mempersempit feasible space secara drastis."

AddHeading $doc "2.4 Profil Kepribadian dalam Konteks Pembelajaran" 2
AddHeading $doc "2.4.1 Model-Model Kepribadian yang Relevan" 3
AddPara $doc "a) Big Five Personality Model (OCEAN): Mengidentifikasi lima dimensi kepribadian fundamental yang relatif stabil: Openness to Experience, Conscientiousness, Extraversion, Agreeableness, dan Neuroticism. Conscientiousness berkorelasi kuat dengan prestasi akademik dan motivasi belajar mandiri (self-directed learning), sementara Openness berkorelasi dengan kesenangan terhadap konten kreatif dan eksploratif."
AddPara $doc "b) MBTI (Myers-Briggs Type Indicator): Mengklasifikasikan individu ke dalam 16 tipe kepribadian berdasarkan empat dikotomi: Introversion/Extraversion (I/E), Sensing/Intuition (S/N), Thinking/Feeling (T/F), dan Judging/Perceiving (J/P). Tipe-tipe MBTI memengaruhi preferensi terhadap konten terstruktur versus eksploratif."

AddHeading $doc "2.4.2 Integrasi Kepribadian dalam Formulasi PCKP" 3
AddPara $doc "Skor kesesuaian kepribadian p_i dihitung menggunakan similaritas kosinus antara vektor profil kepribadian pegawai q = [q_1, ..., q_d] dan vektor gaya belajar modul r_i = [r_i1, ..., r_id]: p_i = (q . r_i) / (||q|| * ||r_i||). Pendekatan ini memungkinkan modul dengan gaya belajar yang sesuai profil kepribadian pegawai mendapat bobot lebih tinggi dalam proses optimasi."

AddHeading $doc "2.5 Learning Path Optimization: Kajian Penelitian Terdahulu" 2
AddPara $doc "Li et al. (2024) mengeksplorasi personalisasi learning path menggunakan Reinforcement Learning (RL) dengan model RLLP yang mempertimbangkan tujuan belajar, level pengetahuan, dan hubungan antar titik pengetahuan. Zhou et al. (2024) mengusulkan Dynamic Bi-layer Graph Learning (DBIG) untuk sequential recommendation. Chen et al. (2023) mendemonstrasikan pendekatan berbasis KP untuk learning path dengan prasyarat. Gabriel et al. (2024) mengintegrasikan optimasi waktu dan skill gap dalam formulasi Knapsack untuk penjadwalan proyek SDM."

AddHeading $doc "2.6 Pemetaan Penelitian Terdahulu" 2
AddPara $doc "Tabel 2.1 menyajikan pemetaan komparatif penelitian-penelitian terdahulu terhadap aspek-aspek kunci: metode, pertimbangan gap kompetensi, integrasi profil kepribadian, dan pemenuhan kendala prasyarat."

# -- Tabel 2.1 Pemetaan Penelitian Terdahulu --
$tableRange = $doc.Range()
$tableRange.Collapse(0)  # collapse to end
$tbl = $doc.Tables.Add($tableRange, 17, 6)
$tbl.Style = "Table Grid"
$tbl.Borders.Enable = $true

# Header
$headers = @("No", "Penulis (Tahun)", "Metode Utama", "Gap Kompetensi", "Profil Kepribadian", "Kendala Prasyarat")
for ($c = 1; $c -le 6; $c++) {
    $cell = $tbl.Cell(1, $c)
    $cell.Range.Text = $headers[$c-1]
    $cell.Range.Font.Bold = $true
    $cell.Range.Font.Name = "Times New Roman"
    $cell.Range.Font.Size = 11
    $cell.Range.ParagraphFormat.Alignment = 1
}

# Data rows
$rows = @(
    @("1","Gabriel et al. (2024)","Knapsack (ILP)","Ya","Tidak","Tidak"),
    @("2","Chen et al. (2023)","Knapsack + prerequisite","Tidak","Tidak","Ya"),
    @("3","Daneshvaramoli et al. (2024)","Online Knapsack","Tidak","Tidak","Tidak"),
    @("4","Li et al. (2024)","Reinforcement Learning","Tidak","Tidak","Parsial"),
    @("5","Mulyana & Rumaisa (2024)","NCF (Deep Learning)","Tidak","Tidak","Tidak"),
    @("6","Wang et al. (2024)","BiLSTM","Tidak","Tidak","Tidak"),
    @("7","Hou et al. (2022)","UniSRec (Pretrained)","Tidak","Tidak","Tidak"),
    @("8","Johnson et al. (2023)","Session-based Rec.","Tidak","Tidak","Tidak"),
    @("9","Zhou et al. (2024)","Bilayer Graph + BERT","Tidak","Tidak","Tidak"),
    @("10","Lin et al. (2025)","LLM Survey","Tidak","Tidak","Tidak"),
    @("11","Kuswanto (2022)","TNA & Gap Analysis","Ya","Tidak","Tidak"),
    @("12","Astria et al. (2026)","TNA Model Inovatif","Ya","Tidak","Tidak"),
    @("13","Handi & Gustomo (2026)","Competency Profiling","Ya","Tidak","Tidak"),
    @("14","Rofahiyah & Ulya (2026)","Mixed-methods TNA","Ya","Tidak","Tidak"),
    @("15","Handayani (2026)","LSTM Attention (CRE)","Tidak","Tidak","Tidak"),
    @("16","Penelitian Ini","PCKP (ILP + DAG)","Ya","Ya","Ya")
)

for ($ri = 0; $ri -lt $rows.Count; $ri++) {
    $rowData = $rows[$ri]
    for ($ci = 0; $ci -lt 6; $ci++) {
        $cell = $tbl.Cell($ri+2, $ci+1)
        $cell.Range.Text = $rowData[$ci]
        $cell.Range.Font.Name = "Times New Roman"
        $cell.Range.Font.Size = 11
        if ($ri -eq 15) { $cell.Range.Font.Bold = $true }  # highlight row penelitian ini
    }
}

$tbl.Range.InsertParagraphAfter()
AddEmptyLine $doc
$pCapTbl = $doc.Paragraphs.Add(); $pCapTbl.Alignment = 1
$pCapTbl.Range.Text = "Tabel 2.1 Pemetaan Penelitian Terdahulu"
$pCapTbl.Range.Font.Name = "Times New Roman"; $pCapTbl.Range.Font.Size = 11; $pCapTbl.Range.Font.Italic = $true
$pCapTbl.Range.InsertParagraphAfter()

AddEmptyLine $doc
AddPara $doc "Dari pemetaan pada Tabel 2.1 di atas, terlihat dengan jelas bahwa belum ada penelitian yang secara bersamaan mempertimbangkan ketiga dimensi — gap kompetensi, profil kepribadian, dan kendala prasyarat — dalam satu kerangka optimasi terpadu. Penelitian ini mengisi celah tersebut dengan mengusulkan model PCKP yang menggabungkan ketiganya secara eksplisit dalam fungsi objektif dan kendala."

AddHeading $doc "2.7 Kerangka Konseptual Penelitian" 2
AddPara $doc "Berdasarkan kajian literatur, penelitian ini membangun kerangka konseptual yang menghubungkan tiga komponen utama:"
AddPara $doc "KOMPONEN INPUT: (1) Data interaksi karyawan-kursus dari dataset LMS Handayani (2026); (2) Profil kompetensi jabatan — kompetensi yang disyaratkan; (3) Level kompetensi aktual pegawai; (4) Profil kepribadian pegawai; (5) Struktur kurikulum DAG — hubungan prasyarat antar-modul."
AddPara $doc "PROSES OPTIMASI (PCKP): (1) Komputasi gap kompetensi per dimensi → nilai modul (g_i); (2) Komputasi kesesuaian kepribadian → skor moderasi (p_i); (3) Pemilihan subset optimal S* menggunakan solver ILP/DP dengan kendala prasyarat DAG; (4) Pengurutan sekuensial L* menggunakan Topological Sort pada G[S*]."
AddPara $doc "OUTPUT: Learning path personal — urutan modul pelatihan yang optimal, valid secara prasyarat, dan disesuaikan dengan profil kepribadian pegawai."
AddPara $doc "EVALUASI: HR_prereq (keakuratan urutan prasyarat), PVR (tingkat pelanggaran — target 0%), NDCG@K (relevansi peringkat terhadap gap terbesar), Expert Judgment Validation."

AddPageBreak $doc

# ============================================================
# BAB 3 - METODOLOGI PENELITIAN
# ============================================================
AddHeading $doc "BAB 3" 1
AddHeading $doc "METODOLOGI PENELITIAN" 1

AddHeading $doc "3.1 Desain dan Alur Penelitian" 2
AddPara $doc "Penelitian ini menggunakan desain penelitian kuantitatif-komputasional dengan pendekatan design science research (DSR), di mana artefak utama yang dihasilkan adalah model algoritma PCKP beserta pipeline implementasinya. Penelitian ini terdiri dari lima fase utama yang dilaksanakan secara berurutan dengan umpan balik iteratif, sebagaimana digambarkan pada Gambar 3.1 (Diagram Alur Kerja Sistem PCKP) berikut."

# -- FLOWCHART PCKP sebagai tabel visual --
AddEmptyLine $doc
$pCapFC = $doc.Paragraphs.Add(); $pCapFC.Alignment = 1
$pCapFC.Range.Text = "Gambar 3.1 Diagram Alur Kerja Sistem PCKP (Learning Path Generation)"
$pCapFC.Range.Font.Name = "Times New Roman"; $pCapFC.Range.Font.Size = 11; $pCapFC.Range.Font.Italic = $true
$pCapFC.Range.InsertParagraphAfter()

# Flowchart sebagai tabel 1-kolom berurutan
$fcRange = $doc.Range(); $fcRange.Collapse(0)
$fcTbl = $doc.Tables.Add($fcRange, 25, 1)
$fcTbl.Borders.Enable = $false
$fcTbl.PreferredWidthType = 2  # wdPreferredWidthPercent
$fcTbl.PreferredWidth = 70

$fcSteps = @(
    @("MULAI", $true, "00B0F0"),        # blue
    @("▼", $false, "FFFFFF"),
    @("FASE 1: AKUISISI & PRAPROSES DATA`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`nInput: users.csv | courses.csv | interactions.csv | alias_map.csv`n(Dataset LMS Handayani, 2026 — 4.553 sampel temporal anonimisasi)", $true, "DAEEF3"),
    @("▼", $false, "FFFFFF"),
    @("FASE 2A: KOMPUTASI COMPETENCY GAP`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`nUntuk setiap modul i dan dimensi kompetensi k:`nGap_i  =  Sigma [ max(0, R_k – A_k) ]  untuk semua k dalam K_i", $true, "E2EFDA"),
    @("▼", $false, "FFFFFF"),
    @("FASE 2B: KOMPUTASI SKOR KEPRIBADIAN`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`nPemetaan profil kepribadian pegawai → vektor q = [q_1,...,q_d]`nPemetaan gaya belajar modul → vektor r_i = [r_i1,...,r_id]`nSkor kesesuaian: p_i = (q · r_i) / (||q|| × ||r_i||)", $true, "E2EFDA"),
    @("▼", $false, "FFFFFF"),
    @("FASE 2C: KONSTRUKSI DAG PRASYARAT G=(V,E)`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`nNode V = himpunan semua kursus`nEdge E = relasi (u,v): 'modul u wajib diselesaikan sebelum v'`nVerifikasi asiklikitas via DFS — hapus edge siklus terendah", $true, "E2EFDA"),
    @("▼", $false, "FFFFFF"),
    @("FASE 3: FORMULASI ILP PCKP`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`nMaksimalkan: Z = Sigma_i (alpha*g_i + beta*p_i) * x_i`nKendala kapasitas: Sigma w_i * x_i <= B`nKendala prasyarat: x_v <= x_u, untuk semua (u,v) dalam E`nBinaritas: x_i dalam {0,1}", $true, "FFF2CC"),
    @("▼", $false, "FFFFFF"),
    @("Apakah n <= 200 modul?", $true, "FFE699"),
    @("Ya  ↓                                                              Tidak  →", $false, "FFFFFF"),
    @("SOLVER ILP (PuLP/CBC)                             DYNAMIC PROGRAMMING`nSolusi optimal global                               Layered DP (urutan topologis)`nBatas waktu: 60 detik                               Fallback jika ILP timeout", $true, "F4B942"),
    @("▼", $false, "FFFFFF"),
    @("Output Solver: Subset Optimal S* = {m_1, m_2, ..., m_k}", $true, "FFF2CC"),
    @("▼", $false, "FFFFFF"),
    @("FASE 4: TOPOLOGICAL SORT (Algoritma Kahn)`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`nInput: Subgraf G[S*] dari hanya modul-modul terpilih`nProses: Urutkan berdasarkan relasi prasyarat (BFS queue)`nOutput: Learning Path L* = (m_1, m_2, ..., m_k) sekuensial valid", $true, "DAEEF3"),
    @("▼", $false, "FFFFFF"),
    @("FASE 5: EVALUASI & VALIDASI`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`nMetrik: HR_prereq | PVR (target 0%) | NDCG@K`nBaseline: Random | Collab.Filtering | LSTM Attention (Handayani,2026)`nExpert Judgment: Pakar kurikulum + Manajer SDM", $true, "E2EFDA"),
    @("▼", $false, "FFFFFF"),
    @("Apakah PVR = 0% dan NDCG@K > Baseline?", $true, "FFE699"),
    @("Tidak → Perbaiki parameter alpha/beta atau DAG prasyarat", $true, "FFD7D7"),
    @("Ya → SELESAI: Learning Path Optimal Dihasilkan", $true, "00B050")
)

for ($fi = 0; $fi -lt $fcSteps.Count; $fi++) {
    $cell = $fcTbl.Cell($fi+1, 1)
    $cell.Range.Text = $fcSteps[$fi][0]
    $cell.Range.Font.Name = "Courier New"
    $cell.Range.Font.Size = 9
    if ($fcSteps[$fi][1]) {
        $cell.Borders.Enable = $true
        $hex = $fcSteps[$fi][2]
        $r2 = [Convert]::ToInt32($hex.Substring(0,2),16)
        $g2 = [Convert]::ToInt32($hex.Substring(2,2),16)
        $b2 = [Convert]::ToInt32($hex.Substring(4,2),16)
        $cell.Shading.BackgroundPatternColor = $r2 + ($g2 * 256) + ($b2 * 65536)
    }
    $cell.Range.ParagraphFormat.Alignment = 1
}
$fcTbl.Range.InsertParagraphAfter()

AddEmptyLine $doc
AddPara $doc "Diagram alur di atas menggambarkan proses kerja sistem PCKP secara keseluruhan dari input data LMS hingga menghasilkan learning path yang teroptimasi. Proses dimulai dari akuisisi dataset Handayani (2026), dilanjutkan dengan tiga komputasi paralel (gap, kepribadian, DAG), kemudian dilakukan optimasi PCKP menggunakan solver ILP atau DP bergantung pada ukuran masalah, dan diakhiri dengan pengurutan topologis serta evaluasi komprehensif."

AddHeading $doc "3.2 Dataset dan Sumber Data" 2
AddHeading $doc "3.2.1 Deskripsi Dataset" 3
AddPara $doc "Dataset utama yang digunakan adalah dataset interaksi karyawan-kursus yang dikembangkan oleh Handayani (2026) sebagai bagian dari proyek Course Recommendation for Employees (CRE) di Universitas Internasional Semen Indonesia. Dataset ini bersumber dari ekspor sistem LMS korporat yang telah dianonimkan melalui prosedur salted non-reversible hashing, sehingga user_id dalam dataset tidak dapat dikaitkan kembali dengan identitas nyata pegawai."

# -- Tabel 3.1 Deskripsi Tabel Dataset --
$t31Range = $doc.Range(); $t31Range.Collapse(0)
$t31 = $doc.Tables.Add($t31Range, 6, 3)
$t31.Style = "Table Grid"
$t31.Borders.Enable = $true

$t31Headers = @("Nama Tabel", "Deskripsi", "Kolom Utama")
for ($c = 1; $c -le 3; $c++) {
    $t31.Cell(1,$c).Range.Text = $t31Headers[$c-1]
    $t31.Cell(1,$c).Range.Font.Bold = $true
    $t31.Cell(1,$c).Range.Font.Name = "Times New Roman"
    $t31.Cell(1,$c).Range.Font.Size = 11
}
$t31Rows = @(
    @("users.csv","Profil pegawai yang dianonimkan","user_id, metadata jabatan (anonimisasi)"),
    @("courses.csv","Katalog kursus yang tersedia di LMS","canonical_course_id, nama kursus, kategori kompetensi"),
    @("interactions.csv","Riwayat interaksi karyawan-kursus secara temporal","user_id, canonical_course_id, timestamp, completed, score"),
    @("course_alias_map.csv","Pemetaan antara nama kursus historis dan canonical ID","alias_name, canonical_course_id"),
    @("STATISTIK","Total sampel temporal: 4.553 interaksi","Hit@10=92.73%, MRR@10=70.11%, NDCG@10=75.52%")
)
for ($ri = 0; $ri -lt $t31Rows.Count; $ri++) {
    for ($ci = 0; $ci -lt 3; $ci++) {
        $t31.Cell($ri+2,$ci+1).Range.Text = $t31Rows[$ri][$ci]
        $t31.Cell($ri+2,$ci+1).Range.Font.Name = "Times New Roman"
        $t31.Cell($ri+2,$ci+1).Range.Font.Size = 11
    }
}
$t31.Range.InsertParagraphAfter()
$pCapT31 = $doc.Paragraphs.Add(); $pCapT31.Alignment = 1
$pCapT31.Range.Text = "Tabel 3.1 Deskripsi Tabel Dataset LMS (Handayani, 2026)"
$pCapT31.Range.Font.Name = "Times New Roman"; $pCapT31.Range.Font.Size = 11; $pCapT31.Range.Font.Italic = $true
$pCapT31.Range.InsertParagraphAfter()
AddEmptyLine $doc

AddHeading $doc "3.2.2 Demo User Representatif" 3
AddPara $doc "Repositori dataset menyediakan dua user demonstrasi yang direkomendasikan untuk sidang dan evaluasi:"
# Tabel demo users
$tuRange = $doc.Range(); $tuRange.Collapse(0)
$tu = $doc.Tables.Add($tuRange, 3, 3)
$tu.Style = "Table Grid"
$tu.Borders.Enable = $true
$tuH = @("User ID", "Nama (Deskripsi)", "Statistik Kunci")
for ($c=1;$c-le 3;$c++){$tu.Cell(1,$c).Range.Text=$tuH[$c-1];$tu.Cell(1,$c).Range.Font.Bold=$true;$tu.Cell(1,$c).Range.Font.Name="Times New Roman";$tu.Cell(1,$c).Range.Font.Size=11}
$tuD=@(
    @("002156217","Angger Eka Samekta (Demo Sidang)","10 rekaman kursus pra-target; held-out next course 'Pengoperasian Vibrating Screen' berada di peringkat pertama"),
    @("002156394","Zuhdi Muafa Fattah (Demo Learning Progress)","32 kursus terlacak, 27 selesai, penyelesaian 84.38%, skor rata-rata 74.93, 8 sertifikat")
)
for ($ri=0;$ri-lt 2;$ri++){for ($ci=0;$ci-lt 3;$ci++){$tu.Cell($ri+2,$ci+1).Range.Text=$tuD[$ri][$ci];$tu.Cell($ri+2,$ci+1).Range.Font.Name="Times New Roman";$tu.Cell($ri+2,$ci+1).Range.Font.Size=11}}
$tu.Range.InsertParagraphAfter()
$pCapTu = $doc.Paragraphs.Add(); $pCapTu.Alignment = 1
$pCapTu.Range.Text = "Tabel 3.2 User Demonstrasi Representatif pada Dataset Handayani (2026)"
$pCapTu.Range.Font.Name = "Times New Roman"; $pCapTu.Range.Font.Size = 11; $pCapTu.Range.Font.Italic = $true
$pCapTu.Range.InsertParagraphAfter()
AddEmptyLine $doc

AddHeading $doc "3.3 Prapemrosesan Data" 2
AddHeading $doc "3.3.1 Pembersihan Data" 3
AddPara $doc "Tahap pembersihan data mencakup: (1) Penanganan nilai hilang — interaksi dengan timestamp atau user_id yang hilang dihapus; interaksi dengan score hilang diisi dengan nilai estimasi berbasis rata-rata grup jabatan; (2) Penghapusan duplikat — interaksi ganda direduksi dengan menyimpan entri dengan status penyelesaian tertinggi; (3) Normalisasi skor — skor kursus dinormalisasi ke rentang [0,1] menggunakan min-max scaling; (4) Validasi hubungan referensial — memastikan setiap user_id dalam interactions.csv terdapat dalam users.csv, dan setiap canonical_course_id terdapat dalam courses.csv."

AddHeading $doc "3.3.2 Konstruksi DAG Prasyarat" 3
AddPara $doc "Directed Acyclic Graph (DAG) prasyarat G=(V,E) dikonstruksi melalui tiga langkah: Langkah 1 — Penetapan Node: setiap kursus unik menjadi satu node dalam graf. Langkah 2 — Inferensi Edge Prasyarat: directed edge (u,v) ditetapkan berdasarkan metadata eksplisit kursus atau pola sekuens historis (jika sebagian besar pegawai menyelesaikan kursus u sebelum v, edge diinferensikan dengan bobot kepercayaan proporsional frekuensi). Langkah 3 — Pemeriksaan Asiklikitas: DAG diverifikasi tidak mengandung siklus menggunakan DFS berbasis deteksi back edge."

AddHeading $doc "3.3.3 Komputasi Skor Gap Modul" 3
AddPara $doc "Skor gap yang dapat ditutup oleh modul pelatihan i dihitung sebagai: g_i = Sigma_k [ max(0, R_k - A_k) ] untuk semua k dalam K_i, di mana K_i adalah himpunan domain kompetensi yang dicakup modul i, R_k adalah level kompetensi yang disyaratkan pada domain k, dan A_k adalah level kompetensi aktual pegawai pada domain k."

AddHeading $doc "3.3.4 Komputasi Skor Kesesuaian Kepribadian" 3
AddPara $doc "Langkah 1: Profil kepribadian pegawai direpresentasikan sebagai vektor q = [q_1,...,q_d] (dimensi Big Five). Langkah 2: Setiap modul i dipetakan ke vektor gaya belajar r_i = [r_i1,...,r_id] berdasarkan karakteristik konten. Langkah 3: Skor kesesuaian: p_i = (q . r_i) / (||q|| * ||r_i||)."

AddHeading $doc "3.4 Formulasi dan Implementasi Model PCKP" 2
AddHeading $doc "3.4.1 Formulasi Lengkap Model PCKP" 3
AddPara $doc "VARIABEL KEPUTUSAN: x_i dalam {0,1} untuk semua i dalam V. (x_i=1 berarti modul i dimasukkan ke learning path; 0 jika tidak)"
AddPara $doc "FUNGSI OBJEKTIF: Maksimalkan Z = Sigma_i { (alpha * g_i) + (beta * p_i) } * x_i"
AddPara $doc "KENDALA-KENDALA:"
AddPara $doc "(1) KAPASITAS TOTAL: Sigma_i (w_i * x_i) <= B"
AddPara $doc "(2) PRASYARAT (untuk setiap edge prasyarat dalam DAG): x_v <= x_u, untuk semua (u,v) dalam E  [modul v hanya dapat dipilih jika modul u sudah dipilih]"
AddPara $doc "(3) BINARITAS: x_i dalam {0,1}, untuk semua i dalam V"
AddPara $doc "(4) TARGET GAP MINIMUM (opsional): Sigma_i (g_i * x_i) >= G_min"

# Tabel parameter
$tpRange = $doc.Range(); $tpRange.Collapse(0)
$tp = $doc.Tables.Add($tpRange, 8, 3)
$tp.Style = "Table Grid"; $tp.Borders.Enable = $true
$tpH = @("Simbol", "Keterangan", "Nilai Default")
for ($c=1;$c-le 3;$c++){$tp.Cell(1,$c).Range.Text=$tpH[$c-1];$tp.Cell(1,$c).Range.Font.Bold=$true;$tp.Cell(1,$c).Range.Font.Name="Times New Roman";$tp.Cell(1,$c).Range.Font.Size=11}
$tpD=@(
    @("alpha","Bobot komponen gap kompetensi dalam fungsi objektif","0.7 (default)"),
    @("beta","Bobot komponen kesesuaian kepribadian (alpha+beta=1)","0.3 (default)"),
    @("B","Kuota kapasitas total (jam pelatihan per kuartal)","40 jam"),
    @("w_i","Durasi modul i dalam jam","Variabel per modul"),
    @("g_i","Skor gap yang dapat ditutup modul i","Dihitung dari data"),
    @("p_i","Skor kesesuaian kepribadian untuk modul i","Dihitung dari profil"),
    @("E","Himpunan directed edges prasyarat dalam DAG","Dikonstruksi dari data")
)
for ($ri=0;$ri-lt 7;$ri++){for ($ci=0;$ci-lt 3;$ci++){$tp.Cell($ri+2,$ci+1).Range.Text=$tpD[$ri][$ci];$tp.Cell($ri+2,$ci+1).Range.Font.Name="Times New Roman";$tp.Cell($ri+2,$ci+1).Range.Font.Size=11}}
$tp.Range.InsertParagraphAfter()
$pCapTp = $doc.Paragraphs.Add(); $pCapTp.Alignment = 1
$pCapTp.Range.Text = "Tabel 3.3 Parameter Model PCKP"
$pCapTp.Range.Font.Name = "Times New Roman"; $pCapTp.Range.Font.Size = 11; $pCapTp.Range.Font.Italic = $true
$pCapTp.Range.InsertParagraphAfter()
AddEmptyLine $doc

AddHeading $doc "3.4.2 Strategi Penyelesaian" 3
AddPara $doc "Strategi 1 — ILP Solver (Eksak): Menggunakan library PuLP (Python) dengan solver CBC (Coin-or Branch and Cut) sebagai open-source backend. Cocok untuk instansi dengan |V| <= 200 modul dan menjamin solusi optimal secara global."
AddPara $doc "Strategi 2 — Dynamic Programming dengan Kendala Prasyarat: Menggunakan pendekatan layered DP di mana item diproses dalam urutan topologis DAG. Kompleksitas: O(|V| * B). Diaktifkan sebagai fallback jika ILP melebihi batas waktu 60 detik atau |V| > 200."

AddHeading $doc "3.4.3 Pengurutan Sekuensial: Topological Sort (Algoritma Kahn)" 3
AddPara $doc "Setelah solver menghasilkan subset optimal S*, Algoritma Kahn diaplikasikan pada subgraf G[S*]:"
AddPara $doc "Algoritma Kahn — Topological Sort:`nInput: Subgraf G[S*] = (S*, E[S*])`nOutput: Urutan linier L* yang valid secara topologis`n`n1. Hitung in-degree setiap node dalam S*`n2. Inisialisasi queue Q dengan semua node ber-in-degree 0 (tidak memiliki prasyarat)`n3. Inisialisasi L* = []`n4. Selama Q tidak kosong:`n   a. Ambil node u dari Q`n   b. Tambahkan u ke L*`n   c. Untuk setiap tetangga v dari u dalam G[S*]:`n      - Kurangi in-degree(v) sebesar 1`n      - Jika in-degree(v) == 0, tambahkan v ke Q`n5. Jika |L*| < |S*|: laporkan error (DAG mengandung siklus — tidak mungkin jika konstruksi benar)`n6. Return L* sebagai learning path final`n`nKompleksitas: O(|S*| + |E[S*]|) — sangat efisien"

AddHeading $doc "3.5 Rancangan Pengujian & Evaluasi Kinerja" 2
AddPara $doc "Evaluasi kinerja model dilakukan secara kuantitatif dan kualitatif berdasarkan empat metrik utama:"

AddHeading $doc "3.5.1 Prerequisite Hit Rate (HR_prereq)" 3
AddPara $doc "HR_prereq mengukur persentase pasangan modul dalam learning path yang urutan relatifnya sesuai dengan kurikulum referensi:"
AddPara $doc "HR_prereq = (Jumlah pasangan (u,v) dengan urutan benar) / (Total pasangan (u,v) yang memiliki relasi prasyarat) * 100%"
AddPara $doc "Target: HR_prereq = 100% (semua hubungan prasyarat dihormati)."

AddHeading $doc "3.5.2 Precedence Violation Rate (PVR)" 3
AddPara $doc "PVR mengukur proporsi pelanggaran urutan prasyarat dalam learning path yang dihasilkan:"
AddPara $doc "PVR = (Jumlah pelanggaran prasyarat) / (Total pasangan dengan relasi prasyarat) * 100%"
AddPara $doc "TARGET: PVR = 0% (tidak ada pelanggaran prasyarat sama sekali). Oleh desain, model PCKP dengan kendala prasyarat yang diimplementasikan dengan benar seharusnya selalu mencapai target ini."

AddHeading $doc "3.5.3 Normalized Discounted Cumulative Gain (NDCG@K)" 3
AddPara $doc "NDCG@K mengukur efektivitas peringkat modul berdasarkan relevansi gap yang ditutup, memberikan bobot lebih tinggi pada modul di posisi awal:"
AddPara $doc "NDCG@K = DCG@K / IDCG@K"
AddPara $doc "DCG@K = Sigma_{j=1}^{K} g_{m_j} / log_2(j+1)"
AddPara $doc "Di mana g_{m_j} adalah skor gap yang ditutup modul di posisi ke-j, dan IDCG@K adalah nilai DCG ideal jika modul diurutkan berdasarkan skor gap secara menurun."

AddHeading $doc "3.5.4 Expert Judgment Validation" 3
AddPara $doc "Validasi kualitatif dilakukan oleh panel: (1) Pakar kurikulum/dosen — menilai kelayakan pedagogis urutan modul; (2) Manajer SDM — menilai relevansi praktis learning path; (3) Dosen pembimbing — menilai kesesuaian metodologi. Panel mengisi formulir penilaian terstruktur skala Likert 5 poin pada empat aspek: kesesuaian konten, validitas urutan prasyarat, kelayakan beban waktu, dan relevansi terhadap kebutuhan kompetensi."

AddHeading $doc "3.5.5 Desain Perbandingan dengan Baseline" 3

# Tabel Baseline
$tbRange = $doc.Range(); $tbRange.Collapse(0)
$tb = $doc.Tables.Add($tbRange, 4, 3)
$tb.Style = "Table Grid"; $tb.Borders.Enable = $true
$tbH = @("Model Baseline", "Deskripsi", "Referensi")
for ($c=1;$c-le 3;$c++){$tb.Cell(1,$c).Range.Text=$tbH[$c-1];$tb.Cell(1,$c).Range.Font.Bold=$true;$tb.Cell(1,$c).Range.Font.Name="Times New Roman";$tb.Cell(1,$c).Range.Font.Size=11}
$tbD=@(
    @("Random Recommendation","Pemilihan modul secara acak tanpa memperhatikan gap atau prasyarat","—"),
    @("Collaborative Filtering","Rekomendasi berbasis similaritas pengguna (user-based CF)","Mulyana & Rumaisa (2024)"),
    @("LSTM Attention (CRE)","Model LSTM Attention yang telah dilatih pada dataset Handayani (2026)","Handayani (2026)")
)
for ($ri=0;$ri-lt 3;$ri++){for ($ci=0;$ci-lt 3;$ci++){$tb.Cell($ri+2,$ci+1).Range.Text=$tbD[$ri][$ci];$tb.Cell($ri+2,$ci+1).Range.Font.Name="Times New Roman";$tb.Cell($ri+2,$ci+1).Range.Font.Size=11}}
$tb.Range.InsertParagraphAfter()
$pCapTb = $doc.Paragraphs.Add(); $pCapTb.Alignment = 1
$pCapTb.Range.Text = "Tabel 3.4 Model Baseline untuk Perbandingan Evaluasi"
$pCapTb.Range.Font.Name = "Times New Roman"; $pCapTb.Range.Font.Size = 11; $pCapTb.Range.Font.Italic = $true
$pCapTb.Range.InsertParagraphAfter()
AddEmptyLine $doc

AddHeading $doc "3.6 Jadwal Pelaksanaan Penelitian" 2
AddPara $doc "Penelitian direncanakan berlangsung selama 5 bulan (Januari — Mei 2027) dengan jadwal kegiatan sebagaimana disajikan pada Tabel 3.5 berikut:"

# Tabel Jadwal
$tjRange = $doc.Range(); $tjRange.Collapse(0)
$tj = $doc.Tables.Add($tjRange, 10, 7)
$tj.Style = "Table Grid"; $tj.Borders.Enable = $true
$tjH = @("No", "Kegiatan Penelitian", "Jan 2027", "Feb 2027", "Mar 2027", "Apr 2027", "Mei 2027")
for ($c=1;$c-le 7;$c++){$tj.Cell(1,$c).Range.Text=$tjH[$c-1];$tj.Cell(1,$c).Range.Font.Bold=$true;$tj.Cell(1,$c).Range.Font.Name="Times New Roman";$tj.Cell(1,$c).Range.Font.Size=11;$tj.Cell(1,$c).Range.ParagraphFormat.Alignment=1}
$tjD=@(
    @("1","Pengumpulan & Prapemrosesan Data LMS","██","","","",""),
    @("2","Inferensi & Validasi DAG Prasyarat","██","██","","",""),
    @("3","Komputasi Skor Gap & Kepribadian","","██","","",""),
    @("4","Formulasi & Implementasi Solver PCKP","","██","██","",""),
    @("5","Topological Sort & Generate Learning Path","","","██","",""),
    @("6","Pengujian & Evaluasi (HR_prereq, PVR, NDCG@K)","","","██","██",""),
    @("7","Perbandingan dengan Baseline","","","","██",""),
    @("8","Expert Judgment Validation","","","","██",""),
    @("9","Penyusunan Laporan & Sidang Skripsi","","","","","██")
)
for ($ri=0;$ri-lt 9;$ri++){for ($ci=0;$ci-lt 7;$ci++){$tj.Cell($ri+2,$ci+1).Range.Text=$tjD[$ri][$ci];$tj.Cell($ri+2,$ci+1).Range.Font.Name="Times New Roman";$tj.Cell($ri+2,$ci+1).Range.Font.Size=11;if ($ci -ge 2){$tj.Cell($ri+2,$ci+1).Range.ParagraphFormat.Alignment=1}}}
$tj.Range.InsertParagraphAfter()
$pCapTj = $doc.Paragraphs.Add(); $pCapTj.Alignment = 1
$pCapTj.Range.Text = "Tabel 3.5 Jadwal Pelaksanaan Penelitian"
$pCapTj.Range.Font.Name = "Times New Roman"; $pCapTj.Range.Font.Size = 11; $pCapTj.Range.Font.Italic = $true
$pCapTj.Range.InsertParagraphAfter()

AddPageBreak $doc

# ============================================================
# DAFTAR PUSTAKA
# ============================================================
AddHeading $doc "DAFTAR PUSTAKA" 1
$refs = @(
    "Astria, W., Supratikta, H., & Rusilowati, U. (2026). Innovation of training needs analysis model for human resource training and development at PT Bpfilters Industri Mandiri. Jurnal Publikasi Ilmu Manajemen, 5(2), 353–365. https://doi.org/10.55606/jupiman.v5i2.6926",
    "Chen, J., & dkk. (2023). Physician selection based on user-generated content considering interactive criteria and risk preferences of patients. Omega: The International Journal of Management Science, 115, 102784.",
    "Daneshvaramoli, N., & dkk. (2024). Online knapsack problem for adaptive e-learning resource allocation. [Judul lengkap dari file 03_Knapsack_2024_Daneshvaramoli].",
    "Dhananjaya, G. M., Goudar, R. H., Kulkarni, A. A., Rathod, V. N., & Hukkeri, G. S. (2024). A digital recommendation system for personalized learning to enhance online education: A review. IEEE Access, 12, 34019–34036. https://doi.org/10.1109/ACCESS.2024.3369901",
    "Gabriel, L., & dkk. (2024). Optimasi waktu dan skill gap dalam penjadwalan menggunakan Knapsack Problem. [Judul lengkap dari file 01_Knapsack_2024_Gabriel].",
    "Handayani, R. (2026). Course recommendation for employees (CRE): Dataset dan ML service untuk sistem rekomendasi kursus berbasis LMS. Repositori GitHub. https://github.com/ruktinhandayani/course-recommender",
    "Handi, P., & Gustomo, A. (2026). Designing an integrated competency-based learning and development system for technical job capability in Indonesian mining contractors. [Jurnal Relevan], 4(2), 4503–4526.",
    "Hou, Y., Mu, S., Zhao, W. X., Li, Y., Ding, B., & Wen, J.-R. (2022). Towards universal sequence representation learning for recommender systems. Proceedings of the 28th ACM SIGKDD Conference on Knowledge Discovery and Data Mining (KDD '22), 585–593. https://doi.org/10.1145/3534678.3539381",
    "Johnson, B., & dkk. (2023). Session-based course recommendation system for online learning. [Judul lengkap dari file 07_LSTM_2023_Johnson].",
    "Khalil, A., & dkk. (2024). Privacy-preserving learning analytics for personalized course recommendation. [Judul lengkap dari file 19_Privacy_2024_Khalil].",
    "Kuswanto, E. T. (2022). Training and learning need analysis based on soft and hard competences gap (case study in PT. Bank X). The Indonesian Journal of Business Administration, 1(5), 284–290.",
    "Li, J., Yu, S., & Zhang, T. (2024). Learning path recommendation based on reinforcement learning. Engineering Letters, 32(9), 1823–1832.",
    "Lin, J., Dai, X., Xi, Y., Liu, W., Chen, B., Zhang, H., Liu, Y., Wu, C., Li, X., Zhu, C., Guo, H., Yu, Y., Tang, R., & Zhang, W. (2025). How can recommender systems benefit from large language models: A survey. ACM Transactions on Information Systems, 43(2), Article 28. https://doi.org/10.1145/3678004",
    "Mulyana, H. L., & Rumaisa, F. (2024). Course learning recommendation system using Neural Collaborative Filtering. Brilliance: Research of Artificial Intelligence, 4(2), 515–524. https://doi.org/10.47709/brilliance.v4i2.4699",
    "Rofahiyah, N. N., & Ulya, L. L. (2026). Competency gap analysis and experiential learning needs in student organization. Edukasi, 20(1), 38–51. https://doi.org/10.15294/edukasi.v20i1.37106",
    "Wang, H., Ahmadian Yazdi, H., Seyyed Mahdavi, S. J., & Ahmadian Yazdi, H. (2024). Dynamic educational recommender system based on improved LSTM neural network. Scientific Reports, 14, 4381. https://doi.org/10.1038/s41598-024-54729-y",
    "Zhou, X., Lumbantoruan, R., Ren, Y., Chen, L., Yang, X., & Shao, J. (2024). Dynamic bi-layer graph learning for context-aware sequential recommendation. ACM Transactions on Recommender Systems, 2(2), Article 14. https://doi.org/10.1145/3638535"
)
foreach ($ref in $refs) {
    $pRef = $doc.Paragraphs.Add()
    $pRef.Range.Text = $ref
    $pRef.Range.Font.Name = "Times New Roman"
    $pRef.Range.Font.Size = 12
    $pRef.Format.LeftIndent = $word.CentimetersToPoints(1.25)
    $pRef.Format.FirstLineIndent = $word.CentimetersToPoints(-1.25)  # hanging indent
    $pRef.Range.InsertParagraphAfter()
}

# ============================================================
# SAVE
# ============================================================
Write-Host "Menyimpan dokumen ke: $outputPath"
$doc.SaveAs([ref]$outputPath, [ref]16)  # 16 = wdFormatDocx
$doc.Close($false)
$word.Quit()
[System.Runtime.Interopservices.Marshal]::ReleaseComObject($word) | Out-Null
Write-Host "SELESAI. File tersimpan di: $outputPath"
