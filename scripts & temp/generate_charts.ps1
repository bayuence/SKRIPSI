Add-Type -AssemblyName System.Drawing

$outDir = "C:\Users\ence\Desktop\SKRIPSI\figures"
if (-not (Test-Path $outDir)) { New-Item -ItemType Directory -Path $outDir | Out-Null }

function New-Canvas($w, $h) {
    $bmp = New-Object System.Drawing.Bitmap($w, $h)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
    $g.Clear([System.Drawing.Color]::White)
    return @($bmp, $g)
}

function Draw-RoundRect($g, $x, $y, $w, $h, $r, $fillColor, $borderColor, $borderWidth=2) {
    $path = New-Object System.Drawing.Drawing2D.GraphicsPath
    $d = $r * 2
    $path.AddArc($x, $y, $d, $d, 180, 90)
    $path.AddArc($x + $w - $d, $y, $d, $d, 270, 90)
    $path.AddArc($x + $w - $d, $y + $h - $d, $d, $d, 0, 90)
    $path.AddArc($x, $y + $h - $d, $d, $d, 90, 90)
    $path.CloseFigure()
    $brush = New-Object System.Drawing.SolidBrush($fillColor)
    $pen = New-Object System.Drawing.Pen($borderColor, $borderWidth)
    $g.FillPath($brush, $path)
    $g.DrawPath($pen, $path)
    $brush.Dispose(); $pen.Dispose(); $path.Dispose()
}

function Draw-CenteredText($g, $text, $font, $color, $x, $y, $w, $h) {
    $sf = New-Object System.Drawing.StringFormat
    $sf.Alignment = [System.Drawing.StringAlignment]::Center
    $sf.LineAlignment = [System.Drawing.StringAlignment]::Center
    $brush = New-Object System.Drawing.SolidBrush($color)
    $rect = New-Object System.Drawing.RectangleF($x, $y, $w, $h)
    $g.DrawString($text, $font, $brush, $rect, $sf)
    $brush.Dispose(); $sf.Dispose()
}

function Draw-Arrow($g, $x1, $y1, $x2, $y2, $color, $width=2.5) {
    $pen = New-Object System.Drawing.Pen($color, $width)
    $cap = New-Object System.Drawing.Drawing2D.AdjustableArrowCap(5, 6, $true)
    $pen.CustomEndCap = $cap
    $g.DrawLine($pen, $x1, $y1, $x2, $y2)
    $pen.Dispose(); $cap.Dispose()
}

# ==============================================================================
# 1. GAMBAR 2.1: Analisis Komparatif Kapabilitas Teknis Paradigma Sistem Rekomendasi
# ==============================================================================
$c1 = New-Canvas 1200 680
$bmp1 = $c1[0]; $g1 = $c1[1]

$fTitle = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$fSub   = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Regular)
$fLabel = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$fSmall = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Regular)

Draw-CenteredText $g1 "Analisis Komparatif Kapabilitas Teknis Paradigma Sistem Rekomendasi Pembelajaran" $fTitle ([System.Drawing.Color]::FromArgb(25, 45, 85)) 40 15 1120 35
Draw-CenteredText $g1 "Perbandingan Metode: Collaborative Filtering, NCF, LSTM/Sequential, Reinforcement Learning, dan PCKP (Usulan)" $fSub ([System.Drawing.Color]::Gray) 40 48 1120 22

$criteria = @(
    "Penanganan Cold-Start",
    "Kepatuhan Prasyarat (DAG)",
    "Integrasi Competency Gap",
    "Integrasi Profil Kepribadian",
    "Efisiensi Kuota Belajar (B)"
)
$methods = @(
    @{ Name="Collaborative Filtering"; Color=[System.Drawing.Color]::FromArgb(148, 163, 184); Scores=@(20, 10, 45, 15, 10) },
    @{ Name="Neural CF (NCF)";       Color=[System.Drawing.Color]::FromArgb(96, 165, 250);  Scores=@(30, 15, 40, 25, 15) },
    @{ Name="LSTM / Sequential";     Color=[System.Drawing.Color]::FromArgb(52, 211, 153);  Scores=@(25, 55, 35, 30, 20) },
    @{ Name="Reinforcement Learning";Color=[System.Drawing.Color]::FromArgb(251, 191, 36);  Scores=@(20, 70, 50, 35, 40) },
    @{ Name="PCKP (Penelitian Ini)"; Color=[System.Drawing.Color]::FromArgb(220, 38, 38);   Scores=@(95, 100, 100, 95, 100) }
)

