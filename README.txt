GENERATOR PROMPT LKPD SLB DAN PENDIDIKAN KESETARAAN
Jenjang: SD/SDLB/Paket A (Kelas I-VI), SMP/SMPLB/Paket B (VII-IX), SMA/SMALB/Paket C (X-XII). Kurikulum Merdeka (Fase A-F).

ISI PAKET
- index.template.html : sumber utama (edit file ini)
- index.html          : hasil jadi (dibuat ulang oleh file .bat)
- Mafaza_GP.png, .nojekyll
- update-github.bat   : MEMPERBARUI repository GitHub yang SUDAH ada
- deploy-github.bat   : membuat repository BARU (pertama kali)

CARA MEMPERBARUI GITHUB YANG SUDAH ADA
1. Ekstrak seluruh isi zip ke satu folder.
2. Klik dua kali update-github.bat.
3. Isi username GitHub dan nama repository yang sudah ada (diingat untuk berikutnya).
4. Skrip mengunduh repository ke folder sementara, menimpa file lama dengan yang baru,
   membuat commit, lalu push. Folder sementara dihapus otomatis.
5. Tunggu 1-3 menit, lalu buka situs dan tekan Ctrl+F5.
Syarat: Git terpasang (git-scm.com) dan sudah login GitHub (jendela login muncul sendiri saat push).
