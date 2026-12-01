GENERATOR PROMPT LKPD SMK KONSENTRASI KEAHLIAN - PAKET GITHUB PAGES

Isi paket:
- index.template.html : sumber halaman (berisi penanda alamat situs untuk pratinjau WhatsApp)
- index.html          : hasil jadi (dibuat ulang otomatis oleh deploy-github.bat)
- Mafaza_GP.png       : logo (transparan). Dipakai di kiri atas halaman, ikon tab browser, dan pratinjau WhatsApp
- deploy-github.bat   : skrip upload ke GitHub dan aktifkan Pages
- .nojekyll           : agar GitHub Pages menayangkan file apa adanya

Cara pakai:
1. Ekstrak semua isi zip ke satu folder (jangan pisahkan file).
2. Pasang Git (https://git-scm.com/download/win). Opsional: GitHub CLI (https://cli.github.com) untuk mode otomatis.
3. Klik dua kali deploy-github.bat, isi username GitHub dan nama repository.
   Skrip otomatis mengisi alamat situs ke tag pratinjau (og:image) di index.html.
4. Mode otomatis (ada GitHub CLI): repository dibuat dan Pages diaktifkan sendiri.
   Mode manual: buat repository kosong di github.com/new, lalu ikuti petunjuk di layar.
5. Situs aktif di https://USERNAME.github.io/NAMA-REPO/ dalam 1-3 menit.

Pratinjau WhatsApp:
- Judul: Mafaza GP - Generator Prompt LKPD SMK Konsentrasi Keahlian. Gambar: Mafaza_GP.png.
- WhatsApp menyimpan pratinjau lama. Jika belum berubah, kirim link dengan tambahan ?v=2 di belakangnya.
- Gambar pratinjau harus bisa dibuka publik, jadi repository harus Public.

Untuk update: ubah index.template.html (bukan index.html), lalu jalankan lagi deploy-github.bat.


Catatan versi LKPD SMK Konsentrasi Keahlian:
- Fokus pada Konsentrasi Keahlian SMK mengikuti Spektrum Keahlian SMK dari Direktorat SMK, Kemendikdasmen (https://smk.kemendikdasmen.go.id/spektrum-keahlian). Kurikulum Merdeka: Fase E (kelas X, pengantar konsentrasi) dan Fase F (kelas XI-XII, konsentrasi keahlian).
- 52 konsentrasi keahlian dari 37 bidang keahlian: Teknik Mesin, Otomotif, Pengelasan, Ketenagalistrikan, Elektronika, Energi Terbarukan, Konstruksi, DPIB, Geospasial, Furnitur, Pesawat Udara, Logistik, RPL, Gim, SIJA, TKJ, DKV, Grafika, Animasi, Perfilman, Busana, Kriya, Akuntansi, Perbankan, Perkantoran, Bisnis Digital, Retail, Perhotelan, Kuliner, Kecantikan, Pariwisata, Keperawatan/Caregiving, Farmasi, Lab Medik, Kimia Analisis, Agribisnis (tanaman, ternak, perikanan, pengolahan hasil), Nautika, dan Teknika Kapal Niaga. Tiap konsentrasi punya 5 topik per kelas.
- 1.092 paket siap pakai (termasuk versi Kartun Chibi). Cari lewat kolom cari, mis. "kelas XI kendaraan ringan", "K3", "job sheet", "chibi".
- 110 jenis aktivitas. Aktivitas khas SMK yang baru: Identifikasi Bahaya K3 dan HIRA, Rambu K3 dan APD, Prosedur Kerja SOP, Daftar Periksa, Analisis Gangguan, Job Sheet, Laporan Praktik, Gambar Kerja, Simbol Teknis, Identifikasi Alat, Hitungan Teknis, Alat Ukur, RAB, Inspeksi Mutu, Jadwal Perawatan, 5R, Alur Proses, Kartu Stok, Pola dan Ukuran, Skenario Layanan, Dokumen Bisnis, Standar Resep, Harga Pokok, Kartu Konsultasi, Jurnal Akuntansi, Etika Profesi, ERD, Topologi Jaringan, Kode Program, Brief Desain, GDD, Kalender Konten, Shot List, Jadwal Budidaya, Analisis Usaha, Parameter Mutu, Rekam Pemeriksaan, Navigasi, Lembar Pengujian Lab, Diagram Pengawatan, Rencana dan Jurnal PKL, Persiapan UKK, Teaching Factory, Portofolio, Perencanaan Karier dan Sertifikasi, Vocabulary Vokasi, dan Projek Kreatif dan Kewirausahaan. Daftar aktivitas menampilkan yang disarankan sesuai konsentrasi.
- 27 gaya visual selera remaja SMK: Aesthetic study notes, Anime edukasi, Kartun chibi (pelajar SMK dengan APD), Webtoon, Lo-fi pastel, Y2K, Neo-brutalism, Pixel art, Dark mode neon, Neon glow futuristik, Blueprint cetak biru, Workshop industrial, Streetwear dan grafiti, Retro 90an, Sticker pack Gen-Z, 3D toy, Cozy desk, Glassmorphism, Kolase scrapbook, Poster dinamis, dan gaya bersih (flat vector, infografis, isometrik, semi-realistis teknis, minimalis, line art, paper cut). Gaya gelap memakai banyak tinta; untuk cetak hemat pilih gaya terang atau Gaya Halaman Polos.
- Gaya Halaman disarankan otomatis: Laporan praktik atau job sheet (Teknik, Lab, Agri, TIK), Kertas petak (Konstruksi, Akuntansi), Kertas bergaris (Layanan, Bisnis), Lembar projek dan portofolio (kreatif).
- Tampilan: tema glow neon (cyan dan ungu) menggantikan abu-abu; teks tetap kontras tinggi.
- Generator Kode (teka-teki silang, cari kata, sandi Caesar, labirin, grafik fungsi) tetap ada; contoh isinya sudah diganti ke istilah vokasi.
- Menambah konsentrasi atau topik: ubah tabel SB di index.template.html. Topik dipisah tanda |, 5 topik per kelas. Profil aktivitas tiap bidang ada di objek BP (pada versi sumber) atau langsung di kolom ke-6 tiap baris.
- Catatan: isi prompt bersifat panduan; guru perlu menyesuaikan dengan Capaian Pembelajaran dan perangkat ajar sekolah masing-masing.


Fitur terbaru:
- Materi Sumber (opsional): tempel teks atau unggah DOCX, PDF, TXT. Teks dibaca di browser (tidak dikirim ke server). Hanya sekitar 3.000 karakter pertama disisipkan ke prompt; atau centang "Saya akan melampirkan file materi langsung ke AI" agar prompt hanya meminta AI memakai file terlampir. Format .doc lama tidak didukung (simpan ulang sebagai .docx). PDF hasil scan (gambar) tidak punya teks. Pembaca PDF memuat pdf.js dari cdnjs, jadi butuh internet.
- Semua pilihan kosong secara bawaan (aktivitas, pengaturan halaman, profil). Kelas, konsentrasi, dan topik tetap terisi agar situs berfungsi.
- Jenis Aktivitas Rekomendasi AI dan Pengaturan Halaman Rekomendasi AI: centang untuk memilihkan otomatis sesuai paket, konsentrasi, topik, kelas, dan materi. Ubah pilihan manual: centang AI terlepas. Hapus centang AI: semua pilihan panel dikosongkan. Memilih paket siap pakai otomatis mencentang keduanya. Catatan: "AI" di sini adalah aturan rekomendasi di dalam browser, bukan model bahasa.
- Jumlah per aktivitas: tombol spin muncul di kanan nama aktivitas yang dicentang (1-10), bisa diatur AI atau manual.
- Jumlah Halaman: total aktivitas dibagi rata ke jumlah halaman (mis. 3 aktivitas + 1 halaman = satu halaman gabungan; 30 aktivitas + 3 halaman = 3 halaman).
- Kunci Jawaban: dibuat per 3 halaman isi; prompt meminta AI melampirkan halaman isi yang sudah jadi, memakai format jawaban per jenis aktivitas, dan halaman isi diminta punya satu jawaban pasti. Aktivitas Generator Kode memakai kunci dari Generator Kode (sudah diuji konsisten).

Memperbarui situs yang sudah ada di GitHub:
- Ekstrak ZIP, lalu klik dua kali update-github.bat. Isi username dan nama repository yang sudah ada. File lama di repository akan diganti dengan versi baru.
- deploy-github.bat dipakai hanya untuk membuat repository baru pertama kali.