$chartX = 110; $chartY = 110; $chartW = 1020; $chartH = 420
$penGrid = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(226, 232, 240), 1)
$penAxis = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(71, 85, 105), 2)

# Gridlines & Y-axis labels
for ($pct = 0; $pct -le 100; $pct += 20) {
    $gy = $chartY + $chartH - ($pct / 100.0 * $chartH)
    $g1.DrawLine($penGrid, $chartX, $gy, $chartX + $chartW, $gy)
    Draw-CenteredText $g1 "$pct%" $fSmall ([System.Drawing.Color]::DimGray) 45 ($gy - 10) 55 20
}
$g1.DrawLine($penAxis, $chartX, $chartY, $chartX, $chartY + $chartH)
$g1.DrawLine($penAxis, $chartX, $chartY + $chartH, $chartX + $chartW, $chartY + $chartH)

$groupW = $chartW / $criteria.Count
$barW = 30
$gapBar = 6

for ($ci = 0; $ci -lt $criteria.Count; $ci++) {
    $gx = $chartX + $ci * $groupW
    Draw-CenteredText $g1 $criteria[$ci] $fLabel ([System.Drawing.Color]::FromArgb(30, 41, 59)) $gx ($chartY + $chartH + 10) $groupW 36
    $startBarX = $gx + ($groupW - ($methods.Count * ($barW + $gapBar))) / 2
    for ($mi = 0; $mi -lt $methods.Count; $mi++) {
        $sc = $methods[$mi].Scores[$ci]
        $bh = ($sc / 100.0) * $chartH
        $bx = $startBarX + $mi * ($barW + $gapBar)
        $by = $chartY + $chartH - $bh
        $bBrush = New-Object System.Drawing.SolidBrush($methods[$mi].Color)
        $g1.FillRectangle($bBrush, [float]$bx, [float]$by, [float]$barW, [float]$bh)
        $bBrush.Dispose()
        Draw-CenteredText $g1 "$sc" $fSmall ([System.Drawing.Color]::FromArgb(30, 41, 59)) $bx ($by - 18) $barW 16
    }
}

# Legend
$legY = 595; $legX = 130
for ($mi = 0; $mi -lt $methods.Count; $mi++) {
    $bBrush = New-Object System.Drawing.SolidBrush($methods[$mi].Color)
    $g1.FillRectangle($bBrush, $legX, $legY, 20, 16)
    $bBrush.Dispose()
    $g1.DrawString($methods[$mi].Name, $fLabel, [System.Drawing.Brushes]::Black, ($legX + 26), ($legY - 2))
    $legX += 200
}
Draw-CenteredText $g1 "Skor Kapabilitas Relatif (0–100) Berdasarkan Analisis Matriks 19 Jurnal & 3 Skripsi Rujukan Lab Informatika UISI" $fSmall ([System.Drawing.Color]::Gray) 40 635 1120 25

$penGrid.Dispose(); $penAxis.Dispose()
$bmp1.Save("$outDir\gambar_2_1_komparatif_kapabilitas.png", [System.Drawing.Imaging.ImageFormat]::Png)
$g1.Dispose(); $bmp1.Dispose()

# ==============================================================================
# 2. GAMBAR 2.2: Ilustrasi Precedence DAG & Topological Sort pada PCKP
# ==============================================================================
$c2 = New-Canvas 1200 540
$bmp2 = $c2[0]; $g2 = $c2[1]

Draw-CenteredText $g2 "Ilustrasi Mekanisme Precedence DAG & Pengurutan Sekuensial Topological Sort (PCKP)" $fTitle ([System.Drawing.Color]::FromArgb(25, 45, 85)) 40 15 1120 35
Draw-CenteredText $g2 "Seleksi Subset Optimal S* dengan Kendala Kuota (B = 3 Modul) dan Prasyarat (x_v <= x_u), lalu Pengurutan L*" $fSub ([System.Drawing.Color]::Gray) 40 48 1120 22

# Left Box: DAG G=(V,E)
Draw-RoundRect $g2 40 90 540 410 12 ([System.Drawing.Color]::FromArgb(248, 250, 252)) ([System.Drawing.Color]::FromArgb(148, 163, 184)) 2
Draw-CenteredText $g2 "1. Graf Prasyarat Modul DAG G = (V, E)" $fLabel ([System.Drawing.Color]::FromArgb(30, 58, 138)) 50 100 520 28

# Nodes in DAG
$colSelected   = [System.Drawing.Color]::FromArgb(220, 252, 231)
$colSelBorder  = [System.Drawing.Color]::FromArgb(22, 163, 74)
$colSkipped    = [System.Drawing.Color]::FromArgb(241, 245, 249)
$colSkipBorder = [System.Drawing.Color]::FromArgb(148, 163, 184)

Draw-RoundRect $g2 80  160 190 65 10 $colSelected $colSelBorder 2.5
Draw-CenteredText $g2 "m1 (Beginner)`nDasar Kompetensi A`nv1 = 0.92 | Terpilih (x1=1)" $fSmall ([System.Drawing.Color]::Black) 80 160 190 65

Draw-RoundRect $g2 340 160 190 65 10 $colSelected $colSelBorder 2.5
Draw-CenteredText $g2 "m2 (Intermediate)`nAnalisis Kompetensi A`nv2 = 0.85 | Terpilih (x2=1)" $fSmall ([System.Drawing.Color]::Black) 340 160 190 65

Draw-RoundRect $g2 80  275 190 65 10 $colSkipped $colSkipBorder 1.5
Draw-CenteredText $g2 "m3 (Beginner)`nDasar Kompetensi B`nv3 = 0.40 | Tidak Terpilih" $fSmall ([System.Drawing.Color]::DimGray) 80 275 190 65

Draw-RoundRect $g2 340 275 190 65 10 $colSelected $colSelBorder 2.5
Draw-CenteredText $g2 "m4 (Advanced)`nOptimasi Lanjut A`nv4 = 0.88 | Terpilih (x4=1)" $fSmall ([System.Drawing.Color]::Black) 340 275 190 65

Draw-RoundRect $g2 210 390 190 65 10 $colSkipped $colSkipBorder 1.5
Draw-CenteredText $g2 "m5 (Intermediate)`nTerapan B`nv5 = 0.45 | Tidak Terpilih" $fSmall ([System.Drawing.Color]::DimGray) 210 390 190 65

$arrowCol = [System.Drawing.Color]::FromArgb(37, 99, 235)
$arrowGray = [System.Drawing.Color]::FromArgb(148, 163, 184)
Draw-Arrow $g2 270 192 338 192 $arrowCol 2.5
Draw-Arrow $g2 435 225 435 273 $arrowCol 2.5
Draw-Arrow $g2 175 340 250 388 $arrowGray 1.5

# Right Box: Output S* and L*
Draw-RoundRect $g2 620 90 540 410 12 ([System.Drawing.Color]::FromArgb(255, 251, 235)) ([System.Drawing.Color]::FromArgb(217, 119, 6)) 2
Draw-CenteredText $g2 "2. Hasil Solver PCKP & Topological Sort" $fLabel ([System.Drawing.Color]::FromArgb(146, 64, 14)) 630 100 520 28

Draw-RoundRect $g2 660 155 460 95 10 ([System.Drawing.Color]::White) ([System.Drawing.Color]::FromArgb(217, 119, 6)) 2
Draw-CenteredText $g2 "Tahap 1: Subset Optimal S* = { m1, m2, m4 }`n• Kuota Terpakai: w1 + w2 + w4 = 3 <= B (3 modul)`n• Kendala Prasyarat Terpenuhi: x4 <= x2 <= x1 (1 <= 1 <= 1)`n• Total Nilai Z Maksimum = 0.92 + 0.85 + 0.88 = 2.65" $fSmall ([System.Drawing.Color]::Black) 660 155 460 95

Draw-Arrow $g2 890 250 890 295 ([System.Drawing.Color]::FromArgb(217, 119, 6)) 3

Draw-RoundRect $g2 660 300 460 165 10 ([System.Drawing.Color]::FromArgb(236, 253, 245)) ([System.Drawing.Color]::FromArgb(16, 185, 129)) 2
Draw-CenteredText $g2 "Tahap 2: Topological Sort pada Subgraf G[S*]" $fLabel ([System.Drawing.Color]::FromArgb(6, 95, 70)) 670 310 440 25

Draw-RoundRect $g2 680 350 115 55 8 $colSelected $colSelBorder 2
Draw-CenteredText $g2 "1. m1`n(Beginner)" $fSmall ([System.Drawing.Color]::Black) 680 350 115 55
Draw-Arrow $g2 795 377 830 377 $colSelBorder 2.5

Draw-RoundRect $g2 832 350 115 55 8 $colSelected $colSelBorder 2
Draw-CenteredText $g2 "2. m2`n(Intermediate)" $fSmall ([System.Drawing.Color]::Black) 832 350 115 55
Draw-Arrow $g2 947 377 982 377 $colSelBorder 2.5

Draw-RoundRect $g2 984 350 115 55 8 $colSelected $colSelBorder 2
Draw-CenteredText $g2 "3. m4`n(Advanced)" $fSmall ([System.Drawing.Color]::Black) 984 350 115 55

Draw-CenteredText $g2 "Learning Path L* = (m1 -> m2 -> m4) | PVR = 0% (Bebas Pelanggaran Prasyarat)" $fLabel ([System.Drawing.Color]::FromArgb(6, 95, 70)) 670 420 440 30

$bmp2.Save("$outDir\gambar_2_2_ilustrasi_pckp_dag.png", [System.Drawing.Imaging.ImageFormat]::Png)
$g2.Dispose(); $bmp2.Dispose()

# ==============================================================================
# 3. GAMBAR 3.1: Flowchart Alur Kerja Penelitian & Cara Kerja Sistem PCKP (Bab 3)
# ==============================================================================
$c3 = New-Canvas 1100 1480
$bmp3 = $c3[0]; $g3 = $c3[1]

Draw-CenteredText $g3 "Flowchart Alur Kerja Penelitian & Cara Kerja Sistem Learning Path PCKP" $fTitle ([System.Drawing.Color]::FromArgb(25, 45, 85)) 40 15 1020 35
Draw-CenteredText $g3 "Arsitektur End-to-End: Dataset LMS Handayani (2026) + SKKNI -> DAG -> PCKP Solver -> Topological Sort -> Evaluasi" $fSub ([System.Drawing.Color]::Gray) 40 48 1020 22

$cx = 550
# Start oval
Draw-RoundRect $g3 ($cx - 120) 85 240 46 23 ([System.Drawing.Color]::FromArgb(219, 234, 254)) ([System.Drawing.Color]::FromArgb(37, 99, 235)) 2.5
Draw-CenteredText $g3 "MULAI" $fLabel ([System.Drawing.Color]::FromArgb(30, 58, 138)) ($cx - 120) 85 240 46
Draw-Arrow $g3 $cx 131 $cx 160 ([System.Drawing.Color]::Black) 2

# Fase 1: 3 Input Boxes
$yF1 = 162
Draw-RoundRect $g3 70  $yF1 300 95 10 ([System.Drawing.Color]::FromArgb(240, 249, 255)) ([System.Drawing.Color]::FromArgb(2, 132, 199)) 2
Draw-CenteredText $g3 "Input 1: Dataset LMS (Handayani, 2026)`nusers.csv, courses.csv, interactions.csv,`ncourse_alias_map.csv (4.553 sampel)" $fSmall ([System.Drawing.Color]::Black) 70 $yF1 300 95

Draw-RoundRect $g3 400 $yF1 300 95 10 ([System.Drawing.Color]::FromArgb(240, 249, 255)) ([System.Drawing.Color]::FromArgb(2, 132, 199)) 2
Draw-CenteredText $g3 "Input 2: Master Standar Kompetensi`nPedoman SKKNI (Ground Truth)`n& Target Kompetensi Jabatan (P_j)" $fSmall ([System.Drawing.Color]::Black) 400 $yF1 300 95

Draw-RoundRect $g3 730 $yF1 300 95 10 ([System.Drawing.Color]::FromArgb(240, 249, 255)) ([System.Drawing.Color]::FromArgb(2, 132, 199)) 2
Draw-CenteredText $g3 "Input 3: Profil Pegawai & Modul`nKompetensi Eksisting (E_i), Kepribadian,`n& Deskripsi Modul (Beg/Int/Adv)" $fSmall ([System.Drawing.Color]::Black) 730 $yF1 300 95

Draw-Arrow $g3 220 ($yF1+95) 450 295 ([System.Drawing.Color]::Black) 2
Draw-Arrow $g3 $cx ($yF1+95) $cx 295 ([System.Drawing.Color]::Black) 2
Draw-Arrow $g3 880 ($yF1+95) 650 295 ([System.Drawing.Color]::Black) 2

# Fase 1B: Preprocessing
Draw-RoundRect $g3 180 297 740 75 10 ([System.Drawing.Color]::FromArgb(224, 242, 254)) ([System.Drawing.Color]::FromArgb(3, 105, 161)) 2
Draw-CenteredText $g3 "FASE 1: PRAPEMROSESAN DATA (Data Cleaning & Feature Extraction)`nPembersihan data, penanganan missing value, validasi anonimisasi UUID,`nnormalisasi skor [0,1], serta ekstraksi vektor teks deskripsi modul (TF-IDF / SBERT)" $fSmall ([System.Drawing.Color]::Black) 180 297 740 75
Draw-Arrow $g3 $cx 372 $cx 405 ([System.Drawing.Color]::Black) 2

# Fase 2: Parallel 3 boxes
$yF2 = 407
Draw-RoundRect $g3 60  $yF2 310 115 10 ([System.Drawing.Color]::FromArgb(236, 253, 245)) ([System.Drawing.Color]::FromArgb(5, 150, 105)) 2
Draw-CenteredText $g3 "FASE 2A: Competency Gap Analysis`nHitung selisih kompetensi pegawai:`nG_{i,j} = max(0, P_j - E_i)`n(Kuswanto, 2022)`nModul penutup gap terbesar diprioritaskan" $fSmall ([System.Drawing.Color]::Black) 60 $yF2 310 115

Draw-RoundRect $g3 395 $yF2 310 115 10 ([System.Drawing.Color]::FromArgb(236, 253, 245)) ([System.Drawing.Color]::FromArgb(5, 150, 105)) 2
Draw-CenteredText $g3 "FASE 2B: Pemodelan Precedence DAG`nCosine Similarity Sim(u,v) >= 0.55`n+ Level Constraint: Level(u) < Level(v)`n(Beginner -> Intermediate -> Advanced)`nMenghasilkan DAG G=(V,E) bebas siklus" $fSmall ([System.Drawing.Color]::Black) 395 $yF2 310 115

Draw-RoundRect $g3 730 $yF2 310 115 10 ([System.Drawing.Color]::FromArgb(236, 253, 245)) ([System.Drawing.Color]::FromArgb(5, 150, 105)) 2
Draw-CenteredText $g3 "FASE 2C: Pembobotan Kepribadian`nHitung keselarasan modul w_i^pers in [0,1]`nIntegrasi nilai akhir modul:`nv_i = G_i * (1 + alpha * w_i^pers)`ndengan alpha = 0.2 (insentif 20%)" $fSmall ([System.Drawing.Color]::Black) 730 $yF2 310 115

Draw-Arrow $g3 215 ($yF2+115) 450 560 ([System.Drawing.Color]::Black) 2
Draw-Arrow $g3 $cx ($yF2+115) $cx 560 ([System.Drawing.Color]::Black) 2
Draw-Arrow $g3 885 ($yF2+115) 650 560 ([System.Drawing.Color]::Black) 2

# Fase 3: Formulasi PCKP
Draw-RoundRect $g3 180 562 740 100 10 ([System.Drawing.Color]::FromArgb(254, 249, 195)) ([System.Drawing.Color]::FromArgb(202, 138, 4)) 2.5
Draw-CenteredText $g3 "FASE 3: FORMULASI OPTIMASI PCKP (Integer Linear Programming)`nMaksimalkan: Z = Sigma_{i in V} (v_i * x_i)`nKendala: (1) Kuota Modul: Sigma (w_i * x_i) <= B  [w_i = 1 unit/modul]`n(2) Prasyarat DAG: x_v <= x_u, semua (u,v) in E   (3) Binaritas: x_i in {0, 1}" $fSmall ([System.Drawing.Color]::Black) 180 562 740 100
Draw-Arrow $g3 $cx 662 $cx 695 ([System.Drawing.Color]::Black) 2

# Decision Diamond / Box: n <= 200?
Draw-RoundRect $g3 370 697 360 52 20 ([System.Drawing.Color]::FromArgb(255, 237, 213)) ([System.Drawing.Color]::FromArgb(234, 88, 12)) 2
Draw-CenteredText $g3 "Ukuran Katalog Kandidat |V| <= 200 & Waktu <= 60s?" $fLabel ([System.Drawing.Color]::FromArgb(154, 52, 18)) 370 697 360 52

Draw-Arrow $g3 370 723 260 775 ([System.Drawing.Color]::Black) 2
Draw-Arrow $g3 730 723 840 775 ([System.Drawing.Color]::Black) 2
Draw-CenteredText $g3 "YA" $fLabel ([System.Drawing.Color]::FromArgb(22, 163, 74)) 260 715 60 22
Draw-CenteredText $g3 "TIDAK" $fLabel ([System.Drawing.Color]::FromArgb(220, 38, 38)) 770 715 70 22

Draw-RoundRect $g3 100 777 350 72 10 ([System.Drawing.Color]::FromArgb(254, 243, 199)) ([System.Drawing.Color]::FromArgb(217, 119, 6)) 2
Draw-CenteredText $g3 "ILP Solver Eksak (PuLP / CBC)`nMenjamin solusi optimal global S*" $fSmall ([System.Drawing.Color]::Black) 100 777 350 72

Draw-RoundRect $g3 650 777 350 72 10 ([System.Drawing.Color]::FromArgb(254, 243, 199)) ([System.Drawing.Color]::FromArgb(217, 119, 6)) 2
Draw-CenteredText $g3 "Dynamic Programming (Layered DP)`nFallback urutan topologis O(|V|*B)" $fSmall ([System.Drawing.Color]::Black) 650 777 350 72

Draw-Arrow $g3 275 849 480 885 ([System.Drawing.Color]::Black) 2
Draw-Arrow $g3 825 849 620 885 ([System.Drawing.Color]::Black) 2

# Subset Optimal S*
Draw-RoundRect $g3 260 887 580 50 10 ([System.Drawing.Color]::FromArgb(254, 240, 138)) ([System.Drawing.Color]::FromArgb(161, 98, 7)) 2
Draw-CenteredText $g3 "Output Tahap 1: Subset Modul Optimal S* = { m_1, m_2, ..., m_k }" $fLabel ([System.Drawing.Color]::Black) 260 887 580 50
Draw-Arrow $g3 $cx 937 $cx 970 ([System.Drawing.Color]::Black) 2

# Fase 4: Topological Sort
Draw-RoundRect $g3 180 972 740 85 10 ([System.Drawing.Color]::FromArgb(224, 231, 255)) ([System.Drawing.Color]::FromArgb(67, 56, 202)) 2.5
Draw-CenteredText $g3 "FASE 4: PENGURUTAN SEKUENSIAL (Topological Sort - Algoritma Kahn)`nBentuk subgraf terinduksi G[S*], hitung in-degree tiap node, proses antrean BFS`nOutput Tahap 2: Learning Path Personal L* = (m_1 -> m_2 -> ... -> m_k)" $fSmall ([System.Drawing.Color]::Black) 180 972 740 85
Draw-Arrow $g3 $cx 1057 $cx 1090 ([System.Drawing.Color]::Black) 2

# Fase 5: Evaluasi
Draw-RoundRect $g3 120 1092 860 120 10 ([System.Drawing.Color]::FromArgb(236, 253, 245)) ([System.Drawing.Color]::FromArgb(21, 128, 61)) 2
Draw-CenteredText $g3 "FASE 5: PENGUJIAN, BENCHMARK & VALIDASI`n1. Prerequisite Hit Rate (HR_prereq) vs Ground Truth SKKNI`n2. Precedence Violation Rate (PVR -> Target = 0%)`n3. Normalized Discounted Cumulative Gain (NDCG@K)`n4. Benchmark vs Baseline (Random, CF, NCF, LSTM Attention CRE Handayani 2026) + Expert Judgment" $fSmall ([System.Drawing.Color]::Black) 120 1092 860 120
Draw-Arrow $g3 $cx 1212 $cx 1245 ([System.Drawing.Color]::Black) 2

# Decision: Valid?
Draw-RoundRect $g3 350 1247 400 52 20 ([System.Drawing.Color]::FromArgb(255, 237, 213)) ([System.Drawing.Color]::FromArgb(234, 88, 12)) 2
Draw-CenteredText $g3 "PVR = 0% & L* Valid Secara SKKNI?" $fLabel ([System.Drawing.Color]::FromArgb(154, 52, 18)) 350 1247 400 52

# Loopback arrow if TIDAK
$penLoop = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(220, 38, 38), 2)
$penLoop.DashStyle = [System.Drawing.Drawing2D.DashStyle]::Dash
$g3.DrawLine($penLoop, 750, 1273, 1020, 1273)
$g3.DrawLine($penLoop, 1020, 1273, 1020, 612)
Draw-Arrow $g3 1020 612 922 612 ([System.Drawing.Color]::FromArgb(220, 38, 38)) 2
Draw-CenteredText $g3 "TIDAK (Kalibrasi theta / alpha / B)" $fSmall ([System.Drawing.Color]::FromArgb(220, 38, 38)) 770 1248 240 22
$penLoop.Dispose()

Draw-Arrow $g3 $cx 1299 $cx 1340 ([System.Drawing.Color]::FromArgb(22, 163, 74)) 2.5
Draw-CenteredText $g3 "YA" $fLabel ([System.Drawing.Color]::FromArgb(22, 163, 74)) ($cx + 8) 1305 40 24

# End oval
Draw-RoundRect $g3 ($cx - 210) 1342 420 55 27 ([System.Drawing.Color]::FromArgb(220, 252, 231)) ([System.Drawing.Color]::FromArgb(22, 163, 74)) 2.5
Draw-CenteredText $g3 "SELESAI: Learning Path Personal Optimal L* Siap Digunakan" $fLabel ([System.Drawing.Color]::FromArgb(20, 83, 45)) ($cx - 210) 1342 420 55

$bmp3.Save("$outDir\gambar_3_1_flowchart_sistem_pckp.png", [System.Drawing.Imaging.ImageFormat]::Png)
$g3.Dispose(); $bmp3.Dispose()

$fTitle.Dispose(); $fSub.Dispose(); $fLabel.Dispose(); $fSmall.Dispose()
Write-Host "Berhasil membuat 3 gambar PNG di $outDir"
