# Ngambisyuk 1: identitas sendiri

Dibuat dari commit 0b33d8f sampai 7ba87ef. Upload file ini ke akar repo; workflow
"Terapkan update.md" menerapkannya, menggambar ulang maskot, lalu menjalankan build.

### `docs/desain.md`
```markdown
# Desain Ngambisyuk

Pola desain mengikuti acuan [reven-eth](https://github.com/Galang6sa/reven-eth) (app Sinau). Polanya: datar tanpa bayangan, judul besar yang rapat, kartu "jangkar" gelap untuk ringkasan, nav mengambang berbentuk pil, dan maskot berpose di momen penting. Warna, ikon app, dan maskotnya berbeda dari acuan dan diambil dari referensi yang dilampirkan.

![Maskot](gambar/maskot.png)

## Warna

| Token | Nilai | Arti (sama di seluruh app) |
| --- | --- | --- |
| Tinta | `#17161B` | Teks, tombol utama, kartu jangkar, nav |
| Biru | `#3760F9` | Sedang berjalan, aktif, info |
| Lime | `#D2FC59` | Aksi utama, selesai, prestasi. Hanya satu elemen lime per layar |
| Lavender | `#DAD9FB` | Sekunder, pembimbing, persyaratan |
| Coral | `#FF7B67` | Mendesak, lewat tenggat, bahaya |
| Kertas | `#F3F3F7` | Latar halaman (kartu putih di atasnya) |

Setiap warna punya tiga tingkat: *strong* untuk blok penuh, *soft* untuk tile dan tag, dan *ink* untuk teks di atas *soft*. Semua pasangan teks sudah dicek kontrasnya (WCAG AA, minimal 4,5:1). Mode gelap mengikuti setelan HP, dan maskot otomatis berganti ke badan lime.

## Huruf, bentuk, gerak

- **Plus Jakarta Sans** (400 sampai 800), dibundel di app supaya tetap tampil saat offline. Lisensinya OFL, ada di `assets/fonts/OFL.txt`.
- **Judul layar** 40 pt ExtraBold dengan spasi huruf dirapatkan. **Isi** 16 pt.
- **Bentuk**: sudut kartu 28 dp, tombol berbentuk pil, tanpa bayangan. Kartu dibedakan dari latar lewat warna.
- **Gerak**:
  - Elemen yang ditekan mengecil sedikit.
  - Isi layar muncul bertahap, hanya saat layar baru dibuka.
  - Maskot berkedip dan melompat kecil saat diketuk.
  - Semua animasi mati jika "Hapus animasi" di HP aktif.
- **Ikon** memakai Material Rounded, di dalam tile berwarna. Gayanya mengikuti ikon flex: latar pastel dengan glyph senada.

## Trio maskot dan ikon app

Maskot memakai gaya bentuk dasar: badan satu bentuk geometris datar, tanpa tangan dan kaki, garis tepi, bayangan, pipi merah, atau kilau di mata.
Karakternya datang dari bentuk badan dan mata: mata putih besar dengan pupil yang menempel di tepi sesuai arah pandang
(atau mata titik tinta), dan ekspresi yang jelas (melirik, kelopak setengah turun, mata spiral saat panik).

Ada tiga maskot, masing-masing dengan 8 pose. Mereka satu geng, tetapi tidak selalu tampil bersama:
tiap bagian app punya "pemilik", dan mereka baru kumpul di momen besar.

![Trio maskot](gambar/maskot.png)

| Maskot | Sifat | Tampil di |
| --- | --- | --- |
| **Semi**, semanggi biru | Wajah tim, ramah, suka melirik. Empat lingkaran yang menyatu | Tab Tim: daftar tim, isi tim, keluar tim, ajakan membuat tim |
| **Heksa**, segi enam lime | Si kalem yang rapi mencatat | Tab Hari ini (kalimat ringkasan, semua tugas beres), catatan, simpan dari WhatsApp, keluar akun |
| **Koko**, kartu lomba coral | Si heboh: gampang panik, paling semangat merayakan. Kedua matanya menempel | Tab Lomba dan isi card (tahap, deadline, hasil), perubahan ditolak, error |

Tampil bersama (`MascotGroup`):

| Momen | Siapa |
| --- | --- |
| Layar masuk, belum punya tim | Heksa, Semi (melambai, di depan), Koko |
| Card juara | Heksa, Koko (bermahkota, di depan), Semi |
| Card finalis | Semi dan Koko |

Saat bersama, hanya maskot paling depan yang memakai hiasan (konfeti, tanda tanya), dan yang lain melirik ke arahnya,
supaya tetap rapi. Tiap maskot tetap bisa diketuk sendiri-sendiri, berkedip sendiri-sendiri, dan mengambang tidak serempak.

![Tampil bersama](gambar/trio.png)

Pose dan kapan munculnya:

| Pose | Muncul di |
| --- | --- |
| Normal | Keadaan biasa |
| Halo | Layar masuk, beranda |
| Senang | Semua tugas beres, perayaan |
| Mikir | Belum ada isi |
| Panik | Tenggat ≤ 2 hari, lewat tenggat, perubahan ditolak, error |
| Tidur | Tidak ada tugas |
| Juara | Card selesai dengan juara |
| Baca | Catatan kosong, tidak lolos |

Ikon app dipilih lewat `IKON_APP` di `tool/mascot.py`: satu maskot (`semi`, `heksa`, `koko`) atau `trio`.
Bawaannya Semi, karena satu wajah besar paling terbaca di ukuran ikon dan di launcher berbentuk bulat;
pada ikon trio, Heksa dan Koko terpotong di launcher bulat. Ikonnya adaptif dan punya versi monokrom untuk ikon bertema Android 13+.

![Pilihan ikon](gambar/opsi-ikon.png)

Bentuk maskot dan ikon berasal dari satu sumber, `tool/mascot.py`. Script ini menulis `lib/ui/mascot_data.dart` (ketiga maskot),
ikon launcher di `assets/launcher/`, dan gambar pratinjau di `docs/gambar/`. Workflow "Terapkan update.md" menjalankannya otomatis
setiap kali script itu berubah.

## 30 Laws of UX dan penerapannya

Daftar hukum mengikuti [lawsofux.com](https://lawsofux.com/).

| Hukum | Penerapan di app |
| --- | --- |
| Aesthetic-Usability Effect | Satu bahasa visual yang konsisten (warna, sudut, huruf, maskot), sehingga app terasa rapi dan dapat dipercaya. |
| Choice Overload | Tombol + hanya punya 3 pilihan. Filter lomba memakai 6 pil dengan angka. Pilihan yang jarang dipakai masuk menu "Lainnya". |
| Chunking | Ringkasan Hari ini satu kalimat. Kode tim ditulis "K7P Q2M". Undangan dijelaskan dalam 3 langkah bernomor. |
| Cognitive Bias | Hitung mundur dalam hari ("3 hari lagi"), bukan tanggal saja, untuk melawan bias optimis soal waktu. Isian bawaan dipilih yang aman. |
| Cognitive Load | Tugas selesai disembunyikan per kategori. Card arsip tersembunyi. Setiap tugas di beranda membawa nama lombanya. |
| Doherty Threshold | Semua tulisan disimpan ke HP dulu, jadi respons langsung. Spinner baru muncul setelah 400 ms. Animasi di bawah 400 ms. |
| Fitts's Law | Target sentuh minimal 48 dp. Nav dan aksi utama ada di bawah (zona jempol). Lingkaran centang besar di kiri tugas. Dialog dibuka sebagai sheet bawah. |
| Flow | "Simpan & tambah lagi" di sheet tugas. Centang dan batal tanpa dialog. Simpan dari WA langsung ke card. |
| Goal-Gradient Effect | Progres bersegmen (satu segmen per tugas) dan kalimat "Tinggal 2 lagi dari 8". |
| Hick's Law | Pilihan dibatasi dan diberi isian bawaan: kategori, penanggung jawab = aku, tenggat H-1 tahap. Card yang di-pin ada di atas daftar tujuan WA. |
| Jakob's Law | Pola yang sudah akrab: tab bawah, tombol kembali, centang bulat, catatan seperti chat, sheet yang bisa digeser tutup. |
| Law of Common Region | Info satu lomba ada dalam satu kartu. Objektif, timeline, dan orang masing-masing dalam satu wilayah. |
| Law of Proximity | Skala jarak tetap (4, 8, 12, 20, 28). Label diletakkan dekat dengan isinya, dan jarak antarbagian lebih besar. |
| Law of Prägnanz | Bentuk sederhana: maskot datar dari beberapa bentuk dasar, ikon dalam tile, tanpa bayangan dan garis berlebih. |
| Law of Similarity | Warna punya arti tetap: coral = mendesak, lime = selesai, biru = aktif, lavender = pembimbing/persyaratan. Keputusan selalu lime. |
| Law of Uniform Connectedness | Timeline tahap dan langkah status disambung garis, jadi urutannya terbaca sekilas. |
| Mental Model | Tim digambarkan sebagai map, card lomba sebagai map berisi tahap dan tugas, catatan sebagai percakapan, status sebagai langkah. |
| Miller's Law | Beranda menampilkan maksimal 5 tugas (sisanya lewat "Semua"), 8 deadline, dan 3 tab. |
| Occam's Razor | Tanpa AppBar. Gabung dengan kode atau token cukup satu kolom. Semua penambahan lewat satu tombol +. |
| Paradox of the Active User | Tanpa tur. Arahan muncul di layar kosong masing-masing, dan template mengisi card baru. |
| Pareto Principle | Beranda fokus ke yang paling sering dipakai: tugasku dan deadline. Tab Lomba bawaannya hanya menampilkan yang aktif. |
| Parkinson's Law | Tenggat bawaan tugas baru = H-1 tahap aktif. Tahap tanpa tanggal ditandai "Atur deadline". |
| Peak-End Rule | Perayaan dengan maskot saat semua tugas beres, saat juara, dan saat finalis. Tidak lolos ditutup dengan ajakan mencatat pelajaran. |
| Postel's Law | Kode tim menerima huruf kecil, spasi, dan tanda hubung. Link tanpa https diterima. Jam dan tanggal WA dirapikan. Hapus bisa dibatalkan. |
| Selective Attention | Hanya hal penting yang ditulis terang di kartu ringkasan. Tanda bahaya hanya muncul jika ada. Banner hanya jika ada yang perlu dilakukan. |
| Serial Position Effect | Ringkasan di posisi pertama layar, aksi utama di posisi terakhir (bawah). Lomba paling mendesak di urutan atas. |
| Tesler's Law | App yang menanggung kerumitan: template dari guidebook, persyaratan selesai otomatis saat dilampiri, kode vs token dibedakan oleh app. |
| Von Restorff Effect | Lime hanya untuk satu aksi utama per layar (tombol +, Card lomba baru, Tugas baru, Simpan). |
| Working Memory | Sheet selalu menampilkan konteks (judul tugas, nilai sekarang), jadi pengguna tidak perlu mengingat dari layar sebelumnya. |
| Zeigarnik Effect | Jumlah tugas terbuka tampil di tab To-do dan beranda. Tugas selesai dilipat. Tahap tanpa tanggal ditandai "Belum bertanggal". |
```

### `docs/gabung/index.html`
```
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="robots" content="noindex">
<title>Undangan Ngambisyuk</title>
<style>
  :root { --ink:#17161B; --lime:#D2FC59; --blue:#3760F9; --paper:#F4F3F7; --card:#FFFFFF; --muted:#6B6A73; }
  @media (prefers-color-scheme: dark) { :root { --paper:#121116; --card:#1E1D23; --muted:#A3A2AB; } body { color:#F4F3F7; } }
  * { box-sizing: border-box; }
  body { margin:0; min-height:100vh; font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
         background: var(--paper); color: var(--ink); display:flex; justify-content:center; }
  main { width:100%; max-width:440px; padding:28px 22px 40px; }
  .brand { display:inline-flex; gap:8px; align-items:center; font-weight:700; }
  .brand b { background: var(--ink); color: var(--lime); padding:6px 12px; border-radius:99px; }
  @media (prefers-color-scheme: dark) { .brand b { background:#F4F3F7; color:var(--ink); } }
  h1 { font-size:34px; line-height:1.08; margin:28px 0 10px; letter-spacing:-0.5px; }
  p { color: var(--muted); font-size:16px; line-height:1.5; margin:0 0 20px; }
  .code { background: var(--ink); color: var(--lime); border-radius:24px; padding:20px; margin:8px 0 20px; }
  .code small { display:block; color:#A3A2AB; font-size:13px; margin-bottom:6px; }
  .code span { font-size:26px; font-weight:800; letter-spacing:3px; word-break:break-all; }
  .code.long span { font-size:15px; letter-spacing:0.5px; }
  a.btn, button.btn { display:flex; justify-content:center; align-items:center; gap:8px; width:100%; min-height:56px;
         border-radius:99px; border:0; font:inherit; font-weight:700; font-size:17px; text-decoration:none; cursor:pointer; margin-bottom:10px; }
  .primary { background: var(--lime); color: var(--ink); }
  .soft { background: var(--card); color: inherit; }
  ol { padding-left:20px; color: var(--muted); line-height:1.6; margin:24px 0 0; }
  .hide { display:none; }
</style>
</head>
<body>
<main>
  <div class="brand"><b>hihu</b> Lomba</div>
  <h1 id="title">Kamu diundang!</h1>
  <p id="lead">Buka undangan ini di HP Android yang sudah terpasang Ngambisyuk.</p>

  <div class="code" id="codeBox">
    <small id="codeLabel">Kode undangan</small>
    <span id="code">-</span>
  </div>

  <a class="btn primary" id="open" href="#">Buka di Ngambisyuk</a>
  <button class="btn soft" id="copy" type="button">Salin kode</button>
  <a class="btn soft" id="install" href="#">Belum punya app? Unduh di sini</a>

  <ol>
    <li>Masuk ke app dengan Gmail pribadimu.</li>
    <li>Tekan <strong>Buka di Ngambisyuk</strong>, lalu konfirmasi bergabung.</li>
    <li>Tidak terbuka? Di app tekan tombol <strong>+</strong> &gt; <strong>Gabung</strong>, lalu tempel kodenya.</li>
  </ol>
</main>
<script>
  (function () {
    var params = new URLSearchParams(location.search);
    var raw = (params.get('k') || '').trim();
    // Hanya huruf, angka, dan tanda hubung: nilainya ditampilkan dan dipakai di link.
    var code = raw.replace(/[^A-Za-z0-9_-]/g, '').slice(0, 200);
    var owner = location.hostname.split('.')[0];
    var repo = location.pathname.split('/').filter(Boolean)[0] || 'hihu-lomba';
    var releases = 'https://github.com/' + owner + '/' + repo + '/releases/latest';
    var install = document.getElementById('install');
    install.href = releases;

    if (!code) {
      document.getElementById('title').textContent = 'Undangan tidak lengkap';
      document.getElementById('lead').textContent = 'Link ini tidak berisi kode. Minta link baru dari ketua tim.';
      document.getElementById('codeBox').className += ' hide';
      document.getElementById('open').className += ' hide';
      document.getElementById('copy').className += ' hide';
      return;
    }

    var isToken = code.length > 12;
    document.getElementById('code').textContent = isToken ? code : code.toUpperCase();
    if (isToken) {
      document.getElementById('codeBox').className += ' long';
      document.getElementById('codeLabel').textContent = 'Token undangan lomba (berlaku 7 hari, untuk satu orang)';
    } else {
      document.getElementById('codeLabel').textContent = 'Kode tim';
    }

    var appLink = 'ngambisyuk://gabung?k=' + encodeURIComponent(code);
    var isAndroid = /Android/i.test(navigator.userAgent);
    var open = document.getElementById('open');
    open.href = isAndroid
      ? 'intent://gabung?k=' + encodeURIComponent(code) +
        '#Intent;scheme=ngambisyuk;package=com.bolisa.ngambisyuk;S.browser_fallback_url=' +
        encodeURIComponent(releases) + ';end'
      : appLink;
    if (!isAndroid) {
      document.getElementById('lead').textContent = 'Ngambisyuk saat ini hanya untuk Android. Buka link ini di HP Android-mu.';
    }

    document.getElementById('copy').addEventListener('click', function () {
      var btn = this;
      var done = function () { btn.textContent = 'Kode disalin'; setTimeout(function () { btn.textContent = 'Salin kode'; }, 2000); };
      if (navigator.clipboard && navigator.clipboard.writeText) {
        navigator.clipboard.writeText(code).then(done, function () { prompt('Salin kode ini:', code); });
      } else {
        prompt('Salin kode ini:', code);
      }
    });
  })();
</script>
</body>
</html>
```

### `docs/keputusan.md`
```markdown
# Dokumen keputusan: app manajemen tim lomba

Dec 11, 2026 · @autoBPMN

## Konsep akhir

Aplikasi Android untuk tim mahasiswa yang ikut lomba, berpusat pada card lomba, untuk mengatasi miskom, progres yang tidak terlacak, dan keputusan yang hilang di grup WA. Dipakai sendiri dulu oleh tim 3–4 orang, lalu disiapkan menjadi produk berbayar per tim.

Jenis lomba yang dilayani: karya tulis/akademik, hackathon, dan IT/tech business product.

| Pain point tim | Jawaban di aplikasi |
| --- | --- |
| Miskom | Feed catatan dan keputusan per card, push notification saat ditugaskan atau dikomentari |
| Progres tidak terlacak | Posisi tahap, pecahan tugas selesai per tahap, tanda bahaya |
| Bingung yang dikerjakan | Beranda "Hari ini" lintas tim, tampilan "tugasku" |
| Jadwal nabrak | Ajakan ketemu: 2–4 pilihan waktu, anggota memilih |
| Bingung objektif | Bagian objektif di card: target, kriteria penilaian, ide utama |
| Bingung timeline | Timeline tahapan bertanggal, hitung mundur ke deadline terdekat |
| Diskusi tidak terdokumentasi | Catatan dan keputusan yang selalu ditambah, tidak diedit; pesan WA bisa disimpan ke card lewat menu Bagikan |

Prinsip produk:

- Setiap input di aplikasi harus lebih cepat daripada mengetik di grup WA.
- Tidak bersaing dengan chat WA; tugas aplikasi adalah menangkap hasil diskusi.
- Data milik tim, bukan milik individu.

## Keputusan teknis

Stack MVP: Flutter untuk Android, Supabase sebagai backend, PowerSync untuk sinkron offline, dan FCM untuk push. Semuanya bisa dipakai gratis tanpa kartu kredit.

| Aspek | Keputusan | Alasan |
| --- | --- | --- |
| Bentuk tampilan | App Android (Flutter) dulu, web dibangun paling akhir | Pain point tim adalah koordinasi singkat yang terjadi di HP |
| Pengguna iPhone | Pembimbing memakai web kecil terpisah, tanpa install | Tidak ada anggota tim yang memakai iPhone atau Mac |
| Web pembimbing | Web kecil terpisah (React + supabase-js, online saja), bukan Flutter web | Fiturnya sempit: baca card, komentar, review; RLS yang sama sudah menjaga aksesnya |
| Backend | Supabase: Postgres, Auth, Storage, Edge Functions | Data penuh relasi, gratis tanpa kartu, Postgres bisa dipindah |
| Sinkron dan offline | PowerSync (SQLite lokal yang tersinkron dengan Supabase), offline level 2 | Tim pernah butuh menulis saat tidak ada sinyal |
| Aksi offline | Boleh: centang/ubah status to-do, tambah to-do, tambah catatan/komentar. Harus online: hapus, ubah anggota/peran, undangan, upload file, edit teks panjang | Daftar pendek mengurangi bentrok dan bug |
| Bentrok data | Perubahan terakhir yang menang, per kolom, dengan label "diubah oleh siapa, kapan" | Tim kecil, bentrok jarang |
| Login | Google saja di MVP, dengan Gmail pribadi; OTP email ditambah bersama web pembimbing | Akun Google kampus sering diblokir admin kampus untuk app pihak ketiga |
| Gabung tim | Link undangan (kedaluwarsa 7 hari, bisa dicabut) + kode tim 6 karakter; pembimbing dan tamu lewat undangan sekali pakai per card | Mengurangi gesekan saat onboarding; undangan card tidak bisa diteruskan ke orang lain |
| Push notification | FCM (project Firebase hanya untuk pengiriman pesan) + Edge Function Supabase | FCM gratis tanpa kartu |
| Build dan rilis | GitHub Actions: setiap push ke main menjalankan analisis, tes, build APK, tanda tangan, lalu terbit di GitHub Releases; app menampilkan banner versi baru | Tidak perlu Flutter di laptop; menit build gratis untuk repo publik |
| Perubahan database | Migration, tes izin, dan cek "aturan sinkron sama dengan RLS" jalan otomatis di CI; penerapan ke Supabase lewat workflow manual | Perubahan izin tidak pernah masuk tanpa dites |
| Rahasia | Keystore, password database, dan token disimpan di GitHub Secrets; API key AI hanya di Edge Function | Repo tetap aman walau publik |
| Distribusi MVP | Akun limited distribution Android (gratis, maksimal 20 perangkat) | Indonesia sudah terkena aturan verifikasi developer Android sejak 30 September 2026 |
| Distribusi berbayar | Play Store (25 USD sekali bayar + closed test 12 tester selama 14 hari); iOS (99 USD per tahun) | Ditunda sampai fase produk |

Fondasi yang wajib sejak hari pertama:

1. ID dibuat di HP (UUID), bukan oleh server.
2. Setiap baris punya waktu dibuat dan waktu diubah.
3. Semua akses data lewat satu lapisan data, bukan langsung dari layar.
4. Catatan, komentar, dan keputusan disimpan sebagai entri baru, tidak diedit beramai-ramai.
5. Izin tabel eksplisit + Row Level Security (RLS) di setiap tabel.
6. Rutinitas backup manual, karena paket gratis Supabase tidak menyertakan backup otomatis.

Catatan paket gratis: project Supabase dan instance PowerSync sama-sama dinonaktifkan setelah 1 minggu tanpa aktivitas, jadi perlu diaktifkan lagi setelah masa sepi lomba.

## Model data dan hak akses

Tim adalah kelompok tetap; setiap card lomba punya peserta, pembimbing, dan tamu sendiri, karena pembimbing ditunjuk per lomba dan anggota sering berbeda dari satu lomba ke lomba lain.

Entitas inti:

- **Akun**: satu orang, bisa masuk ke banyak tim.
- **Tim** dan **keanggotaan**: peran per tim (ketua atau anggota), status (aktif atau keluar).
- **Card lomba**: milik satu tim, punya status, hasil, dan tahapan.
- **Peserta card**: label siapa yang ikut lomba itu, dipakai untuk filter dan penugasan, bukan pembatas akses.
- **Akses khusus card**: pembimbing (lihat dan komentar) atau tamu (orang luar tim yang ikut lomba ini; menulis hanya di card ini, bisa ditugaskan).
- **Isi card**: tahapan, kategori to-do, to-do, catatan/keputusan, file, ajakan ketemu.
- **Undangan**: link atau kode per tim untuk anggota; undangan sekali pakai per card untuk pembimbing atau tamu.

| Aksi | Ketua | Anggota | Tamu card | Pembimbing card |
| --- | --- | --- | --- | --- |
| Lihat card | Semua card tim | Semua card tim | Hanya card-nya | Hanya card bimbingannya |
| Buat dan edit to-do, catatan, tahapan | Ya | Ya | Ya, di card-nya | Tidak |
| Upload file | Ya | Ya | Ya, di card-nya | Tidak |
| Komentar dan masukan | Ya | Ya | Ya | Ya |
| Ditugaskan to-do | Ya | Ya | Ya, di card-nya | Tidak |
| Undang anggota baru | Ya | Ya, sebagai anggota | Tidak | Tidak |
| Undang tamu atau pembimbing ke card | Ya | Ya | Tidak | Tidak |
| Keluarkan anggota, ubah peran | Ya | Tidak | Tidak | Tidak |
| Arsipkan card | Ya | Ya | Ya, card-nya | Tidak |
| Hapus card permanen | Ya | Tidak | Tidak | Tidak |

| Kasus tepi | Penanganan | Fase |
| --- | --- | --- |
| Anggota keluar atau dikeluarkan | Status jadi "keluar", akses langsung dicabut, catatan dan file tetap ada dengan label mantan anggota | MVP |
| To-do milik orang yang keluar | Otomatis jadi "belum ditugaskan", ketua diberi tahu | MVP |
| Satu-satunya ketua mau keluar | Ditolak sampai ada ketua lain; tim boleh punya lebih dari satu ketua | MVP |
| Dikeluarkan saat HP offline | Perubahan offline ditolak server dan pengguna diberi tahu; data tim di HP terhapus saat sinkron berikutnya | MVP |
| Satu orang jadi anggota sekaligus pembimbing | Hak akses gabungan; label pembimbing hanya di card bimbingannya | MVP |
| Link undangan tim bocor | Kedaluwarsa 7 hari, bisa dicabut, peran default selalu anggota | MVP |
| Undangan card diteruskan ke orang lain | Undangan pembimbing dan tamu hanya bisa dipakai satu orang | MVP |
| Orang luar ikut satu lomba | Masuk sebagai tamu card: hanya melihat dan menulis di card itu, tidak melihat card lain | MVP |
| Akses tamu dicabut | To-do tamu yang belum selesai otomatis jadi "belum ditugaskan"; catatannya tetap ada | MVP |
| Card selesai | Diarsipkan jadi baca-saja; hapus permanen oleh ketua lewat tempat sampah 30 hari | MVP |
| Card dipindah ke tim lain | Diganti fitur duplikat card ke tim lain (sekaligus template) | Nanti |
| Akun dihapus | Nama jadi "Pengguna terhapus", data tim tetap; fitur hapus akun disiapkan sebelum masuk Play Store | Nanti |

Aturan teknis: tabel keanggotaan dan akses card adalah satu-satunya sumber kebenaran izin, dibaca oleh RLS Supabase dan aturan sinkron PowerSync. Keluar, arsip, dan hapus akun berupa perubahan status, bukan penghapusan baris. Jika nanti berbayar, unit langganannya adalah tim.

## Desain card lomba

Card harus menjawab lima pertanyaan dalam lima detik: tujuan kita apa, sekarang di tahap apa dan deadline berikutnya kapan, aku harus mengerjakan apa, sudah sejauh mana, dan apa yang sudah diputuskan.

| Bagian | Isi |
| --- | --- |
| Header | Nama lomba, penyelenggara, link guidebook, jenis lomba, status, hitung mundur ke deadline terdekat |
| Objektif | Target (lolos final, juara), kriteria penilaian dari guidebook, ide atau judul utama dalam satu kalimat |
| Timeline tahapan | Tahap bertanggal: pendaftaran, pengumpulan, pengumuman, final; tiap tahap bisa ditandai lolos atau gugur |
| To-do per kategori | Penanggung jawab, tenggat, tautan opsional ke tahap |
| Persyaratan | Dilebur ke kategori to-do "Administrasi" dengan slot lampiran; item beres saat file dilampirkan |
| Catatan dan keputusan | Feed catatan rapat, masukan pembimbing, dan keputusan yang bisa disematkan |
| Peserta, tamu, dan pembimbing | Siapa yang ikut, tamu dari luar tim, dan siapa yang membimbing lomba ini |
| Ajakan ketemu | 2–4 pilihan waktu, anggota memilih, waktu dengan suara terbanyak dipakai |

Sengaja tidak ada: chat di dalam card, Gantt chart, custom field, pelacak waktu, subtask bertingkat, dan membaca kalender HP.

**Status card**: Diincar → Persiapan daftar → Berjalan → Selesai. "Lolos tahap" dicatat di timeline, bukan di status. Saat selesai, hasil wajib diisi: juara (peringkat), finalis, tidak lolos, atau batal. Kolom hasil ini menjadi riwayat prestasi tim.

**Template per jenis lomba** membuat kategori to-do, tahapan, persyaratan administrasi, dan berkas wajib sekaligus. Isinya disusun dari pola guidebook lomba mahasiswa 2026; tanggal tahapan diisi dari guidebook lomba yang diikuti, dan semua isi bisa diubah per card.

| Jenis | Kategori to-do | Tahapan | Persyaratan dan berkas (selesai saat dilampirkan) |
| --- | --- | --- | --- |
| Karya tulis | Administrasi, Riset & data, Penulisan, Presentasi | Pendaftaran & abstrak → Pengumpulan full paper → Pengumuman finalis → Presentasi final | KTM atau surat mahasiswa aktif, surat orisinalitas bermaterai, surat delegasi/rekomendasi dosen, formulir, bukti bayar; abstrak, full paper, slide final |
| Hackathon | Administrasi, Produk & dev, Desain, Pitching | Pendaftaran & proposal ide → Penyisihan: prototype & video demo → Pengumuman finalis → Final: demo & pitching | KTM atau surat mahasiswa aktif, formulir, bukti bayar; proposal ide, link repo, link prototype, desain (Figma), video demo, pitch deck |
| Business plan | Administrasi, Riset pasar, Model bisnis, Pitching | Pendaftaran → Pengumpulan proposal → Pengumuman finalis → Pitching final | KTM atau surat mahasiswa aktif, surat orisinalitas bermaterai, formulir, bukti bayar; Business Model Canvas, proposal business plan, pitch deck, video pitching |
| Lainnya | Administrasi, Persiapan, Pelaksanaan | Pendaftaran → Pengumpulan karya → Final | KTM atau surat mahasiswa aktif, formulir |

Contoh guidebook acuan: [LKTI OLIVIA UNESA 2026](https://olivia.unesa.ac.id/wp-content/uploads/2026/04/7.-BUKU-PANDUAN-Scientific-Paper_FIX-13.04.2026.pdf), [KMIPN 2026](https://kmipn.poliupg.ac.id/storage/dokumen/djM2XEQphH9S2Qqkjh35Md7WhYyYGnRQKOWNwVCx.pdf), [NIC Pekan IT 2026](https://himtika.cs.unsika.ac.id/pekan-it/files/Guidebook%20NIC.pdf).

To-do bisa dilihat per kategori (default), per orang ("tugasku"), dan per tahap. Kategori hanya satu tingkat.

**Progres** tidak ditampilkan sebagai satu angka persen, melainkan tiga sinyal yang dihitung di HP sehingga tetap jalan offline:

1. Posisi: tahap sekarang dan sisa hari ke deadline tahap itu.
2. Pecahan: berapa tugas tahap ini yang sudah selesai dari totalnya.
3. Tanda bahaya: tugas lewat tenggat dan persyaratan tanpa lampiran; tidak muncul jika semuanya aman.

**Beranda** dibuka dengan "Hari ini": tugasku dan deadline terdekat dari semua tim dan card, ditambah card yang di-pin.

## Tampilan dan UX

Tampilan memakai pola acuan reven-eth: datar tanpa bayangan, judul besar, kartu ringkasan gelap, nav pil mengambang. Warna, ikon app, dan maskotnya baru. Rinciannya, termasuk penerapan 30 Laws of UX, ada di `docs/desain.md` di repo.

| Aspek | Keputusan |
| --- | --- |
| Warna | Tinta #17161B, biru #3760F9, lime #D2FC59, lavender #DAD9FB, plus coral untuk mendesak. Setiap warna punya arti tetap di seluruh app |
| Huruf | Plus Jakarta Sans, dibundel di app supaya tetap tampil saat offline |
| Maskot | Trio bergaya bentuk dasar datar (tanpa tangan, kaki, pipi merah, kilau, bayangan), masing-masing 8 pose. Semi (semanggi biru) di tab Tim, Heksa (segi enam lime) di tab Hari ini dan catatan, Koko (kartu lomba coral, mata menempel) di tab Lomba dan isi card. Tampil bersama hanya di layar masuk, belum punya tim, dan card juara/finalis |
| Ikon app | Semi mengintip dari bawah di atas lime (bisa diganti ke Heksa, Koko, atau trio lewat `IKON_APP`); adaptif, dengan versi monokrom |
| Navigasi | Tiga tab (Hari ini, Lomba, Tim) dan satu tombol + lime |
| Mode gelap | Mengikuti setelan HP |
| Gerak | Animasi singkat (di bawah 400 ms), mati jika "Hapus animasi" aktif |

## Fitur MVP vs nanti

MVP dibagi dua: inti (yang dibangun pertama) dan akhir (tepat setelah inti dipakai tim). Sisanya menunggu bukti kebutuhan.

| Fitur | Fase |
| --- | --- |
| Login Google, buat tim, undang lewat link atau kode | MVP inti |
| Card lomba: header, objektif, timeline, status dan hasil | MVP inti |
| Template per jenis lomba: kategori, tahapan, persyaratan, berkas | MVP inti |
| To-do per kategori, penugasan, tenggat, persyaratan dengan lampiran | MVP inti |
| Feed catatan dan keputusan | MVP inti |
| Simpan pesan WA ke card lewat menu Bagikan | MVP inti |
| Tamu card dan pembimbing per card, lewat undangan sekali pakai | MVP inti |
| Beranda "Hari ini" lintas tim, pin card, daftar lomba dari tim lain | MVP inti |
| Offline level 2 (PowerSync) | MVP inti |
| File: link (Drive atau URL lain) dan upload ke Supabase Storage maks. 20 MB, dengan kategori tetap | MVP inti |
| Build dan rilis otomatis di GitHub, banner versi baru di app | MVP inti |
| Pengingat lokal deadline (tanpa izin alarm tepat waktu) | MVP inti |
| Tombol "Tambah ke kalender" dan "Pasang alarm" (diserahkan ke app bawaan) | MVP akhir |
| Push FCM untuk 3 kejadian: ditugaskan, masukan pada tugas, minta review (deadline lewat pengingat lokal) | MVP akhir |
| Ajakan ketemu (polling waktu) | MVP akhir |
| "Minta review" ke pembimbing pada to-do atau file | MVP akhir |
| Panduan penghemat baterai untuk HP Xiaomi, Oppo, Vivo, Realme (dibuat 12 Des) | MVP akhir |
| File offline per file, dibersihkan saat card diarsipkan | MVP akhir |
| Recap lomba dari data + 3 pertanyaan evaluasi, dibagikan sebagai teks | Nanti |
| Web kecil untuk pembimbing + OTP email | Nanti |
| Google Drive Picker (scope drive.file) | Nanti |
| AI: impor guidebook menjadi tahapan dan persyaratan | Nanti |
| Widget layar utama "Tugasku hari ini" | Nanti |
| Duplikat card ke tim lain | Nanti |
| AI chat per card atas data tim | Fase berbayar |
| Play Store, iOS, hapus akun dari dalam app | Fase berbayar |

Aturan izin HP: izin diminta saat dibutuhkan dengan alasan yang jelas, dan aplikasi tetap berfungsi jika izin ditolak. Aturan Play Store diikuti sejak awal walaupun distribusi MVP belum lewat Play Store.

## Keputusan topik 5–9

Topik 5–9 memakai pilihan di bawah sampai data pemakaian membantahnya. Prinsipnya: MVP tidak menambah verifikasi Google, biaya bulanan, atau risiko bocornya karya tim.

| Topik | Keputusan | Ditunda | Dibahas ulang saat |
| --- | --- | --- | --- |
| 5. Google Drive | Link (Drive atau URL lain) + upload ke Supabase Storage maks. 20 MB per file; saat menempel link Drive, app mengingatkan untuk membuka akses ke tim | Drive Picker dengan scope drive.file (non-sensitif, file tetap di Drive pemiliknya). Scope Drive penuh tidak dipakai | Link sering tidak bisa dibuka anggota, atau kuota 1 GB mulai menipis |
| 5. Folder dokumen | Kategori tetap per file: Administrasi, Referensi & daftar pustaka, Data primer, Data sekunder, Lampiran, Dokumentasi | Folder buatan sendiri | Ada kategori yang terus kosong atau terus kurang |
| 6. AI | Tidak ada di MVP. Fitur AI pertama: impor guidebook (dokumen publik) menjadi tahapan, tanggal, dan persyaratan yang dikonfirmasi pengguna. API key hanya di Edge Function, kuota per tim | AI chat atas draf dan catatan tim, hanya dengan API berbayar: kuota gratis Gemini memakai isi prompt untuk mengembangkan produk Google dan bisa dibaca reviewer | Fitur inti sudah dipakai rutin |
| 7. Pembimbing | Lihat card dan memberi masukan/komentar. Berikutnya: "Minta review" pada to-do atau file, pembimbing menandai "sudah direview" | Persetujuan formal dan penilaian; web kecil terpisah untuk pembimbing iPhone | Pembimbing pertama mulai memakai |
| 8. Diferensiasi | Alat eksekusi lomba, bukan info lomba atau cari tim: template dari guidebook, checklist persyaratan, "Hari ini", simpan dari WA, tamu dan pembimbing per card, riwayat prestasi. Hipotesis harga: gratis untuk 1 tim; berbayar per tim untuk card aktif tanpa batas, AI, dan export recap | Penjualan ke kampus atau ormawa untuk rekap prestasi | Setelah dipakai satu musim lomba |
| 9. Recap | Disusun dari data saat card selesai (hasil, tahapan lolos/gugur, keputusan, berkas, anggota) + 3 pertanyaan evaluasi; dibagikan sebagai teks lewat menu Bagikan | Export PDF untuk LPJ atau SKPI; recap dengan AI | Card pertama selesai |

Sumber: [Scope Google Drive API](https://developers.google.com/workspace/drive/api/guides/api-specific-auth), [Ketentuan tambahan Gemini API](https://ai.google.dev/gemini-api/terms).

## Keputusan implementasi MVP akhir (11 Des 2026)

Semua fitur MVP akhir sudah dibangun kecuali panduan penghemat baterai. Pilihan yang diambil:

| Hal | Keputusan | Alasan |
| --- | --- | --- |
| Pengingat deadline | Dijadwalkan di HP (tanpa server, tanpa izin alarm tepat waktu): H-n dan hari-H untuk tugasku dan tahap lomba, jam dan H-n bisa diatur di Akun. Izin notifikasi diminta saat pertama memasang deadline | Jalan tanpa sinyal dan tanpa biaya; izin diminta saat jelas gunanya |
| Push | Hanya kabar dari orang lain (ditugaskan, minta review, masukan). App mengirim kejadian ke Edge Function `kirim-notifikasi` setelah perubahan sampai di server; function memeriksa pengirim lewat RLS. Opsional: tanpa Firebase, app tetap jalan | Deadline sudah ditangani pengingat lokal, jadi push tidak perlu jadwal di server |
| Link undangan | Halaman statis di GitHub Pages (`docs/gabung/`) membuka app lewat skema `ngambisyuk://`; kode tetap tertulis di pesan untuk diketik manual | Gratis, tanpa domain dan tanpa verifikasi App Links; konfirmasi sebelum bergabung mencegah salah gabung |
| Hapus lomba | Ketua memindahkan ke tempat sampah; pulihkan atau hapus permanen; pg_cron menghapus otomatis setelah 30 hari | Salah hapus bisa diperbaiki; anggota biasa cukup mengarsipkan |
| Minta review | Per tugas. "Sudah direview" = ada masukan pembimbing setelah permintaan, jadi pembimbing tidak perlu hak menulis tugas | RLS pembimbing tetap sempit (hanya menambah komentar/masukan) |
| Berkas offline | Simpan per berkas atas pilihan pengguna, dibersihkan saat lomba diarsipkan, dihapus, atau berkasnya dihapus; total ukurannya tampil di Akun | Batas angka ditentukan setelah melihat pemakaian |
| Kalender dan alarm | Diserahkan ke app bawaan lewat intent; alarm hanya untuk deadline dalam 24 jam (12 Des: tambah banyak sekaligus memakai izin kalender) | Tanpa izin alarm tepat waktu |
| Sinkron PowerSync | Client Auth wajib menerima audience `authenticated` | Tanpa itu sinkron ditolak (`PSYNC_S2105`) jika koneksi database lewat pooler |

## Keputusan gelombang 12 Des 2026

Semua saran yang disetujui dikerjakan dalam satu gelombang, termasuk perkenalan trio, hapus akun, dan widget.
Rekomendasi lomba lintas tim tidak ikut, karena bertentangan dengan posisi "alat eksekusi lomba" dan butuh moderasi.

| Hal | Keputusan | Alasan |
| --- | --- | --- |
| Folder berkas | Bertingkat seperti Drive, menggantikan kategori tetap. Lomba baru punya folder awal (Administrasi, Referensi, Data primer, Data sekunder, Deliverable, Dokumentasi). Menghapus folder memindahkan isinya ke folder di atasnya | Pilihan pengguna; isi tidak pernah hilang karena salah hapus folder |
| Timeline | Gantt dan kalender bulan, dibuat otomatis dari data yang ada. Tanggal mulai tugas opsional (kosong = tanggal tugas dibuat) | Pengguna meminta tampilan Gantt; tidak menambah isian wajib, jadi alasan lama menolak Gantt tetap terjaga |
| Notifikasi catatan | Hanya @mention dan keputusan baru (plus masukan pembimbing) | Tidak menjadi grup chat kedua |
| AI | Prompt yang disalin ke AI pilihan pengguna + tempel hasil JSON dengan pratinjau | Fitur AI pertama tanpa biaya API dan tanpa kunci di app |
| Tabel objektif | Kriteria (bobot %) dan hadiah disimpan sebagai JSON di baris lomba | Jarang diubah bersamaan, ikut offline tanpa tabel baru |
| Logo | Gambar kecil (maks. 192 px) disimpan base64 di baris tim/lomba | Tampil offline, tanpa aturan Storage baru |
| Foto | Dikecilkan ke 1600 px JPEG sebelum diunggah | Kuota Storage gratis 1 GB |
| Recap | Animasi per lomba dan per tahun di dalam app; dibagikan sebagai gambar poster | Ekspor video terlalu berat untuk HP dan CI |
| Hapus akun | Keluar dari semua tim, nama jadi "Pengguna terhapus", akun login dihapus lunak; ketua terakhir harus menunjuk ketua lain dulu | Data tim tetap utuh |
| Widget | Kode Android native sendiri (tanpa plugin), membaca berkas JSON yang ditulis app | Lebih sedikit dependensi; diperbarui saat app dibuka atau tersinkron |
| Pembersih Storage | Trigger mencatat berkas terhapus; Edge Function dipanggil workflow GitHub tiap 3 hari | Sekaligus menjaga Supabase gratis tetap aktif |

## Revisi 12 Des 2026 (malam)

| Hal | Keputusan | Alasan |
| --- | --- | --- |
| Periode tahap | Tahap boleh punya tanggal mulai (mis. pendaftaran 7–14 Sep). Di Gantt dan kalender tampil sebagai satu batang panjang; tanpa tanggal mulai tetap satu titik. AI guidebook ikut mengisi tanggal mulai | Pengguna sulit membaca rentang dari titik deadline saja |
| Kalender bulan | Batang membentang lintas hari seperti kalender Google, maksimal tiga lajur per minggu, sisanya "+n" | Rentang 7–14 Sep langsung terbaca tanpa membuka tiap tanggal |
| Tahan lama | Mode pilih bersama untuk lomba, tim, anggota, tugas, dan berkas dalam folder. Aksi muncul di bar atas; yang berlaku untuk satu item saja (ganti nama, buka) hanya tampil jika satu yang dipilih | Satu pola untuk semua daftar, lebih cepat untuk aksi massal |
| Bubarkan tim | Hanya ketua, lewat RPC di server, wajib mengetik nama tim. Menghapus permanen seluruh isi tim untuk semua anggota; berkas Storage masuk antrean pembersihan | Aksi paling merusak di app; dua lapis konfirmasi dan dicek ulang di server |
| Foto profil | Foto galeri dipotong persegi 256 px JPEG, disimpan base64 di profil (maks. 90 KB); atau karakter trio dengan warna latar; bawaan = foto akun Google, cadangan inisial | Tampil offline untuk rekan setim tanpa aturan Storage baru |
| Ikon app | Empat pilihan (Semi, Heksa, Koko, Trio) lewat activity-alias Android. Setelah update ini, ikon di layar utama mungkin perlu dipasang ulang sekali dari laci app | Tanpa plugin tambahan; risiko sekali di update pertama |
| Tombol + | Tiga ubin besar (lomba baru paling menonjol) + jalan pintas "Lomba dari guidebook (AI)" dan "Jadwal" | Pilihan utama tetap tiga (Hick's Law), jalan pintas untuk alur yang sering dipakai |
| Login | Latar kotak-kotak dihapus | Permintaan pengguna; layar lebih bersih |

## Gelombang 12 Des 2026 (pagi)

| Hal | Keputusan | Alasan |
| --- | --- | --- |
| Geser tugas | Kanan = selesai (persyaratan: lampirkan), kiri = tunda: tenggat lewat/hari ini/kosong pindah ke besok, tenggat masa depan mundur 1 hari. Selalu bisa dibatalkan | Aksi harian paling sering, satu gerakan |
| Cek kesiapan H-3 | Persyaratan tanpa berkas: pengingat lokal 3 hari sebelum deadline efektif (tenggat tugas, deadline tahapnya, atau tahap terdekat) di HP PJ; yang belum ada PJ ke ketua. Kartu "Cek kesiapan" di lomba + tombol ingatkan lewat WA | Tanpa server dan biaya, sejalan dengan pengingat deadline; WA untuk mendorong orang lain |
| Awal periode | Pengingat "Mulai hari ini" pada hari mulai tahap berperiode | Memanfaatkan tanggal mulai tahap |
| Beban kerja | Tugas aktif, lewat tenggat, dan tenggat minggu ini per anggota di halaman tim; jumlah tugas aktif tampil saat memilih PJ | Pembagian tugas lebih adil tanpa layar baru |
| Template tim | Tabel `team_templates` (tersinkron), isinya struktur lomba tanpa tanggal, orang, catatan, dan berkas. Semua anggota bisa membuat; hapus oleh pembuat atau ketua. Dipakai di langkah pertama lomba baru | Lomba tahunan tidak perlu disusun ulang |
| Ekspor PDF | Dibuat di HP dengan paket `pdf` (Dart murni, jalan offline): laporan LPJ/SKPI dan proposal bantuan dana. RAB dan isian (tingkat, kampus, kota, tujuan, NIM) disimpan di lomba | Tanpa server; isian tidak diketik ulang |
| Kalender HP | Menulis langsung lewat CalendarContract (kode Kotlin sendiri); izin kalender diminta saat tombol ditekan. Acara yang sama diperbarui, tidak dobel | Mengubah keputusan lama "tanpa izin kalender", karena menambah banyak jadwal sekaligus tidak bisa lewat intent satu per satu |

## Gelombang audit UX 12 Des 2026 (satu update)

Hasil audit UX dan revisi pengguna dikerjakan dalam satu `update.md`.

| Hal | Keputusan | Alasan |
| --- | --- | --- |
| Navigasi | Tiga tab (Hari ini, Lomba, Tim) + tombol + yang memekar menjadi panel 4 kolom: Tugas, Unggah, Catatan, To-do AI, Lomba, Guidebook AI, Tim, Gabung. Tombol + berubah jadi ×; tombol kembali menutup panel | Referensi pengguna (Opsi A); aksi yang sering dipakai satu ketukan dari mana saja |
| Notifikasi | Notifikasi bawaan HP, tanpa tab notifikasi di app. Kanal terpisah (tugas, review, sebutan, deadline, kesiapan, ringkasan), dikelompokkan per lomba, tombol Selesai dan Tunda di notifikasi tugas, ketukan membuka tugas atau catatannya | Pilihan pengguna; tidak menambah layar, pengguna mengatur suara per jenis di pengaturan HP |
| Ringkasan pagi | Satu notifikasi tenang per hari (bawaan jam 6, bisa diubah atau dimatikan), hanya di hari yang ada tenggat, tugas lewat, atau tahap dekat | Pengganti tab notifikasi tanpa spam |
| Profil | Avatar 56 dp dengan lencana gigi di kanan atas tiap tab, membuka "Profil & pengaturan" | Dulu susah dipencet dan pengaturan susah dicari |
| Tahap aktif | Otomatis dari tanggal hari ini (periode yang mencakup hari ini, lalu deadline terdekat, lalu tahap tanpa tanggal, lalu "Menunggu hasil"); ketua bisa memilih manual (`cards.current_stage_id`) | Lomba bertahap; default benar tanpa diisi |
| Per tahap | Tujuan tahap, kriteria penilaian, dan berkas wajib per tahap (tidak dicampur dengan kriteria umum). AI guidebook mengisinya per tahap. Tab Tugas memfilter tahap aktif secara bawaan | Penilaian tiap tahap berbeda; to-do fokus ke tahap berjalan |
| Kalender | Satu kalender dengan dua lapisan yang bisa dicentang: Timeline lomba (tahap) dan Timeline tim (tugas). Lapisan yang tidak dicentang tampil samar, bukan hilang. Bisa dibagikan sebagai gambar | Jawaban pengguna; rencana tim tetap terlihat terhadap deadline resmi |
| Berkas | Tampilan daftar atau kotak seperti Drive, thumbnail gambar, pratinjau gambar dan PDF di dalam app (PdfRenderer bawaan Android), kamera langsung, antrean unggah yang lanjut sendiri saat sinyal kembali | Tidak perlu pindah ke browser untuk mengecek isi |
| Pilih banyak | Tahan lama di semua daftar + tombol "Pilih" yang terlihat; menu satu item lewat tombol ⋯ | Tahan lama dulu kadang hanya membuka menu |
| To-do AI | Prompt menyusun to-do per tahap/fokus, ditempel balik dengan pratinjau; tahap, kategori, dan PJ dicocokkan dengan nama | Mengikuti pola AI guidebook tanpa API key |
| Dana/RAB | Layar Dana sendiri yang menyimpan langsung, dipakai proposal | RAB dulu hanya tersimpan saat membuat PDF |
| PDF | Tiga layout (Formal kampus: Times 12, margin 4-4-3-3; Modern; Ringkas tanpa sampul). Sampul berlogo institusi + lomba/tim, kop surat, kolom tanda tangan yang bisa diatur (pengusul, mengetahui, menyetujui) dengan susunan kampus/sekolah; kop dan penanda tangan bisa jadi bawaan tim (ketua) | Format proposal/LPJ kampus dan sekolah butuh beberapa pihak bertanda tangan dan logo di sampul |
| Portofolio | PDF semua lomba selesai milik pengguna dari Profil | Untuk SKPI, beasiswa, CV |
| Recap | Paspor + scrapbook: sampul, halaman data dengan baris mesin, satu cap bertanggal per tahap (Lolos/Gugur/Diikuti/Menanti), halaman tempel (polaroid dokumentasi, keputusan yang disematkan, hari tersibuk), turus kontribusi, cap hasil. Konfeti dan latar bergerak dihapus; kalimat dari data. Dibagikan 9:16 atau 1:1 | Recap lama terasa generik |
| Pesan error | Bahasa manusia, detail teknis disembunyikan di "Detail untuk admin"; batal login tidak memunculkan error | Pengguna awam tidak perlu membaca kode error |
| Laporan masalah | Lewat menu bagikan HP (WA, email) dengan info diagnosa otomatis | Pengguna tidak punya akun GitHub |
| Privasi | Halaman kebijakan privasi di GitHub Pages (`docs/privasi/`), ditautkan dari login dan Profil | Syarat verifikasi login Google dan kepercayaan pengguna |
| Tablet | Isi dibatasi 720 dp di tengah layar | Versi sederhana; tata letak dua panel nanti |
| Lomba baru | "Buat sekarang, lengkapi nanti" setelah nama | Jalur cepat, tahapan bawaan tanpa tanggal |

## Revisi 2, Update 1 (22 Des 2026)

Perbaikan bug dan revisi tampilan dari pengguna. Penulisan ulang semua teks dan kode penjualan ditunda sampai arah produk (kerja kelompok dan manajemen kelas) diputuskan.

| Hal | Keputusan | Alasan |
| --- | --- | --- |
| Prestasi di Profil | Peringkat juara dibaca sebagai angka (`result_rank` INTEGER) lewat `resultText` | Kartu Prestasi error "int is not a subtype of String?" |
| Error program | Error tipe Dart (TypeError, RangeError, dll.) tidak tampil mentah; diganti pesan umum, detailnya ikut di Laporkan masalah | Pengguna melihat pesan teknis berbahasa Inggris |
| Maskot di dalam tombol | Maskot tanpa animasi atau `interactive: false` tidak menangkap ketukan | Avatar karakter hanya bisa dipencet di tepinya |
| Judul bagian | Tombol aksi ("Semua", "Jadwal") selalu menempel di kanan | Flexible + Spacer membuat tombol jatuh di tengah |
| Avatar tim | Satu komponen `TeamAvatar`: logo, atau inisial berwarna dari nama tim. Dipakai di daftar Tim, Timku di Profil, pemilih tim, dan label tim | Logo tim tidak tampil di beberapa tempat |
| Izin notifikasi | Ditanyakan sekali setelah masuk, dengan penjelasan, sebelum push disambungkan. Push tidak lagi meminta izin sendiri | Dialog sistem muncul tanpa alasan, atau tidak pernah muncul sampai memasang deadline |
| Cek notifikasi | Layar di Profil: izin, pengingat, penghemat baterai, status kabar dari tim, kirim notifikasi tes, dan kirim push tes ke HP sendiri (event `tes` di `kirim-notifikasi`) | Pengguna dengan satu HP bisa memastikan push jalan |
| Tombol + | Wadah tab bar yang sama tumbuh menjadi panel aksi; ubin muncul berurutan, memudar dulu saat ditutup (opsi A) | Dua benda yang bergantian terasa aneh |
| Aktivitas | Lonceng menggantikan ikon jadwal di Hari ini, dengan angka kabar baru. Layar Aktivitas: ditugaskan, disebut, review, catatan, tugas selesai, dan berkas dari orang lain selama 14 hari, dari data tersinkron. Jadwal dibuka dari judul "Tahap sekarang" | Permintaan pengguna; jalan offline tanpa server baru |
| Widget | Ukuran awal 2x2. Tahap terdekat (H-n), jumlah tugas lewat tenggat, lalu tugas terdekat (yang lewat berwarna coral). Jumlah baris tugas mengikuti tinggi widget supaya tidak ada baris terpotong. Ketuk baris membuka lombanya lewat `ngambisyuk://lomba`. Label hari dihitung widget sendiri | Widget lama kurang informatif |
| Unggah foto | Dua pilihan: Galeri (Photo Picker Android 13+, tanpa izin) dan Google Photos atau app lain (pemilih app). Kode native di `Foto.kt` | Dulu membuka app Files |
| Recap | Gaya sederhana untuk dibagikan: latar warna polos, satu gagasan per slide (angka besar + satu kalimat dari data: hari tersibuk, keputusan beserta penulisnya, tahap tempat berhenti, tahap berikutnya), foto dokumentasi di sampul, slide jejak, dan poster. Gerak hanya memudar sambil naik sedikit dan angka menghitung; tanpa gumpalan latar, huruf jatuh, kartu berputar, efek ketik, atau konfeti. Poster story 9:16 atau kotak 1:1 | Versi paspor dan versi animasi lama sama-sama terasa generik dan ramai |
| Teks Hari ini | Kartu atas tanpa sapaan: jumlah tugas dan yang lewat tenggat dulu, tahap terdekat di baris kedua | Kalimat lama panjang dan terpotong |
| Pemeriksaan | `flutter analyze` dan `flutter test` dijalankan di workspace, dan layar yang berubah dirender sebelum/sesudah untuk ditinjau sebelum update dikirim | CI sempat gagal tiga kali berturut-turut; tampilan perlu dilihat sebelum diterapkan |

## Risiko utama

Risiko terbesar bukan teknis: tim kembali ke grup WA karena mengisi aplikasi terasa lebih lambat.

| Risiko | Dampak | Peredam |
| --- | --- | --- |
| Tim kembali ke WA | Aplikasi kosong, pain point tidak terjawab | Template per jenis lomba, input secepat mungkin, simpan dari WA, beranda "Hari ini" |
| RLS terlewat atau salah | Data tim terbuka untuk akun lain | Izin tabel eksplisit + RLS di setiap tabel, satu sumber kebenaran izin, tes akses per peran di CI |
| Aturan sinkron PowerSync tidak cocok dengan RLS | Data muncul di HP yang tidak berhak, atau hilang dari yang berhak | Keduanya membaca tabel keanggotaan dan akses card yang sama; dibandingkan otomatis di CI |
| Setup login Google di Android | Mentok di error SHA-1 | SHA-1 keystore rilis dicetak oleh script keystore; langkahnya dicatat di README |
| Login Google masih mode Testing | Setiap anggota, tamu, dan pembimbing baru harus didaftarkan manual sebagai test user; jumlahnya terbatas | Daftarkan saat membuat undangan; ajukan verifikasi dasar (scope non-sensitif) sebelum pengguna di luar lingkaran sendiri |
| Batas 20 perangkat di limited distribution | Tamu ikut memakai kuota perangkat | Pembimbing lewat web; hitung perangkat sebelum mengundang tamu |
| Keystore rilis hilang | App yang terpasang tidak bisa di-update; semua orang harus pasang ulang | Simpan file keystore dan password di dua tempat terpisah, di luar repo |
| Kode di repo publik | Mudah ditiru saat jadi produk berbayar | Repo kode privat + repo rilis publik, paling lambat sebelum fase berbayar |
| Notifikasi telat di HP Xiaomi, Oppo, Vivo, Realme | Pengingat tidak sampai | Panduan mematikan optimasi baterai di Akun; alarm penting diserahkan ke app Jam |
| Paket gratis nonaktif setelah 1 minggu tidak dipakai | Aplikasi tidak bisa sinkron setelah masa sepi | Aktifkan ulang Supabase dan PowerSync dari dashboard |
| Tidak ada backup otomatis | Data hilang permanen jika terjadi kesalahan | Backup manual berkala |
| Kuota file 1 GB | Upload gagal saat file menumpuk | Utamakan link Drive untuk file besar; pantau pemakaian |
| Solo developer + bantuan AI | Error build native dan masalah di HP tertentu sulit dilacak dari jauh | Kerjakan bertahap, CI menangkap error build lebih awal, tes di HP sendiri sesering mungkin |

## Pertanyaan terbuka

- [ ] Repo GitHub publik, atau repo kode privat + repo rilis publik?
- [ ] Angka batas file offline per HP: sementara peringatan di 500 MB; tinjau setelah melihat pemakaian nyata.
- [ ] Siapa yang mendaftarkan test user Google dan mengotorisasi perangkat setiap ada tamu baru?
- [ ] Apakah pembimbing butuh notifikasi email, karena tidak memasang app?
- [x] Berkas unggahan lomba yang terhapus otomatis: dibersihkan workflow Jaga backend (12 Des).
- [ ] Jenis lomba lain yang sering diikuti tim (mis. desain, debat, video) dan perlu template sendiri.
- [ ] Siapa yang membayar saat jadi produk: tim, atau kampus/ormawa untuk rekap prestasi?
```

### `docs/privasi/index.html`
```
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Kebijakan privasi Ngambisyuk</title>
<style>
  :root { --ink:#17161B; --lime:#D2FC59; --paper:#F4F3F7; --card:#FFFFFF; --muted:#5E5D66; }
  @media (prefers-color-scheme: dark) { :root { --paper:#121116; --card:#1E1D23; --muted:#A3A2AB; } body { color:#F4F3F7; } }
  * { box-sizing: border-box; }
  body { margin:0; font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif; background: var(--paper);
         color: var(--ink); display:flex; justify-content:center; line-height:1.6; }
  main { width:100%; max-width:680px; padding:28px 22px 56px; }
  .brand { display:inline-flex; gap:8px; align-items:center; font-weight:700; }
  .brand b { background: var(--ink); color: var(--lime); padding:6px 12px; border-radius:99px; }
  @media (prefers-color-scheme: dark) { .brand b { background:#F4F3F7; color:var(--ink); } }
  h1 { font-size:32px; line-height:1.1; margin:24px 0 6px; }
  h2 { font-size:19px; margin:28px 0 6px; }
  p, li { color: var(--muted); font-size:16px; }
  section { background: var(--card); border-radius:22px; padding:4px 20px 14px; margin-top:16px; }
  small { color: var(--muted); }
</style>
</head>
<body>
<main>
  <div class="brand"><b>hihu</b> Lomba</div>
  <h1>Kebijakan privasi</h1>
  <small>Berlaku sejak 12 Desember 2026</small>

  <section>
    <h2>Data yang disimpan</h2>
    <ul>
      <li>Akun Google: nama, alamat email, dan foto profil, dipakai untuk masuk.</li>
      <li>Isi tim dan lomba yang kamu buat atau ikuti: tugas, tahapan, catatan, keputusan, jadwal, dan polling.</li>
      <li>Berkas yang kamu unggah (maksimal 20 MB per berkas), thumbnail gambar, dan link yang kamu tempel.</li>
      <li>Foto profil dan logo yang kamu pilih, serta NIM/NIP dan isian laporan yang kamu ketik untuk PDF.</li>
      <li>Token notifikasi HP, supaya tugas baru dan sebutan bisa dikirim ke HP-mu.</li>
    </ul>
  </section>

  <section>
    <h2>Siapa yang bisa melihat</h2>
    <p>Data tim hanya terlihat oleh anggota aktif tim itu. Pembimbing dan tamu hanya melihat lomba tempat mereka diundang.
       Aturan ini dijaga di server, bukan hanya di aplikasi. Pengembang tidak menjual atau membagikan datamu ke pihak lain.</p>
  </section>

  <section>
    <h2>Di mana data disimpan</h2>
    <p>Data disimpan di Supabase dan disinkronkan lewat PowerSync, lalu disalin ke HP-mu supaya bisa dipakai offline.
       Notifikasi dikirim lewat Firebase Cloud Messaging.</p>
  </section>

  <section>
    <h2>Fitur AI</h2>
    <p>Bedah guidebook dan susun to-do memakai akun AI milikmu sendiri (ChatGPT, Gemini, Claude, dan lainnya).
       Aplikasi hanya menyalin prompt ke clipboard; kamu yang memutuskan apa yang dikirim ke AI.
       Kebijakan privasi penyedia AI itu yang berlaku untuk isi yang kamu kirim.</p>
  </section>

  <section>
    <h2>Menghapus data</h2>
    <p>Kamu bisa menghapus akun kapan saja di Profil &amp; pengaturan. Namamu dianonimkan, aksesmu ke semua tim dicabut,
       dan foto profilmu dihapus. Berkas yang dihapus dari lomba ikut dihapus dari server.</p>
  </section>

  <section>
    <h2>Pertanyaan</h2>
    <p>Hubungi pengembang lewat menu Laporkan masalah di Profil &amp; pengaturan.</p>
  </section>
</main>
</body>
</html>
```

### `lib/data/repo_extra.dart`
```dart
part of 'repositories.dart';

// ---------------------------------------------------------------------------
// Folder berkas bertingkat
// ---------------------------------------------------------------------------

class FolderRepository {
  /// Semua folder satu lomba (untuk pemilih folder dan jalur).
  Stream<Rows> watchAll(String cardId) => _watch(
      'SELECT id, parent_id, name, position FROM file_folders WHERE card_id = ? ORDER BY position, name COLLATE NOCASE',
      [cardId]);

  /// Isi satu folder (null = akar lomba), dengan jumlah isinya.
  Stream<Rows> watchChildren(String cardId, String? parentId) => _watch('''
    SELECT f.id, f.parent_id, f.name, f.position,
           (SELECT COUNT(*) FROM files x WHERE x.folder_id = f.id AND x.deleted_at IS NULL) AS file_count,
           (SELECT COUNT(*) FROM file_folders y WHERE y.parent_id = f.id) AS folder_count
    FROM file_folders f
    WHERE f.card_id = ?1 AND ((?2 IS NULL AND f.parent_id IS NULL) OR f.parent_id = ?2)
    ORDER BY f.position, f.name COLLATE NOCASE
  ''', [cardId, parentId]);

  /// Berkas di satu folder (null = akar; termasuk berkas yang foldernya belum sampai).
  Stream<Rows> watchFiles(String cardId, String? folderId) => _watch('''
    SELECT f.*, o.local_path, p.display_name AS uploader_name
    FROM files f
    LEFT JOIN offline_files o ON o.id = f.id
    LEFT JOIN profiles p ON p.id = f.uploaded_by
    WHERE f.card_id = ?1 AND f.deleted_at IS NULL
      AND ((?2 IS NULL AND (f.folder_id IS NULL OR NOT EXISTS (SELECT 1 FROM file_folders d WHERE d.id = f.folder_id)))
           OR f.folder_id = ?2)
    ORDER BY f.created_at DESC
  ''', [cardId, folderId]);

  Stream<int> watchFileCount(String cardId) =>
      _watch('SELECT COUNT(*) AS n FROM files WHERE card_id = ? AND deleted_at IS NULL', [cardId])
          .map((r) => r.isEmpty ? 0 : (r.first['n'] as num? ?? 0).toInt());

  Future<String> create({required String cardId, required String teamId, String? parentId, required String name}) async {
    final userId = _requireUser();
    final now = nowIso();
    final id = (await db.get('SELECT uuid() AS id'))['id'] as String;
    final next = await db.get(
        'SELECT COALESCE(MAX(position), -1) + 1 AS p FROM file_folders WHERE card_id = ?1 AND ((?2 IS NULL AND parent_id IS NULL) OR parent_id = ?2)',
        [cardId, parentId]);
    await db.execute('''
      INSERT INTO file_folders (id, card_id, team_id, parent_id, name, position, created_by, created_at, updated_at)
      VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
    ''', [id, cardId, teamId, parentId, name.trim(), (next['p'] as num? ?? 0).toInt(), userId, now, now]);
    return id;
  }

  Future<void> rename(String folderId, String name) =>
      db.execute('UPDATE file_folders SET name = ?, updated_at = ? WHERE id = ?', [name.trim(), nowIso(), folderId]);

  /// Menghapus folder tanpa kehilangan isi: subfolder dan berkasnya naik ke induk.
  Future<void> delete(String folderId) => db.writeTransaction((tx) async {
        final row = await tx.getOptional('SELECT parent_id FROM file_folders WHERE id = ?', [folderId]);
        if (row == null) return;
        final parent = row['parent_id'] as String?;
        final now = nowIso();
        await tx.execute('UPDATE file_folders SET parent_id = ?, updated_at = ? WHERE parent_id = ?', [parent, now, folderId]);
        await tx.execute('UPDATE files SET folder_id = ?, updated_at = ? WHERE folder_id = ?', [parent, now, folderId]);
        await tx.execute('DELETE FROM file_folders WHERE id = ?', [folderId]);
      });

  /// Id folder ini beserta semua turunannya (untuk mencegah folder masuk ke dirinya sendiri).
  Future<Set<String>> descendants(String folderId) async {
    final rows = await db.getAll('''
      WITH RECURSIVE sub(id) AS (
        SELECT id FROM file_folders WHERE id = ?
        UNION ALL
        SELECT f.id FROM file_folders f JOIN sub ON f.parent_id = sub.id
      )
      SELECT id FROM sub
    ''', [folderId]);
    return rows.map((r) => r['id'] as String).toSet();
  }

  Future<void> moveFolder(String folderId, String? newParentId) async {
    if (newParentId != null && (await descendants(folderId)).contains(newParentId)) {
      throw StateError('Folder tidak bisa dipindah ke dalam dirinya sendiri.');
    }
    await db.execute('UPDATE file_folders SET parent_id = ?, updated_at = ? WHERE id = ?', [newParentId, nowIso(), folderId]);
  }

  Future<void> moveFile(String fileId, String? folderId) =>
      db.execute('UPDATE files SET folder_id = ?, updated_at = ? WHERE id = ?', [folderId, nowIso(), fileId]);

  /// Jalur dari akar sampai folder ini (untuk breadcrumb).
  Future<Rows> path(String folderId) async {
    final rows = await db.getAll('''
      WITH RECURSIVE up(id, parent_id, name, depth) AS (
        SELECT id, parent_id, name, 0 FROM file_folders WHERE id = ?
        UNION ALL
        SELECT f.id, f.parent_id, f.name, up.depth + 1 FROM file_folders f JOIN up ON f.id = up.parent_id
        WHERE up.depth < 20
      )
      SELECT id, name FROM up ORDER BY depth DESC
    ''', [folderId]);
    return rows.map((r) => Map<String, dynamic>.of(r)).toList();
  }

  /// Folder di akar lomba dengan nama ini (tanpa beda huruf besar), dibuat jika belum ada.
  Future<String> ensureRoot({required String cardId, required String teamId, required String name}) async {
    final row = await db.getOptional(
        'SELECT id FROM file_folders WHERE card_id = ? AND parent_id IS NULL AND lower(name) = lower(?) LIMIT 1',
        [cardId, name]);
    if (row != null) return row['id'] as String;
    return create(cardId: cardId, teamId: teamId, name: name);
  }

  Future<String?> findRoot(String cardId, String name) async => (await db.getOptional(
          'SELECT id FROM file_folders WHERE card_id = ? AND parent_id IS NULL AND lower(name) = lower(?) LIMIT 1',
          [cardId, name]))?['id'] as String?;

  /// Foto unggahan satu lomba, atau semua lomba satu tim.
  Stream<Rows> watchPhotos({String? cardId, String? teamId}) => _watch('''
    SELECT f.id, f.card_id, f.title, f.storage_path, f.size_bytes, f.created_at, f.kind, f.mime_type,
           o.local_path, c.title AS card_title, p.display_name AS uploader_name
    FROM files f
    JOIN cards c ON c.id = f.card_id
    LEFT JOIN offline_files o ON o.id = f.id
    LEFT JOIN profiles p ON p.id = f.uploaded_by
    WHERE f.deleted_at IS NULL AND f.kind = 'upload' AND f.mime_type LIKE 'image/%'
      AND c.deleted_at IS NULL
      AND (?1 IS NULL OR f.card_id = ?1) AND (?2 IS NULL OR f.team_id = ?2)
    ORDER BY f.created_at DESC
  ''', [cardId, teamId]);
}

// ---------------------------------------------------------------------------
// Isi lomba tambahan: tabel objektif, logo, tanggal mulai, duplikat, impor AI
// ---------------------------------------------------------------------------

class LombaExtras {
  Future<void> setCriteria(String cardId, List<CriteriaRow> rows) =>
      cardRepo.updateFields(cardId, {'criteria_table': encodeCriteria(rows)});

  Future<void> setPrizes(String cardId, List<PrizeRow> rows) =>
      cardRepo.updateFields(cardId, {'prizes_table': encodePrizes(rows)});

  Future<void> setCardLogo(String cardId, String? base64) => cardRepo.updateFields(cardId, {'logo_data': base64});

  /// Logo tim (khusus ketua; aturan yang sama ada di server). Tim yang baru
  /// dibuat mungkin belum sampai ke HP, jadi logonya dikirim langsung.
  Future<void> setTeamLogo(String teamId, String? base64) async {
    final local = await db.getOptional('SELECT id FROM teams WHERE id = ?', [teamId]);
    if (local != null) {
      await db.execute('UPDATE teams SET logo_data = ?, updated_at = ? WHERE id = ?', [base64, nowIso(), teamId]);
    } else {
      await supabase.from('teams').update({'logo_data': base64}).eq('id', teamId);
    }
  }

  /// Kode gabung tim baru (langsung dari server; data HP mungkin belum sampai).
  Future<String?> joinCode(String teamId) async {
    final local = await db.getOptional('SELECT join_code FROM teams WHERE id = ?', [teamId]);
    if (local?['join_code'] != null) return local!['join_code'] as String;
    final row = await supabase.from('teams').select('join_code').eq('id', teamId).maybeSingle();
    return row?['join_code'] as String?;
  }

  /// Merapikan lomba baru dari stepper: tahapan + tanggal, detail, hasil bedah
  /// guidebook, dan penanggung jawab per kategori.
  Future<void> setupNewLomba({
    required String cardId,
    required String teamId,
    required List<ImportedStage> stages,
    Map<String, Object?> fields = const {},
    GuidebookImport? imported,
    Map<String, String> assignments = const {},
  }) async {
    final now = nowIso();
    await db.writeTransaction((tx) async {
      await tx.execute('DELETE FROM card_stages WHERE card_id = ?', [cardId]);
      for (var i = 0; i < stages.length; i++) {
        final s = stages[i];
        if (s.title.trim().isEmpty) continue;
        await tx.execute('''
          INSERT INTO card_stages (id, card_id, team_id, title, starts_at, due_at, position, criteria_table, created_at, updated_at)
          VALUES (uuid(), ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''', [
          cardId, teamId, s.title.trim(), s.start?.toUtc().toIso8601String(), s.due?.toUtc().toIso8601String(), i,
          encodeCriteria(s.criteria), now, now,
        ]);
      }
    });
    if (fields.isNotEmpty) await cardRepo.updateFields(cardId, fields);
    if (imported != null) {
      await applyImport(
        cardId: cardId,
        teamId: teamId,
        data: GuidebookImport(
          // Tahap sudah dibuat di atas; dikirim lagi supaya berkas wajib per
          // tahap ikut dibuat dan tertaut ke tahapnya.
          stages: stages.where((s) => s.deliverables.isNotEmpty).toList(),
          organizer: imported.organizer,
          guidebookUrl: imported.guidebookUrl,
          theme: imported.theme,
          requirements: imported.requirements,
          deliverables: imported.deliverables,
          criteria: imported.criteria,
          prizes: imported.prizes,
          notes: imported.notes,
        ),
      );
    }
    for (final e in assignments.entries) {
      final row = await db.getOptional(
          'SELECT id FROM task_categories WHERE card_id = ? AND lower(name) = lower(?) LIMIT 1', [cardId, e.key]);
      if (row != null) await assignCategory(cardId: cardId, categoryId: row['id'] as String, userId: e.value);
    }
  }

  Future<void> setStart(String taskId, DateTime? start) => db.execute(
      'UPDATE tasks SET starts_at = ?, updated_by = ?, updated_at = ? WHERE id = ?',
      [start?.toUtc().toIso8601String(), currentUserId, nowIso(), taskId]);

  /// Menyalin lomba (tanpa tanggal, hasil, penugasan, catatan, dan berkas)
  /// ke tim [teamId]. Cocok untuk lomba yang diikuti tiap tahun.
  Future<String> duplicate({required String sourceCardId, required String teamId}) async {
    final userId = _requireUser();
    final now = nowIso();
    return db.writeTransaction((tx) async {
      Future<String> newId() async => (await tx.get('SELECT uuid() AS id'))['id'] as String;
      final src = await tx.get('SELECT * FROM cards WHERE id = ?', [sourceCardId]);
      final cardId = await newId();
      final title = '${src['title'] ?? 'Lomba'} (salinan)';
      await tx.execute('''
        INSERT INTO cards (id, team_id, title, organizer, guidebook_url, kind, status, target, criteria, main_idea,
                           criteria_table, prizes_table, logo_data, created_by, updated_by, created_at, updated_at)
        VALUES (?, ?, ?, ?, ?, ?, 'diincar', ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      ''', [
        cardId, teamId, title.length > 160 ? title.substring(0, 160) : title, src['organizer'], src['guidebook_url'],
        src['kind'] ?? 'lainnya', src['target'], src['criteria'], src['main_idea'], src['criteria_table'],
        src['prizes_table'], src['logo_data'], userId, userId, now, now,
      ]);

      final categoryMap = <String, String>{};
      for (final c in await tx.getAll('SELECT id, name, position FROM task_categories WHERE card_id = ? ORDER BY position', [sourceCardId])) {
        final id = await newId();
        categoryMap[c['id'] as String] = id;
        await tx.execute('''
          INSERT INTO task_categories (id, card_id, team_id, name, position, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?)
        ''', [id, cardId, teamId, c['name'], c['position'], now, now]);
      }
      final stageMap = <String, String>{};
      for (final s in await tx.getAll('SELECT id, title, position FROM card_stages WHERE card_id = ? ORDER BY position', [sourceCardId])) {
        final id = await newId();
        stageMap[s['id'] as String] = id;
        await tx.execute('''
          INSERT INTO card_stages (id, card_id, team_id, title, position, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?)
        ''', [id, cardId, teamId, s['title'], s['position'], now, now]);
      }
      for (final t in await tx.getAll(
          'SELECT title, description, category_id, stage_id, requires_attachment FROM tasks WHERE card_id = ? AND deleted_at IS NULL ORDER BY created_at',
          [sourceCardId])) {
        await tx.execute('''
          INSERT INTO tasks (id, card_id, team_id, category_id, stage_id, title, description, requires_attachment,
                             created_by, updated_by, created_at, updated_at)
          VALUES (uuid(), ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''', [
          cardId, teamId, categoryMap[t['category_id']], stageMap[t['stage_id']], t['title'], t['description'],
          asIntValue(t['requires_attachment']), userId, userId, now, now,
        ]);
      }
      // Struktur folder (tanpa isinya), induk lebih dulu.
      final folders = await tx.getAll('SELECT id, parent_id, name, position FROM file_folders WHERE card_id = ?', [sourceCardId]);
      final folderMap = <String, String>{};
      var pending = folders.map((f) => Map<String, dynamic>.of(f)).toList();
      for (var guard = 0; pending.isNotEmpty && guard < 20; guard++) {
        final next = <Map<String, dynamic>>[];
        for (final f in pending) {
          final parent = f['parent_id'] as String?;
          if (parent != null && !folderMap.containsKey(parent)) {
            next.add(f);
            continue;
          }
          final id = await newId();
          folderMap[f['id'] as String] = id;
          await tx.execute('''
            INSERT INTO file_folders (id, card_id, team_id, parent_id, name, position, created_by, created_at, updated_at)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
          ''', [id, cardId, teamId, parent == null ? null : folderMap[parent], f['name'], f['position'], userId, now, now]);
        }
        pending = next;
      }
      return cardId;
    });
  }

  /// Menerapkan hasil bedah guidebook ke lomba. Tahapan yang namanya sudah ada
  /// hanya diberi tanggal; yang belum ada ditambahkan. Persyaratan dan berkas
  /// wajib menjadi to-do yang selesai saat dilampiri.
  Future<void> applyImport({
    required String cardId,
    required String teamId,
    required GuidebookImport data,
    bool replaceStages = false,
  }) async {
    final userId = _requireUser();
    final now = nowIso();
    await db.writeTransaction((tx) async {
      final card = await tx.get('SELECT * FROM cards WHERE id = ?', [cardId]);
      String? keep(Object? current, String? incoming) {
        final c = current as String?;
        if (c != null && c.trim().isNotEmpty) return c;
        return incoming;
      }

      await tx.execute('''
        UPDATE cards SET organizer = ?, guidebook_url = ?, main_idea = ?, criteria_table = ?, prizes_table = ?,
                         updated_by = ?, updated_at = ?
        WHERE id = ?
      ''', [
        keep(card['organizer'], data.organizer),
        keep(card['guidebook_url'], data.guidebookUrl),
        keep(card['main_idea'], data.theme),
        data.criteria.isEmpty ? card['criteria_table'] : encodeCriteria(data.criteria),
        data.prizes.isEmpty ? card['prizes_table'] : encodePrizes(data.prizes),
        userId, now, cardId,
      ]);

      final stageIds = <String, String>{};
      if (data.stages.isNotEmpty) {
        if (replaceStages) {
          await tx.execute('UPDATE tasks SET stage_id = NULL WHERE card_id = ?', [cardId]);
          await tx.execute('DELETE FROM card_stages WHERE card_id = ?', [cardId]);
        }
        final existing = await tx.getAll('SELECT id, title FROM card_stages WHERE card_id = ?', [cardId]);
        var position = (await tx.get('SELECT COALESCE(MAX(position), -1) + 1 AS p FROM card_stages WHERE card_id = ?', [cardId]))['p'] as int? ?? 0;
        for (final s in data.stages) {
          final due = s.due?.toUtc().toIso8601String();
          final start = s.start?.toUtc().toIso8601String();
          final match = existing.where((e) => (e['title'] as String? ?? '').toLowerCase() == s.title.toLowerCase());
          final criteria = s.criteria.isEmpty ? null : encodeCriteria(s.criteria);
          if (match.isNotEmpty) {
            final id = match.first['id'] as String;
            stageIds[s.title.toLowerCase()] = id;
            if (due != null) {
              await tx.execute('UPDATE card_stages SET starts_at = ?, due_at = ?, updated_at = ? WHERE id = ?',
                  [start, due, now, id]);
            }
            if (criteria != null) {
              await tx.execute('UPDATE card_stages SET criteria_table = ?, updated_at = ? WHERE id = ?', [criteria, now, id]);
            }
          } else {
            final id = (await tx.get('SELECT uuid() AS id'))['id'] as String;
            stageIds[s.title.toLowerCase()] = id;
            await tx.execute('''
              INSERT INTO card_stages (id, card_id, team_id, title, starts_at, due_at, position, criteria_table, created_at, updated_at)
              VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            ''', [id, cardId, teamId, s.title, start, due, position++, criteria, now, now]);
          }
        }
      }

      Future<String?> category(String name) async {
        final row = await tx.getOptional(
            'SELECT id FROM task_categories WHERE card_id = ? AND lower(name) = lower(?) LIMIT 1', [cardId, name]);
        if (row != null) return row['id'] as String;
        final id = (await tx.get('SELECT uuid() AS id'))['id'] as String;
        final pos = (await tx.get('SELECT COALESCE(MAX(position), -1) + 1 AS p FROM task_categories WHERE card_id = ?', [cardId]))['p'];
        await tx.execute('''
          INSERT INTO task_categories (id, card_id, team_id, name, position, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?)
        ''', [id, cardId, teamId, name, pos, now, now]);
        return id;
      }

      Future<void> addRequirements(List<String> titles, String categoryName, {String? stageId}) async {
        if (titles.isEmpty) return;
        final categoryId = await category(categoryName);
        final existing = (await tx.getAll('SELECT title FROM tasks WHERE card_id = ? AND deleted_at IS NULL', [cardId]))
            .map((r) => (r['title'] as String? ?? '').toLowerCase())
            .toSet();
        for (final title in titles) {
          if (existing.contains(title.toLowerCase())) continue;
          await tx.execute('''
            INSERT INTO tasks (id, card_id, team_id, category_id, stage_id, title, requires_attachment, created_by, updated_by, created_at, updated_at)
            VALUES (uuid(), ?, ?, ?, ?, ?, 1, ?, ?, ?, ?)
          ''', [cardId, teamId, categoryId, stageId, title.length > 200 ? title.substring(0, 200) : title, userId, userId, now, now]);
        }
      }

      await addRequirements(data.requirements, 'Administrasi');
      await addRequirements(data.deliverables, 'Berkas wajib');
      // Berkas wajib per tahap: tertaut ke tahapnya supaya cek kesiapan dan
      // fokus To-do mengikuti tahap.
      for (final st in data.stages) {
        await addRequirements(st.deliverables, 'Berkas wajib', stageId: stageIds[st.title.toLowerCase()]);
      }

      if (data.notes.isNotEmpty) {
        final body = 'Catatan penting dari guidebook:\n${data.notes.map((n) => '• $n').join('\n')}';
        await tx.execute('''
          INSERT INTO notes (id, card_id, team_id, kind, body, author_id, created_at, updated_at)
          VALUES (uuid(), ?, ?, 'catatan', ?, ?, ?, ?)
        ''', [cardId, teamId, body.length > 10000 ? body.substring(0, 10000) : body, userId, now, now]);
      }
    });
  }

  /// Menugaskan semua tugas yang belum ada PJ di satu kategori ke satu orang.
  Future<void> assignCategory({required String cardId, required String categoryId, required String userId}) => db.execute('''
        UPDATE tasks SET assignee_id = ?, updated_by = ?, updated_at = ?
        WHERE card_id = ? AND category_id = ? AND assignee_id IS NULL AND deleted_at IS NULL AND done_at IS NULL
      ''', [userId, currentUserId, nowIso(), cardId, categoryId]);
}

int asIntValue(Object? v) => v is int ? v : (v is num ? v.toInt() : (v == true ? 1 : 0));

// ---------------------------------------------------------------------------
// Beranda: aktivitas terbaru dan tugas tanpa PJ
// ---------------------------------------------------------------------------

class ActivityRepository {
  /// Catatan, tugas selesai, dan berkas baru dari semua lomba yang terlihat.
  Stream<Rows> watchRecent({int days = 4, int limit = 8}) {
    final since = DateTime.now().toUtc().subtract(Duration(days: days)).toIso8601String();
    return _watch('''
      SELECT * FROM (
        SELECT 'catatan' AS type, n.id, n.card_id, c.title AS card_title, n.kind AS sub,
               substr(n.body, 1, 140) AS text, p.display_name AS who, n.author_id AS who_id, n.created_at AS at
        FROM notes n JOIN cards c ON c.id = n.card_id LEFT JOIN profiles p ON p.id = n.author_id
        WHERE n.deleted_at IS NULL AND c.deleted_at IS NULL AND julianday(n.created_at) >= julianday(?1)
        UNION ALL
        SELECT 'selesai', t.id, t.card_id, c.title, NULL, t.title, p.display_name, t.done_by, t.done_at
        FROM tasks t JOIN cards c ON c.id = t.card_id LEFT JOIN profiles p ON p.id = t.done_by
        WHERE t.deleted_at IS NULL AND t.done_at IS NOT NULL AND c.deleted_at IS NULL AND julianday(t.done_at) >= julianday(?1)
        UNION ALL
        SELECT 'berkas', f.id, f.card_id, c.title, f.kind, f.title, p.display_name, f.uploaded_by, f.created_at
        FROM files f JOIN cards c ON c.id = f.card_id LEFT JOIN profiles p ON p.id = f.uploaded_by
        WHERE f.deleted_at IS NULL AND c.deleted_at IS NULL AND julianday(f.created_at) >= julianday(?1)
      )
      ORDER BY julianday(at) DESC
      LIMIT ?2
    ''', [since, limit]);
  }

  /// Riwayat untuk layar Aktivitas (lonceng di Hari ini): apa yang dilakukan
  /// orang lain dan menyangkut aku, dari data yang sudah tersinkron (jalan offline).
  /// Jenis: ditugaskan, disebut, review, catatan, selesai, berkas.
  Stream<Rows> watchFeed({int days = 14, int limit = 80}) {
    final since = DateTime.now().toUtc().subtract(Duration(days: days)).toIso8601String();
    return _watch('''
      SELECT * FROM (
        SELECT 'ditugaskan' AS type, t.id, t.card_id, c.title AS card_title, NULL AS sub, t.title AS text,
               p.display_name AS who, COALESCE(t.updated_by, t.created_by) AS who_id, t.updated_at AS at
        FROM tasks t JOIN cards c ON c.id = t.card_id
        LEFT JOIN profiles p ON p.id = COALESCE(t.updated_by, t.created_by)
        WHERE t.assignee_id = ?2 AND COALESCE(t.updated_by, t.created_by) != ?2
          AND t.done_at IS NULL AND t.deleted_at IS NULL AND c.deleted_at IS NULL
          AND julianday(t.updated_at) >= julianday(?1)
        UNION ALL
        SELECT CASE WHEN n.mentions LIKE '%' || ?2 || '%' THEN 'disebut' ELSE 'catatan' END,
               n.id, n.card_id, c.title, n.kind, substr(n.body, 1, 160), p.display_name, n.author_id, n.created_at
        FROM notes n JOIN cards c ON c.id = n.card_id LEFT JOIN profiles p ON p.id = n.author_id
        WHERE n.author_id != ?2 AND n.deleted_at IS NULL AND c.deleted_at IS NULL
          AND julianday(n.created_at) >= julianday(?1)
        UNION ALL
        SELECT 'review', t.id, t.card_id, c.title, NULL, t.title, p.display_name, t.review_requested_by, t.review_requested_at
        FROM tasks t JOIN cards c ON c.id = t.card_id
        JOIN card_access a ON a.card_id = t.card_id AND a.user_id = ?2 AND a.role = 'pembimbing'
        LEFT JOIN profiles p ON p.id = t.review_requested_by
        WHERE t.review_requested_at IS NOT NULL AND t.review_requested_by != ?2
          AND t.deleted_at IS NULL AND c.deleted_at IS NULL
          AND julianday(t.review_requested_at) >= julianday(?1)
        UNION ALL
        SELECT 'selesai', t.id, t.card_id, c.title, NULL, t.title, p.display_name, t.done_by, t.done_at
        FROM tasks t JOIN cards c ON c.id = t.card_id LEFT JOIN profiles p ON p.id = t.done_by
        WHERE t.done_at IS NOT NULL AND t.done_by != ?2 AND t.deleted_at IS NULL AND c.deleted_at IS NULL
          AND julianday(t.done_at) >= julianday(?1)
        UNION ALL
        SELECT 'berkas', f.id, f.card_id, c.title, f.kind, f.title, p.display_name, f.uploaded_by, f.created_at
        FROM files f JOIN cards c ON c.id = f.card_id LEFT JOIN profiles p ON p.id = f.uploaded_by
        WHERE f.uploaded_by != ?2 AND f.deleted_at IS NULL AND c.deleted_at IS NULL
          AND julianday(f.created_at) >= julianday(?1)
      )
      ORDER BY julianday(at) DESC
      LIMIT ?3
    ''', [since, currentUserId, limit]);
  }

  /// Lomba aktif di tim yang kuketuai yang masih punya tugas tanpa PJ
  /// (membagi tugas biasanya tugas ketua).
  Stream<Rows> watchUnassigned() => _watch('''
    SELECT c.id, c.title, COUNT(*) AS n
    FROM tasks t
    JOIN cards c ON c.id = t.card_id
    JOIN team_members m ON m.team_id = c.team_id AND m.user_id = ? AND m.status = 'aktif' AND m.role = 'ketua'
    WHERE t.assignee_id IS NULL AND t.done_at IS NULL AND t.deleted_at IS NULL
      AND c.deleted_at IS NULL AND c.archived_at IS NULL AND c.status != 'selesai'
    GROUP BY c.id, c.title
    ORDER BY n DESC
  ''', [currentUserId]);

  /// Keputusan di semua lomba satu tim, terbaru dulu.
  Stream<Rows> watchTeamDecisions(String teamId) => _watch('''
    SELECT n.id, n.body, n.created_at, n.pinned_at, n.card_id, c.title AS card_title, p.display_name AS author_name
    FROM notes n
    JOIN cards c ON c.id = n.card_id
    LEFT JOIN profiles p ON p.id = n.author_id
    WHERE n.team_id = ? AND n.kind = 'keputusan' AND n.deleted_at IS NULL AND c.deleted_at IS NULL
    ORDER BY n.created_at DESC
  ''', [teamId]);
}

// ---------------------------------------------------------------------------
// Pencarian offline
// ---------------------------------------------------------------------------

class SearchRepository {
  Future<Rows> search(String query) async {
    final q = query.trim();
    if (q.length < 2) return [];
    final like = '%${q.replaceAll('%', '').replaceAll('_', '')}%';
    final rows = await db.getAll('''
      SELECT * FROM (
        SELECT 'lomba' AS type, c.id AS id, c.id AS card_id, c.title AS title, COALESCE(c.organizer, '') AS detail, c.updated_at AS at
        FROM cards c WHERE c.deleted_at IS NULL AND (c.title LIKE ?1 OR c.organizer LIKE ?1)
        UNION ALL
        SELECT 'tugas', t.id, t.card_id, t.title, c.title, t.updated_at
        FROM tasks t JOIN cards c ON c.id = t.card_id
        WHERE t.deleted_at IS NULL AND c.deleted_at IS NULL AND t.title LIKE ?1
        UNION ALL
        SELECT 'catatan', n.id, n.card_id, substr(n.body, 1, 160), c.title, n.created_at
        FROM notes n JOIN cards c ON c.id = n.card_id
        WHERE n.deleted_at IS NULL AND c.deleted_at IS NULL AND n.body LIKE ?1
        UNION ALL
        SELECT 'berkas', f.id, f.card_id, f.title, c.title, f.created_at
        FROM files f JOIN cards c ON c.id = f.card_id
        WHERE f.deleted_at IS NULL AND c.deleted_at IS NULL AND f.title LIKE ?1
        UNION ALL
        SELECT 'folder', d.id, d.card_id, d.name, c.title, d.updated_at
        FROM file_folders d JOIN cards c ON c.id = d.card_id
        WHERE c.deleted_at IS NULL AND d.name LIKE ?1
      )
      ORDER BY julianday(at) DESC
      LIMIT 60
    ''', [like]);
    return rows.map((r) => Map<String, dynamic>.of(r)).toList();
  }
}

// ---------------------------------------------------------------------------
// Timeline (Gantt dan kalender)
// ---------------------------------------------------------------------------

class TimelineRepository {
  /// Tahap dan tugas bertanggal. [cardId] null = semua lomba aktif
  /// (tahapnya) ditambah tugasku.
  Stream<Rows> watch({String? cardId}) => _watch('''
    SELECT * FROM (
      SELECT 'tahap' AS type, s.id, s.card_id, c.title AS card_title, s.title, s.starts_at, s.due_at,
             NULL AS done_at, s.outcome, NULL AS assignee_name, NULL AS assignee_id, s.position AS position, s.created_at
      FROM card_stages s JOIN cards c ON c.id = s.card_id
      WHERE c.deleted_at IS NULL AND s.due_at IS NOT NULL
        AND (?1 IS NOT NULL OR (c.archived_at IS NULL AND c.status != 'selesai'))
        AND (?1 IS NULL OR s.card_id = ?1)
      UNION ALL
      SELECT 'tugas', t.id, t.card_id, c.title, t.title, t.starts_at, t.due_at, t.done_at, NULL, p.display_name, t.assignee_id,
             0, t.created_at
      FROM tasks t JOIN cards c ON c.id = t.card_id LEFT JOIN profiles p ON p.id = t.assignee_id
      WHERE t.deleted_at IS NULL AND c.deleted_at IS NULL AND t.due_at IS NOT NULL
        AND ((?1 IS NOT NULL AND t.card_id = ?1) OR (?1 IS NULL AND t.assignee_id = ?2 AND c.archived_at IS NULL))
    )
    ORDER BY julianday(due_at), type DESC
  ''', [cardId, currentUserId]);
}

// ---------------------------------------------------------------------------
// Recap
// ---------------------------------------------------------------------------

class RecapRepository {
  /// Bahan recap paspor satu lomba: cap per tahap, halaman data, foto
  /// dokumentasi, keputusan yang disematkan, hari tersibuk, dan kontribusi.
  Future<Map<String, dynamic>> lomba(String cardId) async {
    final card = Map<String, dynamic>.of(await db.get('''
      SELECT c.*, t.name AS team_name, t.logo_data AS team_logo FROM cards c LEFT JOIN teams t ON t.id = c.team_id WHERE c.id = ?
    ''', [cardId]));
    final stages = await db.getAll('''
      SELECT id, title, starts_at, due_at, outcome, updated_at FROM card_stages
      WHERE card_id = ? ORDER BY position, due_at
    ''', [cardId]);
    final counts = await db.get('''
      SELECT
        (SELECT COUNT(*) FROM tasks WHERE card_id = ?1 AND deleted_at IS NULL) AS task_total,
        (SELECT COUNT(*) FROM tasks WHERE card_id = ?1 AND deleted_at IS NULL AND done_at IS NOT NULL) AS task_done,
        (SELECT COUNT(*) FROM notes WHERE card_id = ?1 AND deleted_at IS NULL AND kind = 'catatan') AS notes,
        (SELECT COUNT(*) FROM notes WHERE card_id = ?1 AND deleted_at IS NULL AND kind = 'keputusan') AS decisions,
        (SELECT COUNT(*) FROM notes WHERE card_id = ?1 AND deleted_at IS NULL AND kind IN ('masukan', 'komentar')) AS feedback,
        (SELECT COUNT(*) FROM files WHERE card_id = ?1 AND deleted_at IS NULL) AS files,
        (SELECT COUNT(*) FROM files WHERE card_id = ?1 AND deleted_at IS NULL AND mime_type LIKE 'image/%') AS photos,
        (SELECT MAX(done_at) FROM tasks WHERE card_id = ?1 AND deleted_at IS NULL) AS last_done
    ''', [cardId]);
    final people = await db.getAll('''
      SELECT t.done_by AS id, COALESCE(p.display_name, 'Anggota') AS name, COUNT(*) AS n
      FROM tasks t LEFT JOIN profiles p ON p.id = t.done_by
      WHERE t.card_id = ? AND t.deleted_at IS NULL AND t.done_at IS NOT NULL AND t.done_by IS NOT NULL
      GROUP BY t.done_by ORDER BY n DESC LIMIT 5
    ''', [cardId]);
    final members = await db.getAll('''
      SELECT COALESCE(p.display_name, 'Anggota') AS name, m.role FROM team_members m
      LEFT JOIN profiles p ON p.id = m.user_id
      WHERE m.team_id = ? AND m.status = 'aktif'
      ORDER BY m.role = 'ketua' DESC, m.joined_at LIMIT 8
    ''', [card['team_id']]);
    final decision = await db.getOptional('''
      SELECT n.body, n.created_at, n.pinned_at, COALESCE(p.display_name, 'Anggota') AS author
      FROM notes n LEFT JOIN profiles p ON p.id = n.author_id
      WHERE n.card_id = ? AND n.kind = 'keputusan' AND n.deleted_at IS NULL
      ORDER BY n.pinned_at IS NULL, n.created_at DESC LIMIT 1
    ''', [cardId]);
    final photos = await db.getAll('''
      SELECT thumb_data, title, created_at FROM files
      WHERE card_id = ? AND deleted_at IS NULL AND thumb_data IS NOT NULL
      ORDER BY category = 'dokumentasi' DESC, created_at DESC LIMIT 3
    ''', [cardId]);
    final busiest = await db.getOptional('''
      SELECT date(done_at, 'localtime') AS d, COUNT(*) AS n FROM tasks
      WHERE card_id = ? AND deleted_at IS NULL AND done_at IS NOT NULL
      GROUP BY d ORDER BY n DESC, d DESC LIMIT 1
    ''', [cardId]);
    return {
      ...card,
      ...Map<String, dynamic>.of(counts),
      'stages': stages.map((r) => Map<String, dynamic>.of(r)).toList(),
      'people': people.map((r) => Map<String, dynamic>.of(r)).toList(),
      'members': members.map((r) => Map<String, dynamic>.of(r)).toList(),
      'decision': decision?['body'],
      'decision_at': decision?['created_at'],
      'decision_by': decision?['author'],
      'decision_pinned': decision?['pinned_at'] != null,
      'photo_list': photos.map((r) => Map<String, dynamic>.of(r)).toList(),
      'busiest_day': busiest?['d'],
      'busiest_n': busiest?['n'],
    };
  }

  /// Tahun yang punya lomba (untuk pilihan recap tahunan).
  Future<List<int>> years() async {
    final rows = await db.getAll('''
      SELECT DISTINCT CAST(strftime('%Y', c.created_at) AS INTEGER) AS y
      FROM cards c JOIN team_members m ON m.team_id = c.team_id AND m.user_id = ? AND m.status = 'aktif'
      WHERE c.deleted_at IS NULL ORDER BY y DESC
    ''', [currentUserId]);
    return rows.map((r) => (r['y'] as num? ?? 0).toInt()).where((y) => y > 2000).toList();
  }

  Future<Map<String, dynamic>> year(int year) async {
    final me = currentUserId;
    final start = DateTime.utc(year).toIso8601String();
    final end = DateTime.utc(year + 1).toIso8601String();
    final lomba = await db.getAll('''
      SELECT c.id, c.title, c.kind, c.status, c.result, c.result_rank, c.organizer, c.created_at, c.updated_at
      FROM cards c JOIN team_members m ON m.team_id = c.team_id AND m.user_id = ?1 AND m.status = 'aktif'
      WHERE c.deleted_at IS NULL AND julianday(c.created_at) >= julianday(?2) AND julianday(c.created_at) < julianday(?3)
      ORDER BY c.created_at
    ''', [me, start, end]);
    final months = await db.getAll('''
      SELECT CAST(strftime('%m', done_at) AS INTEGER) AS m, COUNT(*) AS n
      FROM tasks WHERE done_by = ?1 AND deleted_at IS NULL AND done_at IS NOT NULL
        AND julianday(done_at) >= julianday(?2) AND julianday(done_at) < julianday(?3)
      GROUP BY m
    ''', [me, start, end]);
    final mates = await db.getAll('''
      SELECT t.done_by AS id, COALESCE(p.display_name, 'Anggota') AS name, COUNT(*) AS n
      FROM tasks t
      JOIN cards c ON c.id = t.card_id
      JOIN team_members m ON m.team_id = c.team_id AND m.user_id = ?1 AND m.status = 'aktif'
      LEFT JOIN profiles p ON p.id = t.done_by
      WHERE t.deleted_at IS NULL AND t.done_at IS NOT NULL AND t.done_by IS NOT NULL AND t.done_by != ?1
        AND julianday(t.done_at) >= julianday(?2) AND julianday(t.done_at) < julianday(?3)
      GROUP BY t.done_by ORDER BY n DESC LIMIT 3
    ''', [me, start, end]);
    final stats = await db.get('''
      SELECT
        (SELECT COUNT(*) FROM card_stages s JOIN cards c ON c.id = s.card_id
          JOIN team_members m ON m.team_id = c.team_id AND m.user_id = ?1 AND m.status = 'aktif'
          WHERE s.outcome = 'lolos' AND c.deleted_at IS NULL
            AND julianday(s.updated_at) >= julianday(?2) AND julianday(s.updated_at) < julianday(?3)) AS stages_passed,
        (SELECT COUNT(*) FROM notes n WHERE n.author_id = ?1 AND n.deleted_at IS NULL
            AND julianday(n.created_at) >= julianday(?2) AND julianday(n.created_at) < julianday(?3)) AS my_notes,
        (SELECT display_name FROM profiles WHERE id = ?1) AS my_name
    ''', [me, start, end]);
    final photos = await db.getAll('''
      SELECT f.thumb_data, f.title, c.title AS lomba FROM files f
      JOIN cards c ON c.id = f.card_id
      JOIN team_members m ON m.team_id = c.team_id AND m.user_id = ?1 AND m.status = 'aktif'
      WHERE f.deleted_at IS NULL AND f.thumb_data IS NOT NULL AND c.deleted_at IS NULL
        AND julianday(f.created_at) >= julianday(?2) AND julianday(f.created_at) < julianday(?3)
      ORDER BY f.category = 'dokumentasi' DESC, f.created_at DESC LIMIT 2
    ''', [me, start, end]);
    final perMonth = List<int>.filled(12, 0);
    for (final r in months) {
      final m = (r['m'] as num? ?? 0).toInt();
      if (m >= 1 && m <= 12) perMonth[m - 1] = (r['n'] as num? ?? 0).toInt();
    }
    return {
      'year': year,
      'lomba': lomba.map((r) => Map<String, dynamic>.of(r)).toList(),
      'per_month': perMonth,
      'mates': mates.map((r) => Map<String, dynamic>.of(r)).toList(),
      'photo_list': photos.map((r) => Map<String, dynamic>.of(r)).toList(),
      ...Map<String, dynamic>.of(stats),
    };
  }
}

// ---------------------------------------------------------------------------
// Profil anggota
// ---------------------------------------------------------------------------

/// Beban kerja satu anggota di satu tim.
class Workload {
  const Workload({
    required this.userId,
    required this.name,
    required this.open,
    required this.overdue,
    required this.thisWeek,
    required this.done,
  });

  final String userId;
  final String? name;

  /// Tugas aktif (belum selesai) di lomba yang masih berjalan.
  final int open;
  final int overdue;

  /// Tenggat dalam 7 hari ke depan.
  final int thisWeek;
  final int done;
}

class PeopleRepository {
  /// Beban kerja anggota aktif tim, terbanyak di atas.
  Stream<List<Workload>> watchWorkload(String teamId) => _watch('''
    SELECT m.user_id, p.display_name,
           (SELECT group_concat(COALESCE(t.due_at, '-'), '|') FROM tasks t JOIN cards c ON c.id = t.card_id
             WHERE t.assignee_id = m.user_id AND c.team_id = m.team_id AND t.done_at IS NULL AND t.deleted_at IS NULL
               AND c.deleted_at IS NULL AND c.archived_at IS NULL AND c.status != 'selesai') AS dues,
           (SELECT COUNT(*) FROM tasks t JOIN cards c ON c.id = t.card_id
             WHERE t.assignee_id = m.user_id AND c.team_id = m.team_id AND t.done_at IS NOT NULL
               AND t.deleted_at IS NULL AND c.deleted_at IS NULL) AS done_tasks
    FROM team_members m
    LEFT JOIN profiles p ON p.id = m.user_id
    WHERE m.team_id = ? AND m.status = 'aktif'
  ''', [teamId]).map((rows) {
        final now = DateTime.now();
        final week = now.add(const Duration(days: 7));
        final out = <Workload>[];
        for (final r in rows) {
          final dues = (r['dues'] as String?)?.split('|') ?? const <String>[];
          var overdue = 0;
          var soon = 0;
          for (final d in dues) {
            final t = parseTime(d);
            if (t == null) continue;
            if (t.isBefore(now)) {
              overdue++;
            } else if (t.isBefore(week)) {
              soon++;
            }
          }
          out.add(Workload(
            userId: r['user_id'] as String,
            name: r['display_name'] as String?,
            open: dues.length,
            overdue: overdue,
            thisWeek: soon,
            done: asIntValue(r['done_tasks']),
          ));
        }
        out.sort((a, b) => b.open != a.open ? b.open.compareTo(a.open) : (a.name ?? '').compareTo(b.name ?? ''));
        return out;
      });

  Stream<Map<String, dynamic>?> watchMember(String userId, String? teamId) => _watch('''
    SELECT p.id, p.display_name, p.avatar_url,
           (SELECT role FROM team_members WHERE team_id = ?2 AND user_id = ?1 AND status = 'aktif') AS team_role,
           (SELECT COUNT(*) FROM tasks t JOIN cards c ON c.id = t.card_id
             WHERE t.assignee_id = ?1 AND t.done_at IS NULL AND t.deleted_at IS NULL
               AND c.deleted_at IS NULL AND c.archived_at IS NULL AND (?2 IS NULL OR c.team_id = ?2)) AS open_tasks,
           (SELECT COUNT(*) FROM tasks t JOIN cards c ON c.id = t.card_id
             WHERE t.done_by = ?1 AND t.deleted_at IS NULL AND c.deleted_at IS NULL
               AND (?2 IS NULL OR c.team_id = ?2)) AS done_tasks,
           (SELECT COUNT(DISTINCT t.card_id) FROM tasks t JOIN cards c ON c.id = t.card_id
             WHERE (t.assignee_id = ?1 OR t.done_by = ?1) AND t.deleted_at IS NULL AND c.deleted_at IS NULL
               AND (?2 IS NULL OR c.team_id = ?2)) AS lomba_count
    FROM profiles p WHERE p.id = ?1
  ''', [userId, teamId]).map((r) => r.isEmpty ? null : r.first);

  /// Lomba juara/finalis tempat orang ini pernah memegang tugas.
  Stream<Rows> watchMemberWins(String userId, String? teamId) => _watch('''
    SELECT DISTINCT c.id, c.title, c.result, c.result_rank
    FROM cards c JOIN tasks t ON t.card_id = c.id
    WHERE (t.assignee_id = ?1 OR t.done_by = ?1) AND c.deleted_at IS NULL
      AND c.result IN ('juara', 'finalis') AND (?2 IS NULL OR c.team_id = ?2)
    ORDER BY c.updated_at DESC
  ''', [userId, teamId]);
}

/// Hapus akun: data tim tetap ada atas nama "Pengguna terhapus", akun login
/// dihapus oleh Edge Function "hapus-akun" (wajib online).
Future<void> deleteMyAccount() async {
  await supabase.functions.invoke('hapus-akun', body: const {'konfirmasi': true});
}

final folderRepo = FolderRepository();
final lombaExtras = LombaExtras();
final activityRepo = ActivityRepository();
final searchRepo = SearchRepository();
final timelineRepo = TimelineRepository();
final recapRepo = RecapRepository();
final peopleRepo = PeopleRepository();

// ---------------------------------------------------------------------------
// Cek kesiapan: persyaratan tanpa lampiran
// ---------------------------------------------------------------------------

/// Persyaratan (tugas wajib lampiran) yang belum selesai dan belum ada berkasnya.
class ReadinessItem {
  const ReadinessItem({
    required this.taskId,
    required this.title,
    required this.cardId,
    required this.cardTitle,
    required this.teamId,
    this.assigneeId,
    this.assigneeName,
    this.deadline,
  });

  final String taskId;
  final String title;
  final String cardId;
  final String cardTitle;
  final String teamId;
  final String? assigneeId;
  final String? assigneeName;

  /// Tenggat tugas, deadline tahapnya, atau tahap terdekat lomba.
  final DateTime? deadline;
}

class ReadinessRepository {
  static const _sql = '''
    SELECT t.id, t.title, t.card_id, t.team_id, t.assignee_id, p.display_name AS assignee_name,
           c.title AS card_title, t.due_at, st.due_at AS stage_due,
           (SELECT group_concat(s2.due_at, '|') FROM card_stages s2
             WHERE s2.card_id = t.card_id AND s2.outcome IS NULL AND s2.due_at IS NOT NULL) AS stage_dues
    FROM tasks t
    JOIN cards c ON c.id = t.card_id
    LEFT JOIN card_stages st ON st.id = t.stage_id
    LEFT JOIN profiles p ON p.id = t.assignee_id
    WHERE t.requires_attachment = 1 AND t.done_at IS NULL AND t.deleted_at IS NULL
      AND NOT EXISTS (SELECT 1 FROM files f WHERE f.task_id = t.id AND f.deleted_at IS NULL)
      AND c.archived_at IS NULL AND c.deleted_at IS NULL AND c.status != 'selesai'
  ''';

  static List<ReadinessItem> _items(Rows rows) {
    final out = <ReadinessItem>[];
    for (final r in rows) {
      final dues = ((r['stage_dues'] as String?) ?? '').split('|').map(parseTime).whereType<DateTime>();
      out.add(ReadinessItem(
        taskId: r['id'] as String,
        title: r['title'] as String? ?? 'Persyaratan',
        cardId: r['card_id'] as String,
        cardTitle: r['card_title'] as String? ?? 'Lomba',
        teamId: r['team_id'] as String,
        assigneeId: r['assignee_id'] as String?,
        assigneeName: r['assignee_name'] as String?,
        deadline: effectiveDeadline(taskDue: parseTime(r['due_at']), stageDue: parseTime(r['stage_due']), cardStageDues: dues),
      ));
    }
    out.sort((a, b) => (a.deadline ?? DateTime(9999)).compareTo(b.deadline ?? DateTime(9999)));
    return out;
  }

  Stream<List<ReadinessItem>> watchCard(String cardId) => _watch('$_sql AND t.card_id = ?', [cardId]).map(_items);

  /// Untuk pengingat di HP ini: persyaratan yang aku pegang, ditambah yang
  /// belum ada PJ di tim yang aku ketuai.
  Future<List<ReadinessItem>> mine() async {
    final rows = await db.getAll('''
      $_sql AND (t.assignee_id = ?1 OR (t.assignee_id IS NULL AND EXISTS (
        SELECT 1 FROM team_members m WHERE m.team_id = t.team_id AND m.user_id = ?1
          AND m.status = 'aktif' AND m.role = 'ketua')))
    ''', [currentUserId]);
    return _items(rows.map((r) => Map<String, dynamic>.of(r)).toList());
  }
}

final readinessRepo = ReadinessRepository();

/// Pesan WA "cek kesiapan" berisi persyaratan yang belum ada berkasnya per PJ.
String readinessMessage(String lomba, List<ReadinessItem> items) {
  final lines = <String>['Cek kesiapan $lomba:'];
  for (final i in items) {
    final when = i.deadline == null ? '' : ' (deadline ${formatDate(i.deadline)})';
    lines.add('- ${i.title}$when · ${i.assigneeName ?? 'belum ada PJ'}');
  }
  lines.add('Lampirkan berkasnya di app Ngambisyuk ya.');
  return lines.join('\n');
}

// ---------------------------------------------------------------------------
// Template lomba milik tim
// ---------------------------------------------------------------------------

class TemplateRepository {
  /// Template semua timku, terbaru di atas.
  Stream<Rows> watchMine() => _watch('''
    SELECT tt.id, tt.team_id, tt.name, tt.kind, tt.data, tt.created_by, tt.updated_at, t.name AS team_name
    FROM team_templates tt JOIN teams t ON t.id = tt.team_id
    ORDER BY tt.updated_at DESC
  ''');

  Stream<Rows> watchTeam(String teamId) => _watch(
      'SELECT id, team_id, name, kind, data, created_by, updated_at FROM team_templates WHERE team_id = ? ORDER BY name COLLATE NOCASE',
      [teamId]);

  static TeamTemplateData? parse(Map<String, dynamic> row) {
    try {
      return TeamTemplateData.fromJson(jsonDecode(row['data'] as String? ?? ''));
    } catch (_) {
      return null;
    }
  }

  /// Menyimpan struktur lomba [cardId] sebagai template timnya.
  Future<void> saveFromCard(String cardId, String name) async {
    final userId = _requireUser();
    final card = await db.get('SELECT * FROM cards WHERE id = ?', [cardId]);
    final categories = await db.getAll(
        'SELECT id, name FROM task_categories WHERE card_id = ? ORDER BY position', [cardId]);
    final categoryNames = {for (final c in categories) c['id'] as String: c['name'] as String? ?? 'Lainnya'};
    final stages = await db.getAll('SELECT title FROM card_stages WHERE card_id = ? ORDER BY position', [cardId]);
    final tasks = await db.getAll(
        'SELECT title, category_id, requires_attachment FROM tasks WHERE card_id = ? AND deleted_at IS NULL ORDER BY created_at',
        [cardId]);
    final folders = await db.getAll('SELECT id, parent_id, name, position FROM file_folders WHERE card_id = ? ORDER BY position', [cardId]);
    final byId = {for (final f in folders) f['id'] as String: f};
    String path(Map<String, dynamic> f, [int guard = 0]) {
      final parent = byId[f['parent_id']];
      final name = (f['name'] as String? ?? 'Folder').replaceAll('/', '-');
      return parent == null || guard > 12 ? name : '${path(parent, guard + 1)}/$name';
    }

    final data = TeamTemplateData(
      kind: card['kind'] as String? ?? 'lainnya',
      structure: CardTemplate(
        categories: [for (final c in categories) c['name'] as String? ?? 'Lainnya'],
        stages: [for (final st in stages) st['title'] as String? ?? 'Tahap'],
        tasks: [
          for (final t in tasks)
            TemplateTask(t['title'] as String? ?? 'Tugas', categoryNames[t['category_id']] ?? adminCategory,
                attachment: asIntValue(t['requires_attachment']) == 1),
        ],
        folders: [for (final f in folders) path(Map<String, dynamic>.of(f))],
      ),
      fields: {
        for (final key in TeamTemplateData.copiedFields)
          if ((card[key] as String? ?? '').isNotEmpty) key: card[key] as String,
      },
    );
    var json = jsonEncode(data.toJson());
    if (json.length > 60000) {
      // Tabel kriteria/hadiah yang sangat panjang tidak ikut.
      json = jsonEncode(TeamTemplateData(kind: data.kind, structure: data.structure).toJson());
    }
    final now = nowIso();
    await db.execute('''
      INSERT INTO team_templates (id, team_id, name, kind, data, created_by, created_at, updated_at)
      VALUES (uuid(), ?, ?, ?, ?, ?, ?, ?)
    ''', [card['team_id'], name.trim(), data.kind, json, userId, now, now]);
  }

  Future<void> rename(String id, String name) =>
      db.execute('UPDATE team_templates SET name = ?, updated_at = ? WHERE id = ?', [name.trim(), nowIso(), id]);

  Future<void> delete(String id) => db.execute('DELETE FROM team_templates WHERE id = ?', [id]);
}

final templateRepo = TemplateRepository();

// ---------------------------------------------------------------------------
// Data ekspor PDF (LPJ/SKPI, proposal bantuan dana)
// ---------------------------------------------------------------------------

class ReportRepository {
  /// Semua data lomba yang dibutuhkan laporan, dibaca dari HP (jalan offline).
  /// Lomba yang sudah ada hasilnya dari semua timku, untuk portofolio prestasi.
  Future<Rows> portfolio() async => (await db.getAll('''
    SELECT c.id, c.title, c.organizer, c.kind, c.result, c.result_rank, c.status, c.report_meta, c.updated_at,
           t.name AS team_name, m.role,
           (SELECT MAX(s.due_at) FROM card_stages s WHERE s.card_id = c.id) AS last_due
    FROM cards c
    JOIN team_members m ON m.team_id = c.team_id AND m.user_id = ?
    LEFT JOIN teams t ON t.id = c.team_id
    WHERE c.deleted_at IS NULL AND (c.status = 'selesai' OR c.result IS NOT NULL)
    ORDER BY COALESCE(last_due, c.updated_at) DESC
  ''', [currentUserId])).map((r) => Map<String, dynamic>.of(r)).toList();

  /// Kop dan penanda tangan bawaan tim (khusus ketua; aturan yang sama ada di server).
  Future<void> setTeamReport(String teamId, {String? institutionName, String? institutionLogo, List<Signer>? signers,
      bool clearLogo = false}) async {
    final fields = <String, Object?>{
      if (institutionName != null) 'institution_name': institutionName.trim().isEmpty ? null : institutionName.trim(),
      if (institutionLogo != null || clearLogo) 'institution_logo': clearLogo ? null : institutionLogo,
      if (signers != null) 'report_signers': encodeSigners(signers),
    };
    if (fields.isEmpty) return;
    final sets = fields.keys.map((k) => '$k = ?').join(', ');
    await db.execute('UPDATE teams SET $sets, updated_at = ? WHERE id = ?', [...fields.values, nowIso(), teamId]);
  }

  Future<Map<String, dynamic>> gather(String cardId) async {
    Rows all(Iterable<Map<String, dynamic>> r) => r.map((x) => Map<String, dynamic>.of(x)).toList();
    final card = Map<String, dynamic>.of(await db.get('''
      SELECT c.*, t.name AS team_name, t.logo_data AS team_logo, t.institution_name, t.institution_logo,
             t.report_signers AS team_signers,
             EXISTS (SELECT 1 FROM team_members m WHERE m.team_id = c.team_id AND m.user_id = ?2
                       AND m.status = 'aktif' AND m.role = 'ketua') AS i_lead
      FROM cards c LEFT JOIN teams t ON t.id = c.team_id WHERE c.id = ?1
    ''', [cardId, currentUserId]));
    final members = all(await db.getAll('''
      SELECT m.user_id AS id, p.display_name, m.role,
             EXISTS (SELECT 1 FROM card_participants cp WHERE cp.card_id = ?1 AND cp.user_id = m.user_id) AS ikut
      FROM team_members m LEFT JOIN profiles p ON p.id = m.user_id
      WHERE m.team_id = ?2 AND m.status = 'aktif'
      ORDER BY m.role = 'ketua' DESC, p.display_name COLLATE NOCASE
    ''', [cardId, card['team_id']]));
    final access = all(await db.getAll('''
      SELECT a.user_id AS id, a.role, p.display_name FROM card_access a
      LEFT JOIN profiles p ON p.id = a.user_id WHERE a.card_id = ? ORDER BY p.display_name COLLATE NOCASE
    ''', [cardId]));
    // Peserta lomba = yang ditandai ikut; tanpa tanda, seluruh anggota aktif.
    final ikut = members.where((m) => asIntValue(m['ikut']) == 1).toList();
    final team = [
      ...(ikut.isEmpty ? members : ikut).map((m) => {...m, 'peran': m['role'] == 'ketua' ? 'Ketua tim' : 'Anggota'}),
      ...access.where((a) => a['role'] == 'tamu').map((a) => {...a, 'peran': 'Anggota (luar tim)'}),
    ];
    return {
      'card': card,
      'team': team,
      'advisors': access.where((a) => a['role'] == 'pembimbing').toList(),
      'stages': all(await db.getAll(
          'SELECT title, starts_at, due_at, outcome, goal, criteria_table FROM card_stages WHERE card_id = ? ORDER BY position, due_at',
          [cardId])),
      'categories': all(await db.getAll('''
        SELECT c.name, COUNT(t.id) AS total, SUM(CASE WHEN t.done_at IS NOT NULL THEN 1 ELSE 0 END) AS done
        FROM task_categories c LEFT JOIN tasks t ON t.category_id = c.id AND t.deleted_at IS NULL
        WHERE c.card_id = ? GROUP BY c.id ORDER BY c.position
      ''', [cardId])),
      'requirements': all(await db.getAll(
          'SELECT title, done_at FROM tasks WHERE card_id = ? AND requires_attachment = 1 AND deleted_at IS NULL ORDER BY created_at',
          [cardId])),
      'decisions': all(await db.getAll('''
        SELECT n.body, n.created_at, p.display_name AS author FROM notes n LEFT JOIN profiles p ON p.id = n.author_id
        WHERE n.card_id = ? AND n.kind = 'keputusan' AND n.deleted_at IS NULL ORDER BY n.created_at
      ''', [cardId])),
      'files': all(await db.getAll(
          'SELECT title, kind, url, mime_type FROM files WHERE card_id = ? AND deleted_at IS NULL ORDER BY created_at', [cardId])),
    };
  }
}

final reportRepo = ReportRepository();
```

### `lib/domain/guidebook_import.dart`
````dart
import 'dart:convert';

/// Bedah guidebook dengan AI tanpa API key di app: pengguna menyalin prompt
/// ini ke ChatGPT/Gemini bersama guidebook, lalu menempel hasil JSON-nya.
/// App membaca hasil itu dan menampilkan pratinjau sebelum disimpan.

const guidebookPrompt = '''Kamu membantu tim mahasiswa membedah guidebook lomba untuk aplikasi Ngambisyuk.
Baca guidebook yang kulampirkan atau kutempel di bawah, lalu jawab HANYA dengan satu blok JSON
(tanpa penjelasan lain) dengan bentuk persis seperti ini:

```json
{
  "nama_lomba": "Nama resmi lomba",
  "penyelenggara": "Kampus/instansi penyelenggara",
  "jenis": "karya_tulis | hackathon | bisnis | lainnya",
  "link_guidebook": "https://... (kosongkan jika tidak ada)",
  "tema": "Tema atau subtema lomba",
  "tahapan": [
    {"nama": "Pendaftaran & pengumpulan abstrak", "mulai": "2026-12-07", "deadline": "2026-12-20", "jam": "23:59",
     "berkas": ["Abstrak"],
     "kriteria": [{"nama": "Kesesuaian tema", "bobot": 40, "catatan": ""}]}
  ],
  "persyaratan": ["KTM atau surat keterangan mahasiswa aktif", "Surat orisinalitas bermaterai"],
  "berkas_wajib": ["Abstrak", "Full paper", "Slide presentasi final"],
  "kriteria": [
    {"nama": "Orisinalitas ide", "bobot": 30, "catatan": "Belum pernah dilombakan"}
  ],
  "hadiah": [
    {"peringkat": "Juara 1", "hadiah": "Rp5.000.000 + sertifikat"}
  ],
  "catatan_penting": ["Maksimal 3 orang per tim", "Format PDF, maks. 10 MB"]
}
```

Aturan:
- Tanggal selalu YYYY-MM-DD dan jam HH:MM (WIB). Jika jam tidak disebut, tulis "23:59".
- "mulai" diisi jika tahap punya periode (mis. pendaftaran 7-20 Desember); kosongkan jika hanya ada satu tanggal.
- Jangan mengarang. Jika informasi tidak ada di guidebook, kosongkan teksnya atau gunakan [].
- "bobot" berupa angka persen tanpa tanda %. Kosongkan (null) jika guidebook tidak menyebut bobot.
- Urutkan tahapan dari yang paling awal.
- "persyaratan" berisi dokumen administrasi peserta; "berkas_wajib" berisi karya yang dikumpulkan.
- Jika tiap tahap dinilai dengan kriteria berbeda (mis. penyisihan menilai abstrak, final menilai presentasi),
  isi "kriteria" di dalam tahap itu. "kriteria" di luar tahapan hanya untuk kriteria yang berlaku umum.
- "berkas" di dalam tahap berisi karya yang dikumpulkan pada tahap itu.

Guidebook:
''';

class ImportedStage {
  const ImportedStage(this.title, this.due, {this.start, this.criteria = const [], this.deliverables = const []});

  final String title;

  /// Awal periode tahap (awal hari, waktu lokal). Null = hanya deadline.
  final DateTime? start;

  /// Waktu lokal. Jam 23.59 berarti hanya tanggal (deadline akhir hari).
  final DateTime? due;

  /// Kriteria penilaian khusus tahap ini (kalau berbeda antar tahap).
  final List<CriteriaRow> criteria;

  /// Berkas yang dikumpulkan di tahap ini.
  final List<String> deliverables;
}

class CriteriaRow {
  CriteriaRow({required this.name, this.weight, this.note = ''});

  String name;
  double? weight;
  String note;

  Map<String, dynamic> toJson() => {'nama': name, 'bobot': weight, 'catatan': note};

  static CriteriaRow? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final name = _text(raw['nama'] ?? raw['name']);
    if (name.isEmpty) return null;
    return CriteriaRow(name: name, weight: _number(raw['bobot'] ?? raw['weight']), note: _text(raw['catatan'] ?? raw['note']));
  }
}

class PrizeRow {
  PrizeRow({required this.rank, this.prize = ''});

  String rank;
  String prize;

  Map<String, dynamic> toJson() => {'peringkat': rank, 'hadiah': prize};

  static PrizeRow? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final rank = _text(raw['peringkat'] ?? raw['rank']);
    if (rank.isEmpty) return null;
    return PrizeRow(rank: rank, prize: _text(raw['hadiah'] ?? raw['prize']));
  }
}

class GuidebookImport {
  const GuidebookImport({
    this.title,
    this.organizer,
    this.kind,
    this.guidebookUrl,
    this.theme,
    this.stages = const [],
    this.requirements = const [],
    this.deliverables = const [],
    this.criteria = const [],
    this.prizes = const [],
    this.notes = const [],
  });

  final String? title;
  final String? organizer;

  /// Salah satu: karya_tulis, hackathon, bisnis, lainnya.
  final String? kind;
  final String? guidebookUrl;
  final String? theme;
  final List<ImportedStage> stages;
  final List<String> requirements;
  final List<String> deliverables;
  final List<CriteriaRow> criteria;
  final List<PrizeRow> prizes;
  final List<String> notes;

  bool get isEmpty =>
      (title ?? '').isEmpty &&
      stages.isEmpty &&
      requirements.isEmpty &&
      deliverables.isEmpty &&
      criteria.isEmpty &&
      prizes.isEmpty;
}

String _text(Object? v) => v == null ? '' : v.toString().trim();

double? _number(Object? v) {
  if (v is num) return v.toDouble();
  if (v is String) return double.tryParse(v.replaceAll('%', '').replaceAll(',', '.').trim());
  return null;
}

List<String> _strings(Object? v) =>
    v is List ? v.map(_text).where((s) => s.isNotEmpty).toList() : const <String>[];

String? normalizeKind(String? raw) {
  final k = (raw ?? '').toLowerCase();
  if (k.isEmpty) return null;
  if (k.contains('karya') || k.contains('tulis') || k.contains('paper') || k.contains('esai') || k.contains('essay')) {
    return 'karya_tulis';
  }
  if (k.contains('hack')) return 'hackathon';
  if (k.contains('bisnis') || k.contains('business')) return 'bisnis';
  return 'lainnya';
}

DateTime? parseImportDate(String? date, String? time) {
  final d = RegExp(r'^(\d{4})-(\d{1,2})-(\d{1,2})').firstMatch((date ?? '').trim());
  if (d == null) return null;
  var hour = 23;
  var minute = 59;
  final t = RegExp(r'^(\d{1,2})[:.](\d{2})').firstMatch((time ?? '').trim());
  if (t != null) {
    hour = int.parse(t.group(1)!).clamp(0, 23);
    minute = int.parse(t.group(2)!).clamp(0, 59);
  }
  return DateTime(int.parse(d.group(1)!), int.parse(d.group(2)!), int.parse(d.group(3)!), hour, minute);
}

/// JSON dari AI sering sedikit menyimpang: tanda kutip miring, koma di akhir
/// daftar, atau komentar //. Coba baca apa adanya dulu, lalu versi yang
/// dirapikan. Null jika tetap tidak terbaca.
Object? lenientJsonDecode(String text) {
  try {
    return jsonDecode(text);
  } on FormatException {
    // lanjut ke versi yang dirapikan
  }
  var t = text
      .replaceAll(RegExp(r'[\u201C\u201D\u201E\u201F\u2033]'), '"')
      .replaceAll(RegExp(r'[\u2018\u2019]'), "'")
      .replaceAll('\u00A0', ' ');
  // Komentar // sampai akhir baris (di luar string, cukup untuk jawaban AI).
  t = t.split('\n').map((line) {
    final i = line.indexOf(RegExp(r'(^|[\s,\[{])//'));
    return i < 0 ? line : line.substring(0, line.indexOf('//', i));
  }).join('\n');
  // Koma sebelum ] atau }.
  t = t.replaceAllMapped(RegExp(r',(\s*[\]}])'), (m) => m.group(1)!);
  try {
    return jsonDecode(t);
  } on FormatException {
    return null;
  }
}

/// Membaca jawaban AI. Boleh berisi teks lain atau pagar ```json; yang dipakai
/// adalah objek JSON pertama sampai kurung kurawal terakhir.
GuidebookImport parseGuidebookJson(String raw) {
  final start = raw.indexOf('{');
  final end = raw.lastIndexOf('}');
  if (start < 0 || end <= start) {
    throw const FormatException('Tidak ada JSON di teks itu. Tempel seluruh jawaban AI, termasuk tanda { dan }.');
  }
  final Object? decoded = lenientJsonDecode(raw.substring(start, end + 1));
  if (decoded == null) {
    throw const FormatException('JSON-nya rusak atau terpotong. Minta AI mengulang jawabannya, lalu tempel lagi.');
  }
  if (decoded is! Map) throw const FormatException('Bentuk JSON tidak sesuai prompt.');
  final m = decoded;

  final stages = <ImportedStage>[];
  final rawStages = m['tahapan'] ?? m['stages'];
  if (rawStages is List) {
    for (final s in rawStages) {
      if (s is Map) {
        final name = _text(s['nama'] ?? s['name']);
        if (name.isEmpty) continue;
        final due = parseImportDate(_text(s['deadline'] ?? s['tanggal']), _text(s['jam']));
        final rawStart = parseImportDate(_text(s['mulai'] ?? s['start']), '00:00');
        final start = rawStart != null && due != null && rawStart.isBefore(due) ? rawStart : null;
        final rawStageCriteria = s['kriteria'] ?? s['criteria'];
        stages.add(ImportedStage(
          name,
          due,
          start: start,
          criteria: rawStageCriteria is List
              ? rawStageCriteria.map(CriteriaRow.fromJson).whereType<CriteriaRow>().toList()
              : const [],
          deliverables: _strings(s['berkas'] ?? s['berkas_wajib']),
        ));
      } else if (s is String && s.trim().isNotEmpty) {
        stages.add(ImportedStage(s.trim(), null));
      }
    }
  }
  stages.sort((a, b) {
    if (a.due == null && b.due == null) return 0;
    if (a.due == null) return 1;
    if (b.due == null) return -1;
    return a.due!.compareTo(b.due!);
  });

  final rawCriteria = m['kriteria'] ?? m['criteria'];
  final rawPrizes = m['hadiah'] ?? m['prizes'];
  String? opt(Object? v) {
    final t = _text(v);
    return t.isEmpty ? null : t;
  }

  return GuidebookImport(
    title: opt(m['nama_lomba'] ?? m['nama']),
    organizer: opt(m['penyelenggara']),
    kind: normalizeKind(_text(m['jenis'])),
    guidebookUrl: opt(m['link_guidebook']),
    theme: opt(m['tema']),
    stages: stages,
    requirements: _strings(m['persyaratan']),
    deliverables: _strings(m['berkas_wajib']),
    criteria: rawCriteria is List ? rawCriteria.map(CriteriaRow.fromJson).whereType<CriteriaRow>().toList() : const [],
    prizes: rawPrizes is List ? rawPrizes.map(PrizeRow.fromJson).whereType<PrizeRow>().toList() : const [],
    notes: _strings(m['catatan_penting']),
  );
}

// ---------------------------------------------------------------------------
// Tabel objektif (disimpan sebagai JSON di kolom cards.criteria_table/prizes_table)
// ---------------------------------------------------------------------------

List<CriteriaRow> decodeCriteria(String? json) {
  if (json == null || json.isEmpty) return [];
  try {
    final v = jsonDecode(json);
    return v is List ? v.map(CriteriaRow.fromJson).whereType<CriteriaRow>().toList() : [];
  } catch (_) {
    return [];
  }
}

String? encodeCriteria(List<CriteriaRow> rows) => rows.isEmpty ? null : jsonEncode(rows.map((r) => r.toJson()).toList());

List<PrizeRow> decodePrizes(String? json) {
  if (json == null || json.isEmpty) return [];
  try {
    final v = jsonDecode(json);
    return v is List ? v.map(PrizeRow.fromJson).whereType<PrizeRow>().toList() : [];
  } catch (_) {
    return [];
  }
}

String? encodePrizes(List<PrizeRow> rows) => rows.isEmpty ? null : jsonEncode(rows.map((r) => r.toJson()).toList());

/// "30" atau "12,5" untuk bobot; kosong jika tidak ada.
String formatWeight(double? w) {
  if (w == null) return '';
  return w == w.roundToDouble() ? w.toInt().toString() : w.toStringAsFixed(1).replaceAll('.', ',');
}

// ---------------------------------------------------------------------------
// Sebutan @nama di catatan
// ---------------------------------------------------------------------------

/// Id orang yang namanya masih tertulis sebagai "@Nama" di [body].
List<String> mentionedIds(String body, Map<String, String> nameById) {
  final lower = body.toLowerCase();
  return [
    for (final e in nameById.entries)
      if (e.value.trim().isNotEmpty && lower.contains('@${e.value.trim().toLowerCase()}')) e.key,
  ];
}

List<String> decodeMentions(String? json) {
  if (json == null || json.isEmpty) return const [];
  try {
    final v = jsonDecode(json);
    return v is List ? v.whereType<String>().toList() : const [];
  } catch (_) {
    return const [];
  }
}
````

### `lib/domain/todo_ai.dart`
```dart
/// Susun to-do dengan AI pilihan pengguna, tanpa API key di app: app
/// menyiapkan prompt berisi data lomba, pengguna menempel jawabannya, lalu
/// memilih tugas mana yang ditambahkan.
library;

import 'guidebook_import.dart';
import 'labels.dart';

/// Fokus prompt.
enum TodoFocus { tahap, berkas, presentasi, bebas }

const todoFocusLabels = {
  TodoFocus.tahap: 'Strategi tahap aktif',
  TodoFocus.berkas: 'Persiapan berkas',
  TodoFocus.presentasi: 'Latihan final/presentasi',
  TodoFocus.bebas: 'Bebas',
};

const _focusText = {
  TodoFocus.tahap:
      'Susun rencana kerja tim untuk TAHAP AKTIF sampai deadline-nya: riset, penulisan/pembuatan, review, dan pengumpulan. '
          'Selaraskan dengan kriteria penilaian tahap itu supaya bagian yang bobotnya besar dikerjakan lebih awal.',
  TodoFocus.berkas:
      'Fokus pada persiapan berkas: dokumen administrasi, karya yang dikumpulkan, format, tanda tangan, dan pengecekan akhir. '
          'Sisakan waktu cadangan sebelum deadline.',
  TodoFocus.presentasi:
      'Fokus pada persiapan final/presentasi: slide, naskah, pembagian peran bicara, latihan dengan timer, simulasi tanya jawab, '
          'dan gladi.',
  TodoFocus.bebas: 'Susun to-do yang paling membantu tim menang, sesuai data di bawah.',
};

class AiTask {
  AiTask({required this.title, this.stage, this.category, this.assignee, this.start, this.due, this.note = ''});

  final String title;
  final String? stage;
  final String? category;
  final String? assignee;
  final DateTime? start;
  final DateTime? due;
  final String note;
}

String buildTodoPrompt({
  required TodoFocus focus,
  required Map<String, dynamic> card,
  required List<Map<String, dynamic>> stages,
  required String? activeStageId,
  required List<String> categories,
  required List<String> members,
  required List<String> existingTasks,
  String extra = '',
  DateTime? now,
}) {
  final today = now ?? DateTime.now();
  String date(DateTime? d) => d == null
      ? '-'
      : '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  final b = StringBuffer()
    ..writeln('Kamu membantu tim mahasiswa menyusun to-do lomba untuk aplikasi Ngambisyuk.')
    ..writeln(_focusText[focus])
    ..writeln()
    ..writeln('Jawab HANYA dengan satu blok JSON (tanpa penjelasan lain) dengan bentuk persis seperti ini:')
    ..writeln('```json')
    ..writeln('{')
    ..writeln('  "tugas": [')
    ..writeln('    {"judul": "Kata kerja + hasil yang jelas, maks. 80 huruf", "tahap": "Nama tahap persis seperti di data",')
    ..writeln('     "kategori": "Salah satu kategori di data atau kosong", "pj": "Nama anggota persis seperti di data atau kosong",')
    ..writeln('     "mulai": "YYYY-MM-DD", "tenggat": "YYYY-MM-DD", "catatan": "Satu kalimat cara mengerjakan"}')
    ..writeln('  ]')
    ..writeln('}')
    ..writeln('```')
    ..writeln('Aturan:')
    ..writeln('- 6 sampai 15 tugas, urut dari yang dikerjakan paling awal.')
    ..writeln('- Tenggat tidak boleh melewati deadline tahapnya. Sisakan 1-2 hari cadangan sebelum deadline.')
    ..writeln('- Bagi beban rata antar anggota. Jangan mengulang tugas yang sudah ada.')
    ..writeln('- Hari ini ${date(today)}. Jangan memberi tenggat sebelum hari ini.')
    ..writeln()
    ..writeln('DATA LOMBA')
    ..writeln('Nama: ${card['title'] ?? '-'}')
    ..writeln('Jenis: ${card['kind'] ?? '-'}');
  void line(String label, Object? value) {
    final v = '${value ?? ''}'.trim();
    if (v.isNotEmpty) b.writeln('$label: $v');
  }

  line('Penyelenggara', card['organizer']);
  line('Ide/judul utama', card['main_idea']);
  line('Target tim', card['target']);
  line('Catatan kriteria', card['criteria']);
  final general = decodeCriteria(card['criteria_table'] as String?);
  if (general.isNotEmpty) {
    b.writeln('Kriteria umum: ${general.map((c) => '${c.name}${c.weight == null ? '' : ' ${formatWeight(c.weight)}%'}').join('; ')}');
  }
  b
    ..writeln()
    ..writeln('TAHAPAN');
  for (final s in stages) {
    final active = s['id'] == activeStageId;
    final start = parseTime(s['starts_at']);
    final due = parseTime(s['due_at']);
    b.writeln('- ${s['title']}${active ? ' (TAHAP AKTIF)' : ''}: '
        '${start == null ? '' : 'mulai ${date(start)}, '}deadline ${date(due)}'
        '${s['outcome'] == null ? '' : ', hasil: ${s['outcome']}'}');
    final goal = '${s['goal'] ?? ''}'.trim();
    if (goal.isNotEmpty) b.writeln('  Goal tim: $goal');
    final criteria = decodeCriteria(s['criteria_table'] as String?);
    if (criteria.isNotEmpty) {
      b.writeln('  Kriteria tahap: ${criteria.map((c) => '${c.name}${c.weight == null ? '' : ' ${formatWeight(c.weight)}%'}').join('; ')}');
    }
  }
  b
    ..writeln()
    ..writeln('Kategori: ${categories.isEmpty ? '-' : categories.join(', ')}')
    ..writeln('Anggota: ${members.isEmpty ? '-' : members.join(', ')}')
    ..writeln('Tugas yang sudah ada: ${existingTasks.isEmpty ? '-' : existingTasks.take(60).join('; ')}');
  if (extra.trim().isNotEmpty) {
    b
      ..writeln()
      ..writeln('Konteks tambahan dari tim: ${extra.trim()}');
  }
  return b.toString();
}

/// Membaca jawaban AI (boleh ada teks lain atau pagar ```json).
List<AiTask> parseTodoJson(String raw) {
  final start = raw.indexOf('{');
  final end = raw.lastIndexOf('}');
  if (start < 0 || end <= start) {
    throw const FormatException('Tidak ada JSON di teks itu. Tempel seluruh jawaban AI, termasuk tanda { dan }.');
  }
  final decoded = lenientJsonDecode(raw.substring(start, end + 1));
  if (decoded is! Map) {
    throw const FormatException('JSON-nya rusak atau terpotong. Minta AI mengulang jawabannya, lalu tempel lagi.');
  }
  final list = decoded['tugas'] ?? decoded['tasks'];
  if (list is! List) throw const FormatException('Tidak ada daftar "tugas" di jawaban AI.');
  String? opt(Object? v) {
    final t = v == null ? '' : '$v'.trim();
    return t.isEmpty ? null : t;
  }

  final tasks = <AiTask>[];
  for (final item in list) {
    if (item is! Map) continue;
    final title = opt(item['judul'] ?? item['title']);
    if (title == null) continue;
    final due = parseImportDate(opt(item['tenggat'] ?? item['deadline']), null);
    final start = parseImportDate(opt(item['mulai'] ?? item['start']), '00:00');
    tasks.add(AiTask(
      title: title.length > 200 ? title.substring(0, 200) : title,
      stage: opt(item['tahap'] ?? item['stage']),
      category: opt(item['kategori'] ?? item['category']),
      assignee: opt(item['pj'] ?? item['assignee']),
      start: start != null && due != null && start.isAfter(due) ? null : start,
      due: due,
      note: opt(item['catatan'] ?? item['note']) ?? '',
    ));
  }
  if (tasks.isEmpty) throw const FormatException('Jawaban terbaca, tapi tidak ada tugas di dalamnya.');
  return tasks;
}

/// Pencocokan nama longgar (huruf kecil, tanpa spasi berlebih).
String? matchName(String? wanted, Map<String, String> byName) {
  if (wanted == null) return null;
  final key = wanted.trim().toLowerCase();
  if (byName.containsKey(key)) return byName[key];
  for (final e in byName.entries) {
    if (e.key.startsWith(key) || key.startsWith(e.key)) return e.value;
  }
  return null;
}
```

### `lib/services/app_events.dart`
```dart
import 'package:flutter/foundation.dart';

/// Peristiwa dari luar layar (notifikasi diketuk, link undangan dibuka) yang
/// ditangani oleh HomeShell begitu pengguna sudah masuk.

/// Tujuan yang perlu dibuka (dari notifikasi pengingat atau push), dalam
/// bentuk teks: "idLomba", "idLomba|tugas:idTugas", atau "idLomba|catatan:idCatatan".
final pendingOpenCard = ValueNotifier<String?>(null);

/// Tujuan notifikasi yang sudah diurai.
class OpenTarget {
  const OpenTarget(this.cardId, {this.taskId, this.noteId});

  final String cardId;
  final String? taskId;
  final String? noteId;

  String encode() => [cardId, if (taskId != null) 'tugas:$taskId', if (noteId != null) 'catatan:$noteId'].join('|');

  static OpenTarget? decode(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    final parts = raw.split('|');
    String? task, note;
    for (final p in parts.skip(1)) {
      if (p.startsWith('tugas:')) task = p.substring(6);
      if (p.startsWith('catatan:')) note = p.substring(8);
    }
    return parts.first.isEmpty ? null : OpenTarget(parts.first, taskId: task, noteId: note);
  }
}

/// Kode tim atau token undangan dari link `ngambisyuk://gabung?k=...`.
final pendingJoinCode = ValueNotifier<String?>(null);
```

### `lib/services/links.dart`
```dart
import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../update/update_check.dart';
import 'app_events.dart';

/// Link undangan.
///
/// Link yang dibagikan berbentuk halaman GitHub Pages
///   https://<pemilik>.github.io/<repo>/gabung/?k=<kode atau token>
/// (dari docs/gabung/index.html). Halaman itu membuka app lewat
///   ngambisyuk://gabung?k=<kode>
/// dan tetap menampilkan kodenya untuk diketik manual. GitHub Pages perlu
/// dinyalakan sekali (lihat README); tanpanya, kode tetap bisa diketik.

/// Alamat halaman undangan, atau null jika repo tidak diketahui saat build.
String? inviteLink(String codeOrToken) {
  final parts = githubRepo.split('/');
  if (parts.length != 2 || parts.any((s) => s.isEmpty)) return null;
  return Uri.https('${parts[0].toLowerCase()}.github.io', '/${parts[1]}/gabung/', {'k': codeOrToken}).toString();
}

/// Halaman kebijakan privasi di GitHub Pages (docs/privasi/index.html).
String? privacyLink() {
  final parts = githubRepo.split('/');
  if (parts.length != 2 || parts.any((s) => s.isEmpty)) return null;
  return Uri.https('${parts[0].toLowerCase()}.github.io', '/${parts[1]}/privasi/').toString();
}

/// Teks siap kirim ke grup WA: link (jika ada) + kode untuk diketik manual.
String inviteMessage({required String what, required String codeOrToken}) {
  final link = inviteLink(codeOrToken);
  return [
    'Gabung $what di Ngambisyuk.',
    if (link != null) 'Buka: $link',
    'Atau di app: tombol + > Gabung, lalu masukkan $codeOrToken',
  ].join('\n');
}

/// Membuka WhatsApp (atau pilihan app) dengan teks undangan.
Future<bool> shareToWhatsApp(String text) =>
    launchUrl(Uri.https('wa.me', '/', {'text': text}), mode: LaunchMode.externalApplication);

StreamSubscription<Uri>? _links;

/// Mendengarkan link `ngambisyuk://gabung?k=...` (termasuk link yang membuka
/// app). Kodenya diteruskan ke [pendingJoinCode] untuk dikonfirmasi pengguna.
/// Link `ngambisyuk://lomba?id=...` dari widget membuka lomba itu.
void startLinkListener() {
  if (_links != null) return;
  try {
    _links = AppLinks().uriLinkStream.listen(
      (uri) {
        final code = uri.queryParameters['k'];
        if (uri.scheme == 'ngambisyuk' && uri.host == 'gabung' && code != null && code.trim().isNotEmpty) {
          pendingJoinCode.value = code.trim();
        }
        // Dari widget layar utama: ngambisyuk://lomba?id=CARD&tugas=TASK (hanya dari app sendiri).
        final cardId = uri.queryParameters['id'];
        if (uri.scheme == 'ngambisyuk' && uri.host == 'lomba' && cardId != null && cardId.isNotEmpty) {
          final task = uri.queryParameters['tugas'];
          pendingOpenCard.value = OpenTarget(cardId, taskId: task == null || task.isEmpty ? null : task).encode();
        }
      },
      onError: (Object e) => debugPrint('Link undangan gagal dibaca: $e'),
    );
  } catch (e) {
    debugPrint('Link undangan tidak aktif: $e');
  }
}
```

### `lib/services/pdf_export.dart`
```dart
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../domain/guidebook_import.dart';
import '../domain/labels.dart';
import '../domain/report.dart';
import '../domain/templates.dart';

/// PDF dari data lomba: laporan keikutsertaan (LPJ/SKPI) atau proposal
/// permohonan bantuan dana. Dibuat di HP, jalan offline.

enum PdfKind { laporan, proposal }

const _months = [
  'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
  'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember',
];

String _longDate(DateTime t) => '${t.day} ${_months[t.month - 1]} ${t.year}';

String _period(DateTime? start, DateTime? due) {
  if (due == null) return start == null ? '-' : _longDate(start);
  if (start == null || (start.year == due.year && start.month == due.month && start.day == due.day)) return _longDate(due);
  return '${_longDate(start)} – ${_longDate(due)}';
}

String _outcome(Object? v) => switch (v) { 'lolos' => 'Lolos', 'gugur' => 'Tidak lolos', _ => '-' };

String _resultText(Map<String, dynamic> card) {
  final result = card['result'] as String?;
  if (result == null) return card['status'] == 'selesai' ? 'Selesai' : 'Sedang berlangsung';
  if (result == 'juara') return card['result_rank'] == null ? 'Juara' : 'Juara ${card['result_rank']}';
  return cardResultLabels[result] ?? result;
}

Uint8List? _logo(Map<String, dynamic> card) {
  for (final key in const ['logo_data', 'team_logo']) {
    final data = card[key] as String?;
    if (data == null || data.isEmpty) continue;
    try {
      return base64Decode(data);
    } catch (_) {}
  }
  return null;
}

/// Gaya per layout.
class _Style {
  const _Style({
    required this.base,
    required this.heading,
    required this.accent,
    required this.soft,
    required this.center,
    required this.margin,
  });

  final double base;
  final double heading;
  final PdfColor accent;
  final PdfColor soft;

  /// Judul bab di tengah dan kapital (gaya dokumen kampus).
  final bool center;
  final pw.EdgeInsets margin;
}

const _cm = PdfPageFormat.cm;

_Style _styleFor(PdfLayout layout) => switch (layout) {
      PdfLayout.formal => const _Style(
          base: 12,
          heading: 14,
          accent: PdfColors.black,
          soft: PdfColors.grey200,
          center: true,
          margin: pw.EdgeInsets.fromLTRB(4 * _cm, 4 * _cm, 3 * _cm, 3 * _cm),
        ),
      PdfLayout.modern => const _Style(
          base: 11,
          heading: 15,
          accent: PdfColor.fromInt(0xFF3760F9),
          soft: PdfColor.fromInt(0xFFEEF1FE),
          center: false,
          margin: pw.EdgeInsets.fromLTRB(3 * _cm, 2.5 * _cm, 2.5 * _cm, 2.5 * _cm),
        ),
      PdfLayout.ringkas => const _Style(
          base: 10.5,
          heading: 13,
          accent: PdfColor.fromInt(0xFF3760F9),
          soft: PdfColor.fromInt(0xFFEEF1FE),
          center: false,
          margin: pw.EdgeInsets.all(2 * _cm),
        ),
    };

Future<pw.ThemeData> _theme(PdfLayout layout) async {
  final regular = pw.Font.ttf(await rootBundle.load('assets/fonts/PlusJakartaSans-Regular.ttf'));
  final bold = pw.Font.ttf(await rootBundle.load('assets/fonts/PlusJakartaSans-Bold.ttf'));
  if (layout == PdfLayout.formal) {
    // Times bawaan PDF (tanpa berkas font tambahan); huruf di luar Latin
    // memakai Plus Jakarta Sans sebagai cadangan.
    return pw.ThemeData.withFont(
      base: pw.Font.times(),
      bold: pw.Font.timesBold(),
      italic: pw.Font.timesItalic(),
      fontFallback: [regular, bold],
    );
  }
  return pw.ThemeData.withFont(base: regular, bold: bold);
}

Future<File> _save(pw.Document doc, String name) async {
  final bytes = await doc.save();
  final dir = Directory('${(await getApplicationDocumentsDirectory()).path}/ekspor');
  await dir.create(recursive: true);
  final file = File('${dir.path}/$name');
  await file.writeAsBytes(bytes, flush: true);
  return file;
}

String _safeName(String text) =>
    text.replaceAll(RegExp(r'[^A-Za-z0-9 _-]'), '').trim().replaceAll(RegExp(r'\s+'), ' ');

/// Membuat PDF dan menyimpannya di folder dokumen app. Mengembalikan file-nya.
Future<File> buildLombaPdf({
  required Map<String, dynamic> data,
  required PdfKind kind,
  required ReportMeta meta,
  required List<BudgetRow> budget,
}) async {
  final layout = meta.layout;
  final theme = await _theme(layout);
  final style = _styleFor(layout);
  final b = _Builder(data: data, meta: meta, budget: budget, style: style);
  final doc = pw.Document(
    title: kind == PdfKind.laporan ? 'Laporan ${b.lomba}' : 'Proposal bantuan dana ${b.lomba}',
    author: 'Tim ${b.tim}',
    creator: 'Ngambisyuk',
  );
  const format = PdfPageFormat.a4;
  final margin = style.margin;
  final compact = layout == PdfLayout.ringkas;

  if (kind == PdfKind.proposal && !compact) {
    doc.addPage(pw.Page(pageFormat: format, margin: margin, theme: theme, build: (_) => b.cover()));
    doc.addPage(pw.Page(pageFormat: format, margin: margin, theme: theme, build: (_) => b.approval(proposal: true)));
  }
  doc.addPage(pw.MultiPage(
    pageFormat: format,
    margin: margin,
    theme: theme,
    maxPages: 60,
    footer: (context) => pw.Container(
      alignment: layout == PdfLayout.formal ? pw.Alignment.center : pw.Alignment.centerRight,
      margin: const pw.EdgeInsets.only(top: 12),
      child: pw.Text(
        layout == PdfLayout.formal
            ? '${context.pageNumber}'
            : '${kind == PdfKind.laporan ? 'Laporan' : 'Proposal'} ${b.lomba} · ${context.pageNumber}/${context.pagesCount}',
        style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey700),
      ),
    ),
    build: (_) => [
      if (compact) b.compactHeader(proposal: kind == PdfKind.proposal),
      ...(kind == PdfKind.laporan ? b.report(compact: compact) : b.proposal(compact: compact)),
      if (compact) ...b.signatureBlock(),
    ],
  ));
  if (kind == PdfKind.laporan && !compact) {
    doc.addPage(pw.Page(pageFormat: format, margin: margin, theme: theme, build: (_) => b.approval(proposal: false)));
  }
  final safe = _safeName(b.lomba);
  return _save(doc, '${kind == PdfKind.laporan ? 'Laporan' : 'Proposal dana'} ${safe.isEmpty ? 'lomba' : safe}.pdf');
}

/// Portofolio prestasi pribadi: semua lomba selesai milik satu orang, untuk
/// SKPI, beasiswa, atau CV.
Future<File> buildPortfolioPdf({required String name, required List<Map<String, dynamic>> rows}) async {
  final theme = await _theme(PdfLayout.modern);
  const accent = PdfColor.fromInt(0xFF3760F9);
  final doc = pw.Document(title: 'Portofolio prestasi $name', author: name, creator: 'Ngambisyuk');
  String year(Map<String, dynamic> r) => '${(parseTime(r['last_due']) ?? parseTime(r['updated_at']))?.year ?? ''}';
  final wins = rows.where((r) => r['result'] == 'juara').length;
  doc.addPage(pw.MultiPage(
    pageFormat: PdfPageFormat.a4,
    margin: const pw.EdgeInsets.all(2.5 * _cm),
    theme: theme,
    build: (_) => [
      pw.Text('PORTOFOLIO PRESTASI', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
      pw.Text(name, style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold, color: accent)),
      pw.SizedBox(height: 4),
      pw.Text('${rows.length} lomba diikuti · $wins juara · dibuat ${_longDate(DateTime.now())}',
          style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700)),
      pw.SizedBox(height: 14),
      if (rows.isEmpty)
        pw.Text('Belum ada lomba yang selesai.', style: const pw.TextStyle(fontSize: 11))
      else
        pw.TableHelper.fromTextArray(
          headers: ['No', 'Lomba', 'Penyelenggara', 'Tingkat', 'Tahun', 'Peran', 'Capaian'],
          data: [
            for (var i = 0; i < rows.length; i++)
              [
                '${i + 1}',
                rows[i]['title'] as String? ?? '',
                rows[i]['organizer'] as String? ?? '',
                tingkatLabels[ReportMeta.decode(rows[i]['report_meta'] as String?).tingkat] ?? '',
                year(rows[i]),
                rows[i]['role'] == 'ketua' ? 'Ketua tim' : 'Anggota',
                _resultText(rows[i]),
              ],
          ],
          headerStyle: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold),
          headerDecoration: const pw.BoxDecoration(color: PdfColor.fromInt(0xFFEEF1FE)),
          cellStyle: const pw.TextStyle(fontSize: 9),
          border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
          cellPadding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 4),
          columnWidths: const {0: pw.FixedColumnWidth(22), 3: pw.FixedColumnWidth(58), 4: pw.FixedColumnWidth(34)},
        ),
      pw.SizedBox(height: 12),
      pw.Text('Data dari aplikasi Ngambisyuk. Bukti (sertifikat, SK, foto) dilampirkan terpisah.',
          style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700)),
    ],
  ));
  final safe = _safeName(name);
  return _save(doc, 'Portofolio prestasi ${safe.isEmpty ? 'saya' : safe}.pdf');
}

class _Builder {
  _Builder({required this.data, required this.meta, required this.budget, required this.style});

  final Map<String, dynamic> data;
  final ReportMeta meta;
  final List<BudgetRow> budget;
  final _Style style;

  Map<String, dynamic> get card => data['card'] as Map<String, dynamic>;
  List<Map<String, dynamic>> _list(String key) => (data[key] as List).cast<Map<String, dynamic>>();
  List<Map<String, dynamic>> get team => _list('team');
  List<Map<String, dynamic>> get advisors => _list('advisors');
  List<Map<String, dynamic>> get stages => _list('stages');

  String get lomba => (card['title'] as String? ?? 'Lomba').trim();
  String get tim => (card['team_name'] as String? ?? 'Tim').trim();
  String get jenis => cardKindLabels[card['kind']] ?? 'Lomba';
  String? get tingkat => tingkatLabels[meta.tingkat];
  String? get penyelenggara => (card['organizer'] as String?)?.trim();
  String _nim(Map<String, dynamic> person) => meta.nim[person['id']]?.trim() ?? '';
  String _name(Map<String, dynamic> person) => person['display_name'] as String? ?? 'Anggota';

  Map<String, dynamic>? get leader {
    for (final p in team) {
      if (p['peran'] == 'Ketua tim') return p;
    }
    return team.isEmpty ? null : team.first;
  }

  (DateTime?, DateTime?) get span {
    DateTime? first;
    DateTime? last;
    for (final s in stages) {
      for (final t in [parseTime(s['starts_at']), parseTime(s['due_at'])]) {
        if (t == null) continue;
        if (first == null || t.isBefore(first)) first = t;
        if (last == null || t.isAfter(last)) last = t;
      }
    }
    return (first, last);
  }

  // -- Gaya ------------------------------------------------------------------

  static const _ink = PdfColor.fromInt(0xFF17161B);
  static const _muted = PdfColor.fromInt(0xFF5E5D66);
  PdfColor get _accent => style.accent;
  PdfColor get _soft => style.soft;
  double get _fs => style.base;

  /// Judul bab: di tengah dan kapital untuk layout formal.
  pw.Widget _title(String text, {double? size}) => pw.Padding(
        padding: const pw.EdgeInsets.only(top: 14, bottom: 6),
        child: pw.Text(
          style.center && size == null ? text.toUpperCase() : text,
          textAlign: style.center && size == null ? pw.TextAlign.center : pw.TextAlign.left,
          style: pw.TextStyle(fontSize: size ?? style.heading, fontWeight: pw.FontWeight.bold, color: _ink),
        ),
      );

  pw.Widget _p(String text) => pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 6),
        child: pw.Text(text, textAlign: pw.TextAlign.justify, style: pw.TextStyle(fontSize: _fs, lineSpacing: style.center ? 4 : 2)),
      );

  pw.Widget _bullet(String text) => pw.Bullet(text: text, style: pw.TextStyle(fontSize: _fs));

  pw.Widget _kv(List<(String, String)> rows) => pw.Table(
        columnWidths: const {0: pw.FixedColumnWidth(140), 1: pw.FixedColumnWidth(10), 2: pw.FlexColumnWidth()},
        children: [
          for (final (k, v) in rows)
            pw.TableRow(children: [
              pw.Padding(padding: const pw.EdgeInsets.symmetric(vertical: 2), child: pw.Text(k, style: pw.TextStyle(fontSize: _fs))),
              pw.Padding(padding: const pw.EdgeInsets.symmetric(vertical: 2), child: pw.Text(':', style: pw.TextStyle(fontSize: _fs))),
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(vertical: 2),
                child: pw.Text(v.isEmpty ? '-' : v, style: pw.TextStyle(fontSize: _fs)),
              ),
            ]),
        ],
      );

  pw.Widget _table(List<String> headers, List<List<String>> rows, {Map<int, pw.TableColumnWidth>? widths, Set<int> right = const {}}) =>
      pw.TableHelper.fromTextArray(
        headers: headers,
        data: rows,
        columnWidths: widths,
        headerStyle: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: _ink),
        headerDecoration: pw.BoxDecoration(color: _soft),
        cellStyle: const pw.TextStyle(fontSize: 10),
        cellAlignments: {for (final i in right) i: pw.Alignment.centerRight},
        border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
        cellPadding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      );

  pw.Widget _empty(String text) => pw.Text(text, style: const pw.TextStyle(fontSize: 10, color: _muted));

  // -- Bagian ----------------------------------------------------------------

  pw.Widget _teamTable() => team.isEmpty
      ? _empty('Belum ada data anggota.')
      : _table(
          ['No', 'Nama', 'NIM', 'Peran'],
          [
            for (var i = 0; i < team.length; i++) ['${i + 1}', _name(team[i]), _nim(team[i]), team[i]['peran'] as String? ?? ''],
            for (final a in advisors) ['', _name(a), _nim(a), 'Dosen pembimbing'],
          ],
          widths: const {0: pw.FixedColumnWidth(26), 2: pw.FixedColumnWidth(90), 3: pw.FixedColumnWidth(110)},
        );

  pw.Widget _stageTable({bool outcome = true}) => stages.isEmpty
      ? _empty('Belum ada tahapan.')
      : _table(
          ['No', 'Tahap', 'Waktu', if (outcome) 'Hasil'],
          [
            for (var i = 0; i < stages.length; i++)
              [
                '${i + 1}',
                stages[i]['title'] as String? ?? '',
                _period(parseTime(stages[i]['starts_at']), parseTime(stages[i]['due_at'])),
                if (outcome) _outcome(stages[i]['outcome']),
              ],
          ],
          widths: {0: const pw.FixedColumnWidth(26), 2: const pw.FixedColumnWidth(150), if (outcome) 3: const pw.FixedColumnWidth(70)},
        );

  pw.Widget _budgetTable() {
    if (budget.isEmpty) return _empty('Rincian anggaran belum diisi.');
    return _table(
      ['No', 'Uraian', 'Jumlah', 'Harga satuan', 'Subtotal'],
      [
        for (var i = 0; i < budget.length; i++)
          [
            '${i + 1}',
            budget[i].item,
            '${budget[i].qty}${budget[i].unit.isEmpty ? '' : ' ${budget[i].unit}'}',
            formatRupiah(budget[i].price),
            formatRupiah(budget[i].subtotal),
          ],
        ['', 'Total', '', '', formatRupiah(budgetTotal(budget))],
      ],
      widths: const {0: pw.FixedColumnWidth(26), 2: pw.FixedColumnWidth(70), 3: pw.FixedColumnWidth(85), 4: pw.FixedColumnWidth(85)},
      right: const {3, 4},
    );
  }

  List<pw.Widget> _criteria() {
    final general = decodeCriteria(card['criteria_table'] as String?);
    final perStage = [
      for (final st in stages)
        if (decodeCriteria(st['criteria_table'] as String?).isNotEmpty)
          (st['title'] as String? ?? 'Tahap', decodeCriteria(st['criteria_table'] as String?)),
    ];
    pw.Widget table(List<CriteriaRow> rows) => _table(
        ['Kriteria', 'Bobot', 'Catatan'], [for (final r in rows) [r.name, formatWeight(r.weight), r.note]],
        widths: const {1: pw.FixedColumnWidth(50)});
    if (general.isEmpty && perStage.isEmpty) return const [];
    return [
      if (general.isNotEmpty) ...[
        pw.SizedBox(height: 6),
        pw.Text(perStage.isEmpty ? 'Kriteria penilaian' : 'Kriteria penilaian umum',
            style: pw.TextStyle(fontSize: _fs, fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 4),
        table(general),
      ],
      // Kriteria tiap tahap ditulis terpisah, tidak dicampur.
      for (final (title, rows) in perStage) ...[
        pw.SizedBox(height: 6),
        pw.Text('Kriteria penilaian tahap $title', style: pw.TextStyle(fontSize: _fs, fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 4),
        table(rows),
      ],
    ];
  }

  List<pw.Widget> _prizes() {
    final rows = decodePrizes(card['prizes_table'] as String?);
    if (rows.isEmpty) return const [];
    return [
      pw.SizedBox(height: 6),
      pw.Text('Hadiah', style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 4),
      _table(['Peringkat', 'Hadiah'], [for (final r in rows) [r.rank, r.prize]], widths: const {0: pw.FixedColumnWidth(110)}),
    ];
  }

  // -- Logo, kop, dan tanda tangan --------------------------------------------

  static Uint8List? _decode(Object? data) {
    if (data is! String || data.isEmpty) return null;
    try {
      return base64Decode(data);
    } catch (_) {
      return null;
    }
  }

  Uint8List? get _institutionLogo => _decode(card['institution_logo']);

  /// Logo lomba, atau logo tim kalau lomba tidak punya logo.
  Uint8List? get _ownLogo => _logo(card);

  String get _institution {
    final team = (card['institution_name'] as String? ?? '').trim();
    return team.isNotEmpty ? team : meta.kampus.trim();
  }

  pw.Widget _image(Uint8List bytes, double size) => pw.Image(pw.MemoryImage(bytes), width: size, height: size, fit: pw.BoxFit.contain);

  /// Dua logo (institusi kiri, lomba/tim kanan) atau satu logo di tengah.
  pw.Widget _logoRow(double size) {
    final left = _institutionLogo;
    final right = _ownLogo;
    if (left != null && right != null) {
      return pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [_image(left, size), _image(right, size)]);
    }
    final one = left ?? right;
    return one == null ? pw.SizedBox() : pw.Center(child: _image(one, size * 1.3));
  }

  /// Kop surat: logo institusi dan namanya, dengan garis bawah tebal.
  pw.Widget? _kop() {
    final logo = _institutionLogo;
    final name = _institution;
    if (logo == null && name.isEmpty) return null;
    return pw.Column(children: [
      pw.Row(children: [
        if (logo != null) ...[_image(logo, 56), pw.SizedBox(width: 12)],
        pw.Expanded(
          child: pw.Column(children: [
            if (name.isNotEmpty)
              pw.Text(name.toUpperCase(), textAlign: pw.TextAlign.center, style: pw.TextStyle(fontSize: _fs + 2, fontWeight: pw.FontWeight.bold)),
            pw.Text('Tim $tim', textAlign: pw.TextAlign.center, style: pw.TextStyle(fontSize: _fs - 1)),
          ]),
        ),
        if (logo != null) pw.SizedBox(width: 68),
      ]),
      pw.SizedBox(height: 6),
      pw.Container(height: 2, color: PdfColors.black),
      pw.SizedBox(height: 1.5),
      pw.Container(height: 0.6, color: PdfColors.black),
      pw.SizedBox(height: 14),
    ]);
  }

  /// Penanda tangan dengan nama otomatis untuk ketua tim dan pembimbing.
  List<Signer> get _signers {
    final list = resolveSigners(
      own: meta.signers,
      teamDefault: decodeSigners(card['team_signers']),
      kepada: meta.kepada,
    );
    final head = leader;
    final advisor = advisors.isEmpty ? null : advisors.first;
    return [
      for (final s in list)
        () {
          final role = s.jabatan.toLowerCase();
          if (s.nama.isNotEmpty) return s;
          if ((role.contains('ketua tim') || role.contains('ketua pelaksana')) && head != null) {
            return Signer(jabatan: s.jabatan, nama: _name(head), nomor: s.nomor.isEmpty ? _nim(head) : s.nomor, kelompok: s.kelompok);
          }
          if (role.contains('pembimbing') && advisor != null) {
            return Signer(jabatan: s.jabatan, nama: _name(advisor), nomor: s.nomor.isEmpty ? _nim(advisor) : s.nomor, kelompok: s.kelompok);
          }
          return s;
        }(),
    ];
  }

  pw.Widget _signature(Signer s) => pw.SizedBox(
        width: 210,
        child: pw.Column(children: [
          pw.Text(s.jabatan, textAlign: pw.TextAlign.center, style: pw.TextStyle(fontSize: _fs)),
          pw.SizedBox(height: 56),
          pw.Text(s.nama.isEmpty ? '(....................................)' : s.nama,
              textAlign: pw.TextAlign.center,
              style: pw.TextStyle(fontSize: _fs, fontWeight: pw.FontWeight.bold, decoration: pw.TextDecoration.underline)),
          pw.Text(s.nomor.isEmpty ? 'NIM/NIP. ....................' : 'NIM/NIP. ${s.nomor}',
              textAlign: pw.TextAlign.center, style: pw.TextStyle(fontSize: _fs - 1)),
        ]),
      );

  /// Dua kolom per baris; jumlah ganjil, yang terakhir di tengah.
  List<pw.Widget> _signatureRows(List<Signer> group) => [
        for (var i = 0; i < group.length; i += 2)
          pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 14),
            child: pw.Row(
              mainAxisAlignment: i + 1 < group.length ? pw.MainAxisAlignment.spaceAround : pw.MainAxisAlignment.center,
              children: [_signature(group[i]), if (i + 1 < group.length) _signature(group[i + 1])],
            ),
          ),
      ];

  /// Semua kelompok tanda tangan: pengusul, lalu "Mengetahui," dan "Menyetujui,".
  List<pw.Widget> signatureBlock() {
    final all = _signers;
    final out = <pw.Widget>[
      pw.SizedBox(height: 18),
      pw.Align(alignment: pw.Alignment.centerRight, child: pw.Text(_placeDate, style: pw.TextStyle(fontSize: _fs))),
      pw.SizedBox(height: 8),
    ];
    for (final group in signerGroups.keys) {
      final members = all.where((s) => s.kelompok == group).toList();
      if (members.isEmpty) continue;
      if (group != 'pengusul') {
        out.add(pw.Padding(
          padding: const pw.EdgeInsets.only(top: 6, bottom: 4),
          child: pw.Center(child: pw.Text('${signerGroups[group]},', style: pw.TextStyle(fontSize: _fs))),
        ));
      }
      out.addAll(_signatureRows(members));
    }
    return out;
  }

  String get _placeDate => '${meta.kota.trim().isEmpty ? '....................' : meta.kota.trim()}, ${_longDate(DateTime.now())}';

  // -- Dokumen ---------------------------------------------------------------

  pw.Widget cover() {
    final (first, last) = span;
    final hasLogo = _institutionLogo != null || _ownLogo != null;
    return pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.center, children: [
      if (hasLogo) _logoRow(72),
      pw.SizedBox(height: hasLogo ? 28 : 40),
      pw.Text('PROPOSAL', style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold, color: _ink)),
      pw.Text('PERMOHONAN BANTUAN DANA', style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold, color: _ink)),
      pw.SizedBox(height: 14),
      pw.Text('Keikutsertaan dalam', style: pw.TextStyle(fontSize: _fs + 1, color: _muted)),
      pw.Text(lomba, textAlign: pw.TextAlign.center, style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold, color: _accent)),
      if ((penyelenggara ?? '').isNotEmpty)
        pw.Text('Diselenggarakan oleh $penyelenggara', textAlign: pw.TextAlign.center, style: pw.TextStyle(fontSize: _fs + 1)),
      if (last != null) pw.Text(_period(first, last), style: pw.TextStyle(fontSize: _fs, color: _muted)),
      pw.Spacer(),
      pw.Text('Disusun oleh', style: pw.TextStyle(fontSize: _fs, color: _muted)),
      pw.Text('Tim $tim', style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 6),
      for (final p in team) pw.Text('${_name(p)}${_nim(p).isEmpty ? '' : ' (${_nim(p)})'}', style: pw.TextStyle(fontSize: _fs)),
      pw.SizedBox(height: 30),
      if (_institution.isNotEmpty)
        pw.Text(_institution.toUpperCase(), textAlign: pw.TextAlign.center, style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold)),
      pw.Text('${DateTime.now().year}', style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold)),
    ]);
  }

  /// Judul dan identitas di awal layout Ringkas (tanpa sampul terpisah).
  pw.Widget compactHeader({required bool proposal}) {
    final kop = _kop();
    return pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.stretch, children: [
      if (kop != null) kop,
      pw.Text(proposal ? 'PROPOSAL PERMOHONAN BANTUAN DANA' : 'LAPORAN KEIKUTSERTAAN LOMBA',
          textAlign: pw.TextAlign.center, style: pw.TextStyle(fontSize: style.heading, fontWeight: pw.FontWeight.bold)),
      pw.Text(lomba, textAlign: pw.TextAlign.center, style: pw.TextStyle(fontSize: _fs + 2, fontWeight: pw.FontWeight.bold, color: _accent)),
      pw.SizedBox(height: 10),
    ]);
  }

  pw.Widget approval({required bool proposal}) {
    final head = leader;
    final advisor = advisors.isEmpty ? null : advisors.first;
    final kop = _kop();
    return pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.stretch, children: [
      if (kop != null) kop,
      pw.Center(child: pw.Text('LEMBAR PENGESAHAN', style: pw.TextStyle(fontSize: 15, fontWeight: pw.FontWeight.bold))),
      pw.SizedBox(height: 18),
      _kv([
        ('Nama kegiatan', proposal ? 'Keikutsertaan dalam $lomba' : 'Laporan keikutsertaan dalam $lomba'),
        ('Penyelenggara', penyelenggara ?? ''),
        ('Tingkat', tingkat ?? ''),
        ('Nama tim', tim),
        ('Ketua tim', head == null ? '' : '${_name(head)}${_nim(head).isEmpty ? '' : ' (${_nim(head)})'}'),
        ('Jumlah anggota', '${team.length} orang'),
        ('Pembimbing', advisor == null ? '' : _name(advisor)),
        if (!proposal) ('Hasil', _resultText(card)),
        if (budget.isNotEmpty) (proposal ? 'Dana yang diajukan' : 'Total dana', formatRupiah(budgetTotal(budget))),
      ]),
      ...signatureBlock(),
    ]);
  }

  List<pw.Widget> proposal({bool compact = false}) {
    final (first, last) = span;
    final requirements = compact ? const <Map<String, dynamic>>[] : _list('requirements');
    return [
      _title('BAB I PENDAHULUAN'),
      _title('A. Latar belakang', size: 12),
      for (final para in proposalBackground(
        lomba: lomba,
        jenis: jenis,
        penyelenggara: penyelenggara,
        tingkat: tingkat,
        tim: tim,
        kampus: meta.kampus,
        ide: card['main_idea'] as String?,
      ).split('\n\n').take(compact ? 1 : 9))
        _p(para),
      _title('B. Tujuan', size: 12),
      for (final g in proposalGoals(lomba: lomba, target: card['target'] as String?)) _bullet(g),
      _title('BAB II DESKRIPSI KEGIATAN'),
      _kv([
        ('Nama kegiatan', lomba),
        ('Jenis', jenis),
        ('Penyelenggara', penyelenggara ?? ''),
        ('Tingkat', tingkat ?? ''),
        ('Waktu', _period(first, last)),
        ('Tempat', meta.lokasi),
        ('Tema/ide', card['main_idea'] as String? ?? ''),
        ('Guidebook', card['guidebook_url'] as String? ?? ''),
      ]),
      pw.SizedBox(height: 8),
      pw.Text('Tahapan kegiatan', style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 4),
      _stageTable(outcome: false),
      if (requirements.isNotEmpty) ...[
        pw.SizedBox(height: 8),
        pw.Text('Persyaratan peserta', style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
        for (final r in requirements) _bullet(r['title'] as String? ?? ''),
      ],
      if (!compact) ..._criteria(),
      if (!compact) ..._prizes(),
      _title('BAB III SUSUNAN TIM'),
      _teamTable(),
      _title('BAB IV RENCANA ANGGARAN BIAYA'),
      _budgetTable(),
      if (budget.isNotEmpty)
        pw.Padding(
          padding: const pw.EdgeInsets.only(top: 6),
          child: pw.Text('Dana yang diajukan: ${formatRupiah(budgetTotal(budget))}',
              style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
        ),
      _title('BAB V PENUTUP'),
      _p(proposalClosing(tim: tim)),
    ];
  }

  List<pw.Widget> report({bool compact = false}) {
    final logo = _logo(card);
    final (first, last) = span;
    final categories = _list('categories');
    final decisions = _list('decisions');
    final files = _list('files');
    final totalTasks = categories.fold<int>(0, (sum, c) => sum + _asInt(c['total']));
    final doneTasks = categories.fold<int>(0, (sum, c) => sum + _asInt(c['done']));
    final links = files.where((f) => (f['url'] as String? ?? '').isNotEmpty).toList();
    final photos = files.where((f) => (f['mime_type'] as String? ?? '').startsWith('image/')).length;
    return [
      if (!compact) ...[
      pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.center, children: [
        if (logo != null) ...[
          pw.Image(pw.MemoryImage(logo), width: 48, height: 48, fit: pw.BoxFit.contain),
          pw.SizedBox(width: 12),
        ],
        pw.Expanded(
          child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Text('LAPORAN KEIKUTSERTAAN LOMBA', style: pw.TextStyle(fontSize: 15, fontWeight: pw.FontWeight.bold)),
            pw.Text(lomba, style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold, color: _accent)),
            pw.Text('Tim $tim${meta.kampus.trim().isEmpty ? '' : ' · ${meta.kampus.trim()}'}',
                style: const pw.TextStyle(fontSize: 10, color: _muted)),
          ]),
        ),
      ]),
      pw.Divider(color: PdfColors.grey400),
      ],
      _title('1. Identitas kegiatan', size: 12),
      _kv([
        ('Nama kegiatan', lomba),
        ('Jenis', jenis),
        ('Penyelenggara', penyelenggara ?? ''),
        ('Tingkat', tingkat ?? ''),
        ('Waktu pelaksanaan', _period(first, last)),
        ('Tempat', meta.lokasi),
        ('Tema/ide', card['main_idea'] as String? ?? ''),
        ('Capaian', _resultText(card)),
      ]),
      _title('2. Susunan tim', size: 12),
      _teamTable(),
      _title('3. Kronologi tahapan', size: 12),
      _stageTable(),
      _title('4. Ringkasan pengerjaan', size: 12),
      _p('Tim menyelesaikan $doneTasks dari $totalTasks tugas, mencatat ${decisions.length} keputusan, '
          'dan mengumpulkan ${files.length} berkas${photos > 0 ? ' (termasuk $photos foto dokumentasi)' : ''}.'),
      if (categories.isNotEmpty && !compact)
        _table(['Bagian pekerjaan', 'Selesai'], [for (final c in categories) [c['name'] as String? ?? '', '${_asInt(c['done'])}/${_asInt(c['total'])}']],
            widths: const {1: pw.FixedColumnWidth(70)}, right: const {1}),
      if (decisions.isNotEmpty) ...[
        _title('5. Keputusan penting', size: 12),
        for (final d in decisions)
          _bullet('${formatDate(parseTime(d['created_at']))}: ${(d['body'] as String? ?? '').replaceAll('\n', ' ')}'),
      ],
      if (budget.isNotEmpty) ...[
        _title('${decisions.isEmpty ? 5 : 6}. Rincian dana', size: 12),
        _budgetTable(),
      ],
      if (links.isNotEmpty && !compact) ...[
        _title('Lampiran: berkas dan dokumentasi', size: 12),
        for (final f in links.take(40)) _bullet('${f['title'] ?? 'Berkas'}: ${f['url']}'),
      ],
      pw.SizedBox(height: 12),
      pw.Container(
        padding: const pw.EdgeInsets.all(10),
        decoration: pw.BoxDecoration(color: _soft, borderRadius: pw.BorderRadius.circular(6)),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Text('Ringkasan untuk SKPI', style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 4),
          _kv([
            ('Nama kegiatan', lomba),
            ('Penyelenggara', penyelenggara ?? ''),
            ('Tingkat', tingkat ?? ''),
            ('Capaian', _resultText(card)),
            ('Tanggal', last == null ? '' : _longDate(last)),
          ]),
        ]),
      ),
    ];
  }

  static int _asInt(Object? v) => v is int ? v : (v is num ? v.toInt() : 0);
}
```

### `lib/services/phone_calendar.dart`
```dart
import 'dart:io';

import 'package:flutter/services.dart';

/// Menulis tahap dan tugas langsung ke kalender HP (Android, butuh izin
/// kalender yang diminta saat dipakai). Acara yang sama diperbarui, tidak dobel.

const _channel = MethodChannel('hihu/kalender');

bool get canUsePhoneCalendar => Platform.isAndroid;

class PhoneCalendar {
  const PhoneCalendar({required this.id, required this.name, this.account, required this.color, required this.primary});

  final int id;
  final String name;
  final String? account;
  final int color;
  final bool primary;
}

class CalendarEvent {
  const CalendarEvent({
    required this.key,
    required this.title,
    required this.start,
    required this.end,
    this.description = '',
    this.allDay = false,
    this.reminderMinutes,
  });

  /// Kunci tetap per item (mis. "tahap:<id>") supaya menambah ulang memperbarui acara.
  final String key;
  final String title;
  final String description;
  final DateTime start;

  /// Untuk acara seharian: hari terakhir (inklusif).
  final DateTime end;
  final bool allDay;
  final int? reminderMinutes;

  Map<String, Object?> toMap() {
    final int startMs;
    final int endMs;
    if (allDay) {
      // Acara seharian: tengah malam UTC, akhir = hari sesudahnya.
      startMs = DateTime.utc(start.year, start.month, start.day).millisecondsSinceEpoch;
      endMs = DateTime.utc(end.year, end.month, end.day + 1).millisecondsSinceEpoch;
    } else {
      startMs = start.millisecondsSinceEpoch;
      endMs = (end.isAfter(start) ? end : start.add(const Duration(minutes: 30))).millisecondsSinceEpoch;
    }
    return {
      'kunci': key,
      'judul': title,
      'deskripsi': description,
      'mulai': startMs,
      'selesai': endMs,
      'seharian': allDay,
      'pengingat': reminderMinutes,
    };
  }
}

/// Acara untuk satu tahap/tugas: periode → seharian dari mulai sampai deadline;
/// deadline 23:59 → seharian di hari itu; deadline berjam → 30 menit sebelum jamnya.
CalendarEvent calendarEventFor({
  required String key,
  required String title,
  required String lomba,
  required DateTime due,
  DateTime? start,
  int? reminderMinutes,
}) {
  final multiDay = start != null &&
      DateTime(start.year, start.month, start.day).isBefore(DateTime(due.year, due.month, due.day));
  final description = '$lomba · dari Ngambisyuk';
  if (multiDay) {
    return CalendarEvent(key: key, title: title, description: description, start: start, end: due, allDay: true,
        reminderMinutes: reminderMinutes);
  }
  if (due.hour == 23 && due.minute == 59) {
    return CalendarEvent(key: key, title: title, description: description, start: due, end: due, allDay: true,
        reminderMinutes: reminderMinutes);
  }
  return CalendarEvent(
    key: key,
    title: title,
    description: description,
    start: due.subtract(const Duration(minutes: 30)),
    end: due,
    reminderMinutes: reminderMinutes,
  );
}

/// Meminta izin kalender jika belum ada. False = ditolak.
Future<bool> requestCalendarPermission() async => await _channel.invokeMethod<bool>('izin') ?? false;

Future<List<PhoneCalendar>> phoneCalendars() async {
  final list = await _channel.invokeListMethod<Map<Object?, Object?>>('daftar') ?? const [];
  return [
    for (final m in list)
      PhoneCalendar(
        id: (m['id'] as num).toInt(),
        name: m['nama'] as String? ?? 'Kalender',
        account: m['akun'] as String?,
        color: (m['warna'] as num?)?.toInt() ?? 0xFF3760F9,
        primary: m['utama'] == true,
      ),
  ];
}

/// Mengembalikan (ditambah, diperbarui).
Future<(int, int)> addToPhoneCalendar(int calendarId, List<CalendarEvent> events) async {
  final result = await _channel.invokeMapMethod<String, Object?>('tambah', {
    'kalender': calendarId,
    'acara': [for (final e in events) e.toMap()],
  });
  return (((result?['ditambah'] as num?) ?? 0).toInt(), ((result?['diperbarui'] as num?) ?? 0).toInt());
}
```

### `lib/services/push.dart`
```dart
import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

import '../app_config.dart';
import '../data/backend.dart';
import 'app_events.dart';
import 'reminders.dart';

/// Notifikasi push lewat Firebase Cloud Messaging.
///
/// Aktif hanya jika Variables FIREBASE_* diisi saat build (lihat README).
/// Tanpa itu, fungsi di sini diam-diam tidak melakukan apa-apa.
///
/// Alur: token perangkat disimpan di tabel device_tokens. Setelah perubahan
/// terkirim ke server (lihat SupabaseConnector), app memanggil Edge Function
/// "kirim-notifikasi" untuk kejadian: ditugaskan, masukan pada tugas, dan
/// permintaan review. Function itu yang mengirim push ke HP penerima.

bool _started = false;
StreamSubscription<String>? _tokenSub;
String? _token;

/// Untuk layar Cek notifikasi: token sudah tersimpan di server, dan error terakhir.
bool pushTokenSaved = false;
String? lastPushError;

bool get pushAvailable => AppConfig.pushConfigured;

/// Push sudah tersambung di HP ini (izin diberikan dan token tersimpan).
bool get pushActive => _started;

Future<void> startPush() async {
  if (!pushAvailable || _started) return;
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: const FirebaseOptions(
          apiKey: AppConfig.firebaseApiKey,
          appId: AppConfig.firebaseAppId,
          messagingSenderId: AppConfig.firebaseSenderId,
          projectId: AppConfig.firebaseProjectId,
        ),
      );
    }
    final messaging = FirebaseMessaging.instance;
    // Izin notifikasi diminta sekali lewat dialog penjelasan (reminder_prompt.dart),
    // bukan di sini, supaya dialog sistem tidak muncul tanpa alasan saat app dibuka.
    _started = true;

    final token = await messaging.getToken();
    if (token != null) await _saveToken(token);
    _tokenSub = messaging.onTokenRefresh.listen(_saveToken);

    // Saat app terbuka, push tidak tampil otomatis; tampilkan sebagai notifikasi lokal.
    FirebaseMessaging.onMessage.listen((message) {
      final n = message.notification;
      if (n == null) return;
      unawaited(showActivityNotification(
        title: n.title ?? 'Ngambisyuk',
        body: n.body ?? '',
        target: _target(message),
        kind: message.data['jenis'] as String?,
      ));
    });
    FirebaseMessaging.onMessageOpenedApp.listen(_open);
    final initial = await messaging.getInitialMessage();
    if (initial != null) _open(initial);
  } catch (e) {
    lastPushError = '$e';
    debugPrint('Push tidak aktif: $e');
  }
}

/// Push membawa card_id, dan task_id/note_id kalau ada, supaya notifikasi
/// membuka tugas atau catatan yang dimaksud, bukan hanya lombanya.
OpenTarget? _target(RemoteMessage message) {
  final cardId = message.data['card_id'] as String?;
  if (cardId == null || cardId.isEmpty) return null;
  final task = message.data['task_id'] as String?;
  final note = message.data['note_id'] as String?;
  return OpenTarget(cardId, taskId: task == null || task.isEmpty ? null : task, noteId: note == null || note.isEmpty ? null : note);
}

void _open(RemoteMessage message) {
  final target = _target(message);
  if (target != null) pendingOpenCard.value = target.encode();
}

Future<void> _saveToken(String token) async {
  _token = token;
  final userId = currentUserId;
  if (userId == null) return;
  try {
    await supabase.rpc('register_device_token', params: {'p_token': token, 'p_platform': 'android'});
    pushTokenSaved = true;
  } catch (e) {
    lastPushError = '$e';
    debugPrint('Token push belum tersimpan (dicoba lagi saat app dibuka): $e');
  }
}

/// Saat logout: HP ini tidak lagi menerima push untuk akun itu.
Future<void> stopPush() async {
  if (!_started) return;
  final token = _token;
  try {
    if (token != null) await supabase.from('device_tokens').delete().eq('token', token);
    await FirebaseMessaging.instance.deleteToken();
  } catch (e) {
    debugPrint('Gagal melepas token push: $e');
  }
  await _tokenSub?.cancel();
  _tokenSub = null;
  _token = null;
  _started = false;
  pushTokenSaved = false;
}

/// Meminta server mengirim push ke HP ini sendiri. Mengembalikan pesan untuk pengguna.
Future<String> sendTestPush() async {
  if (!pushAvailable) return 'Push belum diatur di build ini.';
  if (!_started) await startPush();
  if (!_started) return 'Push belum tersambung di HP ini. Coba lagi saat online.';
  final token = _token;
  if (!pushTokenSaved && token != null) await _saveToken(token);
  try {
    final res = await supabase.functions.invoke('kirim-notifikasi', body: {
      'events': [
        {'type': 'tes'},
      ],
    });
    final data = res.data;
    final sent = data is Map ? data['sent'] : null;
    if (sent is num && sent > 0) return 'Push tes dikirim. Notifikasinya muncul dalam beberapa detik.';
    final reason = data is Map ? data['reason'] : null;
    return reason is String ? 'Push tidak terkirim: $reason.' : 'Push tidak terkirim. Coba lagi sebentar lagi.';
  } catch (e) {
    lastPushError = '$e';
    return 'Server belum bisa dihubungi. Pastikan sedang online, lalu coba lagi.';
  }
}

/// Meminta server mengirim push untuk kejadian yang baru terkirim.
/// Tidak pernah menggagalkan sinkron: error hanya dicatat.
void notifyEvents(List<Map<String, String>> events) {
  if (!pushAvailable || events.isEmpty) return;
  unawaited(() async {
    try {
      await supabase.functions.invoke('kirim-notifikasi', body: {'events': events});
    } catch (e) {
      debugPrint('Push tidak terkirim: $e');
    }
  }());
}
```

### `lib/services/widget_sync.dart`
```dart
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../data/backend.dart';
import '../domain/labels.dart';

/// Widget layar utama "Tugasku" (kode Android-nya di tool/android, dipasang
/// oleh tool/patch_android.py). App menulis data ke files/widget_tugas.json
/// lalu meminta widget menggambar ulang lewat channel. Label hari ("Besok",
/// "Lewat 2 hari") dihitung widget sendiri dari waktu tenggat, jadi tetap
/// benar setelah tengah malam walau app belum dibuka.
const _channel = MethodChannel('hihu/widget');
const _fileName = 'widget_tugas.json';

Future<File> _file() async => File(p.join((await getApplicationSupportDirectory()).path, _fileName));

int? _ms(Object? iso) => parseTime(iso)?.millisecondsSinceEpoch;

Future<void> updateHomeWidget() async {
  if (!Platform.isAndroid) return;
  try {
    final userId = currentUserId;
    final now = DateTime.now();
    // Awal hari ini menurut jam HP (bukan UTC), untuk "lewat tenggat".
    final todayStart = DateTime(now.year, now.month, now.day).toUtc().toIso8601String();
    final List<Map<String, dynamic>> rows = userId == null
        ? const <Map<String, dynamic>>[]
        : await db.getAll('''
            SELECT t.id, t.title, t.due_at, t.card_id, c.title AS card_title
            FROM tasks t JOIN cards c ON c.id = t.card_id
            WHERE t.assignee_id = ? AND t.done_at IS NULL AND t.deleted_at IS NULL
              AND c.deleted_at IS NULL AND c.archived_at IS NULL
            ORDER BY t.due_at IS NULL, julianday(t.due_at), t.created_at
            LIMIT 3
          ''', [userId]);
    final counts = userId == null
        ? const <String, dynamic>{}
        : await db.get('''
            SELECT COUNT(*) AS n,
                   SUM(CASE WHEN t.due_at IS NOT NULL AND julianday(t.due_at) < julianday(?) THEN 1 ELSE 0 END) AS late
            FROM tasks t JOIN cards c ON c.id = t.card_id
            WHERE t.assignee_id = ? AND t.done_at IS NULL AND t.deleted_at IS NULL
              AND c.deleted_at IS NULL AND c.archived_at IS NULL
          ''', [todayStart, userId]);
    // Tahap terdekat yang belum lewat, dari lomba berjalan di tim-timku.
    final stage = userId == null
        ? null
        : (await db.getAll('''
            SELECT s.title, s.due_at, s.card_id, c.title AS card_title
            FROM card_stages s
            JOIN cards c ON c.id = s.card_id
            JOIN team_members m ON m.team_id = c.team_id AND m.user_id = ? AND m.status = 'aktif'
            WHERE s.due_at IS NOT NULL AND julianday(s.due_at) >= julianday(?)
              AND s.outcome IS NULL AND c.deleted_at IS NULL AND c.archived_at IS NULL AND c.status != 'selesai'
            ORDER BY julianday(s.due_at)
            LIMIT 1
          ''', [userId, todayStart]))
            .firstOrNull;
    final total = ((counts['n'] as num?) ?? 0).toInt();
    final late = ((counts['late'] as num?) ?? 0).toInt();
    final data = {
      'judul': total == 0 ? 'Tugasku' : 'Tugasku · $total',
      'terlambat': late,
      'kosong': userId == null ? 'Masuk ke Ngambisyuk dulu' : 'Tidak ada tugas untukmu.',
      if (stage != null)
        'tahap': {
          'judul': stage['title'] ?? '',
          'lomba': stage['card_title'] ?? '',
          'tenggat': _ms(stage['due_at']),
          'lombaId': stage['card_id'],
        },
      'tugas': [
        for (final r in rows)
          {
            'judul': r['title'] ?? '',
            'lomba': r['card_title'] ?? '',
            'tenggat': _ms(r['due_at']),
            'lombaId': r['card_id'],
            'id': r['id'],
          },
      ],
    };
    await (await _file()).writeAsString(jsonEncode(data), flush: true);
    await _channel.invokeMethod<void>('refresh');
  } on MissingPluginException {
    // Build tanpa kode widget (mis. dijalankan di luar CI).
  } catch (e) {
    debugPrint('Widget tidak diperbarui: $e');
  }
}

/// Saat logout: widget tidak lagi menampilkan tugas akun sebelumnya.
Future<void> clearHomeWidget() async {
  if (!Platform.isAndroid) return;
  try {
    final f = await _file();
    if (f.existsSync()) await f.delete();
    await _channel.invokeMethod<void>('refresh');
  } catch (_) {}
}
```

### `lib/ui/account_screen.dart`
```dart
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/backend.dart';
import '../data/repositories.dart';
import '../services/push.dart';
import '../services/links.dart';
import '../services/pdf_export.dart';
import '../services/reminders.dart';
import '../services/upload_queue.dart';
import '../update/update_check.dart';
import 'battery_guide.dart';
import 'export_pdf.dart';
import 'kit.dart';
import 'lomba_extras.dart';
import 'lomba_files.dart';
import 'notif_check.dart';
import 'mascot.dart';
import 'personalize.dart';
import 'recap.dart';
import 'sync_sheet.dart';
import 'teams_screen.dart';
import 'theme.dart';
import 'tutorial.dart';
import 'visuals.dart';
import 'widgets.dart';

/// Kunci pengaturan tampilan: 'sistem' (bawaan), 'terang', atau 'gelap'.
const settingTheme = 'tema';

ThemeMode themeModeOf(String? value) => switch (value) {
      'terang' => ThemeMode.light,
      'gelap' => ThemeMode.dark,
      _ => ThemeMode.system,
    };

/// Layar Akun: profil, tim, prestasi, pengaturan di HP ini, dan keluar.
/// Pengaturan dikelompokkan per topik (Law of Common Region) dan setiap
/// pilihan langsung tersimpan tanpa tombol Simpan.
class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key, this.onUpdate});

  /// Dipanggil saat cek pembaruan menemukan versi baru.
  final ValueChanged<AvailableUpdate>? onUpdate;

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> with WidgetsBindingObserver {
  bool? _notifAllowed;
  bool _checkingUpdate = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refreshPermission();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // Kembali dari Pengaturan HP: status izin mungkin berubah.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refreshPermission();
  }

  Future<void> _refreshPermission() async {
    final allowed = await notificationsAllowed();
    if (mounted) setState(() => _notifAllowed = allowed);
  }

  Future<void> _rename(String? current) async {
    final name = await askText(
      context,
      title: 'Nama tampilan',
      message: 'Nama ini dilihat anggota tim, pembimbing, dan tamu.',
      initial: current,
      capitalization: TextCapitalization.words,
    );
    if (name == null || name.trim().isEmpty || !mounted) return;
    await runAction(context, () => accountRepo.rename(name), success: 'Nama diganti');
  }

  Future<void> _setReminder(String key, String value) async {
    await accountRepo.setSetting(key, value);
    await rescheduleReminders();
  }

  Future<void> _askPermission() async {
    final granted = await requestNotificationPermission();
    if (!granted) await openNotificationSettings();
    await _refreshPermission();
    await rescheduleReminders();
  }

  Future<void> _pickHour(int current) async {
    final picked = await showOptionsSheet<int>(
      context,
      title: 'Jam pengingat',
      message: 'Pengingat dikirim pada jam ini, H-sekian dan di hari deadline.',
      options: [
        for (final h in const [6, 7, 9, 12, 16, 19, 21])
          SheetOption(h, _hourLabel(h), Icons.schedule_rounded, tone: h == current ? Tone.lime : Tone.neutral),
      ],
    );
    if (picked != null) await _setReminder(settingReminderHour, '$picked');
  }

  Future<void> _pickSummary(String? current) async {
    final picked = await showOptionsSheet<String>(
      context,
      title: 'Ringkasan pagi',
      message: 'Satu notifikasi tenang berisi tenggat hari itu, tugas yang lewat, dan tahap yang dekat. '
          'Hari tanpa apa-apa tidak dikirim.',
      options: [
        for (final h in const ['5', '6', '7', '8'])
          SheetOption(h, 'Jam ${_hourLabel(int.parse(h))}', Icons.wb_sunny_rounded,
              tone: (current ?? '6') == h ? Tone.lime : Tone.neutral),
        SheetOption('mati', 'Matikan ringkasan', Icons.notifications_off_rounded, tone: current == 'mati' ? Tone.lime : Tone.neutral),
      ],
    );
    if (picked != null) await _setReminder(settingMorningSummary, picked);
  }

  Future<void> _checkUpdate() async {
    if (githubRepo.isEmpty || appBuild == 0) {
      showMessage(context, 'Cek pembaruan hanya ada di APK dari GitHub Releases.');
      return;
    }
    setState(() => _checkingUpdate = true);
    final update = await checkForUpdate();
    if (!mounted) return;
    setState(() => _checkingUpdate = false);
    if (update == null) {
      showMessage(context, 'Sudah versi terbaru (build $appBuild).');
      return;
    }
    if (widget.onUpdate != null) {
      widget.onUpdate!(update);
    } else {
      await launchUrl(Uri.parse(update.url), mode: LaunchMode.externalApplication);
    }
  }

  /// Laporan masalah lewat WA, email, atau app lain (lewat menu bagikan HP),
  /// lengkap dengan info diagnosa. Tidak perlu akun GitHub.
  Future<void> _report() async {
    final what = await askText(
      context,
      title: 'Laporkan masalah',
      message: 'Ceritakan apa yang terjadi dan langkah sebelum masalah muncul. Info diagnosa ditambahkan otomatis.',
      hint: 'Mis. RAB tidak tersimpan setelah menekan Simpan',
      maxLines: 5,
      confirm: 'Lanjut kirim',
    );
    if (what == null || !mounted) return;
    final status = db.currentStatus;
    final pending = await pendingUploadCount();
    final text = [
      'Laporan masalah Ngambisyuk',
      what.trim(),
      '',
      '--- Info diagnosa ---',
      'Build: $appBuild',
      'Sinkron: ${status.connected ? 'tersambung' : 'tidak tersambung'}${status.anyError == null ? '' : ' (error: ${status.anyError})'}',
      'Perubahan belum terkirim: $pending',
      'Antrean unggah: ${uploadQueue.jobs.value.length}',
      if (lastUiError != null) 'Error tampilan terakhir: $lastUiError',
    ].join('\n');
    await SharePlus.instance.share(ShareParams(text: text, subject: 'Laporan masalah Ngambisyuk'));
  }

  Future<void> _portfolio() async {
    final name = await todayRepo.watchMyName().first;
    final rows = await reportRepo.portfolio();
    if (!mounted) return;
    if (rows.isEmpty) {
      showMessage(context, 'Belum ada lomba yang selesai. Tandai hasil lomba dulu di halaman lombanya.');
      return;
    }
    File? file;
    final ok = await runAction(context, () async => file = await buildPortfolioPdf(name: name ?? 'Saya', rows: rows));
    if (ok && file != null && mounted) await showPdfReady(context, file!);
  }

  Future<void> _privacy() async {
    final link = privacyLink();
    if (link == null) {
      showMessage(context, 'Halaman privasi belum tersedia di build ini');
      return;
    }
    final ok = await launchUrl(Uri.parse(link), mode: LaunchMode.externalApplication);
    if (!ok && mounted) showMessage(context, 'Tidak bisa membuka halaman privasi');
  }

  Future<void> _clearOffline() async {
    final ok = await confirmDialog(
      context,
      title: 'Hapus semua salinan offline?',
      message: 'Berkas aslinya tetap aman di server. Kamu perlu internet untuk membukanya lagi.',
      confirm: 'Hapus salinan',
    );
    if (ok && mounted) await runAction(context, offlineFiles.removeAll, success: 'Salinan offline dihapus');
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final email = supabase.auth.currentUser?.email ?? '';
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(hPage, 4, hPage, 48),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: CircleIconButton(
                icon: Icons.arrow_back_rounded,
                tooltip: 'Kembali',
                onPressed: () => Navigator.maybePop(context),
              ),
            ),
            const SizedBox(height: 14),
            Text('Profil & pengaturan', style: context.tt.displayLarge),
            const SizedBox(height: 16),

            // Profil
            Live<Rows>(
              stream: accountRepo.watchMyProfile,
              builder: (context, rows) {
                final profile = rows.isEmpty ? <String, dynamic>{'id': currentUserId} : rows.first;
                final name = profile['display_name'] as String?;
                return FlatCard(
                color: hc.anchor,
                padding: const EdgeInsets.all(18),
                child: Row(children: [
                  Pressable(
                    onTap: () => changeAvatarFlow(context, profile),
                    semanticLabel: 'Ganti foto profil',
                    child: Stack(clipBehavior: Clip.none, children: [
                      Avatar(name ?? email, userId: currentUserId, size: 64),
                      Positioned(
                        right: -4,
                        bottom: -4,
                        child: Container(
                          width: 26,
                          height: 26,
                          decoration: BoxDecoration(color: Brand.lime, shape: BoxShape.circle, border: Border.all(color: hc.anchor, width: 2)),
                          child: const Icon(Icons.photo_camera_rounded, size: 14, color: Brand.ink),
                        ),
                      ),
                    ]),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(
                        name ?? 'Tanpa nama',
                        style: context.tt.titleLarge?.copyWith(color: hc.onAnchor),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(email, style: context.tt.bodySmall?.copyWith(color: hc.onAnchorMuted)),
                    ]),
                  ),
                  CircleIconButton(
                    icon: Icons.edit_rounded,
                    tooltip: 'Ganti nama',
                    size: 44,
                    background: hc.onAnchor.withValues(alpha: 0.12),
                    foreground: hc.onAnchor,
                    onPressed: () => _rename(name),
                  ),
                ]),
              );
              },
            ),

            // Tim
            Live<Rows>(
              stream: teamRepo.watchMyTeams,
              builder: (context, teams) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                SectionTitle('Timku', count: teams.isEmpty ? null : teams.length),
                if (teams.isEmpty)
                  Text('Belum gabung tim. Buat atau gabung dari tombol + di bawah.',
                      style: context.tt.bodyMedium?.copyWith(color: hc.ink3))
                else
                  FlatCard(
                    padding: EdgeInsets.zero,
                    child: Column(children: [
                      for (var i = 0; i < teams.length; i++)
                        _Row(
                          icon: Icons.groups_rounded,
                          tone: toneFor(teams[i]['name'] as String?),
                          leading: TeamAvatar(
                              name: teams[i]['name'] as String?, logo: teams[i]['logo_data'] as String?, size: 40, radius: 12),
                          title: teams[i]['name'] as String? ?? 'Tim',
                          subtitle: teams[i]['role'] == 'ketua' ? 'Ketua' : 'Anggota',
                          divider: i > 0,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute<void>(builder: (_) => TeamScreen(teamId: teams[i]['id'] as String)),
                          ),
                        ),
                    ]),
                  ),
              ]),
            ),

            // Recap tahunan
            const SizedBox(height: 18),
            FlatCard(
              color: hc.anchor,
              padding: const EdgeInsets.all(16),
              onTap: () => openYearRecap(context),
              child: Row(children: [
                const IconTile(Icons.auto_awesome_rounded, tone: Tone.lime, size: 44, strong: true),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Recap tahunan', style: context.tt.titleMedium?.copyWith(color: hc.onAnchor)),
                    Text('Lomba, hasil, tugas, dan rekan terbaik tahun ini dalam animasi.',
                        style: context.tt.bodySmall?.copyWith(color: hc.onAnchorMuted)),
                  ]),
                ),
                const Icon(Icons.play_circle_fill_rounded, color: Brand.lime, size: 36),
              ]),
            ),

            // Prestasi
            Live<Rows>(
              stream: accountRepo.watchAchievements,
              builder: (context, wins) {
                if (wins.isEmpty) return const SizedBox.shrink();
                return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  SectionTitle('Prestasi', count: wins.length),
                  SizedBox(
                    height: 170,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: wins.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, i) {
                        final w = wins[i];
                        final juara = w['result'] == 'juara';
                        return Stamp(
                          // Peringkat disimpan sebagai angka (INTEGER), jadi jangan dibaca sebagai teks.
                          label: juara ? resultText('juara', w['result_rank']) : 'Finalis',
                          caption: w['title'] as String? ?? '',
                          icon: juara ? Icons.emoji_events_rounded : Icons.military_tech_rounded,
                          tone: juara ? Tone.lime : Tone.lavender,
                        );
                      },
                    ),
                  ),
                ]);
              },
            ),

            // Tampilan
            const SizedBox(height: 10),
            FlatCard(
              padding: EdgeInsets.zero,
              child: _Row(
                icon: Icons.workspace_premium_rounded,
                tone: Tone.lime,
                title: 'Portofolio prestasi (PDF)',
                subtitle: 'Semua lomba selesai milikmu, untuk SKPI, beasiswa, atau CV',
                onTap: _portfolio,
              ),
            ),
            const SectionTitle('Tampilan'),
            Live<String?>(
              stream: () => accountRepo.watchSetting(settingTheme),
              builder: (context, theme) => Wrap(spacing: 8, runSpacing: 8, children: [
                for (final (value, label, icon) in const [
                  ('sistem', 'Ikut HP', Icons.brightness_auto_rounded),
                  ('terang', 'Terang', Icons.light_mode_rounded),
                  ('gelap', 'Gelap', Icons.dark_mode_rounded),
                ])
                  ChoicePill(
                    label: label,
                    icon: icon,
                    selected: (theme ?? 'sistem') == value,
                    onTap: () => accountRepo.setSetting(settingTheme, value == 'sistem' ? null : value),
                  ),
              ]),
            ),
            const SizedBox(height: 10),
            FlatCard(
              padding: EdgeInsets.zero,
              child: Column(children: [
                _Row(
                  icon: Icons.face_retouching_natural_rounded,
                  tone: Tone.lime,
                  title: 'Foto profil',
                  subtitle: 'Dari galeri, karakter trio, atau foto Google',
                  onTap: () async {
                    final rows = await accountRepo.watchMyProfile().first;
                    if (context.mounted && rows.isNotEmpty) await changeAvatarFlow(context, rows.first);
                  },
                ),
                _Row(
                  icon: Icons.apps_rounded,
                  tone: Tone.blue,
                  title: 'Ikon app',
                  subtitle: 'Semi, Heksa, Koko, atau Trio di layar utama',
                  divider: true,
                  onTap: () => changeAppIconFlow(context),
                ),
              ]),
            ),

            // Pengingat
            const SectionTitle('Pengingat deadline'),
            Live<String?>(
              stream: () => accountRepo.watchSetting(settingReminders),
              builder: (context, onValue) => Live<String?>(
                stream: () => accountRepo.watchSetting(settingReminderHour),
                builder: (context, hourValue) => Live<String?>(
                  stream: () => accountRepo.watchSetting(settingReminderDays),
                  builder: (context, daysValue) {
                    final on = onValue != 'mati';
                    final hour = int.tryParse(hourValue ?? '') ?? 7;
                    final days = int.tryParse(daysValue ?? '') ?? 1;
                    return FlatCard(
                      padding: EdgeInsets.zero,
                      child: Column(children: [
                        _Row(
                          icon: on ? Icons.notifications_active_rounded : Icons.notifications_off_rounded,
                          tone: on ? Tone.lime : Tone.neutral,
                          title: on ? 'Pengingat nyala' : 'Pengingat mati',
                          subtitle: on
                              ? 'Tugasmu dan tahap lomba, H-$days dan di hari-H'
                              : 'Tidak ada pengingat dari HP ini',
                          trailing: Switch(
                            value: on,
                            onChanged: (v) => _setReminder(settingReminders, v ? 'nyala' : 'mati'),
                          ),
                        ),
                        if (on) ...[
                          _Row(
                            icon: Icons.schedule_rounded,
                            tone: Tone.blue,
                            title: 'Jam pengingat',
                            subtitle: _hourLabel(hour),
                            divider: true,
                            onTap: () => _pickHour(hour),
                          ),
                          Live<String?>(
                            stream: () => accountRepo.watchSetting(settingMorningSummary),
                            builder: (context, summary) => _Row(
                              icon: Icons.wb_sunny_rounded,
                              tone: summary == 'mati' ? Tone.neutral : Tone.lime,
                              title: 'Ringkasan pagi',
                              subtitle: summary == 'mati'
                                  ? 'Mati'
                                  : 'Jam ${_hourLabel(int.tryParse(summary ?? '') ?? 6)}, hanya di hari yang ada tenggat',
                              divider: true,
                              onTap: () => _pickSummary(summary),
                            ),
                          ),
                          _Row(
                            icon: Icons.event_repeat_rounded,
                            tone: Tone.blue,
                            title: 'Ingatkan lebih awal',
                            divider: true,
                            below: Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Wrap(spacing: 8, runSpacing: 8, children: [
                                for (final d in const [1, 2, 3, 7])
                                  ChoicePill(
                                    label: 'H-$d',
                                    selected: days == d,
                                    onTap: () => _setReminder(settingReminderDays, '$d'),
                                  ),
                              ]),
                            ),
                          ),
                          _Row(
                            icon: Icons.battery_alert_rounded,
                            tone: Tone.coral,
                            title: 'Pengingat sering telat?',
                            subtitle: 'Panduan untuk Xiaomi, OPPO, vivo, Samsung',
                            divider: true,
                            onTap: () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const BatteryGuideScreen())),
                          ),
                          if (_notifAllowed == false)
                            _Row(
                              icon: Icons.warning_amber_rounded,
                              tone: Tone.coral,
                              title: 'Notifikasi diblokir',
                              subtitle: 'Pengingat tidak akan muncul sampai diizinkan',
                              divider: true,
                              trailing: PillButton(label: 'Izinkan', kind: PillKind.primary, onPressed: _askPermission),
                            ),
                        ],
                      ]),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 8),
            FlatCard(
              padding: EdgeInsets.zero,
              child: _Row(
                icon: Icons.fact_check_rounded,
                tone: pushAvailable && !pushActive ? Tone.coral : Tone.blue,
                title: 'Cek notifikasi',
                subtitle: pushAvailable
                    ? (pushActive ? 'Izin, baterai, dan kirim tes. Kabar dari tim tersambung' : 'Kabar dari tim belum tersambung. Cek di sini')
                    : 'Izin, baterai, dan kirim notifikasi tes',
                onTap: () async {
                  await Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const NotifCheckScreen()));
                  unawaited(_refreshPermission());
                },
              ),
            ),

            // Data
            const SectionTitle('Data dan sinkron'),
            Live<int>(
              stream: offlineFiles.watchTotalBytes,
              builder: (context, bytes) => FlatCard(
                padding: EdgeInsets.zero,
                child: Column(children: [
                  _Row(
                    icon: Icons.sync_rounded,
                    tone: Tone.blue,
                    title: 'Status sinkron',
                    subtitle: 'Cek koneksi ke server dan salin info diagnosa',
                    onTap: () => showSyncSheet(context),
                  ),
                  _Row(
                    icon: Icons.download_done_rounded,
                    tone: bytes > offlineWarnBytes ? Tone.coral : Tone.lavender,
                    title: 'Berkas offline',
                    subtitle: bytes == 0
                        ? 'Belum ada berkas yang disimpan di HP'
                        : '${formatBytes(bytes)} tersimpan di HP${bytes > offlineWarnBytes ? '. Sudah besar, hapus yang tidak perlu' : ''}',
                    divider: true,
                    trailing: bytes == 0
                        ? null
                        : PillButton(label: 'Hapus', kind: PillKind.soft, onPressed: _clearOffline),
                  ),
                ]),
              ),
            ),

            // Tentang
            const SectionTitle('Tentang'),
            FlatCard(
              padding: EdgeInsets.zero,
              child: Column(children: [
                _Row(
                  icon: Icons.system_update_rounded,
                  tone: Tone.lime,
                  title: 'Cek pembaruan',
                  subtitle: appBuild == 0 ? 'Build lokal' : 'Versi terpasang: build $appBuild',
                  trailing: _checkingUpdate
                      ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5))
                      : null,
                  onTap: _checkingUpdate ? null : _checkUpdate,
                ),
                _Row(
                  icon: Icons.bug_report_rounded,
                  tone: Tone.coral,
                  title: 'Laporkan masalah',
                  subtitle: 'Kirim lewat WA, email, atau app lain',
                  divider: true,
                  onTap: _report,
                ),
                _Row(
                  icon: Icons.swipe_rounded,
                  tone: Tone.blue,
                  title: 'Tips gestur',
                  subtitle: 'Geser tugas, tahan lama, dan tombol +',
                  divider: true,
                  onTap: () => showGestureTutorial(context),
                ),
                _Row(
                  icon: Icons.privacy_tip_rounded,
                  tone: Tone.lavender,
                  title: 'Kebijakan privasi',
                  subtitle: 'Data apa yang disimpan dan siapa yang bisa melihat',
                  divider: true,
                  onTap: _privacy,
                ),
              ]),
            ),
            const SizedBox(height: 28),
            PillButton(
              label: 'Keluar dari akun',
              icon: Icons.logout_rounded,
              kind: PillKind.danger,
              large: true,
              expand: true,
              onPressed: () => confirmSignOut(context),
            ),
            const SizedBox(height: 12),
            Center(
              child: TextButton(
                onPressed: () => _deleteAccount(context),
                child: Text('Hapus akun', style: context.tt.labelLarge?.copyWith(color: hc.tone(Tone.coral).ink)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _hourLabel(int h) => '${h.toString().padLeft(2, '0')}.00';

/// Satu baris pengaturan: ikon, judul, keterangan, dan kontrol di kanan.
class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.tone,
    required this.title,
    this.subtitle,
    this.trailing,
    this.below,
    this.onTap,
    this.divider = false,
    this.leading,
  });

  /// Pengganti ubin ikon, mis. avatar tim.
  final Widget? leading;
  final IconData icon;
  final Tone tone;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Widget? below;
  final VoidCallback? onTap;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final content = Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        leading ?? IconTile(icon, tone: tone, size: 40),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: context.tt.titleSmall),
              if (subtitle != null)
                Text(subtitle!, style: context.tt.bodySmall?.copyWith(color: hc.ink3)),
              if (below != null) below!,
            ]),
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 8), trailing!]
        else if (onTap != null) Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Icon(Icons.chevron_right_rounded, color: hc.ink3),
        ),
      ]),
    );
    return Column(mainAxisSize: MainAxisSize.min, children: [
      if (divider) Divider(height: 1, indent: 66, color: hc.line),
      onTap == null
          ? content
          : Pressable(onTap: onTap, semanticLabel: title, child: content),
    ]);
  }
}

/// Konfirmasi keluar. Memperingatkan jika masih ada perubahan yang belum
/// terkirim, karena data di HP dihapus saat keluar.
Future<void> confirmSignOut(BuildContext context) async {
  final pending = await pendingUploadCount();
  if (!context.mounted) return;
  final ok = await confirmDialog(
    context,
    title: 'Keluar dari akun?',
    message: pending > 0
        ? '$pending perubahan belum terkirim dan akan HILANG jika kamu keluar sekarang. '
            'Sambungkan internet dulu supaya terkirim.'
        : 'Data di HP ini dihapus. Data tim tetap aman di server.',
    confirm: pending > 0 ? 'Tetap keluar' : 'Keluar',
    pose: pending > 0 ? Pose.panik : Pose.tidur,
    who: Cast.heksa,
  );
  if (!ok) return;
  if (context.mounted) Navigator.of(context).popUntil((r) => r.isFirst);
  await signOut();
}

/// Hapus akun: dua kali konfirmasi, wajib online, lalu keluar.
Future<void> _deleteAccount(BuildContext context) async {
  final first = await confirmDialog(
    context,
    title: 'Hapus akun?',
    message: 'Kamu keluar dari semua tim dan lomba. Tugas dan catatanmu tetap ada untuk tim, '
        'atas nama "Pengguna terhapus". Akun tidak bisa dipulihkan.',
    confirm: 'Lanjut',
    pose: Pose.panik,
    who: Cast.semi,
  );
  if (!first || !context.mounted) return;
  final typed = await askText(
    context,
    title: 'Ketik HAPUS untuk konfirmasi',
    hint: 'HAPUS',
    confirm: 'Hapus akun',
    capitalization: TextCapitalization.characters,
  );
  if (typed?.trim().toUpperCase() != 'HAPUS' || !context.mounted) return;
  final ok = await runAction(context, deleteMyAccount);
  if (!ok || !context.mounted) return;
  Navigator.of(context).popUntil((r) => r.isFirst);
  await signOut();
}
```

### `lib/ui/app.dart`
```dart
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../auth/google_auth.dart';
import '../data/backend.dart';
import '../data/repositories.dart';
import '../services/links.dart';
import 'account_screen.dart';
import 'home_shell.dart';
import 'kit.dart';
import 'mascot.dart';
import 'onboarding.dart';
import 'theme.dart';
import 'widgets.dart';

class HihuApp extends StatelessWidget {
  const HihuApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Tema dari layar Akun (tersimpan di HP). Sebelum terbaca: ikut HP.
    return StreamBuilder<String?>(
      stream: accountRepo.watchSetting(settingTheme),
      builder: (context, snapshot) => MaterialApp(
        title: 'Ngambisyuk',
        scaffoldMessengerKey: appMessenger,
        debugShowCheckedModeBanner: false,
        theme: buildTheme(Brightness.light),
        darkTheme: buildTheme(Brightness.dark),
        themeMode: themeModeOf(snapshot.data),
        builder: (context, child) => WidthCap(child: child ?? const SizedBox.shrink()),
        home: const AuthGate(),
      ),
    );
  }
}

/// Di tablet dan layar lebar, isi app dibatasi selebar ponsel besar di
/// tengah layar supaya baris teks dan kartu tidak melar. Lembar bawah dan
/// dialog ikut berada di kolom ini.
class WidthCap extends StatelessWidget {
  const WidthCap({super.key, required this.child, this.maxWidth = 720});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    if (mq.size.width <= maxWidth + 40) return child;
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Center(
        child: SizedBox(
          width: maxWidth,
          child: MediaQuery(
            data: mq.copyWith(
              size: Size(maxWidth, mq.size.height),
              padding: mq.padding.copyWith(left: 0, right: 0),
              viewPadding: mq.viewPadding.copyWith(left: 0, right: 0),
            ),
            child: ClipRect(child: child),
          ),
        ),
      ),
    );
  }
}

/// Ditampilkan jika config.json belum diisi saat build.
class ConfigMissingApp extends StatelessWidget {
  const ConfigMissingApp({super.key, required this.missing});

  final List<String> missing;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      home: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: EmptyState(
                pose: Pose.panik,
                who: Cast.koko,
                title: 'Konfigurasi belum diisi',
                message: 'Belum ada: ${missing.join(', ')}.\n\n'
                    'Isi Variables di GitHub (lihat README), lalu jalankan ulang workflow Build Android.',
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  late final Stream<AuthState> _authChanges = supabase.auth.onAuthStateChange;

  /// null = belum dicek; perkenalan trio hanya sekali di HP ini.
  bool? _introSeen;

  @override
  void initState() {
    super.initState();
    introSeen().then((seen) {
      if (mounted) setState(() => _introSeen = seen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: _authChanges,
      builder: (context, _) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: supabase.auth.currentSession != null
              ? const HomeShell(key: ValueKey('home'))
              : _introSeen == false
                  ? IntroScreen(key: const ValueKey('intro'), onDone: () => setState(() => _introSeen = true))
                  : const LoginScreen(key: ValueKey('login')),
        );
      },
    );
  }
}

/// Layar masuk: satu janji yang jelas, tiga manfaat, satu tombol.
/// (Paradox of the Active User: tanpa tur panjang; arahan muncul di layar
/// kosong masing-masing saat dibutuhkan.)
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _busy = false;

  Future<void> _login() async {
    setState(() => _busy = true);
    try {
      await signInWithGoogle();
    } on GoogleSignInException catch (e) {
      // Batal memilih akun itu wajar: tidak perlu pesan error.
      if (e.code == GoogleSignInExceptionCode.canceled || e.code == GoogleSignInExceptionCode.interrupted) return;
      if (mounted) {
        showMessage(context, e.code == GoogleSignInExceptionCode.clientConfigurationError
            ? 'Masuk dengan Google belum disiapkan di versi app ini. Laporkan ke pengembang.'
            : 'Belum bisa masuk dengan Google. Cek internet, lalu coba lagi.');
      }
    } catch (e) {
      if (mounted) showMessage(context, 'Belum bisa masuk. ${errorMessage(e)}');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final tt = context.tt;
    return Scaffold(
      body: SafeArea(
          child: AppearScope(
            child: LayoutBuilder(
              builder: (context, box) => SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(hPage, 12, hPage, hPage),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: box.maxHeight - 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: hc.ink, borderRadius: BorderRadius.circular(99)),
                          child: Text('hihu', style: tt.labelLarge?.copyWith(color: Brand.lime, fontWeight: FontWeight.w800)),
                        ),
                        const SizedBox(width: 8),
                        Text('Lomba', style: tt.labelLarge),
                      ]),
                      const SizedBox(height: 20),
                      const Appear(
                        index: 0,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          // Trio menyambut: Semi melambai, Heksa dan Koko meliriknya.
                          child: MascotGroup([(Cast.heksa, Pose.normal), (Cast.semi, Pose.halo), (Cast.koko, Pose.normal)], size: 150),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Appear(
                        index: 1,
                        child: Text('Lomba tim,\njadi rapi.', style: tt.displayLarge?.copyWith(fontSize: 44, height: 1.05)),
                      ),
                      const SizedBox(height: 10),
                      Appear(
                        index: 2,
                        child: Text(
                          'Tujuan, tugas, timeline, dan keputusan tim ada di satu halaman lomba. '
                          'Tidak lagi tenggelam di grup chat.',
                          style: tt.bodyLarge?.copyWith(color: hc.ink2),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Appear(index: 3, child: _Benefit(Icons.task_alt_rounded, Tone.lime, 'Jelas siapa pegang tugas apa')),
                      const SizedBox(height: 10),
                      const Appear(index: 4, child: _Benefit(Icons.timer_rounded, Tone.blue, 'Deadline tiap tahap selalu kelihatan')),
                      const SizedBox(height: 10),
                      const Appear(index: 5, child: _Benefit(Icons.gavel_rounded, Tone.lavender, 'Keputusan rapat tercatat, tidak hilang')),
                      const SizedBox(height: 32),
                      PillButton(
                        label: 'Masuk dengan Google',
                        icon: Icons.arrow_forward_rounded,
                        large: true,
                        expand: true,
                        busy: _busy,
                        onPressed: _login,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Pakai Gmail pribadi. Akun Google kampus sering diblokir admin kampus.',
                        textAlign: TextAlign.center,
                        style: tt.bodySmall?.copyWith(color: hc.ink3),
                      ),
                      if (privacyLink() != null)
                        TextButton(
                          onPressed: () => launchUrl(Uri.parse(privacyLink()!), mode: LaunchMode.externalApplication),
                          child: const Text('Kebijakan privasi'),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ),
    );
  }
}

class _Benefit extends StatelessWidget {
  const _Benefit(this.icon, this.tone, this.text);

  final IconData icon;
  final Tone tone;
  final String text;

  @override
  Widget build(BuildContext context) {
    return FlatCard(
      padding: const EdgeInsets.all(10),
      radius: 20,
      child: Row(children: [
        IconTile(icon, tone: tone, size: 40),
        const SizedBox(width: 12),
        Expanded(child: Text(text, style: context.tt.titleSmall)),
      ]),
    );
  }
}
```

### `lib/ui/battery_guide.dart`
```dart
import 'package:android_intent_plus/android_intent.dart';
import 'package:flutter/material.dart';

import 'kit.dart';
import 'mascot.dart';
import 'theme.dart';

/// Panduan supaya pengingat tidak telat di HP yang agresif menghemat baterai.
class BatteryGuideScreen extends StatelessWidget {
  const BatteryGuideScreen({super.key});

  static const _package = 'com.bolisa.ngambisyuk';

  static const _brands = [
    (
      'Xiaomi / Redmi / POCO',
      [
        'Setelan > Aplikasi > Kelola aplikasi > Ngambisyuk.',
        'Penghemat baterai: pilih "Tidak ada batasan".',
        'Aktifkan "Mulai otomatis" (Autostart).',
        'Di layar aplikasi terbaru, tahan kartu Ngambisyuk lalu ketuk ikon gembok.',
      ]
    ),
    (
      'OPPO / realme',
      [
        'Setelan > Baterai > Lainnya > Optimalkan penggunaan baterai > Ngambisyuk: jangan optimalkan.',
        'Setelan > Aplikasi > Ngambisyuk > Penggunaan baterai: izinkan aktivitas latar belakang dan mulai otomatis.',
        'Kunci app di layar aplikasi terbaru.',
      ]
    ),
    (
      'vivo / iQOO',
      [
        'Setelan > Baterai > Konsumsi daya latar belakang tinggi: izinkan Ngambisyuk.',
        'i Manager > Manajer aplikasi > Mulai otomatis: aktifkan Ngambisyuk.',
      ]
    ),
    (
      'Samsung',
      [
        'Setelan > Baterai > Batas penggunaan latar belakang: pastikan Ngambisyuk tidak ada di "Aplikasi tidur".',
        'Setelan > Aplikasi > Ngambisyuk > Baterai: pilih "Tidak dibatasi".',
      ]
    ),
    (
      'HP lain (Android bawaan)',
      [
        'Setelan > Aplikasi > Ngambisyuk > Baterai: pilih "Tidak dibatasi" atau "Tanpa pengoptimalan".',
      ]
    ),
  ];

  Future<void> _open(BuildContext context, AndroidIntent intent) async {
    try {
      await intent.launch();
    } catch (_) {
      if (context.mounted) showMessage(context, 'Setelan ini tidak tersedia di HP ini. Ikuti langkah manual di bawah.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(hPage, 4, hPage, 40),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: CircleIconButton(icon: Icons.arrow_back_rounded, tooltip: 'Kembali', onPressed: () => Navigator.maybePop(context)),
            ),
            const SizedBox(height: 10),
            Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Expanded(child: Text('Pengingat telat?', style: context.tt.displayLarge)),
              const Mascot(Pose.tidur, who: Cast.heksa, size: 76),
            ]),
            const SizedBox(height: 6),
            Text(
              'Beberapa merek HP "menidurkan" app supaya baterai awet, sehingga pengingat datang terlambat. '
              'Izinkan Ngambisyuk berjalan di latar belakang.',
              style: context.tt.bodyLarge?.copyWith(color: hc.ink3),
            ),
            const SizedBox(height: 16),
            Wrap(spacing: 8, runSpacing: 8, children: [
              PillButton(
                label: 'Buka setelan app',
                icon: Icons.settings_rounded,
                kind: PillKind.accent,
                onPressed: () => _open(
                  context,
                  AndroidIntent(action: 'android.settings.APPLICATION_DETAILS_SETTINGS', data: 'package:$_package'),
                ),
              ),
              PillButton(
                label: 'Optimasi baterai',
                icon: Icons.battery_saver_rounded,
                kind: PillKind.soft,
                onPressed: () => _open(context, AndroidIntent(action: 'android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS')),
              ),
            ]),
            const SectionTitle('Langkah per merek'),
            for (final (brand, steps) in _brands)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: FlatCard(
                  padding: EdgeInsets.zero,
                  child: Theme(
                    data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      title: Text(brand, style: context.tt.titleSmall),
                      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                      expandedCrossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var i = 0; i < steps.length; i++)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Text('${i + 1}. ${steps[i]}', style: context.tt.bodyMedium),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 8),
            Text('Nama menu bisa sedikit berbeda tergantung versi sistemnya.', style: context.tt.bodySmall?.copyWith(color: hc.ink3)),
          ],
        ),
      ),
    );
  }
}
```

### `lib/ui/calendar_picker.dart`
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/backend.dart';
import '../data/repositories.dart';
import '../domain/labels.dart';
import '../services/phone_calendar.dart';
import 'kit.dart';
import 'theme.dart';

/// Tambah tahap dan tugas ke kalender HP: pilih beberapa atau semua sekaligus.
/// [cardId] null = semua lomba aktif (tahap) ditambah tugasku.
Future<void> addToPhoneCalendarFlow(BuildContext context, {String? cardId}) async {
  if (!canUsePhoneCalendar) {
    showMessage(context, 'Tambah ke kalender HP hanya tersedia di Android.');
    return;
  }
  final rows = await timelineRepo.watch(cardId: cardId).first;
  if (!context.mounted) return;
  final from = DateTime.now().subtract(const Duration(days: 1));
  final items = rows.where((r) {
    final due = parseTime(r['due_at']);
    return due != null && due.isAfter(from) && r['done_at'] == null && r['outcome'] == null;
  }).toList();
  if (items.isEmpty) {
    showMessage(context, 'Belum ada jadwal bertanggal yang akan datang.');
    return;
  }
  await showHihuSheet<void>(context, builder: (_) => _CalendarSheet(items: items, showLomba: cardId == null));
}

const _settingCalendar = 'kalender_hp';

class _CalendarSheet extends StatefulWidget {
  const _CalendarSheet({required this.items, required this.showLomba});

  final List<Map<String, dynamic>> items;
  final bool showLomba;

  @override
  State<_CalendarSheet> createState() => _CalendarSheetState();
}

class _CalendarSheetState extends State<_CalendarSheet> {
  // Bawaan: semua tahap dan tugasku.
  late final Set<String> _picked = {
    for (final r in widget.items)
      if (r['type'] == 'tahap' || r['assignee_id'] == currentUserId) _key(r),
  };
  int? _reminder = 24 * 60;
  bool _busy = false;

  String _key(Map<String, dynamic> r) => '${r['type']}:${r['id']}';

  Future<PhoneCalendar?> _pickCalendar() async {
    final calendars = await phoneCalendars();
    if (!mounted) return null;
    if (calendars.isEmpty) {
      showMessage(context, 'Tidak ada kalender yang bisa diisi. Tambahkan akun Google di Pengaturan HP.');
      return null;
    }
    final saved = int.tryParse(await accountRepo.getSetting(_settingCalendar) ?? '');
    final known = calendars.where((c) => c.id == saved).firstOrNull;
    if (known != null) return known;
    if (calendars.length == 1) return calendars.first;
    calendars.sort((a, b) => (b.primary ? 1 : 0) - (a.primary ? 1 : 0));
    if (!mounted) return null;
    final id = await showOptionsSheet<int>(
      context,
      title: 'Simpan ke kalender mana?',
      options: [
        for (final c in calendars)
          SheetOption(c.id, c.name, Icons.event_rounded, subtitle: c.account, tone: c.primary ? Tone.blue : Tone.neutral),
      ],
    );
    if (id == null) return null;
    await accountRepo.setSetting(_settingCalendar, '$id');
    return calendars.firstWhere((c) => c.id == id);
  }

  Future<void> _add() async {
    final chosen = widget.items.where((r) => _picked.contains(_key(r))).toList();
    if (chosen.isEmpty) return;
    setState(() => _busy = true);
    try {
      final allowed = await requestCalendarPermission();
      if (!mounted) return;
      if (!allowed) {
        showMessage(context, 'Izin kalender ditolak. Bisa diizinkan lagi di Pengaturan HP > Aplikasi > Ngambisyuk.');
        return;
      }
      final calendar = await _pickCalendar();
      if (calendar == null || !mounted) return;
      final events = [
        for (final r in chosen)
          calendarEventFor(
            key: _key(r),
            title: r['type'] == 'tahap' ? '${r['title']} · ${r['card_title']}' : 'Tugas: ${r['title']}',
            lomba: r['card_title'] as String? ?? 'Lomba',
            start: parseTime(r['starts_at']),
            due: parseTime(r['due_at'])!,
            reminderMinutes: _reminder,
          ),
      ];
      final (added, updated) = await addToPhoneCalendar(calendar.id, events);
      if (!mounted) return;
      HapticFeedback.mediumImpact();
      Navigator.pop(context);
      final parts = [if (added > 0) '$added ditambahkan', if (updated > 0) '$updated diperbarui'];
      showMessage(context, 'Kalender ${calendar.name}: ${parts.isEmpty ? 'tidak ada yang berubah' : parts.join(', ')}');
    } on PlatformException catch (e) {
      if (mounted) showMessage(context, e.message ?? 'Gagal menulis ke kalender');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final all = _picked.length == widget.items.length;
    return SheetBody(
      title: 'Tambah ke kalender HP',
      message: 'Pilih jadwalnya. Menambah ulang hanya memperbarui acara yang sama, tidak dobel.',
      children: [
        Row(children: [
          Expanded(child: Text('${_picked.length} dari ${widget.items.length} dipilih', style: context.tt.labelLarge)),
          TextButton(
            onPressed: () => setState(() {
              if (all) {
                _picked.clear();
              } else {
                _picked.addAll(widget.items.map(_key));
              }
            }),
            child: Text(all ? 'Kosongkan' : 'Pilih semua'),
          ),
        ]),
        for (final r in widget.items)
          Builder(builder: (context) {
            final key = _key(r);
            final stage = r['type'] == 'tahap';
            final due = parseTime(r['due_at'])!;
            final start = parseTime(r['starts_at']);
            return Pressable(
              onTap: () => setState(() {
                if (!_picked.remove(key)) _picked.add(key);
              }),
              semanticLabel: r['title'] as String?,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(children: [
                  Icon(
                    _picked.contains(key) ? Icons.check_box_rounded : Icons.check_box_outline_blank_rounded,
                    color: _picked.contains(key) ? hc.tone(Tone.blue).strong : hc.ink3,
                  ),
                  const SizedBox(width: 10),
                  IconTile(stage ? Icons.flag_rounded : Icons.task_alt_rounded, tone: stage ? Tone.blue : Tone.lime, size: 32),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(r['title'] as String? ?? '', maxLines: 1, overflow: TextOverflow.ellipsis, style: context.tt.titleSmall),
                      Text(
                        [
                          if (widget.showLomba || !stage) r['card_title'] as String? ?? '',
                          stage && start != null ? formatPeriod(start, due) : formatDate(due, withTime: due.hour != 23),
                          if (!stage && r['assignee_name'] != null)
                            r['assignee_id'] == currentUserId ? 'kamu' : r['assignee_name'] as String,
                        ].where((x) => x.isNotEmpty).join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.tt.bodySmall?.copyWith(color: hc.ink3),
                      ),
                    ]),
                  ),
                ]),
              ),
            );
          }),
        const SizedBox(height: 12),
        Text('Pengingat di kalender', style: context.tt.labelLarge),
        const SizedBox(height: 6),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final (label, minutes) in const [('Tanpa', null), ('1 jam sebelum', 60), ('1 hari sebelum', 1440)])
            ChoicePill(label: label, selected: _reminder == minutes, onTap: () => setState(() => _reminder = minutes)),
        ]),
        const SizedBox(height: 16),
        PillButton(
          label: _picked.isEmpty ? 'Pilih jadwal dulu' : 'Tambah ${_picked.length} ke kalender',
          icon: Icons.event_available_rounded,
          kind: PillKind.primary,
          expand: true,
          busy: _busy,
          onPressed: _busy || _picked.isEmpty ? null : _add,
        ),
      ],
    );
  }
}
```

### `lib/ui/card_screen.dart`
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/backend.dart';
import '../data/repositories.dart';
import '../domain/guidebook_import.dart';
import '../domain/labels.dart';
import '../domain/progress.dart';
import '../domain/schedule.dart';
import '../domain/stages.dart';
import '../domain/templates.dart';
import '../domain/text_clean.dart';
import '../services/device_actions.dart';
import '../services/links.dart';
import 'calendar_picker.dart';
import 'budget_screen.dart';
import 'export_pdf.dart';
import 'flows.dart';
import 'import_ai.dart';
import 'kit.dart';
import 'lomba_extras.dart';
import 'lomba_files.dart';
import 'todo_ai.dart';
import 'manage.dart';
import 'mascot.dart';
import 'parts.dart';
import 'polls.dart';
import 'recap.dart';
import 'timeline_screen.dart';
import 'reminder_prompt.dart';
import 'sync_sheet.dart';
import 'task_sheet.dart';
import 'selection.dart';
import 'theme.dart';
import 'visuals.dart';
import 'widgets.dart';

/// Card lomba: Ringkasan, To-do, dan Catatan dalam tab berbentuk pil.
///
/// Peran menentukan apa yang bisa dilakukan:
///  * anggota tim  : semuanya, termasuk mengundang pembimbing/tamu
///  * tamu         : menulis di card ini (to-do, catatan, tahap), tanpa mengundang
///  * pembimbing   : membaca + komentar/masukan
/// Urutan tab halaman lomba.
const cardTabSummary = 0, cardTabTodo = 1, cardTabFiles = 2, cardTabNotes = 3;

class CardScreen extends StatelessWidget {
  const CardScreen({super.key, required this.cardId, this.initialTab = cardTabSummary, this.focusTaskId});

  final String cardId;
  final int initialTab;

  /// Tugas yang langsung ditampilkan (dari notifikasi).
  final String? focusTaskId;

  @override
  Widget build(BuildContext context) {
    return Live<Map<String, dynamic>?>(
      stream: () => cardRepo.watchCard(cardId),
      builder: (context, card) {
        if (card == null) {
          return Scaffold(
            body: SafeArea(
              child: Column(children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.all(hPage),
                    child: CircleIconButton(
                      icon: Icons.arrow_back_rounded,
                      tooltip: 'Kembali',
                      onPressed: () => Navigator.maybePop(context),
                    ),
                  ),
                ),
                const Expanded(
                  child: Center(
                    child: EmptyState(
                      pose: Pose.mikir,
                      who: Cast.koko,
                      title: 'Lomba ini belum ada di HP',
                      message: 'Tunggu sinkron sebentar, atau lombanya sudah dihapus.',
                    ),
                  ),
                ),
              ]),
            ),
          );
        }
        final teamId = card['team_id'] as String;
        return Live<String?>(
          stream: () => cardRepo.watchMyRole(cardId, teamId),
          builder: (context, role) {
            // Data tim belum sampai di HP (sinkron belum berhasil). Lomba yang
            // dibuat sendiri tetap bisa diisi; server memeriksa izinnya saat
            // perubahan dikirim.
            final waitingSync = role == null && card['team_name'] == null;
            final mine = card['created_by'] == currentUserId;
            return Live<String?>(
              stream: () => teamRepo.watchMyRole(teamId),
              builder: (context, teamRole) => _CardView(
                card: card,
                initialTab: initialTab,
                focusTaskId: focusTaskId,
                role: role ?? (waitingSync && mine ? 'anggota' : null),
                waitingSync: waitingSync,
                isLeader: teamRole == 'ketua',
              ),
            );
          },
        );
      },
    );
  }
}

class _CardView extends StatelessWidget {
  const _CardView({
    required this.card,
    required this.role,
    this.waitingSync = false,
    this.isLeader = false,
    this.initialTab = cardTabSummary,
    this.focusTaskId,
  });

  final Map<String, dynamic> card;
  final int initialTab;
  final String? focusTaskId;

  /// Ketua tim: boleh memindahkan lomba ke tempat sampah.
  final bool isLeader;

  /// Data tim lomba ini belum tersinkron ke HP.
  final bool waitingSync;

  /// 'anggota', 'tamu', 'pembimbing', atau null (akses sudah dicabut).
  final String? role;

  String get _cardId => card['id'] as String;
  String get _teamId => card['team_id'] as String;
  bool get _archived => card['archived_at'] != null;
  bool get _isMember => role == 'anggota';
  bool get _canWrite => (_isMember || role == 'tamu') && !_archived;

  Future<void> _more(BuildContext context) async {
    final guidebook = card['guidebook_url'] as String?;
    final choice = await showOptionsSheet<String>(
      context,
      title: card['title'] as String? ?? 'Lomba',
      message: 'Berkas, jadwal, dana, ekspor, dan undangan ada di baris pintasan di bawah judul.',
      options: [
        const SheetOption('recap', 'Putar recap', Icons.auto_awesome_rounded, subtitle: 'Animasi perjalanan lomba ini', tone: Tone.lavender),
        if (guidebook != null && guidebook.isNotEmpty)
          const SheetOption('guidebook', 'Buka guidebook', Icons.open_in_new_rounded, tone: Tone.blue),
        if (_canWrite)
          const SheetOption('import', 'Isi dari guidebook (AI)', Icons.auto_fix_high_rounded,
              subtitle: 'Tahapan, persyaratan, kriteria, hadiah', tone: Tone.lime),
        if (_canWrite)
          const SheetOption('rename', 'Ganti nama lomba', Icons.edit_rounded, tone: Tone.blue),
        if (_canWrite) const SheetOption('logo', 'Logo lomba', Icons.image_rounded),
        if (_isMember) const SheetOption('duplicate', 'Duplikat lomba', Icons.copy_all_rounded, subtitle: 'Untuk lomba yang diikuti lagi'),
        if (_isMember)
          const SheetOption('template', 'Simpan sebagai template tim', Icons.bookmark_add_rounded,
              subtitle: 'Struktur lomba ini bisa dipakai saat membuat lomba baru'),
        if (_isMember || role == 'tamu')
          SheetOption(
            'archive',
            _archived ? 'Pulihkan dari arsip' : 'Arsipkan lomba',
            _archived ? Icons.unarchive_rounded : Icons.inventory_2_rounded,
            subtitle: _archived ? null : 'Jadi baca-saja, bisa dipulihkan kapan saja',
          ),
        if (isLeader && !waitingSync)
          const SheetOption('trash', 'Hapus lomba', Icons.delete_outline_rounded,
              subtitle: 'Ke tempat sampah, terhapus permanen setelah 30 hari', danger: true),
      ],
    );
    if (choice == null || !context.mounted) return;
    switch (choice) {
      case 'summary':
        await shareLombaSummary(context, _cardId);
      case 'timeline':
        await openTimeline(context, cardId: _cardId, title: card['title'] as String?);
      case 'recap':
        await openLombaRecap(context, _cardId);
      case 'import':
        await Navigator.push<void>(
          context,
          MaterialPageRoute(builder: (_) => ImportGuidebookScreen(cardId: _cardId, teamId: _teamId)),
        );
      case 'logo':
        await logoFlow(context, hasLogo: card['logo_data'] != null, save: (data) => lombaExtras.setCardLogo(_cardId, data));
      case 'duplicate':
        final id = await duplicateLombaFlow(context, cardId: _cardId, title: card['title'] as String? ?? 'Lomba');
        if (id != null && context.mounted) await openCard(context, id);
      case 'template':
        final suggested = (card['title'] as String? ?? 'Template').replaceAll(RegExp(r'\s*\b(19|20)\d{2}\b'), '').trim();
        final name = await askText(
          context,
          title: 'Nama template',
          message: 'Tahapan, kategori, tugas, persyaratan, folder, dan tabel kriteria ikut tersimpan. '
              'Tanggal, orang, catatan, dan berkas tidak.',
          initial: suggested.isEmpty ? card['title'] as String? : suggested,
          confirm: 'Simpan template',
        );
        if (name != null && context.mounted) {
          await runAction(context, () => templateRepo.saveFromCard(_cardId, name),
              success: 'Template "$name" tersimpan. Pakai lewat + > Lomba baru.');
        }
      case 'calendar':
        await addToPhoneCalendarFlow(context, cardId: _cardId);
      case 'pdf':
        await openExportPdf(context, cardId: _cardId, canSave: _canWrite);
      case 'guidebook':
        await _openUrl(context, guidebook!);
      case 'invite_pembimbing':
        await inviteToCard(context, teamId: _teamId, cardId: _cardId, kind: 'pembimbing');
      case 'invite_tamu':
        await inviteToCard(context, teamId: _teamId, cardId: _cardId, kind: 'tamu');
      case 'rename':
        final title = await askText(context, title: 'Ganti nama lomba', initial: card['title'] as String?, confirm: 'Simpan');
        if (title != null && context.mounted) await runAction(context, () => cardRepo.rename(_cardId, title));
      case 'archive':
        final ok = await runAction(
          context,
          () => cardRepo.setArchived(_cardId, !_archived),
          success: _archived ? 'Lomba dipulihkan' : 'Lomba diarsipkan',
        );
        // Salinan berkas offline lomba yang diarsipkan dibersihkan.
        if (ok && !_archived) await offlineFiles.cleanUp();
      case 'trash':
        final moved = await moveToTrashFlow(context, cardId: _cardId, title: card['title'] as String? ?? 'lomba ini');
        if (moved && context.mounted) Navigator.maybePop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final pinned = asInt(card['pinned']) == 1;
    return DefaultTabController(
      length: 4,
      initialIndex: initialTab.clamp(0, 3),
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(hPage, 4, hPage, 0),
              child: Row(children: [
                CircleIconButton(
                  icon: Icons.arrow_back_rounded,
                  tooltip: 'Kembali',
                  onPressed: () => Navigator.maybePop(context),
                ),
                const Spacer(),
                CircleIconButton(
                  icon: pinned ? Icons.push_pin_rounded : Icons.push_pin_outlined,
                  tooltip: pinned ? 'Lepas pin dari Hari ini' : 'Pin ke Hari ini',
                  background: pinned ? Brand.lime : null,
                  foreground: pinned ? Brand.ink : null,
                  onPressed: () async {
                    final ok = await runAction(context, () => cardRepo.setPinned(_cardId, _teamId, !pinned));
                    if (ok && context.mounted) {
                      showMessage(context, pinned ? 'Dilepas dari Hari ini' : 'Di-pin ke Hari ini');
                    }
                  },
                ),
                const SizedBox(width: 8),
                CircleIconButton(icon: Icons.more_horiz_rounded, tooltip: 'Lainnya', onPressed: () => _more(context)),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(hPage, 14, hPage, 0),
              child: Row(children: [
                if (card['logo_data'] != null) ...[
                  Pressable(
                    onTap: _canWrite
                        ? () => logoFlow(context, hasLogo: true, save: (data) => lombaExtras.setCardLogo(_cardId, data))
                        : null,
                    semanticLabel: 'Logo lomba',
                    child: LogoBadge(data: card['logo_data'] as String?, size: 48, fallback: const SizedBox.shrink()),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: Text(card['title'] as String? ?? '', style: context.tt.displaySmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                ),
              ]),
            ),
            const SizedBox(height: 10),
            // Pintasan: aksi yang sering dipakai, selalu terlihat di semua tab.
            Builder(builder: (context) => _Shortcuts(
                  card: card,
                  role: role,
                  canWrite: _canWrite,
                  isMember: _isMember && !_archived,
                  onFiles: () => DefaultTabController.of(context).animateTo(cardTabFiles),
                )),
            if (_archived || role == 'pembimbing' || role == null || role == 'tamu' || waitingSync)
              Padding(
                padding: const EdgeInsets.fromLTRB(hPage, 12, hPage, 0),
                child: _RoleNote(
                  archived: _archived,
                  role: role,
                  waitingSync: waitingSync,
                  onRestore: _archived && (_isMember || role == 'tamu')
                      ? () => runAction(context, () => cardRepo.setArchived(_cardId, false), success: 'Lomba dipulihkan')
                      : null,
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(hPage, 14, hPage, 6),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(color: hc.card, borderRadius: BorderRadius.circular(99)),
                child: TabBar(
                  dividerColor: Colors.transparent,
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicator: BoxDecoration(color: hc.ink, borderRadius: BorderRadius.circular(99)),
                  labelColor: hc.paper,
                  unselectedLabelColor: hc.ink2,
                  labelStyle: context.tt.labelLarge,
                  unselectedLabelStyle: context.tt.labelLarge,
                  splashFactory: NoSplash.splashFactory,
                  overlayColor: WidgetStateProperty.all(Colors.transparent),
                  tabs: [
                    const Tab(height: 42, text: 'Ringkasan'),
                    Tab(
                      height: 42,
                      child: Live<Rows>(
                        stream: () => taskRepo.watchTasks(_cardId),
                        builder: (context, tasks) {
                          final open = tasks.where((t) => t['done_at'] == null).length;
                          return Text(open == 0 ? 'Tugas' : 'Tugas · $open');
                        },
                      ),
                    ),
                    const Tab(height: 42, text: 'Berkas'),
                    const Tab(height: 42, text: 'Catatan'),
                  ],
                ),
              ),
            ),
            Expanded(
              child: TabBarView(children: [
                _SummaryTab(
                  card: card,
                  readOnly: !_canWrite,
                  canManagePeople: _isMember && !_archived,
                  isMember: _isMember && !_archived,
                  isAdvisor: role == 'pembimbing' && !_archived,
                ),
                _TasksTab(
                  cardId: _cardId,
                  teamId: _teamId,
                  readOnly: !_canWrite,
                  currentStageId: card['current_stage_id'] as String?,
                  focusTaskId: focusTaskId,
                ),
                FilesBrowser(cardId: _cardId, teamId: _teamId, readOnly: !_canWrite, embedded: true),
                _NotesTab(
                  cardId: _cardId,
                  teamId: _teamId,
                  readOnly: _archived || role == null,
                  advisorMode: role == 'pembimbing',
                ),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Baris pintasan di bawah judul lomba (terlihat di semua tab).
class _Shortcuts extends StatelessWidget {
  const _Shortcuts({
    required this.card,
    required this.role,
    required this.canWrite,
    required this.isMember,
    required this.onFiles,
  });

  final Map<String, dynamic> card;
  final String? role;
  final bool canWrite;
  final bool isMember;
  final VoidCallback onFiles;

  String get _id => card['id'] as String;
  String get _teamId => card['team_id'] as String;

  Future<void> _invite(BuildContext context) async {
    final kind = await showOptionsSheet<String>(
      context,
      title: 'Undang ke lomba ini',
      options: const [
        SheetOption('pembimbing', 'Pembimbing', Icons.school_rounded,
            subtitle: 'Bisa membaca dan memberi masukan', tone: Tone.lavender),
        SheetOption('tamu', 'Tamu', Icons.person_add_alt_1_rounded,
            subtitle: 'Orang luar tim yang ikut lomba ini saja', tone: Tone.lavender),
      ],
    );
    if (kind != null && context.mounted) await inviteToCard(context, teamId: _teamId, cardId: _id, kind: kind);
  }

  @override
  Widget build(BuildContext context) {
    Widget chip(IconData icon, String label, VoidCallback onTap) =>
        PillButton(label: label, icon: icon, kind: PillKind.soft, onPressed: onTap);
    return PillRow(children: [
      chip(Icons.folder_rounded, 'Berkas', onFiles),
      if (canWrite) chip(Icons.auto_awesome_rounded, 'To-do AI', () => openTodoAi(context, _id)),
      chip(Icons.view_timeline_rounded, 'Jadwal', () => openTimeline(context, cardId: _id, title: card['title'] as String?)),
      if (role != null) chip(Icons.payments_rounded, 'Dana', () => openBudget(context, cardId: _id, canEdit: canWrite)),
      if (role != null)
        chip(Icons.picture_as_pdf_rounded, 'Ekspor PDF', () => openExportPdf(context, cardId: _id, canSave: canWrite)),
      if (isMember) chip(Icons.person_add_alt_1_rounded, 'Undang', () => _invite(context)),
      chip(Icons.event_available_rounded, 'Kalender HP', () => addToPhoneCalendarFlow(context, cardId: _id)),
      chip(Icons.send_rounded, 'Bagikan', () => shareLombaSummary(context, _id)),
    ]);
  }
}

class _RoleNote extends StatelessWidget {
  const _RoleNote({required this.archived, required this.role, this.waitingSync = false, this.onRestore});

  final bool archived;
  final String? role;
  final bool waitingSync;
  final VoidCallback? onRestore;

  @override
  Widget build(BuildContext context) {
    final (IconData icon, Tone tone, String text) = archived
        ? (Icons.inventory_2_rounded, Tone.neutral, 'Lomba ini diarsipkan dan hanya bisa dibaca.')
        : waitingSync
            ? (
                Icons.sync_problem_rounded,
                Tone.blue,
                role == null
                    ? 'Data tim lomba ini belum sampai di HP. Tunggu sinkron berhasil.'
                    : 'Data tim belum sampai di HP. Isian lomba ini tersimpan di HP dan terkirim setelah sinkron berhasil.',
              )
            : role == 'pembimbing'
                ? (Icons.school_rounded, Tone.lavender, 'Kamu pembimbing lomba ini: bisa membaca dan memberi masukan di Catatan.')
                : role == 'tamu'
                    ? (Icons.person_add_alt_1_rounded, Tone.lavender, 'Kamu tamu di lomba ini: bisa mengisi lomba ini saja.')
                    : (Icons.lock_clock_rounded, Tone.coral, 'Aksesmu ke lomba ini sudah tidak aktif.');
    final t = context.hc.tone(tone);
    return FlatCard(
      color: t.soft,
      radius: 20,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      onTap: waitingSync ? () => showSyncSheet(context) : null,
      child: Row(children: [
        Icon(icon, size: 20, color: t.ink),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: context.tt.bodyMedium?.copyWith(color: t.ink))),
        if (onRestore != null) PillButton(label: 'Pulihkan', kind: PillKind.primary, onPressed: onRestore),
      ]),
    );
  }
}

Future<void> _openUrl(BuildContext context, String url) async {
  final ok = await launchUrl(Uri.parse(normalizeUrl(url)), mode: LaunchMode.externalApplication);
  if (!ok && context.mounted) showMessage(context, 'Link tidak bisa dibuka');
}

/// Membuat undangan sekali pakai untuk satu card lalu menampilkan tokennya.
Future<void> inviteToCard(BuildContext context, {required String teamId, required String cardId, required String kind}) async {
  String? token;
  final ok = await runAction(
    context,
    () async => token = await cardRepo.createCardInvite(teamId: teamId, cardId: cardId, kind: kind),
  );
  if (!ok || token == null || !context.mounted) return;
  final who = kind == 'pembimbing' ? 'pembimbing' : 'tamu';
  await showHihuSheet<void>(
    context,
    builder: (sheetContext) {
      final hc = sheetContext.hc;
      Widget step(int n, String text) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                width: 26,
                height: 26,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: hc.ink, shape: BoxShape.circle),
                child: Text('$n', style: sheetContext.tt.labelMedium?.copyWith(color: hc.paper)),
              ),
              const SizedBox(width: 12),
              Expanded(child: Padding(padding: const EdgeInsets.only(top: 3), child: Text(text, style: sheetContext.tt.bodyMedium))),
            ]),
          );
      return SheetBody(
        title: 'Undangan $who siap',
        children: [
          FlatCard(
            color: hc.anchor,
            padding: const EdgeInsets.all(16),
            child: SelectableText(
              token!,
              style: sheetContext.tt.bodyMedium?.copyWith(color: Brand.lime, letterSpacing: 0.5, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 16),
          step(1, 'Kirim undangan ini ke $who lewat WA.'),
          step(2, 'Dia memasang Ngambisyuk dan masuk dengan Gmail-nya.'),
          step(3, 'Dia membuka link-nya, atau menempel token di tombol + > Gabung. Berlaku 7 hari, untuk satu orang.'),
        ],
        actions: [
          PillButton(
            label: 'Kirim lewat WA',
            icon: Icons.send_rounded,
            kind: PillKind.accent,
            large: true,
            expand: true,
            onPressed: () async {
              final ok = await shareToWhatsApp(inviteMessage(what: 'sebagai $who lomba', codeOrToken: token!));
              if (sheetContext.mounted) Navigator.pop(sheetContext);
              if (!ok && context.mounted) showMessage(context, 'WhatsApp tidak bisa dibuka');
            },
          ),
          PillButton(
            label: 'Salin undangan',
            icon: Icons.content_copy_rounded,
            kind: PillKind.soft,
            expand: true,
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: inviteMessage(what: 'sebagai $who lomba', codeOrToken: token!)));
              if (sheetContext.mounted) Navigator.pop(sheetContext);
              if (context.mounted) showMessage(context, 'Undangan disalin');
            },
          ),
        ],
      );
    },
  );
}

// ---------------------------------------------------------------------------
// Ringkasan
// ---------------------------------------------------------------------------

class _SummaryTab extends StatelessWidget {
  const _SummaryTab({
    required this.card,
    required this.readOnly,
    required this.canManagePeople,
    required this.isMember,
    required this.isAdvisor,
  });

  final Map<String, dynamic> card;
  final bool readOnly;
  final bool canManagePeople;

  /// Anggota tim (ajakan ketemu khusus anggota).
  final bool isMember;

  /// Pembimbing lomba ini (bisa menjawab permintaan review).
  final bool isAdvisor;

  String get _cardId => card['id'] as String;

  Future<void> _editField(BuildContext context, String column, String title, String hint) async {
    final value = await askText(
      context,
      title: title,
      hint: hint,
      initial: card[column] as String?,
      maxLines: column == 'guidebook_url' ? 1 : 5,
      capitalization: column == 'guidebook_url' ? TextCapitalization.none : TextCapitalization.sentences,
      keyboardType: column == 'guidebook_url' ? TextInputType.url : null,
    );
    if (value == null || !context.mounted) return;
    final clean = column == 'guidebook_url' ? normalizeUrl(value) : value;
    await runAction(context, () => cardRepo.updateFields(_cardId, {column: clean}));
  }

  Future<void> _changeStatus(BuildContext context, String status) async {
    if (status != 'selesai') {
      await runAction(context, () => cardRepo.setStatus(_cardId, status));
      return;
    }
    final result = await showOptionsSheet<String>(
      context,
      title: 'Bagaimana hasilnya?',
      message: 'Hasil ini masuk ke riwayat prestasi tim.',
      options: [
        for (final e in cardResultLabels.entries)
          SheetOption(e.key, e.value, resultVisual(e.key).icon, tone: resultVisual(e.key).tone),
      ],
    );
    if (result == null || !context.mounted) return;
    int? rank;
    if (result == 'juara') {
      final pick = await showOptionsSheet<String>(
        context,
        title: 'Juara berapa?',
        options: const [
          SheetOption('1', 'Juara 1', Icons.emoji_events_rounded, tone: Tone.lime),
          SheetOption('2', 'Juara 2', Icons.emoji_events_rounded, tone: Tone.blue),
          SheetOption('3', 'Juara 3', Icons.emoji_events_rounded, tone: Tone.lavender),
          SheetOption('lain', 'Peringkat lain', Icons.military_tech_rounded),
        ],
      );
      if (pick == null || !context.mounted) return;
      if (pick == 'lain') {
        final text = await askText(context, title: 'Peringkat berapa?', hint: 'Angka, mis. 4', keyboardType: TextInputType.number);
        if (!context.mounted) return;
        rank = int.tryParse((text ?? '').replaceAll(RegExp(r'[^0-9]'), ''));
      } else {
        rank = int.tryParse(pick);
      }
    }
    final ok = await runAction(context, () => cardRepo.setStatus(_cardId, 'selesai', result: result, rank: rank));
    if (!ok || !context.mounted) return;
    // Akhir yang berkesan (Peak-End Rule), juga saat tidak lolos.
    switch (result) {
      case 'juara':
        await showCelebration(context,
            title: rank == null ? 'Juara!' : 'Juara $rank!',
            message: 'Tercatat di prestasi tim. Bangga!',
            group: [(Cast.heksa, Pose.senang), (Cast.koko, Pose.juara), (Cast.semi, Pose.senang)]);
      case 'finalis':
        await showCelebration(context,
            title: 'Finalis!',
            message: 'Langkah besar. Tercatat di prestasi tim.',
            group: [(Cast.semi, Pose.senang), (Cast.koko, Pose.senang)]);
      case 'tidak_lolos':
        showMessage(context, 'Tercatat. Tulis pelajarannya di Catatan supaya lomba berikutnya lebih kuat.');
      default:
        showMessage(context, 'Lomba ditandai selesai.');
    }
  }

  Future<void> _addStage(BuildContext context) async {
    final title = await askText(context, title: 'Tahap baru', hint: 'Mis. Pengumpulan abstrak', confirm: 'Lanjut');
    if (title == null || !context.mounted) return;
    final when = await pickStageSchedule(context, title: title);
    if (!context.mounted) return;
    await runAction(
      context,
      () => taskRepo.addStage(
        cardId: _cardId,
        teamId: card['team_id'] as String,
        title: title,
        dueAt: when?.$2,
        startsAt: when?.$1,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final status = card['status'] as String? ?? 'diincar';
    return AppearScope(
      child: Live<Rows>(
        stream: () => taskRepo.watchStages(_cardId),
        builder: (context, stages) => Live<Rows>(
          stream: () => taskRepo.watchTasks(_cardId),
          builder: (context, tasks) {
            final progress = computeProgress(
              stages: stages,
              tasks: tasks,
              currentStageId: card['current_stage_id'] as String?,
            );
            final kind = kindVisual(card['kind'] as String?);
            return ListView(
              padding: const EdgeInsets.fromLTRB(hPage, 10, hPage, 40),
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Wrap(spacing: 6, runSpacing: 6, children: [
                    Tag(cardKindLabels[card['kind']] ?? 'Lomba', tone: kind.tone, icon: kind.icon),
                    Tag(cardStatusLabels[status] ?? '', tone: statusVisual(status).tone, icon: statusVisual(status).icon),
                    if (card['team_name'] != null)
                      Tag(card['team_name'] as String,
                          leading: TeamAvatar(name: card['team_name'] as String?, logo: card['team_logo'] as String?, size: 18, radius: 9)),
                  ]),
                ),
                Appear(
                  index: 0,
                  child: _ProgressHero(card: card, progress: progress, tasks: tasks, readOnly: readOnly),
                ),
                _CurrentStageCard(card: card, stages: stages, tasks: tasks, readOnly: readOnly),
                _ReadinessCard(
                  cardId: _cardId,
                  teamId: card['team_id'] as String,
                  lomba: card['title'] as String? ?? 'Lomba',
                  readOnly: readOnly,
                ),
                if (status == 'selesai') ...[
                  const SizedBox(height: 12),
                  FlatCard(
                    color: context.hc.anchor,
                    padding: const EdgeInsets.all(16),
                    onTap: () => openLombaRecap(context, _cardId),
                    child: Row(children: [
                      const IconTile(Icons.auto_awesome_rounded, tone: Tone.lime, size: 44, strong: true),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Recap lomba ini', style: context.tt.titleMedium?.copyWith(color: context.hc.onAnchor)),
                          Text('Putar animasi perjalanan tim, lalu bagikan.',
                              style: context.tt.bodySmall?.copyWith(color: context.hc.onAnchorMuted)),
                        ]),
                      ),
                      Icon(Icons.play_circle_fill_rounded, color: Brand.lime, size: 36),
                    ]),
                  ),
                ],
                SectionTitle(
                  'Timeline',
                  count: stages.isEmpty ? null : stages.length,
                  action: readOnly ? 'Gantt' : '+ Tahap',
                  onAction: readOnly
                      ? () => openTimeline(context, cardId: _cardId, title: card['title'] as String?)
                      : () => _addStage(context),
                ),
                if (stages.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: PillButton(
                        label: 'Lihat Gantt dan kalender',
                        icon: Icons.view_timeline_rounded,
                        kind: PillKind.soft,
                        onPressed: () => openTimeline(context, cardId: _cardId, title: card['title'] as String?),
                      ),
                    ),
                  ),
                Appear(
                  index: 3,
                  child: stages.isEmpty
                      ? const EmptyState(
                          compact: true,
                          pose: Pose.mikir,
                          who: Cast.koko,
                          title: 'Belum ada tahap',
                          message: 'Tambahkan tahap dari guidebook lomba, lengkap dengan deadline-nya.',
                        )
                      : FlatCard(
                          padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
                          child: Column(children: [
                            for (var i = 0; i < stages.length; i++)
                              _StageRow(
                                stage: stages[i],
                                cardTitle: card['title'] as String? ?? 'Lomba',
                                first: i == 0,
                                last: i == stages.length - 1,
                                current: stages[i]['id'] == progress.stageId,
                                readOnly: readOnly,
                              ),
                          ]),
                        ),
                ),
                const SectionTitle('Status'),
                Appear(
                  index: 1,
                  child: _StatusStepper(
                    status: status,
                    onChange: readOnly ? null : (s) => _changeStatus(context, s),
                  ),
                ),
                const SectionTitle('Detail lomba'),
                Appear(
                  index: 2,
                  child: FlatCard(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    child: Column(children: [
                      _FieldRow(card: card, column: 'target', label: 'Target', hint: 'Mis. lolos final, juara 1',
                          icon: Icons.flag_rounded, tone: Tone.lime, onEdit: readOnly ? null : _editField),
                      _FieldRow(card: card, column: 'main_idea', label: 'Ide atau judul utama', hint: 'Satu kalimat',
                          icon: Icons.lightbulb_rounded, tone: Tone.lavender, onEdit: readOnly ? null : _editField),
                      _FieldRow(card: card, column: 'criteria', label: 'Catatan kriteria', hint: 'Hal penting dari juri',
                          icon: Icons.checklist_rounded, tone: Tone.blue, onEdit: readOnly ? null : _editField),
                      _FieldRow(card: card, column: 'organizer', label: 'Penyelenggara', hint: 'Mis. BEM Universitas X',
                          icon: Icons.apartment_rounded, tone: Tone.neutral, onEdit: readOnly ? null : _editField),
                      _FieldRow(card: card, column: 'guidebook_url', label: 'Link guidebook', hint: 'Tempel link PDF/Drive',
                          icon: Icons.link_rounded, tone: Tone.coral, onEdit: readOnly ? null : _editField, last: true),
                    ]),
                  ),
                ),
                ObjectiveTables(card: card, canEdit: !readOnly),
                _ReviewSection(cardId: _cardId, teamId: card['team_id'] as String, isAdvisor: isAdvisor),
                if (isMember) PollsSection(cardId: _cardId, teamId: card['team_id'] as String, canEdit: true),
                _PeopleSection(cardId: _cardId, teamId: card['team_id'] as String, canManage: canManagePeople),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Fokus tahap aktif: goal, kriteria penilaian khusus tahap, dan berkas
/// wajibnya. Tahap aktif dipilih otomatis dari tanggal, bisa diganti manual.
class _CurrentStageCard extends StatelessWidget {
  const _CurrentStageCard({required this.card, required this.stages, required this.tasks, required this.readOnly});

  final Map<String, dynamic> card;
  final Rows stages;
  final Rows tasks;
  final bool readOnly;

  String get _cardId => card['id'] as String;

  Future<void> _choose(BuildContext context, CurrentStage pick) async {
    final choice = await showOptionsSheet<String>(
      context,
      title: 'Tahap aktif',
      message: 'Tahap aktif menentukan fokus To-do, kartu Tahap sekarang di Hari ini, dan cek kesiapan.',
      options: [
        SheetOption('', 'Otomatis dari tanggal', Icons.auto_mode_rounded,
            subtitle: pick.manual ? null : 'Sedang dipakai', tone: Tone.blue),
        for (final s in orderStages(stages))
          SheetOption(
            s['id'] as String,
            s['title'] as String? ?? 'Tahap',
            Icons.flag_rounded,
            subtitle: stageStateLabels[stageState(s)],
            tone: s['id'] == pick.id ? Tone.lime : Tone.neutral,
          ),
      ],
    );
    if (choice == null || !context.mounted) return;
    await runAction(context, () => taskRepo.setCurrentStage(_cardId, choice.isEmpty ? null : choice));
  }

  Future<void> _editGoal(BuildContext context, Map<String, dynamic> stage) async {
    final value = await askText(
      context,
      title: 'Goal tahap ${stage['title'] ?? ''}',
      message: 'Target tim untuk tahap ini, mis. "Abstrak lolos 50 besar" atau "Slide final siap H-2".',
      initial: stage['goal'] as String?,
      maxLines: 3,
    );
    if (value != null && context.mounted) {
      await runAction(context, () => taskRepo.setStageGoal(stage['id'] as String, value));
    }
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final pick = pickCurrentStage(stages, manualId: card['current_stage_id'] as String?);
    final stage = pick.stage;
    if (stage == null) return const SizedBox.shrink();
    final id = stage['id'] as String;
    final goal = (stage['goal'] as String? ?? '').trim();
    final due = parseTime(stage['due_at']);
    final reqs = tasks.where((t) => t['stage_id'] == id && asInt(t['requires_attachment']) == 1).toList();
    final attached = reqs.where((t) => t['done_at'] != null).length;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SectionTitle(
        'Tahap sekarang',
        action: readOnly || stages.length < 2 ? null : 'Ganti',
        onAction: readOnly || stages.length < 2 ? null : () => _choose(context, pick),
      ),
      FlatCard(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Wrap(spacing: 6, runSpacing: 6, children: [
            Tag(pick.manual ? 'Dipilih manual' : 'Otomatis dari tanggal', icon: pick.manual ? Icons.push_pin_rounded : Icons.auto_mode_rounded),
            if (pick.waiting) const Tag('Menunggu hasil', tone: Tone.coral, strong: true),
            if (due != null && !pick.waiting) Tag('${formatPeriod(parseTime(stage['starts_at']), due)} · ${relativeDays(due)}', tone: dueTone(due)),
          ]),
          const SizedBox(height: 10),
          Text(stage['title'] as String? ?? 'Tahap', style: context.tt.titleLarge),
          if (pick.waiting)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text('Deadline sudah lewat. Tandai lolos atau gugur di Timeline begitu hasilnya diumumkan.',
                  style: context.tt.bodySmall?.copyWith(color: hc.ink2)),
            ),
          const SizedBox(height: 12),
          Pressable(
            onTap: readOnly ? null : () => _editGoal(context, stage),
            semanticLabel: 'Goal tahap',
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: hc.tone(Tone.lime).soft, borderRadius: BorderRadius.circular(16)),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.flag_rounded, size: 20, color: hc.tone(Tone.lime).ink),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Goal tahap ini', style: context.tt.labelMedium?.copyWith(color: hc.tone(Tone.lime).ink)),
                    const SizedBox(height: 2),
                    Text(
                      goal.isNotEmpty ? goal : (readOnly ? 'Belum diisi' : 'Ketuk untuk menulis target tim di tahap ini'),
                      style: context.tt.bodyMedium?.copyWith(color: goal.isNotEmpty ? hc.ink : hc.ink3),
                    ),
                  ]),
                ),
                if (!readOnly) Icon(Icons.edit_rounded, size: 18, color: hc.tone(Tone.lime).ink),
              ]),
            ),
          ),
          const SizedBox(height: 14),
          Text('Kriteria penilaian tahap ini', style: context.tt.titleSmall),
          const SizedBox(height: 6),
          CriteriaTable(
            title: 'Kriteria penilaian tahap ini',
            raw: stage['criteria_table'] as String?,
            canEdit: !readOnly,
            withTitle: false,
            emptyText: 'Tahap ini dinilai dengan kriteria berbeda? Tambahkan di sini supaya tidak tercampur dengan tahap lain.',
            onSave: (rows) => taskRepo.setStageCriteria(id, rows),
          ),
          if (reqs.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text('Berkas wajib tahap ini · $attached/${reqs.length} terlampir', style: context.tt.titleSmall),
            const SizedBox(height: 6),
            for (final t in reqs)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(children: [
                  Icon(
                    t['done_at'] != null ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                    size: 18,
                    color: t['done_at'] != null ? hc.tone(Tone.lime).strong : hc.ink3,
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: Text(t['title'] as String? ?? '', style: context.tt.bodyMedium)),
                  if (t['done_at'] == null && !readOnly)
                    TextButton(
                      onPressed: () => attachFlow(
                        context,
                        cardId: _cardId,
                        teamId: card['team_id'] as String,
                        taskId: t['id'] as String,
                        title: t['title'] as String? ?? '',
                      ),
                      child: const Text('Lampirkan'),
                    ),
                ]),
              ),
          ],
        ]),
      ),
    ]);
  }
}

/// Pilih deadline (dianggap akhir hari, 23.59 waktu HP).
Future<DateTime?> pickDeadline(BuildContext context, {String? help, DateTime? initial}) async {
  final now = DateTime.now();
  final first = now.subtract(const Duration(days: 365));
  final last = now.add(const Duration(days: 730));
  var start = initial ?? now;
  if (start.isBefore(first)) start = first;
  if (start.isAfter(last)) start = last;
  final date = await showDatePicker(
    context: context,
    helpText: help ?? 'Pilih deadline',
    initialDate: start,
    firstDate: first,
    lastDate: last,
  );
  return date == null ? null : DateTime(date.year, date.month, date.day, 23, 59);
}

/// Jadwal tahap: satu tanggal (deadline) atau periode beberapa hari
/// (mis. pendaftaran 7–14 Sep). Hasil (mulai, deadline); mulai null = satu tanggal.
/// Null jika dibatalkan.
Future<(DateTime?, DateTime)?> pickStageSchedule(
  BuildContext context, {
  required String title,
  DateTime? start,
  DateTime? due,
}) async {
  final mode = await showOptionsSheet<String>(
    context,
    title: title,
    message: 'Tahap ini satu tanggal atau berlangsung beberapa hari?',
    options: const [
      SheetOption('range', 'Periode beberapa hari', Icons.date_range_rounded,
          subtitle: 'Mis. pendaftaran 7–14 Sep. Tampil sebagai batang panjang.', tone: Tone.lime),
      SheetOption('due', 'Satu tanggal', Icons.event_rounded, subtitle: 'Mis. deadline pengumpulan abstrak', tone: Tone.blue),
    ],
  );
  if (mode == null || !context.mounted) return null;
  if (mode == 'due') {
    final picked = await pickDeadline(context, help: 'Deadline "$title"', initial: due);
    return picked == null ? null : (null, picked);
  }
  final now = DateTime.now();
  final first = DateTime(now.year - 1, now.month, now.day);
  final last = DateTime(now.year + 2, now.month, now.day);
  DateTimeRange? initial;
  if (due != null && !due.isBefore(first) && !due.isAfter(last)) {
    final s = start != null && !start.isBefore(first) && !start.isAfter(due) ? start : due;
    initial = DateTimeRange(start: DateTime(s.year, s.month, s.day), end: DateTime(due.year, due.month, due.day));
  }
  final range = await showDateRangePicker(
    context: context,
    firstDate: first,
    lastDate: last,
    initialDateRange: initial,
    helpText: 'Periode "$title"',
    saveText: 'Simpan',
    fieldStartLabelText: 'Mulai',
    fieldEndLabelText: 'Selesai',
  );
  if (range == null) return null;
  final s = DateTime(range.start.year, range.start.month, range.start.day);
  final keepTime = due != null && due.year == range.end.year && due.month == range.end.month && due.day == range.end.day;
  final e = keepTime ? due : DateTime(range.end.year, range.end.month, range.end.day, 23, 59);
  final sameDay = s.year == e.year && s.month == e.month && s.day == e.day;
  return (sameDay ? null : s, e);
}

/// Kartu jangkar: tahap sekarang, hitung mundur besar, progres bersegmen,
/// dan tanda bahaya hanya jika ada (Selective Attention).
class _ProgressHero extends StatelessWidget {
  const _ProgressHero({required this.card, required this.progress, required this.tasks, required this.readOnly});

  final Map<String, dynamic> card;
  final CardProgress progress;
  final Rows tasks;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final total = tasks.length;
    final done = tasks.where((t) => t['done_at'] != null).length;
    final finished = card['status'] == 'selesai' && card['result'] != null;
    final due = progress.stageDue;

    if (finished) {
      final result = card['result'] as String?;
      final pose = result == 'juara' ? Pose.juara : (result == 'finalis' ? Pose.senang : Pose.baca);
      return _AnchorBox(
        pose: pose,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Hasil lomba', style: context.tt.labelLarge?.copyWith(color: hc.onAnchorMuted)),
          const SizedBox(height: 4),
          Text(resultText(result, card['result_rank']), style: context.tt.displayMedium?.copyWith(color: Brand.lime)),
          const SizedBox(height: 6),
          Text(
            result == 'juara' || result == 'finalis'
                ? 'Tercatat di prestasi tim.'
                : 'Pelajarannya bisa dicatat di tab Catatan.',
            style: context.tt.bodyMedium?.copyWith(color: hc.onAnchorMuted),
          ),
        ]),
      );
    }

    final pose = poseFor(
      overdue: progress.overdueCount,
      due: due,
      done: done,
      total: total,
      hasStage: progress.stageTitle != null,
    );
    return _AnchorBox(
      pose: pose,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Tahap sekarang', style: context.tt.labelLarge?.copyWith(color: hc.onAnchorMuted)),
        const SizedBox(height: 4),
        Text(
          progress.stageTitle ?? 'Belum ada tahap aktif',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: context.tt.titleLarge?.copyWith(color: hc.onAnchor),
        ),
        const SizedBox(height: 10),
        if (due != null)
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(countdownParts(due).$1, style: context.tt.displayMedium?.copyWith(color: due.isBefore(DateTime.now()) ? hc.tone(Tone.coral).strong : Brand.lime, height: 1)),
            const SizedBox(width: 8),
            Padding(
              padding: const EdgeInsets.only(bottom: 3),
              child: Text(
                '${countdownParts(due).$2}  ·  ${formatDate(due)}',
                style: context.tt.labelMedium?.copyWith(color: hc.onAnchorMuted),
              ),
            ),
          ])
        else if (progress.stageId != null && !readOnly)
          PillButton(
            label: 'Atur deadline tahap ini',
            icon: Icons.event_rounded,
            kind: PillKind.onAnchor,
            onPressed: () async {
              final picked = await pickDeadline(context, help: 'Deadline "${progress.stageTitle}"');
              if (picked != null && context.mounted) {
                await runAction(context, () => taskRepo.setStageDue(progress.stageId!, picked));
              }
            },
          ),
        const SizedBox(height: 16),
        ProgressSegments(done: done, total: total, fill: Brand.lime, track: hc.onAnchor.withValues(alpha: 0.16)),
        const SizedBox(height: 8),
        Text(progressLine(done, total), style: context.tt.labelMedium?.copyWith(color: hc.onAnchorMuted)),
        if (progress.hasWarnings) ...[
          const SizedBox(height: 12),
          Wrap(spacing: 6, runSpacing: 6, children: [
            if (progress.overdueCount > 0)
              Tag('${progress.overdueCount} lewat tenggat', tone: Tone.coral, icon: Icons.warning_rounded, strong: true),
            if (progress.missingRequirements > 0)
              Tag('${progress.missingRequirements} persyaratan belum dilampiri', tone: Tone.lavender, icon: Icons.attach_file_rounded, strong: true),
          ]),
        ],
      ]),
    );
  }
}

class _AnchorBox extends StatelessWidget {
  const _AnchorBox({required this.child, required this.pose});

  final Widget child;
  final Pose pose;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(hRadius),
      child: Container(
        color: context.hc.anchor,
        child: Stack(children: [
          Padding(padding: const EdgeInsets.fromLTRB(20, 20, 20, 20), child: child),
          Positioned(right: -18, top: -6, child: Mascot(pose, who: Cast.koko, size: 104, onDark: true)),
        ]),
      ),
    );
  }
}

/// Status sebagai langkah yang tersambung garis (Law of Uniform Connectedness):
/// posisi sekarang dan arah selanjutnya terlihat sekaligus.
class _StatusStepper extends StatelessWidget {
  const _StatusStepper({required this.status, required this.onChange});

  final String status;
  final ValueChanged<String>? onChange;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final keys = cardStatusLabels.keys.toList();
    final found = keys.indexOf(status);
    final current = found < 0 ? 0 : found;
    return FlatCard(
      padding: const EdgeInsets.fromLTRB(6, 16, 6, 14),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        for (var i = 0; i < keys.length; i++)
          Expanded(
            child: Pressable(
              onTap: onChange == null || i == current ? null : () => onChange!(keys[i]),
              semanticLabel: 'Ubah status ke ${cardStatusLabels[keys[i]]}',
              child: Column(children: [
                Row(children: [
                  Expanded(child: Container(height: 3, color: i == 0 ? Colors.transparent : (i <= current ? Brand.lime : hc.line))),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: i < current ? Brand.lime : (i == current ? hc.ink : hc.card),
                      shape: BoxShape.circle,
                      border: Border.all(color: i <= current ? Colors.transparent : hc.line, width: 2),
                    ),
                    child: i < current
                        ? const Icon(Icons.check_rounded, size: 18, color: Brand.ink)
                        : i == current
                            ? Icon(statusVisual(keys[i]).icon, size: 16, color: hc.paper)
                            : null,
                  ),
                  Expanded(
                    child: Container(
                      height: 3,
                      color: i == keys.length - 1 ? Colors.transparent : (i < current ? Brand.lime : hc.line),
                    ),
                  ),
                ]),
                const SizedBox(height: 8),
                Text(
                  cardStatusLabels[keys[i]] ?? '',
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  style: context.tt.labelMedium?.copyWith(
                    color: i == current ? hc.ink : hc.ink3,
                    fontWeight: i == current ? FontWeight.w800 : FontWeight.w600,
                  ),
                ),
              ]),
            ),
          ),
      ]),
    );
  }
}

typedef _EditField = Future<void> Function(BuildContext context, String column, String title, String hint);

class _FieldRow extends StatelessWidget {
  const _FieldRow({
    required this.card,
    required this.column,
    required this.label,
    required this.hint,
    required this.icon,
    required this.tone,
    required this.onEdit,
    this.last = false,
  });

  final Map<String, dynamic> card;
  final String column;
  final String label;
  final String hint;
  final IconData icon;
  final Tone tone;
  final _EditField? onEdit;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final value = (card[column] as String?)?.trim() ?? '';
    final empty = value.isEmpty;
    final isLink = column == 'guidebook_url' && !empty;
    return Column(children: [
      Pressable(
        onTap: onEdit == null ? (isLink ? () => _openUrl(context, value) : null) : () => onEdit!(context, column, label, hint),
        scale: 0.985,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            IconTile(icon, tone: tone, size: 36),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(label, style: context.tt.labelMedium?.copyWith(color: hc.ink3)),
                const SizedBox(height: 2),
                Text(
                  empty ? (onEdit == null ? '-' : hint) : value,
                  maxLines: column == 'guidebook_url' ? 1 : 4,
                  overflow: TextOverflow.ellipsis,
                  style: context.tt.bodyLarge?.copyWith(
                    color: empty ? hc.ink3 : (isLink ? hc.tone(Tone.blue).ink : hc.ink),
                    fontStyle: empty ? FontStyle.italic : null,
                  ),
                ),
              ]),
            ),
            if (isLink)
              CircleIconButton(
                icon: Icons.open_in_new_rounded,
                tooltip: 'Buka guidebook',
                size: 40,
                background: hc.muted,
                onPressed: () => _openUrl(context, value),
              )
            else if (onEdit != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Icon(empty ? Icons.add_rounded : Icons.edit_rounded, size: 18, color: hc.ink3),
              ),
          ]),
        ),
      ),
      if (!last) Divider(height: 1, indent: 48, color: hc.line),
    ]);
  }
}

class _StageRow extends StatelessWidget {
  const _StageRow({
    required this.stage,
    required this.cardTitle,
    required this.first,
    required this.last,
    required this.current,
    required this.readOnly,
  });

  final Map<String, dynamic> stage;
  final String cardTitle;
  final bool first;
  final bool last;
  final bool current;
  final bool readOnly;

  Future<void> _actions(BuildContext context) async {
    final id = stage['id'] as String;
    final cardId = stage['card_id'] as String;
    final title = stage['title'] as String? ?? 'Tahap';
    final due = parseTime(stage['due_at']);
    final outcome = stage['outcome'] as String?;
    final choice = await showOptionsSheet<String>(
      context,
      title: title,
      message: due == null ? 'Belum bertanggal' : '${formatPeriod(parseTime(stage['starts_at']), due)} · ${relativeDays(due)}',
      options: [
        SheetOption('date', due == null ? 'Atur tanggal' : 'Ubah tanggal', Icons.date_range_rounded,
            subtitle: 'Satu tanggal atau periode (mis. 7–14 Sep)', tone: Tone.blue),
        if (!current) const SheetOption('active', 'Jadikan tahap aktif', Icons.my_location_rounded,
            subtitle: 'Fokus To-do dan kartu Hari ini pindah ke tahap ini', tone: Tone.lime),
        const SheetOption('goal', 'Atur goal tahap', Icons.flag_rounded, subtitle: 'Target tim untuk tahap ini'),
        if (outcome != 'lolos') const SheetOption('lolos', 'Tandai lolos', Icons.check_circle_rounded, tone: Tone.lime),
        if (outcome != 'gugur') const SheetOption('gugur', 'Tandai gugur', Icons.cancel_rounded, tone: Tone.coral),
        if (outcome != null) const SheetOption('reset', 'Belum ada hasil', Icons.radio_button_unchecked_rounded),
        if (due != null && due.isAfter(DateTime.now()))
          const SheetOption('calendar', 'Tambah ke kalender', Icons.event_available_rounded, tone: Tone.lavender),
        if (due != null && canSetAlarmFor(due))
          const SheetOption('alarm', 'Pasang alarm', Icons.alarm_rounded,
              subtitle: 'Satu jam sebelum deadline', tone: Tone.lavender),
        const SheetOption('rename', 'Ganti nama tahap', Icons.edit_rounded),
        if (!first) const SheetOption('up', 'Naikkan', Icons.arrow_upward_rounded),
        if (!last) const SheetOption('down', 'Turunkan', Icons.arrow_downward_rounded),
        const SheetOption('delete', 'Hapus tahap', Icons.delete_outline_rounded,
            subtitle: 'Tugasnya tetap ada', danger: true),
      ],
    );
    if (choice == null || !context.mounted) return;
    switch (choice) {
      case 'date':
        final picked = await pickStageSchedule(context, title: title, start: parseTime(stage['starts_at']), due: due);
        if (picked != null && context.mounted) {
          final ok = await runAction(context, () => taskRepo.setStageSchedule(id, picked.$1, picked.$2));
          if (ok && context.mounted) await askReminderPermissionOnce(context);
        }
      case 'active':
        await runAction(context, () => taskRepo.setCurrentStage(cardId, id), success: '"$title" jadi tahap aktif');
      case 'goal':
        final goal = await askText(context, title: 'Goal tahap $title', initial: stage['goal'] as String?, maxLines: 3);
        if (goal != null && context.mounted) await runAction(context, () => taskRepo.setStageGoal(id, goal));
      case 'calendar':
        await runAction(context, () => addToCalendar(title: '$title · $cardTitle', start: due!, details: 'Deadline tahap lomba'));
      case 'alarm':
        await runAction(context, () => setAlarmBefore(due!, 'Deadline: $title'));
      case 'rename':
        final name = await askText(context, title: 'Ganti nama tahap', initial: title, confirm: 'Simpan');
        if (name != null && context.mounted) await runAction(context, () => taskRepo.renameStage(id, name));
      case 'up':
        await runAction(context, () => taskRepo.moveStage(cardId, id, -1));
      case 'down':
        await runAction(context, () => taskRepo.moveStage(cardId, id, 1));
      case 'delete':
        final ok = await confirmDialog(context,
            title: 'Hapus tahap "$title"?', message: 'Tugas yang terhubung tetap ada.', confirm: 'Hapus tahap');
        if (ok && context.mounted) await runAction(context, () => taskRepo.deleteStage(id), success: 'Tahap dihapus');
      case 'lolos':
        final ok = await runAction(context, () => taskRepo.setStageOutcome(id, 'lolos'));
        if (ok && context.mounted) {
          HapticFeedback.mediumImpact();
          showMessage(context, 'Lolos! Lanjut ke tahap berikutnya.');
        }
      case 'gugur':
        await runAction(context, () => taskRepo.setStageOutcome(id, 'gugur'),
            success: 'Tercatat. Jangan lupa tandai hasil akhir lomba ini.');
      case 'reset':
        await runAction(context, () => taskRepo.setStageOutcome(id, null));
    }
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final due = parseTime(stage['due_at']);
    final outcome = stage['outcome'] as String?;
    final Color dotColor;
    final Widget? dotIcon;
    if (outcome == 'lolos') {
      dotColor = Brand.lime;
      dotIcon = const Icon(Icons.check_rounded, size: 14, color: Brand.ink);
    } else if (outcome == 'gugur') {
      dotColor = hc.tone(Tone.coral).strong;
      dotIcon = const Icon(Icons.close_rounded, size: 14, color: Brand.ink);
    } else if (current) {
      dotColor = Brand.blue;
      dotIcon = null;
    } else {
      dotColor = hc.muted;
      dotIcon = null;
    }
    return Pressable(
      onTap: readOnly ? null : () => _actions(context),
      scale: 0.985,
      child: IntrinsicHeight(
        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SizedBox(
            width: 24,
            child: Column(children: [
              Container(width: 2, height: 4, color: first ? Colors.transparent : hc.line),
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                  border: current ? Border.all(color: hc.tone(Tone.blue).soft, width: 4) : null,
                ),
                child: dotIcon,
              ),
              Expanded(child: Container(width: 2, color: last ? Colors.transparent : hc.line)),
            ]),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 3, bottom: 16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                  stage['title'] as String? ?? '',
                  style: context.tt.titleSmall?.copyWith(color: outcome == null || current ? hc.ink : hc.ink2),
                ),
                if ((stage['goal'] as String? ?? '').trim().isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text('Goal: ${(stage['goal'] as String).trim()}',
                        maxLines: 2, overflow: TextOverflow.ellipsis, style: context.tt.bodySmall?.copyWith(color: hc.ink2)),
                  ),
                const SizedBox(height: 6),
                Wrap(spacing: 6, runSpacing: 6, children: [
                  if (due != null)
                    Tag('${formatPeriod(parseTime(stage['starts_at']), due)} · ${relativeDays(due)}',
                        tone: outcome == null ? dueTone(due) : Tone.neutral)
                  else if (!readOnly)
                    const Tag('Atur tanggal', tone: Tone.blue, icon: Icons.event_rounded)
                  else
                    const Tag('Belum bertanggal'),
                  if (outcome != null)
                    Tag(stageOutcomeLabels[outcome] ?? outcome, tone: outcome == 'lolos' ? Tone.lime : Tone.coral, strong: true),
                  if (current && outcome == null) const Tag('Sekarang', tone: Tone.blue, strong: true),
                  if (stageState(stage) == StageState.menungguHasil) const Tag('Menunggu hasil', tone: Tone.coral),
                ]),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}

/// Permintaan review pembimbing. Pembimbing menjawab dengan masukan yang
/// ditautkan ke tugasnya; anggota melihat jawabannya di sini.
class _ReviewSection extends StatelessWidget {
  const _ReviewSection({required this.cardId, required this.teamId, required this.isAdvisor});

  final String cardId;
  final String teamId;
  final bool isAdvisor;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Live<Rows>(
      stream: () => taskRepo.watchReviews(cardId),
      builder: (context, rows) {
        if (rows.isEmpty) return const SizedBox.shrink();
        final waiting = rows.where((r) => r['feedback'] == null).length;
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SectionTitle('Minta review', count: waiting == 0 ? null : waiting),
          for (final r in rows)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: FlatCard(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(child: Text(r['title'] as String? ?? 'Tugas', style: context.tt.titleSmall)),
                    r['feedback'] == null
                        ? const Tag('Menunggu', tone: Tone.lavender, icon: Icons.hourglass_top_rounded)
                        : const Tag('Sudah direview', tone: Tone.lime, icon: Icons.check_rounded, strong: true),
                  ]),
                  Text(
                    'Diminta ${r['requester_name'] ?? 'anggota'} · ${formatDate(parseTime(r['review_requested_at']))}',
                    style: context.tt.bodySmall?.copyWith(color: hc.ink3),
                  ),
                  if (r['feedback'] != null) ...[
                    const SizedBox(height: 8),
                    Text('"${r['feedback']}"', style: context.tt.bodyMedium),
                    if (r['reviewer_name'] != null)
                      Text('— ${r['reviewer_name']}', style: context.tt.bodySmall?.copyWith(color: hc.ink3)),
                  ],
                  if (isAdvisor) ...[
                    const SizedBox(height: 10),
                    PillButton(
                      label: r['feedback'] == null ? 'Beri masukan' : 'Tambah masukan',
                      icon: Icons.rate_review_rounded,
                      kind: r['feedback'] == null ? PillKind.accent : PillKind.soft,
                      onPressed: () async {
                        final body = await askText(
                          context,
                          title: 'Masukan untuk "${r['title']}"',
                          hint: 'Tulis masukanmu',
                          confirm: 'Kirim',
                          maxLines: 5,
                        );
                        if (body == null || !context.mounted) return;
                        await runAction(
                          context,
                          () => noteRepo.addNote(
                            cardId: cardId,
                            teamId: teamId,
                            kind: 'masukan',
                            body: body,
                            taskId: r['id'] as String,
                          ),
                          success: 'Masukan terkirim',
                        );
                      },
                    ),
                  ],
                ]),
              ),
            ),
        ]);
      },
    );
  }
}

/// Pembimbing dan tamu, dengan tombol undang yang langsung terlihat.
class _PeopleSection extends StatelessWidget {
  const _PeopleSection({required this.cardId, required this.teamId, required this.canManage});

  final String cardId;
  final String teamId;
  final bool canManage;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Live<Rows>(
      stream: () => cardRepo.watchCardPeople(cardId),
      builder: (context, people) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionTitle('Pembimbing & tamu', count: people.isEmpty ? null : people.length),
          if (people.isEmpty)
            Text(
              canManage
                  ? 'Pembimbing bisa membaca dan memberi masukan. Tamu adalah orang luar tim yang ikut lomba ini saja.'
                  : 'Belum ada pembimbing atau tamu.',
              style: context.tt.bodyMedium?.copyWith(color: hc.ink3),
            )
          else
            FlatCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              child: Column(children: [
                for (final p in people)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(children: [
                      Avatar(p['display_name'] as String?, userId: p['user_id'] as String?, size: 40),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(p['display_name'] as String? ?? 'Pengguna',
                            style: context.tt.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                      Tag(p['role'] == 'pembimbing' ? 'Pembimbing' : 'Tamu', tone: Tone.lavender),
                      if (canManage)
                        CircleIconButton(
                          icon: Icons.person_remove_rounded,
                          tooltip: 'Cabut akses',
                          size: 40,
                          background: Colors.transparent,
                          onPressed: () async {
                            final ok = await confirmDialog(
                              context,
                              title: 'Cabut akses ${p['display_name'] ?? ''}?',
                              message: 'Dia tidak bisa membuka lomba ini lagi. Tugas tamu yang belum selesai menjadi belum ditugaskan.',
                              confirm: 'Cabut akses',
                            );
                            if (ok && context.mounted) {
                              await runAction(context, () => cardRepo.removeCardAccess(p['id'] as String));
                            }
                          },
                        ),
                    ]),
                  ),
              ]),
            ),
          if (canManage) ...[
            const SizedBox(height: 12),
            Wrap(spacing: 8, runSpacing: 8, children: [
              PillButton(
                label: 'Undang pembimbing',
                icon: Icons.school_rounded,
                kind: PillKind.soft,
                onPressed: () => inviteToCard(context, teamId: teamId, cardId: cardId, kind: 'pembimbing'),
              ),
              PillButton(
                label: 'Undang tamu',
                icon: Icons.person_add_alt_1_rounded,
                kind: PillKind.soft,
                onPressed: () => inviteToCard(context, teamId: teamId, cardId: cardId, kind: 'tamu'),
              ),
            ]),
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// To-do per kategori
// ---------------------------------------------------------------------------

enum _TaskFilter { semua, punyaku, tanpaPj }

class _TasksTab extends StatefulWidget {
  const _TasksTab({required this.cardId, required this.teamId, required this.readOnly, this.currentStageId, this.focusTaskId});

  final String cardId;
  final String teamId;
  final bool readOnly;

  /// Tahap aktif pilihan manual (cards.current_stage_id).
  final String? currentStageId;

  /// Tugas dari notifikasi: semua tahap ditampilkan dan pilihannya langsung dibuka.
  final String? focusTaskId;

  @override
  State<_TasksTab> createState() => _TasksTabState();
}

class _TasksTabState extends State<_TasksTab> {
  _TaskFilter _filter = _TaskFilter.semua;

  /// Saringan tahap: 'aktif' (bawaan, tahap aktif lomba), 'semua', atau id tahap.
  late String _stageFilter = widget.focusTaskId == null ? 'aktif' : 'semua';
  String? _stageId;
  bool _focused = false;
  final _selection = SelectionController<Map<String, dynamic>>();
  Rows _tasks = const [];

  @override
  void dispose() {
    _selection.dispose();
    super.dispose();
  }

  /// Aksi untuk tugas terpilih (tahan lama sebuah tugas).
  List<BulkAction<Map<String, dynamic>>> _bulkActions(Rows categories, Rows members) {
    Future<bool> each(List<Map<String, dynamic>> items, Future<void> Function(String id) action, {String? success}) =>
        runAction(context, () async {
          for (final t in items) {
            await action(t['id'] as String);
          }
        }, success: success);
    String what(List<Map<String, dynamic>> items) => items.length == 1 ? '"${items.first['title']}"' : '${items.length} tugas';
    return [
      BulkAction(
        label: 'Tandai selesai',
        icon: Icons.check_circle_rounded,
        tone: Tone.lime,
        when: (items) => items.any((t) => t['done_at'] == null),
        run: (context, items) async {
          final open = items.where((t) => t['done_at'] == null).toList();
          final ok = await each(open, (id) => taskRepo.setDone(id, true));
          if (ok && context.mounted) {
            showMessage(context, '${what(open)} selesai', actionLabel: 'Batal', onAction: () async {
              for (final t in open) {
                await taskRepo.setDone(t['id'] as String, false);
              }
            });
          }
          return ok;
        },
      ),
      BulkAction(
        label: 'Tandai belum selesai',
        icon: Icons.radio_button_unchecked_rounded,
        when: (items) => items.every((t) => t['done_at'] != null),
        run: (context, items) => each(items, (id) => taskRepo.setDone(id, false)),
      ),
      BulkAction(
        label: 'Hapus',
        icon: Icons.delete_outline_rounded,
        danger: true,
        run: (context, items) async {
          final ok = await each(items, taskRepo.softDelete);
          if (ok && context.mounted) {
            showMessage(context, '${what(items)} dihapus', actionLabel: 'Batal', onAction: () async {
              for (final t in items) {
                await taskRepo.restore(t['id'] as String);
              }
            });
          }
          return ok;
        },
      ),
      BulkAction(
        label: 'Atur penanggung jawab',
        icon: Icons.person_rounded,
        tone: Tone.blue,
        run: (context, items) async {
          final picked = await showOptionsSheet<String>(
            context,
            title: 'Siapa yang pegang ${what(items)}?',
            options: [
              for (final m in members)
                SheetOption(m['user_id'] as String, personLabel(m), Icons.person_rounded,
                    subtitle: loadLabel(m), tone: toneFor(m['display_name'] as String?)),
              const SheetOption('', 'Belum ada penanggung jawab', Icons.person_off_rounded),
            ],
          );
          if (picked == null || !context.mounted) return false;
          return each(items, (id) => taskRepo.assign(id, picked.isEmpty ? null : picked));
        },
      ),
      BulkAction(
        label: 'Atur tenggat',
        icon: Icons.schedule_rounded,
        tone: Tone.lime,
        run: (context, items) async {
          final due = await pickDeadline(context, help: 'Tenggat ${what(items)}', initial: parseTime(items.first['due_at']));
          if (due == null || !context.mounted) return false;
          return each(items, (id) => taskRepo.setDue(id, due), success: 'Tenggat diatur ke ${formatDate(due)}');
        },
      ),
      if (categories.isNotEmpty)
        BulkAction(
          label: 'Pindah kategori',
          icon: Icons.folder_rounded,
          run: (context, items) async {
            final picked = await showOptionsSheet<String>(
              context,
              title: 'Pindahkan ${what(items)} ke',
              options: [
                for (final c in categories) SheetOption(c['id'] as String, c['name'] as String? ?? 'Kategori', Icons.folder_rounded),
                const SheetOption('', 'Tanpa kategori', Icons.folder_off_rounded),
              ],
            );
            if (picked == null || !context.mounted) return false;
            return each(items, (id) => taskRepo.setCategory(id, picked.isEmpty ? null : picked));
          },
        ),
      BulkAction(
        label: 'Ganti judul',
        icon: Icons.edit_rounded,
        single: true,
        run: (context, items) async {
          final t = items.first;
          final name = await askText(context, title: 'Ganti judul tugas', initial: t['title'] as String?, confirm: 'Simpan');
          if (name == null || !context.mounted) return false;
          return runAction(context, () => taskRepo.renameTask(t['id'] as String, name));
        },
      ),
    ];
  }

  /// Kategori yang tugas selesainya sedang dibuka (bawaannya tersembunyi:
  /// yang belum selesai lebih diingat dan diperhatikan, Zeigarnik Effect).
  final Set<String> _showDone = {};

  bool _passes(Map<String, dynamic> t) =>
      taskInStage(t, _stageId) &&
      switch (_filter) {
        _TaskFilter.semua => true,
        _TaskFilter.punyaku => t['assignee_id'] == currentUserId,
        _TaskFilter.tanpaPj => t['assignee_id'] == null,
      };

  Future<void> _toggle(Map<String, dynamic> t, bool done, int openInCard) async {
    final id = t['id'] as String;
    final ok = await runAction(context, () => taskRepo.setDone(id, done));
    if (!ok || !mounted || !done) return;
    if (openInCard == 1) {
      await showCelebration(context,
          title: 'Semua tugas beres!', message: 'Lomba ini tidak punya tugas terbuka lagi.', who: Cast.koko);
    } else {
      showMessage(context, 'Tugas selesai', actionLabel: 'Batal', onAction: () => taskRepo.setDone(id, false));
    }
  }

  Future<void> _actions(Map<String, dynamic> t, Rows members) async {
    final categories = await taskRepo.watchCategories(widget.cardId).first;
    if (!mounted) return;
    final id = t['id'] as String;
    final title = t['title'] as String? ?? 'Tugas';
    final needs = asInt(t['requires_attachment']) == 1 && t['done_at'] == null;
    final due = parseTime(t['due_at']);
    final reviewRequested = t['review_requested_at'] != null;
    final hasAdvisor = await cardRepo.hasAdvisor(widget.cardId);
    if (!mounted) return;
    final choice = await showOptionsSheet<String>(
      context,
      title: title,
      options: [
        if (needs) const SheetOption('attach', 'Lampirkan berkas', Icons.attach_file_rounded, subtitle: 'Unggah file atau tempel link; persyaratan langsung selesai', tone: Tone.lavender),
        SheetOption('assign', 'Penanggung jawab', Icons.person_rounded, subtitle: t['assignee_name'] as String? ?? 'Belum ada', tone: Tone.blue),
        SheetOption('due', 'Tenggat', Icons.schedule_rounded, subtitle: due == null ? 'Belum ada' : '${formatDate(due)} · ${relativeDays(due)}', tone: Tone.lime),
        if (due != null && due.isAfter(DateTime.now()) && t['done_at'] == null)
          const SheetOption('calendar', 'Tambah ke kalender', Icons.event_available_rounded, tone: Tone.lavender),
        if (due != null && t['done_at'] == null && canSetAlarmFor(due))
          const SheetOption('alarm', 'Pasang alarm', Icons.alarm_rounded, subtitle: 'Satu jam sebelum tenggat', tone: Tone.lavender),
        if (hasAdvisor)
          SheetOption('review', reviewRequested ? 'Batalkan permintaan review' : 'Minta review pembimbing', Icons.rate_review_rounded,
              subtitle: reviewRequested ? null : 'Pembimbing menjawab lewat masukan', tone: Tone.lavender),
        const SheetOption('rename', 'Ganti judul', Icons.edit_rounded),
        if (categories.isNotEmpty) const SheetOption('category', 'Pindah kategori', Icons.folder_rounded),
        const SheetOption('delete', 'Hapus tugas', Icons.delete_outline_rounded, danger: true),
      ],
    );
    if (choice == null || !mounted) return;
    switch (choice) {
      case 'attach':
        await attachFlow(context, cardId: widget.cardId, teamId: widget.teamId, taskId: id, title: title);
      case 'calendar':
        await runAction(context, () => addToCalendar(title: title, start: due!, details: 'Tenggat tugas lomba'));
      case 'alarm':
        await runAction(context, () => setAlarmBefore(due!, 'Tenggat: $title'));
      case 'review':
        await runAction(
          context,
          () => taskRepo.setReviewRequested(id, !reviewRequested),
          success: reviewRequested ? 'Permintaan review dibatalkan' : 'Review diminta. Pembimbing akan melihatnya di Ringkasan.',
        );
      case 'rename':
        final name = await askText(context, title: 'Ganti judul tugas', initial: title, confirm: 'Simpan');
        if (name != null && mounted) await runAction(context, () => taskRepo.renameTask(id, name));
      case 'category':
        final picked = await showOptionsSheet<String>(
          context,
          title: 'Pindah ke kategori',
          options: [
            for (final c in categories)
              SheetOption(c['id'] as String, c['name'] as String? ?? 'Kategori', Icons.folder_rounded,
                  tone: c['id'] == t['category_id'] ? Tone.lime : Tone.neutral),
            const SheetOption('', 'Tanpa kategori', Icons.folder_off_rounded),
          ],
        );
        if (picked != null && mounted) await runAction(context, () => taskRepo.setCategory(id, picked.isEmpty ? null : picked));
      case 'assign':
        final pickedUser = await showOptionsSheet<String>(
          context,
          title: 'Siapa yang pegang?',
          options: [
            for (final m in members)
              SheetOption(
                m['user_id'] as String,
                personLabel(m),
                Icons.person_rounded,
                subtitle: loadLabel(m),
                tone: toneFor(m['display_name'] as String?),
              ),
            const SheetOption('', 'Belum ada penanggung jawab', Icons.person_off_rounded),
          ],
        );
        if (pickedUser == null || !mounted) return;
        await runAction(context, () => taskRepo.assign(id, pickedUser.isEmpty ? null : pickedUser));
      case 'due':
        final pickedDue = await pickDeadline(context, help: 'Tenggat "$title"', initial: due);
        if (pickedDue != null && mounted) {
          final ok = await runAction(context, () => taskRepo.setDue(id, pickedDue));
          if (ok && mounted) await askReminderPermissionOnce(context);
        }
      case 'delete':
        // Hapus langsung dengan opsi batal: lebih cepat dan tetap aman (Postel's Law).
        final deleted = await runAction(context, () => taskRepo.softDelete(id));
        if (deleted && mounted) {
          showMessage(context, 'Tugas dihapus', actionLabel: 'Batal', onAction: () => taskRepo.restore(id));
        }
    }
  }

  Future<void> _add(Rows categories, Rows members, Rows stages, {String? categoryId}) async {
    await showHihuSheet<void>(
      context,
      builder: (_) => NewTaskSheet(
        cardId: widget.cardId,
        teamId: widget.teamId,
        categories: categories,
        members: members,
        stages: stages,
        categoryId: categoryId,
        stageId: _stageId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Live<Rows>(
      stream: () => taskRepo.watchCategories(widget.cardId),
      builder: (context, categories) => Live<Rows>(
        stream: () => taskRepo.watchAssignable(widget.cardId, widget.teamId),
        builder: (context, members) => Live<Rows>(
          stream: () => taskRepo.watchStages(widget.cardId),
          builder: (context, stages) => Live<Rows>(
            stream: () => taskRepo.watchTasks(widget.cardId),
            builder: (context, tasks) {
              _tasks = tasks;
              _selection.sync({for (final t in tasks) t['id'] as String: t});
              // To-do fokus ke tahap aktif; tugas tanpa tahap tetap terlihat.
              final active = pickCurrentStage(stages, manualId: widget.currentStageId);
              final focus = widget.focusTaskId;
              if (focus != null && !_focused) {
                for (final t in tasks) {
                  if (t['id'] == focus) {
                    _focused = true;
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (mounted) _actions(t, members);
                    });
                  }
                }
              }
              _stageId = switch (_stageFilter) {
                'aktif' => active.id,
                'semua' => null,
                final id => stages.any((s) => s['id'] == id) ? id : active.id,
              };
              final done = tasks.where((t) => t['done_at'] != null).length;
              final openInCard = tasks.length - done;
              final groups = <String?, List<Map<String, dynamic>>>{};
              for (final t in tasks) {
                groups.putIfAbsent(t['category_id'] as String?, () => []).add(t);
              }
              int openCount(_TaskFilter f) => tasks.where((t) {
                    if (t['done_at'] != null || !taskInStage(t, _stageId)) return false;
                    return switch (f) {
                      _TaskFilter.semua => true,
                      _TaskFilter.punyaku => t['assignee_id'] == currentUserId,
                      _TaskFilter.tanpaPj => t['assignee_id'] == null,
                    };
                  }).length;

              final sections = <Widget>[];
              for (var i = 0; i < categories.length; i++) {
                final c = categories[i];
                sections.add(_category(
                  context,
                  key: c['id'] as String,
                  name: c['name'] as String? ?? 'Kategori',
                  visual: categoryVisual(c['name'] as String? ?? '', i),
                  tasks: groups[c['id']] ?? const [],
                  members: members,
                  openInCard: openInCard,
                  onAdd: widget.readOnly ? null : () => _add(categories, members, stages, categoryId: c['id'] as String),
                ));
              }
              final loose = groups[null] ?? const <Map<String, dynamic>>[];
              if (loose.isNotEmpty) {
                sections.add(_category(
                  context,
                  key: '_',
                  name: 'Tanpa kategori',
                  visual: const Visual(Icons.category_rounded, Tone.neutral),
                  tasks: loose,
                  members: members,
                  openInCard: openInCard,
                  onAdd: null,
                ));
              }

              return SelectionScope<Map<String, dynamic>>(
                controller: _selection,
                actions: _bulkActions(categories, members),
                noun: 'tugas',
                all: () => {for (final t in _tasks.where(_passes)) t['id'] as String: t},
                child: Stack(children: [
                ListView(
                  padding: const EdgeInsets.fromLTRB(0, 10, 0, 110),
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: hPage),
                      child: Row(children: [
                        Expanded(child: ProgressSegments(done: done, total: tasks.length)),
                        const SizedBox(width: 12),
                        Text(progressLine(done, tasks.length), style: context.tt.labelMedium?.copyWith(color: hc.ink2)),
                        const SizedBox(width: 6),
                        PickButton<Map<String, dynamic>>(controller: _selection),
                        if (!widget.readOnly) ...[
                          const SizedBox(width: 6),
                          CircleIconButton(
                            icon: Icons.tune_rounded,
                            tooltip: 'Atur kategori',
                            size: 40,
                            onPressed: () => showCategoryManager(context, cardId: widget.cardId, teamId: widget.teamId),
                          ),
                        ],
                      ]),
                    ),
                    if (stages.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      PillRow(children: [
                        for (final st in orderStages(stages))
                          ChoicePill(
                            label: st['id'] == active.id ? '${st['title'] ?? 'Tahap'} (aktif)' : st['title'] as String? ?? 'Tahap',
                            icon: st['id'] == active.id ? Icons.my_location_rounded : null,
                            selected: _stageId == st['id'],
                            onTap: () => setState(() {
                              _selection.clear();
                              _stageFilter = st['id'] == active.id ? 'aktif' : st['id'] as String;
                            }),
                          ),
                        ChoicePill(
                          label: 'Semua tahap',
                          selected: _stageId == null,
                          onTap: () => setState(() {
                            _selection.clear();
                            _stageFilter = 'semua';
                          }),
                        ),
                      ]),
                    ],
                    const SizedBox(height: 8),
                    PillRow(children: [
                      for (final f in _TaskFilter.values)
                        ChoicePill(
                          label: switch (f) {
                            _TaskFilter.semua => 'Semua',
                            _TaskFilter.punyaku => 'Tugasku',
                            _TaskFilter.tanpaPj => 'Belum ada PJ',
                          },
                          count: openCount(f),
                          selected: _filter == f,
                          onTap: () => setState(() => _filter = f),
                        ),
                    ]),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: hPage),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                        if (!widget.readOnly && tasks.isNotEmpty) ...[const SizedBox(height: 12), const SwipeTip()],
                        ...sections,
                      ]),
                    ),
                  ],
                ),
                if (!widget.readOnly)
                  Positioned(
                    right: hPage,
                    bottom: 16,
                    child: SafeArea(
                      top: false,
                      child: PillButton(
                        label: 'Tugas baru',
                        icon: Icons.add_rounded,
                        kind: PillKind.accent,
                        large: true,
                        onPressed: () => _add(categories, members, stages),
                      ),
                    ),
                  ),
              ]),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _category(
    BuildContext context, {
    required String key,
    required String name,
    required Visual visual,
    required List<Map<String, dynamic>> tasks,
    required Rows members,
    required int openInCard,
    required VoidCallback? onAdd,
  }) {
    final hc = context.hc;
    final visible = tasks.where(_passes).toList();
    final open = visible.where((t) => t['done_at'] == null).toList();
    final closed = visible.where((t) => t['done_at'] != null).toList();
    final showDone = _showDone.contains(key);
    if (_filter != _TaskFilter.semua && open.isEmpty && closed.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 22),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          IconTile(visual.icon, tone: visual.tone, size: 36),
          const SizedBox(width: 10),
          Expanded(child: Text(name, style: context.tt.titleMedium)),
          Text('${closed.length}/${visible.length}', style: context.tt.labelMedium?.copyWith(color: hc.ink3)),
        ]),
        const SizedBox(height: 10),
        FlatCard(
          padding: const EdgeInsets.fromLTRB(4, 4, 12, 4),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (open.isEmpty && closed.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 0, 12),
                child: Text('Belum ada tugas.', style: context.tt.bodyMedium?.copyWith(color: hc.ink3)),
              ),
            for (var i = 0; i < open.length; i++) ...[
              if (i > 0) Divider(height: 1, indent: 52, color: hc.line),
              _row(open[i], members, openInCard),
            ],
            if (closed.isNotEmpty) ...[
              if (open.isNotEmpty) Divider(height: 1, indent: 52, color: hc.line),
              Pressable(
                onTap: () => setState(() => showDone ? _showDone.remove(key) : _showDone.add(key)),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 12, 4, 12),
                  child: Row(children: [
                    Icon(showDone ? Icons.expand_less_rounded : Icons.expand_more_rounded, size: 20, color: hc.ink3),
                    const SizedBox(width: 10),
                    Text('${closed.length} selesai', style: context.tt.labelLarge?.copyWith(color: hc.ink3)),
                  ]),
                ),
              ),
              if (showDone)
                for (final t in closed) _row(t, members, openInCard),
            ],
            if (onAdd != null) ...[
              Divider(height: 1, indent: 12, color: hc.line),
              Pressable(
                onTap: onAdd,
                semanticLabel: 'Tambah tugas di $name',
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 12, 4, 12),
                  child: Row(children: [
                    Icon(Icons.add_rounded, size: 20, color: hc.tone(Tone.blue).ink),
                    const SizedBox(width: 10),
                    Text('Tambah di $name', style: context.tt.labelLarge?.copyWith(color: hc.tone(Tone.blue).ink)),
                  ]),
                ),
              ),
            ],
          ]),
        ),
      ]),
    );
  }

  Widget _row(Map<String, dynamic> t, Rows members, int openInCard) {
    final hc = context.hc;
    final done = t['done_at'] != null;
    final needs = asInt(t['requires_attachment']) == 1;
    final due = parseTime(t['due_at']);
    final assignee = t['assignee_name'] as String?;
    return BulkItem<Map<String, dynamic>>(
      controller: _selection,
      id: t['id'] as String,
      item: t,
      enabled: !widget.readOnly,
      row: true,
      radius: 18,
      child: SwipeTask(
      id: t['id'] as String,
      onRight: widget.readOnly
          ? null
          : (needs && !done
              ? () => attachFlow(
                    context,
                    cardId: widget.cardId,
                    teamId: widget.teamId,
                    taskId: t['id'] as String,
                    title: t['title'] as String? ?? '',
                  )
              : () => _toggle(t, !done, openInCard)),
      rightLabel: needs && !done ? 'Lampirkan' : (done ? 'Belum selesai' : 'Selesai'),
      rightIcon: needs && !done ? Icons.attach_file_rounded : (done ? Icons.undo_rounded : Icons.check_rounded),
      onLeft: widget.readOnly || done ? null : () => postponeTaskFlow(context, t),
      leftLabel: postponeLabel(due),
      child: TaskRow(
      title: t['title'] as String? ?? '',
      done: done,
      needsAttachment: needs,
      onToggle: widget.readOnly ? null : (v) => _toggle(t, v, openInCard),
      onAttach: widget.readOnly
          ? null
          : () => attachFlow(
                context,
                cardId: widget.cardId,
                teamId: widget.teamId,
                taskId: t['id'] as String,
                title: t['title'] as String? ?? '',
              ),
      onTap: widget.readOnly ? null : () => _actions(t, members),
      meta: [
        if (t['assignee_id'] != null)
          Row(mainAxisSize: MainAxisSize.min, children: [
            Avatar(assignee, userId: t['assignee_id'] as String?, size: 20),
            const SizedBox(width: 6),
            Text(
              t['assignee_id'] == currentUserId ? 'Kamu' : (assignee ?? 'Pengguna'),
              style: context.tt.labelMedium?.copyWith(color: hc.ink2),
            ),
          ])
        else
          const Tag('Belum ada PJ'),
        if (due != null) dueTag(due, done: done),
        if (needs && !done) const Tag('Perlu lampiran', tone: Tone.lavender, icon: Icons.attach_file_rounded),
        if (needs && done) const Tag('Terlampir', tone: Tone.lime, icon: Icons.check_rounded),
        if (t['review_requested_at'] != null) const Tag('Minta review', tone: Tone.lavender, icon: Icons.rate_review_rounded),
      ],
      ),
      ),
    );
  }

}

// ---------------------------------------------------------------------------
// Catatan dan keputusan
// ---------------------------------------------------------------------------

/// Catatan seperti percakapan (pola yang sudah akrab, Jakob's Law), dengan
/// warna per jenis: keputusan selalu lime (Law of Similarity).
class _NotesTab extends StatefulWidget {
  const _NotesTab({
    required this.cardId,
    required this.teamId,
    required this.readOnly,
    required this.advisorMode,
  });

  final String cardId;
  final String teamId;
  final bool readOnly;

  /// Pembimbing hanya menulis komentar/masukan dan tidak menyematkan.
  final bool advisorMode;

  @override
  State<_NotesTab> createState() => _NotesTabState();
}

class _NotesTabState extends State<_NotesTab> {
  final _body = TextEditingController();
  final _selection = SelectionController<Map<String, dynamic>>();
  late final _bulk = <BulkAction<Map<String, dynamic>>>[
    BulkAction(
      label: 'Salin teks',
      icon: Icons.content_copy_rounded,
      run: (context, items) async {
        await Clipboard.setData(ClipboardData(text: items.map((n) => n['body'] as String? ?? '').join('\n\n')));
        if (context.mounted) showMessage(context, items.length == 1 ? 'Teks disalin' : '${items.length} catatan disalin');
        return true;
      },
    ),
    if (!widget.advisorMode && !widget.readOnly)
      BulkAction(
        label: 'Sematkan / lepas',
        icon: Icons.push_pin_rounded,
        tone: Tone.lime,
        run: (context, items) => runAction(context, () async {
          final pin = items.any((n) => n['pinned_at'] == null);
          for (final n in items) {
            await noteRepo.setPinned(n['id'] as String, pin);
          }
        }),
      ),
    if (!widget.readOnly)
      BulkAction(
        label: 'Hapus catatanku',
        icon: Icons.delete_outline_rounded,
        danger: true,
        when: (items) => items.every((n) => n['author_id'] == currentUserId),
        run: (context, items) async {
          final ok = await runAction(context, () async {
            for (final n in items) {
              await noteRepo.softDelete(n['id'] as String);
            }
          });
          if (ok && context.mounted) {
            showMessage(context, '${items.length} catatan dihapus', actionLabel: 'Batal', onAction: () async {
              for (final n in items) {
                await noteRepo.restore(n['id'] as String);
              }
            });
          }
          return ok;
        },
      ),
  ];
  late String _kind = _kinds.first;
  String _filter = 'semua';

  /// Orang yang bisa disebut (@nama): anggota tim dan tamu lomba ini.
  Map<String, String> _people = const {};

  /// Kata setelah "@" yang sedang diketik, atau null.
  String? get _mentionQuery {
    final text = _body.text;
    final sel = _body.selection;
    final end = sel.isValid && sel.baseOffset <= text.length ? sel.baseOffset : text.length;
    final before = text.substring(0, end);
    final at = before.lastIndexOf('@');
    if (at < 0) return null;
    if (at > 0 && before[at - 1].trim().isNotEmpty) return null;
    final query = before.substring(at + 1);
    if (query.contains('\n') || query.length > 30) return null;
    return query;
  }

  void _insertMention(String name) {
    final text = _body.text;
    final sel = _body.selection;
    final end = sel.isValid && sel.baseOffset <= text.length ? sel.baseOffset : text.length;
    final at = text.substring(0, end).lastIndexOf('@');
    if (at < 0) return;
    final next = '${text.substring(0, at)}@$name ${text.substring(end)}';
    _body.value = TextEditingValue(text: next, selection: TextSelection.collapsed(offset: at + name.length + 2));
  }

  List<String> get _kinds => widget.advisorMode ? const ['masukan', 'komentar'] : const ['catatan', 'keputusan'];

  @override
  void initState() {
    super.initState();
    _body.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _body.dispose();
    _selection.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final body = _body.text.trim();
    if (body.isEmpty) return;
    final mentions = mentionedIds(body, _people).where((id) => id != currentUserId).toList();
    final ok = await runAction(
      context,
      () => noteRepo.addNote(cardId: widget.cardId, teamId: widget.teamId, kind: _kind, body: body, mentions: mentions),
    );
    if (ok && mounted) {
      _body.clear();
      if (_kind == 'keputusan') showMessage(context, 'Keputusan tercatat. Sematkan jika penting untuk semua.');
      setState(() => _kind = _kinds.first);
    }
  }

  /// Tahan lama = pilih (sama seperti daftar lain); menu satu catatan lewat ⋯.
  Widget _bubble(Map<String, dynamic> n) => BulkItem<Map<String, dynamic>>(
        controller: _selection,
        id: n['id'] as String,
        item: n,
        row: true,
        radius: 20,
        child: _NoteBubble(note: n, onMore: () => _noteActions(n)),
      );

  Future<void> _noteActions(Map<String, dynamic> note) async {
    final pinned = note['pinned_at'] != null;
    final mine = note['author_id'] == currentUserId;
    final id = note['id'] as String;
    final choice = await showOptionsSheet<String>(
      context,
      title: noteKindLabels[note['kind']] ?? 'Catatan',
      options: [
        const SheetOption('copy', 'Salin teks', Icons.content_copy_rounded),
        if (!widget.advisorMode && !widget.readOnly)
          SheetOption('pin', pinned ? 'Lepas sematan' : 'Sematkan di atas', Icons.push_pin_rounded, tone: Tone.lime),
        if (mine && !widget.readOnly) const SheetOption('delete', 'Hapus catatanku', Icons.delete_outline_rounded, danger: true),
      ],
    );
    if (choice == null || !mounted) return;
    switch (choice) {
      case 'copy':
        await Clipboard.setData(ClipboardData(text: note['body'] as String? ?? ''));
        if (mounted) showMessage(context, 'Teks disalin');
      case 'pin':
        await runAction(context, () => noteRepo.setPinned(id, !pinned));
      case 'delete':
        final ok = await runAction(context, () => noteRepo.softDelete(id));
        if (ok && mounted) showMessage(context, 'Catatan dihapus', actionLabel: 'Batal', onAction: () => noteRepo.restore(id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Column(
      children: [
        Expanded(
          child: Live<Rows>(
            stream: () => noteRepo.watchNotes(widget.cardId),
            builder: (context, notes) {
              _selection.sync({for (final n in notes) n['id'] as String: n});
              if (notes.isEmpty) {
                return ListView(children: const [
                  EmptyState(
                    pose: Pose.baca,
                    who: Cast.heksa,
                    title: 'Belum ada catatan',
                    message: 'Hasil rapat dan keputusan tim tinggal di sini, tidak tenggelam di grup chat. '
                        'Pesan WA juga bisa disimpan lewat menu Bagikan.',
                  ),
                ]);
              }
              final shown = notes.where((n) => switch (_filter) {
                    'keputusan' => n['kind'] == 'keputusan',
                    'catatan' => n['kind'] == 'catatan',
                    'masukan' => n['kind'] == 'masukan' || n['kind'] == 'komentar',
                    _ => true,
                  }).toList();
              final pinned = shown.where((n) => n['pinned_at'] != null).toList();
              final rest = shown.where((n) => n['pinned_at'] == null).toList();
              int count(String f) => notes.where((n) => switch (f) {
                    'keputusan' => n['kind'] == 'keputusan',
                    'catatan' => n['kind'] == 'catatan',
                    'masukan' => n['kind'] == 'masukan' || n['kind'] == 'komentar',
                    _ => true,
                  }).length;
              return SelectionScope<Map<String, dynamic>>(
                controller: _selection,
                actions: _bulk,
                noun: 'catatan',
                all: () => {for (final n in shown) n['id'] as String: n},
                child: ListView(
                padding: const EdgeInsets.fromLTRB(hPage, 10, hPage, 16),
                children: [
                  PillRow(padding: EdgeInsets.zero, children: [
                    for (final (key, label) in const [('semua', 'Semua'), ('keputusan', 'Keputusan'), ('catatan', 'Catatan'), ('masukan', 'Masukan')])
                      if (key == 'semua' || count(key) > 0)
                        ChoicePill(label: label, count: count(key), selected: _filter == key, onTap: () => setState(() => _filter = key)),
                  ]),
                  const SizedBox(height: 12),
                  if (shown.isEmpty)
                    Text('Belum ada di kategori ini.', style: context.tt.bodyMedium?.copyWith(color: hc.ink3)),
                  if (pinned.isNotEmpty) ...[
                    Row(children: [
                      Icon(Icons.push_pin_rounded, size: 16, color: hc.ink3),
                      const SizedBox(width: 6),
                      Text('Disematkan', style: context.tt.labelLarge?.copyWith(color: hc.ink3)),
                    ]),
                    const SizedBox(height: 8),
                    for (final n in pinned) _bubble(n),
                    const SizedBox(height: 14),
                  ],
                  for (final n in rest) _bubble(n),
                ],
                ),
              );
            },
          ),
        ),
        if (!widget.readOnly)
          Container(
            decoration: BoxDecoration(color: hc.paper, border: Border(top: BorderSide(color: hc.line))),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(hPage, 10, 12, 10),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Live<Rows>(
                    stream: () => taskRepo.watchAssignable(widget.cardId, widget.teamId),
                    builder: (context, people) {
                      _people = {
                        for (final m in people)
                          if ((m['display_name'] as String? ?? '').isNotEmpty) m['user_id'] as String: m['display_name'] as String,
                      };
                      final query = _mentionQuery;
                      if (query == null) return const SizedBox.shrink();
                      final matches = _people.entries
                          .where((e) => e.key != currentUserId && e.value.toLowerCase().contains(query.toLowerCase()))
                          .take(6)
                          .toList();
                      if (matches.isEmpty) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: PillRow(padding: EdgeInsets.zero, children: [
                          for (final m in matches)
                            ChoicePill(label: '@${m.value}', icon: Icons.alternate_email_rounded, selected: false, onTap: () => _insertMention(m.value)),
                        ]),
                      );
                    },
                  ),
                  Wrap(spacing: 8, children: [
                    for (final kind in _kinds)
                      ChoicePill(
                        label: noteKindLabels[kind] ?? kind,
                        icon: noteVisual(kind).icon,
                        selected: _kind == kind,
                        onTap: () => setState(() => _kind = kind),
                      ),
                  ]),
                  const SizedBox(height: 8),
                  Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Expanded(
                      child: TextField(
                        controller: _body,
                        minLines: 1,
                        maxLines: 5,
                        textCapitalization: TextCapitalization.sentences,
                        style: context.tt.bodyLarge,
                        decoration: fieldDecoration(
                          context,
                          hint: switch (_kind) {
                            'keputusan' => 'Apa yang diputuskan?',
                            'masukan' => 'Masukan untuk tim...',
                            'komentar' => 'Tulis komentar...',
                            _ => 'Tulis catatan...',
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    CircleIconButton(
                      icon: Icons.send_rounded,
                      tooltip: 'Kirim',
                      size: 52,
                      background: _body.text.trim().isEmpty ? hc.muted : hc.ink,
                      foreground: _body.text.trim().isEmpty ? hc.ink3 : hc.paper,
                      onPressed: _body.text.trim().isEmpty ? null : _send,
                    ),
                  ]),
                ]),
              ),
            ),
          ),
      ],
    );
  }
}

class _NoteBubble extends StatelessWidget {
  const _NoteBubble({required this.note, required this.onMore});

  final Map<String, dynamic> note;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final kind = note['kind'] as String?;
    final visual = noteVisual(kind);
    final mine = note['author_id'] == currentUserId;
    final bg = kind == 'catatan' || kind == null ? hc.card : hc.tone(visual.tone).soft;
    final author = mine ? 'Kamu' : (note['author_name'] as String? ?? 'Pengguna terhapus');
    return Padding(
      padding: EdgeInsets.only(bottom: 10, left: mine ? 36 : 0, right: mine ? 0 : 36),
      child: FlatCard(
        color: bg,
        radius: 22,
        padding: const EdgeInsets.fromLTRB(14, 10, 6, 14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Avatar(note['author_name'] as String?, userId: note['author_id'] as String?, size: 24),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '$author · ${formatDate(parseTime(note['created_at']), withTime: true)}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.tt.labelMedium?.copyWith(color: hc.ink3),
              ),
            ),
            CircleIconButton(
              icon: Icons.more_horiz_rounded,
              tooltip: 'Aksi catatan',
              size: 36,
              background: Colors.transparent,
              foreground: hc.ink3,
              onPressed: onMore,
            ),
          ]),
          if (kind != 'catatan' && kind != null) ...[
            const SizedBox(height: 6),
            Tag(noteKindLabels[kind] ?? kind, tone: visual.tone, icon: visual.icon, strong: kind == 'keputusan'),
          ],
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Text(note['body'] as String? ?? '', style: context.tt.bodyLarge?.copyWith(color: hc.ink)),
          ),
        ]),
      ),
    );
  }
}

/// Cek kesiapan: persyaratan tanpa berkas yang deadline-nya tinggal 3 hari
/// atau kurang. Tampil hanya jika ada.
class _ReadinessCard extends StatelessWidget {
  const _ReadinessCard({required this.cardId, required this.teamId, required this.lomba, required this.readOnly});

  final String cardId;
  final String teamId;
  final String lomba;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    return Live<List<ReadinessItem>>(
      stream: () => readinessRepo.watchCard(cardId),
      builder: (context, items) {
        final soon = items.where((i) => i.deadline != null && daysUntil(i.deadline!) <= 3).toList();
        if (soon.isEmpty) return const SizedBox.shrink();
        final hc = context.hc;
        final tone = hc.tone(Tone.coral);
        final d = daysUntil(soon.first.deadline!);
        final rel = d < 0 ? 'deadline sudah lewat' : (d == 0 ? 'deadline hari ini' : 'deadline $d hari lagi');
        return Padding(
          padding: const EdgeInsets.only(top: 12),
          child: FlatCard(
            color: tone.soft,
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                const IconTile(Icons.fact_check_rounded, tone: Tone.coral, size: 40, strong: true),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Cek kesiapan', style: context.tt.titleMedium?.copyWith(color: tone.ink)),
                    Text('${soon.length} persyaratan belum ada berkas · $rel',
                        style: context.tt.bodySmall?.copyWith(color: tone.ink)),
                  ]),
                ),
              ]),
              const SizedBox(height: 8),
              for (final i in soon.take(5))
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(children: [
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(i.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: context.tt.titleSmall),
                        Text(
                          '${i.assigneeId == currentUserId ? 'Kamu' : (i.assigneeName ?? 'Belum ada PJ')}'
                          '${i.deadline == null ? '' : ' · ${formatDate(i.deadline)}'}',
                          style: context.tt.bodySmall?.copyWith(color: hc.ink2),
                        ),
                      ]),
                    ),
                    if (!readOnly)
                      TextButton.icon(
                        onPressed: () => attachFlow(context, cardId: cardId, teamId: teamId, taskId: i.taskId, title: i.title),
                        icon: const Icon(Icons.attach_file_rounded, size: 18),
                        label: const Text('Lampirkan'),
                      ),
                  ]),
                ),
              if (soon.length > 5)
                Text('+${soon.length - 5} lainnya di tab Tugas', style: context.tt.bodySmall?.copyWith(color: hc.ink2)),
              const SizedBox(height: 6),
              Align(
                alignment: Alignment.centerLeft,
                child: PillButton(
                  label: 'Ingatkan lewat WA',
                  icon: Icons.send_rounded,
                  kind: PillKind.soft,
                  onPressed: () async {
                    final ok = await shareToWhatsApp(readinessMessage(lomba, soon));
                    if (!ok && context.mounted) showMessage(context, 'WhatsApp tidak bisa dibuka');
                  },
                ),
              ),
            ]),
          ),
        );
      },
    );
  }
}
```

### `lib/ui/kit.dart`
```dart
import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'mascot.dart';
import 'theme.dart';

/// Komponen dasar Ngambisyuk. Desain datar ala acuan: tanpa bayangan,
/// sudut membulat besar, umpan balik tekan berupa skala (bukan riak).

const double hGap = 12;
const double hPage = 20;
const double hRadius = 28;

/// Jarak bawah list supaya isi tidak tertutup nav mengambang.
const double hNavClearance = 128;

// ---------------------------------------------------------------------------
// Interaksi
// ---------------------------------------------------------------------------

/// Elemen yang bisa ditekan: sedikit mengecil saat ditekan, seperti tombol fisik.
class Pressable extends StatefulWidget {
  const Pressable({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.scale = 0.97,
    this.haptic = false,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double scale;
  final bool haptic;
  final String? semanticLabel;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _down = false;

  void _set(bool value) {
    if (_down != value) setState(() => _down = value);
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null || widget.onLongPress != null;
    return Semantics(
      button: enabled,
      enabled: enabled,
      label: widget.semanticLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: enabled ? (_) => _set(true) : null,
        onTapUp: enabled ? (_) => _set(false) : null,
        onTapCancel: enabled ? () => _set(false) : null,
        onTap: widget.onTap == null
            ? null
            : () {
                if (widget.haptic) HapticFeedback.selectionClick();
                widget.onTap!();
              },
        onLongPress: widget.onLongPress == null
            ? null
            : () {
                HapticFeedback.mediumImpact();
                widget.onLongPress!();
              },
        child: AnimatedScale(
          scale: _down ? widget.scale : 1,
          duration: const Duration(milliseconds: 110),
          curve: Curves.easeOut,
          child: widget.child,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Animasi masuk (hanya saat layar baru dibuka, menghormati "kurangi animasi")
// ---------------------------------------------------------------------------

/// Menandai awal sebuah layar. Elemen [Appear] di dalamnya hanya dianimasikan
/// dalam 700 ms pertama, jadi list yang digulir tetap ringan.
class AppearScope extends StatefulWidget {
  const AppearScope({super.key, required this.child});

  final Widget child;

  @override
  State<AppearScope> createState() => _AppearScopeState();
}

class _AppearScopeState extends State<AppearScope> {
  final DateTime _start = DateTime.now();

  @override
  Widget build(BuildContext context) => _AppearStart(start: _start, child: widget.child);
}

class _AppearStart extends InheritedWidget {
  const _AppearStart({required this.start, required super.child});

  final DateTime start;

  @override
  bool updateShouldNotify(_AppearStart oldWidget) => oldWidget.start != start;
}

class Appear extends StatefulWidget {
  const Appear({super.key, required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  State<Appear> createState() => _AppearState();
}

class _AppearState extends State<Appear> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 360));
  bool _decided = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_decided) return;
    _decided = true;
    final scope = context.dependOnInheritedWidgetOfExactType<_AppearStart>();
    final reduced = MediaQuery.disableAnimationsOf(context);
    final fresh = scope != null && DateTime.now().difference(scope.start).inMilliseconds < 700;
    if (reduced || !fresh) {
      _c.value = 1;
    } else {
      Future<void>.delayed(Duration(milliseconds: 40 * math.min(math.max(widget.index, 0), 8)), () {
        if (mounted) _c.forward();
      });
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) {
        final v = Curves.easeOutCubic.transform(_c.value);
        return Opacity(
          opacity: v,
          child: Transform.translate(offset: Offset(0, (1 - v) * 18), child: child),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Permukaan
// ---------------------------------------------------------------------------

/// Kartu datar. Warna teks & ikon di dalamnya otomatis menyesuaikan latar.
class FlatCard extends StatelessWidget {
  const FlatCard({
    super.key,
    required this.child,
    this.color,
    this.onTap,
    this.onLongPress,
    this.padding = const EdgeInsets.all(18),
    this.radius = hRadius,
    this.border = false,
    this.semanticLabel,
  });

  final Widget child;
  final Color? color;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final EdgeInsetsGeometry padding;
  final double radius;
  final bool border;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final bg = color ?? hc.card;
    final fg = color == null ? hc.ink : onColor(bg);
    Widget box = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(radius),
        border: border ? Border.all(color: hc.line) : null,
      ),
      child: DefaultTextStyle.merge(
        style: TextStyle(color: fg),
        child: IconTheme.merge(data: IconThemeData(color: fg), child: child),
      ),
    );
    if (onTap != null || onLongPress != null) {
      box = Pressable(onTap: onTap, onLongPress: onLongPress, semanticLabel: semanticLabel, child: box);
    }
    return box;
  }
}

/// Warna teks sekunder di dalam konteks saat ini (mis. di dalam kartu berwarna).
Color mutedText(BuildContext context, [double alpha = 0.66]) {
  final base = DefaultTextStyle.of(context).style.color ?? context.hc.ink;
  return base.withValues(alpha: alpha);
}

// ---------------------------------------------------------------------------
// Tombol
// ---------------------------------------------------------------------------

enum PillKind { primary, accent, soft, ghost, danger, onAnchor }

class PillButton extends StatelessWidget {
  const PillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.kind = PillKind.primary,
    this.large = false,
    this.busy = false,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final PillKind kind;
  final bool large;
  final bool busy;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final (Color bg, Color fg) = switch (kind) {
      PillKind.primary => (hc.ink, hc.paper),
      PillKind.accent => (Brand.lime, Brand.ink),
      PillKind.soft => (hc.muted, hc.ink),
      PillKind.ghost => (Colors.transparent, hc.ink),
      PillKind.danger => (hc.tone(Tone.coral).soft, hc.tone(Tone.coral).ink),
      PillKind.onAnchor => (hc.onAnchor.withValues(alpha: 0.12), hc.onAnchor),
    };
    final enabled = onPressed != null && !busy;
    final text = Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: context.tt.labelLarge?.copyWith(color: fg, fontSize: large ? 16 : 14),
    );
    final content = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (busy)
          SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: fg))
        else if (icon != null)
          Icon(icon, size: 20, color: fg),
        if (busy || icon != null) const SizedBox(width: 8),
        // Flexible hanya saat lebar pasti terbatas (expand); di Row bebas
        // Flexible tanpa batas lebar membuat layout error.
        if (expand) Flexible(child: text) else text,
      ],
    );
    return Opacity(
      opacity: onPressed == null ? 0.4 : 1,
      child: Pressable(
        onTap: enabled ? onPressed : null,
        haptic: true,
        scale: 0.95,
        child: Container(
          constraints: BoxConstraints(minHeight: large ? 58 : 48, minWidth: 48),
          padding: EdgeInsets.symmetric(horizontal: large ? 24 : 20, vertical: 10),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
          alignment: expand ? Alignment.center : null,
          child: content,
        ),
      ),
    );
  }
}

/// Tombol ikon bulat 48 dp (target sentuh nyaman) dengan tooltip dan lencana angka.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.background,
    this.foreground,
    this.badge = 0,
    this.size = 48,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final Color? background;
  final Color? foreground;
  final int badge;
  final double size;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final bg = background ?? hc.card;
    final fg = foreground ?? onColor(bg == Colors.transparent ? hc.paper : bg);
    return Tooltip(
      message: tooltip,
      child: Pressable(
        onTap: onPressed,
        semanticLabel: tooltip,
        scale: 0.92,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
              child: Icon(icon, size: size * 0.46, color: fg),
            ),
            if (badge > 0)
              Positioned(
                right: -4,
                top: -4,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                  decoration: BoxDecoration(
                    color: hc.tone(Tone.coral).strong,
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(color: hc.paper, width: 2),
                  ),
                  child: Text(badge > 99 ? '99+' : '$badge', style: context.tt.labelSmall?.copyWith(color: Brand.ink)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Label, chip, judul
// ---------------------------------------------------------------------------

class Tag extends StatelessWidget {
  const Tag(this.text, {super.key, this.tone = Tone.neutral, this.icon, this.strong = false, this.leading});

  final String text;
  final Tone tone;
  final IconData? icon;
  final bool strong;

  /// Pengganti ikon, mis. avatar tim kecil.
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final t = context.hc.tone(tone);
    final bg = strong ? t.strong : t.soft;
    final fg = strong ? t.onStrong : t.ink;
    return Container(
      padding: EdgeInsets.fromLTRB(leading != null ? 4 : (icon == null ? 10 : 8), 4, 10, 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(99)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null)
            ...[leading!, const SizedBox(width: 5)]
          else if (icon != null)
            ...[Icon(icon, size: 14, color: fg), const SizedBox(width: 4)],
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 220),
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.tt.labelMedium?.copyWith(color: fg),
            ),
          ),
        ],
      ),
    );
  }
}

/// Pil pilihan (filter, jenis catatan, tenggat cepat).
class ChoicePill extends StatelessWidget {
  const ChoicePill({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.count,
    this.icon,
    this.leading,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final int? count;
  final IconData? icon;

  /// Pengganti ikon, mis. avatar tim kecil.
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final bg = selected ? hc.ink : hc.card;
    final fg = selected ? hc.paper : hc.ink;
    return Pressable(
      onTap: onTap,
      haptic: true,
      scale: 0.94,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        constraints: const BoxConstraints(minHeight: 40),
        padding: EdgeInsets.fromLTRB(leading != null ? 8 : 16, 9, 16, 9),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(99),
          border: Border.all(color: selected ? hc.ink : hc.line),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leading != null)
              ...[leading!, const SizedBox(width: 8)]
            else if (icon != null)
              ...[Icon(icon, size: 16, color: fg), const SizedBox(width: 6)],
            Text(label, style: context.tt.labelLarge?.copyWith(color: fg)),
            if (count != null) ...[
              const SizedBox(width: 6),
              Text('$count', style: context.tt.labelMedium?.copyWith(color: fg.withValues(alpha: 0.6))),
            ],
          ],
        ),
      ),
    );
  }
}

/// Deretan pil yang bisa digeser ke samping.
class PillRow extends StatelessWidget {
  const PillRow({super.key, required this.children, this.padding = const EdgeInsets.symmetric(horizontal: hPage)});

  final List<Widget> children;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: padding,
      child: Row(children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          children[i],
        ],
      ]),
    );
  }
}

class ScreenTitle extends StatelessWidget {
  const ScreenTitle(this.title, {super.key, this.subtitle, this.trailing = const []});

  final String title;
  final String? subtitle;
  final List<Widget> trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.tt.displayLarge, maxLines: 2, overflow: TextOverflow.ellipsis),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                Text(subtitle!, style: context.tt.bodyMedium?.copyWith(color: context.hc.ink3)),
              ],
            ],
          ),
        ),
        for (final w in trailing) ...[const SizedBox(width: 8), w],
      ],
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.count, this.action, this.onAction, this.top = 24});

  final String text;
  final int? count;
  final String? action;
  final VoidCallback? onAction;
  final double top;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Padding(
      padding: EdgeInsets.only(top: top, bottom: 10),
      child: Row(
        children: [
          // Judul + jumlah mengisi semua sisa ruang, jadi tombol aksi selalu
          // menempel di kanan. (Flexible + Spacer membagi ruang separuh-separuh
          // sehingga tombol jatuh ke tengah.)
          Expanded(
            child: Row(children: [
              Flexible(child: Text(text, style: context.tt.titleLarge, maxLines: 1, overflow: TextOverflow.ellipsis)),
              if (count != null) ...[
                const SizedBox(width: 8),
                Container(
                  constraints: const BoxConstraints(minWidth: 26),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: hc.ink, borderRadius: BorderRadius.circular(99)),
                  child: Text('$count', textAlign: TextAlign.center, style: context.tt.labelMedium?.copyWith(color: hc.paper)),
                ),
              ],
            ]),
          ),
          if (action != null && onAction != null)
            Pressable(
              onTap: onAction,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
                child: Text(action!, style: context.tt.labelLarge?.copyWith(color: hc.tone(Tone.blue).ink)),
              ),
            ),
        ],
      ),
    );
  }
}

/// Tile ikon berwarna (gaya ikon flex: latar pastel + glyph gelap senada).
class IconTile extends StatelessWidget {
  const IconTile(this.icon, {super.key, this.tone = Tone.neutral, this.size = 44, this.strong = false});

  final IconData icon;
  final Tone tone;
  final double size;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final t = context.hc.tone(tone);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: strong ? t.strong : t.soft,
        borderRadius: BorderRadius.circular(size * 0.32),
      ),
      child: Icon(icon, size: size * 0.52, color: strong ? t.onStrong : t.ink),
    );
  }
}

// ---------------------------------------------------------------------------
// Progres
// ---------------------------------------------------------------------------

/// Progres bersegmen (Goal-Gradient): tiap segmen satu tugas, jadi sisa
/// pekerjaan terlihat makin sedikit. Lebih dari 12 tugas: bilah biasa.
class ProgressSegments extends StatelessWidget {
  const ProgressSegments({
    super.key,
    required this.done,
    required this.total,
    this.fill,
    this.track,
    this.height = 8,
  });

  final int done;
  final int total;
  final Color? fill;
  final Color? track;
  final double height;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final f = fill ?? Brand.blue;
    final tr = track ?? hc.muted;
    if (total <= 0) {
      return Container(height: height, decoration: BoxDecoration(color: tr, borderRadius: BorderRadius.circular(99)));
    }
    if (total > 12) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(99),
        child: Stack(children: [
          Container(height: height, color: tr),
          FractionallySizedBox(
            widthFactor: (done / total).clamp(0.0, 1.0).toDouble(),
            child: Container(height: height, color: f),
          ),
        ]),
      );
    }
    return Row(
      children: [
        for (var i = 0; i < total; i++) ...[
          if (i > 0) const SizedBox(width: 4),
          Expanded(
            child: AnimatedContainer(
              duration: Duration(milliseconds: 220 + i * 30),
              height: height,
              decoration: BoxDecoration(color: i < done ? f : tr, borderRadius: BorderRadius.circular(99)),
            ),
          ),
        ],
      ],
    );
  }
}

/// Kalimat penyemangat sesuai sisa pekerjaan.
String progressLine(int done, int total) {
  if (total == 0) return 'Belum ada tugas';
  final left = total - done;
  if (left == 0) return 'Semua $total tugas beres';
  if (left <= 2) return 'Tinggal $left lagi dari $total';
  return '$done dari $total tugas selesai';
}

// ---------------------------------------------------------------------------
// Orang
// ---------------------------------------------------------------------------

String initials(String? name) {
  final parts = (name ?? '').trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
  if (parts.isEmpty) return '?';
  final first = parts.first.characters.first;
  final second = parts.length > 1 ? parts[1].characters.first : '';
  return (first + second).toUpperCase();
}

Tone toneFor(String? seed) {
  const tones = [Tone.lavender, Tone.lime, Tone.blue, Tone.coral];
  final s = seed ?? '';
  var h = 0;
  for (final c in s.codeUnits) {
    h = (h * 31 + c) & 0x7fffffff;
  }
  return tones[h % tones.length];
}

/// Tampilan foto profil satu orang.
class AvatarLook {
  const AvatarLook({this.photo, this.cast, this.tone, this.googleUrl});

  /// Foto dari galeri (JPEG).
  final Uint8List? photo;

  /// Karakter trio dengan warna latar.
  final Cast? cast;
  final Tone? tone;

  /// Foto akun Google (butuh internet).
  final String? googleUrl;
}

/// Warna latar yang boleh dipilih untuk foto profil karakter.
const avatarTones = [Tone.lime, Tone.blue, Tone.lavender, Tone.coral];

/// Foto profil semua orang yang tersinkron. Diisi dari tabel profiles lewat
/// [listen] setelah login; dipakai [Avatar] di seluruh app.
abstract final class AvatarBook {
  static final ValueNotifier<int> version = ValueNotifier(0);
  static final Map<String, AvatarLook> _byId = {};

  /// Nama -> tampilan, hanya untuk nama yang unik (null = dipakai >1 orang).
  static final Map<String, AvatarLook?> _byName = {};
  static final Map<String, Uint8List> _decoded = {};
  static StreamSubscription<List<Map<String, dynamic>>>? _sub;

  static void listen(Stream<List<Map<String, dynamic>>> profiles) {
    _sub?.cancel();
    _sub = profiles.listen(_update, onError: (Object _) {});
  }

  static AvatarLook? parse({String? photo, String? preset, String? googleUrl}) {
    if (photo != null && photo.isNotEmpty) {
      var bytes = _decoded[photo];
      if (bytes == null) {
        bytes = _safeDecode(photo);
        if (bytes != null) _decoded[photo] = bytes;
      }
      if (bytes != null) return AvatarLook(photo: bytes);
    }
    // Belum memilih apa pun: foto akun Google jika ada. "inisial:nama" = inisial.
    if (preset == null || preset.isEmpty || preset == 'google:foto') {
      return googleUrl != null && googleUrl.startsWith('http') ? AvatarLook(googleUrl: googleUrl) : null;
    }
    final parts = preset.split(':');
    if (parts.length == 2) {
      final cast = Cast.values.where((c) => c.name == parts[0]).firstOrNull;
      final tone = avatarTones.where((t) => t.name == parts[1]).firstOrNull;
      if (cast != null) return AvatarLook(cast: cast, tone: tone ?? Tone.lime);
    }
    return null;
  }

  static Uint8List? _safeDecode(String data) {
    try {
      return base64Decode(data);
    } catch (_) {
      return null;
    }
  }

  static void _update(List<Map<String, dynamic>> rows) {
    _byId.clear();
    _byName.clear();
    final used = <String>{};
    for (final r in rows) {
      final look = parse(
        photo: r['avatar_data'] as String?,
        preset: r['avatar_preset'] as String?,
        googleUrl: r['avatar_url'] as String?,
      );
      final name = (r['display_name'] as String? ?? '').trim().toLowerCase();
      if (name.isNotEmpty) {
        _byName[name] = _byName.containsKey(name) ? null : look;
      }
      if (look == null) continue;
      final id = r['id'] as String?;
      if (id != null) _byId[id] = look;
      if (r['avatar_data'] is String) used.add(r['avatar_data'] as String);
    }
    _decoded.removeWhere((k, _) => !used.contains(k));
    version.value++;
  }

  static AvatarLook? find({String? userId, String? name}) {
    if (userId != null) return _byId[userId];
    final key = (name ?? '').trim().toLowerCase();
    return key.isEmpty ? null : _byName[key];
  }
}

/// Foto profil bulat: foto galeri, karakter trio, foto Google, atau inisial.
/// [userId] paling tepat; tanpa itu dicari dari [name] jika namanya unik.
class Avatar extends StatelessWidget {
  const Avatar(this.name, {super.key, this.size = 40, this.ring, this.userId, this.look});

  final String? name;
  final double size;
  final Color? ring;
  final String? userId;

  /// Paksa tampilan tertentu (pratinjau di pemilih foto profil).
  final AvatarLook? look;

  @override
  Widget build(BuildContext context) {
    if (look != null) return _build(context, look);
    return ValueListenableBuilder<int>(
      valueListenable: AvatarBook.version,
      builder: (context, _, __) => _build(context, AvatarBook.find(userId: userId, name: name)),
    );
  }

  Widget _initials(BuildContext context) {
    final t = context.hc.tone(toneFor(name));
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      color: t.strong,
      child: Text(
        initials(name),
        style: context.tt.labelLarge?.copyWith(color: t.onStrong, fontSize: size * 0.36, height: 1),
      ),
    );
  }

  Widget _build(BuildContext context, AvatarLook? look) {
    final px = (size * MediaQuery.devicePixelRatioOf(context)).round();
    final Widget face;
    if (look?.photo != null) {
      face = Image.memory(look!.photo!, width: size, height: size, fit: BoxFit.cover, gaplessPlayback: true, cacheWidth: px);
    } else if (look?.cast != null) {
      face = AvatarCharacter(cast: look!.cast!, tone: look.tone ?? Tone.lime, size: size);
    } else if (look?.googleUrl != null) {
      face = Image.network(
        look!.googleUrl!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        cacheWidth: px,
        errorBuilder: (context, _, __) => _initials(context),
      );
    } else {
      face = _initials(context);
    }
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: ring == null ? null : Border.all(color: ring!, width: 2),
      ),
      child: ClipOval(child: face),
    );
  }
}

/// Karakter trio di dalam lingkaran berwarna (foto profil karakter).
class AvatarCharacter extends StatelessWidget {
  const AvatarCharacter({super.key, required this.cast, required this.tone, required this.size});

  final Cast cast;
  final Tone tone;
  final double size;

  @override
  Widget build(BuildContext context) {
    final t = context.hc.tone(tone);
    final mascot = size * 1.25;
    return Container(
      width: size,
      height: size,
      color: t.strong,
      child: OverflowBox(
        maxWidth: mascot,
        maxHeight: mascot,
        alignment: const Alignment(0, -0.1),
        child: Transform.translate(
          offset: Offset(0, size * 0.12),
          child: Mascot(Pose.normal, who: cast, size: mascot, animate: false, props: false, interactive: false, onDark: t.strong.computeLuminance() < 0.4),
        ),
      ),
    );
  }
}

/// Tumpukan avatar (maks 4, sisanya "+n").
class AvatarStack extends StatelessWidget {
  const AvatarStack(this.names, {super.key, this.size = 30, this.ring});

  final List<String> names;
  final double size;
  final Color? ring;

  @override
  Widget build(BuildContext context) {
    final shown = names.take(4).toList();
    final extra = names.length - shown.length;
    final step = size * 0.68;
    final count = shown.length + (extra > 0 ? 1 : 0);
    if (count == 0) return const SizedBox.shrink();
    return SizedBox(
      height: size,
      width: step * (count - 1) + size,
      child: Stack(children: [
        for (var i = 0; i < shown.length; i++)
          Positioned(left: i * step, child: Avatar(shown[i], size: size, ring: ring ?? context.hc.card)),
        if (extra > 0)
          Positioned(
            left: shown.length * step,
            child: Container(
              width: size,
              height: size,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: context.hc.ink,
                shape: BoxShape.circle,
                border: Border.all(color: ring ?? context.hc.card, width: 2),
              ),
              child: Text('+$extra', style: context.tt.labelSmall?.copyWith(color: context.hc.paper)),
            ),
          ),
      ]),
    );
  }
}

// ---------------------------------------------------------------------------
// Kosong, rayakan, cap prestasi
// ---------------------------------------------------------------------------

/// Keadaan kosong yang memberi arah (bukan sekadar "tidak ada data").
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.pose,
    this.who = Cast.semi,
    this.group,
    required this.title,
    required this.message,
    this.action,
    this.compact = false,
    this.animateMascot = true,
  });

  final Pose pose;

  /// Maskot yang tampil (lihat pembagian di mascot.dart).
  final Cast who;

  /// Jika diisi, beberapa maskot tampil bersama (hanya pada versi tidak ringkas).
  final List<(Cast, Pose)>? group;
  final String title;
  final String message;
  final Widget? action;
  final bool compact;
  final bool animateMascot;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    if (compact) {
      return FlatCard(
        color: hc.card,
        padding: const EdgeInsets.fromLTRB(14, 12, 18, 12),
        child: Row(children: [
          Mascot(pose, who: who, size: 64, animate: animateMascot),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: context.tt.titleMedium),
              const SizedBox(height: 2),
              Text(message, style: context.tt.bodyMedium?.copyWith(color: hc.ink3)),
              if (action != null) ...[const SizedBox(height: 10), action!],
            ]),
          ),
        ]),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (group != null)
            MascotGroup(group!, size: 140, animate: animateMascot)
          else
            Mascot(pose, who: who, size: 148, animate: animateMascot),
          const SizedBox(height: 16),
          Text(title, textAlign: TextAlign.center, style: context.tt.titleLarge),
          const SizedBox(height: 6),
          Text(message, textAlign: TextAlign.center, style: context.tt.bodyLarge?.copyWith(color: hc.ink3)),
          if (action != null) ...[const SizedBox(height: 20), action!],
        ],
      ),
    );
  }
}

/// Cap prestasi bergerigi (ala perangko).
class Stamp extends StatelessWidget {
  const Stamp({super.key, required this.label, required this.caption, required this.icon, this.tone = Tone.lime, this.width = 120});

  final String label;
  final String caption;
  final IconData icon;
  final Tone tone;
  final double width;

  @override
  Widget build(BuildContext context) {
    final t = context.hc.tone(tone);
    return SizedBox(
      width: width,
      child: CustomPaint(
        painter: _StampPainter(color: t.soft),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: width - 44,
                width: double.infinity,
                decoration: BoxDecoration(color: t.strong, borderRadius: BorderRadius.circular(6)),
                child: Icon(icon, size: (width - 44) * 0.5, color: t.onStrong),
              ),
              const SizedBox(height: 8),
              Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: context.tt.labelLarge?.copyWith(color: t.ink, fontWeight: FontWeight.w800)),
              Text(caption, maxLines: 1, overflow: TextOverflow.ellipsis, style: context.tt.labelSmall?.copyWith(color: t.ink.withValues(alpha: 0.75))),
            ],
          ),
        ),
      ),
    );
  }
}

class _StampPainter extends CustomPainter {
  const _StampPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const r = 4.0;
    const gap = 11.0;
    final body = Path()..addRect(Offset.zero & size);
    final holes = Path();
    for (var x = gap / 2; x < size.width; x += gap) {
      holes.addOval(Rect.fromCircle(center: Offset(x, 0), radius: r));
      holes.addOval(Rect.fromCircle(center: Offset(x, size.height), radius: r));
    }
    for (var y = gap / 2; y < size.height; y += gap) {
      holes.addOval(Rect.fromCircle(center: Offset(0, y), radius: r));
      holes.addOval(Rect.fromCircle(center: Offset(size.width, y), radius: r));
    }
    canvas.drawPath(Path.combine(PathOperation.difference, body, holes), Paint()..color = color);
  }

  @override
  bool shouldRepaint(_StampPainter oldDelegate) => oldDelegate.color != color;
}

// ---------------------------------------------------------------------------
// Isian teks
// ---------------------------------------------------------------------------

InputDecoration fieldDecoration(BuildContext context, {String? hint, String? label, Widget? prefixIcon}) {
  final hc = context.hc;
  OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: width == 0 ? BorderSide.none : BorderSide(color: color, width: width),
      );
  return InputDecoration(
    hintText: hint,
    labelText: label,
    prefixIcon: prefixIcon,
    filled: true,
    fillColor: hc.card,
    hintStyle: context.tt.bodyLarge?.copyWith(color: hc.ink3),
    labelStyle: context.tt.bodyMedium?.copyWith(color: hc.ink3),
    contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
    border: border(hc.line, 0),
    enabledBorder: border(hc.line, 1),
    focusedBorder: border(Brand.blue, 2),
  );
}

// ---------------------------------------------------------------------------
// Sheet dan pesan
// ---------------------------------------------------------------------------

/// Semua dialog app memakai sheet bawah: dekat jempol (Fitts) dan bisa digeser tutup.
Future<T?> showHihuSheet<T>(BuildContext context, {required WidgetBuilder builder}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (sheetContext) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(sheetContext).bottom),
      child: builder(sheetContext),
    ),
  );
}

/// Kerangka isi sheet: judul, keterangan opsional, isi, lalu tombol di bawah.
class SheetBody extends StatelessWidget {
  const SheetBody({super.key, required this.title, this.message, this.children = const [], this.actions = const [], this.leading});

  final String title;
  final String? message;
  final List<Widget> children;
  final List<Widget> actions;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(hPage, 0, hPage, hPage),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (leading != null) ...[Center(child: leading!), const SizedBox(height: 12)],
          Text(title, style: context.tt.displaySmall),
          if (message != null) ...[
            const SizedBox(height: 6),
            Text(message!, style: context.tt.bodyLarge?.copyWith(color: context.hc.ink2)),
          ],
          if (children.isNotEmpty) const SizedBox(height: 18),
          ...children,
          if (actions.isNotEmpty) const SizedBox(height: 22),
          for (var i = 0; i < actions.length; i++) ...[
            if (i > 0) const SizedBox(height: 10),
            actions[i],
          ],
        ],
      ),
    );
  }
}

class SheetOption<T> {
  const SheetOption(this.value, this.label, this.icon, {this.subtitle, this.tone = Tone.neutral, this.danger = false, this.leading});

  final T value;
  final String label;
  final IconData icon;
  final String? subtitle;
  final Tone tone;
  final bool danger;

  /// Pengganti ubin ikon, mis. avatar tim.
  final Widget? leading;
}

/// Daftar pilihan aksi. Mengembalikan nilai pilihan, atau null jika ditutup.
Future<T?> showOptionsSheet<T>(BuildContext context, {required String title, String? message, required List<SheetOption<T>> options}) {
  return showHihuSheet<T>(
    context,
    builder: (sheetContext) => SheetBody(
      title: title,
      message: message,
      children: [
        for (final o in options)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: FlatCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              radius: 20,
              onTap: () => Navigator.pop(sheetContext, o.value),
              child: Row(children: [
                o.leading ?? IconTile(o.icon, tone: o.danger ? Tone.coral : o.tone, size: 40),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(
                      o.label,
                      style: sheetContext.tt.titleMedium?.copyWith(
                        color: o.danger ? sheetContext.hc.tone(Tone.coral).ink : null,
                      ),
                    ),
                    if (o.subtitle != null)
                      Text(o.subtitle!, style: sheetContext.tt.bodyMedium?.copyWith(color: sheetContext.hc.ink3)),
                  ]),
                ),
              ]),
            ),
          ),
      ],
    ),
  );
}

/// Pesan yang tetap muncul walau layar asalnya sudah ditutup (mis. hasil
/// unggahan yang selesai di latar).
final appMessenger = GlobalKey<ScaffoldMessengerState>();

void showGlobalMessage(String message, {String? actionLabel, VoidCallback? onAction}) {
  appMessenger.currentState
    ?..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(message),
      duration: Duration(milliseconds: onAction == null ? 3200 : 5000),
      action: onAction == null ? null : SnackBarAction(label: actionLabel ?? 'Buka', onPressed: onAction),
    ));
}

void showMessage(BuildContext context, String message, {String? actionLabel, VoidCallback? onAction}) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(message),
      duration: Duration(milliseconds: onAction == null ? 2600 : 4500),
      action: onAction == null ? null : SnackBarAction(label: actionLabel ?? 'Batal', onPressed: onAction),
    ));
}

/// Perayaan singkat untuk momen puncak (Peak-End Rule): maskot, judul, satu tombol.
/// Momen besar tim memakai [group] (duo/trio); momen pribadi cukup satu maskot.
Future<void> showCelebration(
  BuildContext context, {
  required String title,
  required String message,
  Pose pose = Pose.senang,
  Cast who = Cast.semi,
  List<(Cast, Pose)>? group,
}) {
  HapticFeedback.heavyImpact();
  final mascot = group != null
      ? MascotGroup(group, size: 130, onDark: true)
      : Mascot(pose, who: who, size: 170, onDark: true);
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Tutup',
    barrierColor: Colors.black54,
    transitionDuration: const Duration(milliseconds: 320),
    pageBuilder: (dialogContext, _, __) => Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Material(
          color: Colors.transparent,
          child: FlatCard(
            color: dialogContext.hc.anchor,
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                mascot,
                const SizedBox(height: 12),
                Text(title, textAlign: TextAlign.center, style: dialogContext.tt.displaySmall?.copyWith(color: dialogContext.hc.onAnchor)),
                const SizedBox(height: 6),
                Text(message, textAlign: TextAlign.center, style: dialogContext.tt.bodyLarge?.copyWith(color: dialogContext.hc.onAnchorMuted)),
                const SizedBox(height: 20),
                PillButton(label: 'Mantap', kind: PillKind.accent, expand: true, onPressed: () => Navigator.pop(dialogContext)),
              ],
            ),
          ),
        ),
      ),
    ),
    transitionBuilder: (dialogContext, animation, _, child) {
      final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutBack);
      return FadeTransition(
        opacity: animation,
        child: ScaleTransition(scale: Tween<double>(begin: 0.85, end: 1).animate(curved), child: child),
      );
    },
  );
}

// ---------------------------------------------------------------------------
// Memuat
// ---------------------------------------------------------------------------

/// Indikator yang baru muncul setelah 400 ms (Doherty Threshold): data lokal
/// biasanya sudah siap lebih cepat, jadi layar tidak berkedip spinner.
class DelayedSpinner extends StatefulWidget {
  const DelayedSpinner({super.key});

  @override
  State<DelayedSpinner> createState() => _DelayedSpinnerState();
}

class _DelayedSpinnerState extends State<DelayedSpinner> {
  bool _show = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 400), () {
      if (mounted) setState(() => _show = true);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_show) return const SizedBox(height: 48);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(strokeWidth: 2.5, color: context.hc.ink3),
        ),
      ),
    );
  }
}

/// Lingkaran centang besar (target sentuh 48 dp, lingkaran 26 dp).
class CheckCircle extends StatelessWidget {
  const CheckCircle({super.key, required this.checked, required this.onChanged, this.semanticLabel});

  final bool checked;
  final ValueChanged<bool>? onChanged;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Semantics(
      checked: checked,
      label: semanticLabel,
      child: Pressable(
        onTap: onChanged == null
            ? null
            : () {
                HapticFeedback.lightImpact();
                onChanged!(!checked);
              },
        scale: 0.85,
        child: SizedBox(
          width: 48,
          height: 48,
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOutBack,
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: checked ? Brand.lime : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(color: checked ? Brand.lime : hc.ink3, width: 2),
              ),
              child: checked ? const Icon(Icons.check_rounded, size: 18, color: Brand.ink) : null,
            ),
          ),
        ),
      ),
    );
  }
}

/// Titik status kecil (mis. di samping tanggal).
class Dot extends StatelessWidget {
  const Dot(this.color, {super.key, this.size = 8});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) =>
      Container(width: size, height: size, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
}

/// Membatasi angka hari untuk ditampilkan besar ("3", "hari lagi").
(String, String) countdownParts(DateTime due, {DateTime? now}) {
  final today = DateUtils.dateOnly(now ?? DateTime.now());
  final days = DateUtils.dateOnly(due).difference(today).inDays;
  if (days == 0) return ('Hari', 'ini');
  if (days == 1) return ('Besok', '');
  if (days > 1) return ('$days', 'hari lagi');
  return ('${math.min(-days, 999)}', 'hari lewat');
}
```

### `lib/ui/lomba_extras.dart`
```dart
import 'dart:typed_data';

import 'package:file_selector/file_selector.dart' as fs;
import 'package:flutter/material.dart';

import '../data/repositories.dart';
import '../domain/guidebook_import.dart';
import '../domain/labels.dart';
import '../domain/templates.dart';
import '../services/image_tools.dart';
import '../services/links.dart';
import 'kit.dart';
import 'theme.dart';
import 'widgets.dart';

// ---------------------------------------------------------------------------
// Logo lomba dan tim
// ---------------------------------------------------------------------------

/// Logo dari base64 di database (tampil offline), atau [fallback] jika kosong.
class LogoBadge extends StatelessWidget {
  const LogoBadge({super.key, required this.data, required this.fallback, this.size = 44, this.radius = 14});

  final String? data;
  final Widget fallback;
  final double size;
  final double radius;

  static final _cache = <String, Uint8List>{};

  static Uint8List? _bytes(String? data) {
    if (data == null || data.isEmpty) return null;
    final hit = _cache[data];
    if (hit != null) return hit;
    final bytes = logoBytes(data);
    if (bytes != null) {
      if (_cache.length > 40) _cache.clear();
      _cache[data] = bytes;
    }
    return bytes;
  }

  @override
  Widget build(BuildContext context) {
    final bytes = _bytes(data);
    if (bytes == null) return SizedBox(width: size, height: size, child: fallback);
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        width: size,
        height: size,
        color: Colors.white,
        child: Image.memory(bytes, fit: BoxFit.cover, gaplessPlayback: true, errorBuilder: (_, __, ___) => fallback),
      ),
    );
  }
}

/// Avatar tim: logo jika ada, kalau belum ada inisial berwarna dari nama tim.
/// Dipakai di semua tempat tim tampil, supaya tim selalu dikenali dari gambarnya.
class TeamAvatar extends StatelessWidget {
  const TeamAvatar({super.key, required this.name, this.logo, this.size = 40, this.radius});

  final String? name;
  final String? logo;
  final double size;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    final r = radius ?? size * 0.3;
    final t = context.hc.tone(toneFor(name));
    final clean = (name ?? '').trim();
    final initial = clean.isEmpty ? '?' : clean.characters.first.toUpperCase();
    final fallback = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: t.soft, borderRadius: BorderRadius.circular(r)),
      child: Text(
        initial,
        style: context.tt.labelLarge?.copyWith(fontSize: size * 0.44, fontWeight: FontWeight.w800, color: t.ink, height: 1),
      ),
    );
    return LogoBadge(data: logo, size: size, radius: r, fallback: fallback);
  }
}

/// Memilih gambar lalu mengecilkannya menjadi logo. null = batal atau gagal.
Future<String?> pickLogo(BuildContext context) async {
  final fs.XFile? file;
  try {
    file = await fs.openFile(acceptedTypeGroups: const [
      fs.XTypeGroup(label: 'Gambar', extensions: ['jpg', 'jpeg', 'png', 'webp'], mimeTypes: ['image/*']),
    ]);
  } catch (e) {
    if (context.mounted) showMessage(context, errorMessage(e));
    return null;
  }
  if (file == null) return null;
  final logo = await makeLogo(await file.readAsBytes());
  if (logo == null && context.mounted) showMessage(context, 'Gambar tidak bisa dibaca. Coba JPG atau PNG lain.');
  return logo;
}

/// Ganti/hapus logo lewat lembar pilihan.
Future<void> logoFlow(
  BuildContext context, {
  required bool hasLogo,
  required Future<void> Function(String? data) save,
}) async {
  final choice = await showOptionsSheet<String>(
    context,
    title: 'Logo',
    options: [
      SheetOption('pick', hasLogo ? 'Ganti logo' : 'Pilih logo', Icons.image_rounded, tone: Tone.blue),
      if (hasLogo) const SheetOption('remove', 'Hapus logo', Icons.hide_image_rounded, danger: true),
    ],
  );
  if (choice == null || !context.mounted) return;
  if (choice == 'remove') {
    await runAction(context, () => save(null), success: 'Logo dihapus');
    return;
  }
  final logo = await pickLogo(context);
  if (logo != null && context.mounted) await runAction(context, () => save(logo), success: 'Logo tersimpan');
}

// ---------------------------------------------------------------------------
// Tabel objektif: kriteria penilaian dan hadiah
// ---------------------------------------------------------------------------


/// Tabel kriteria penilaian, untuk lomba (kriteria umum) maupun per tahap.
class CriteriaTable extends StatelessWidget {
  const CriteriaTable({
    super.key,
    required this.title,
    required this.raw,
    required this.canEdit,
    required this.onSave,
    this.emptyText,
    this.withTitle = true,
  });

  final String title;
  final String? raw;
  final bool canEdit;
  final Future<void> Function(List<CriteriaRow> rows) onSave;
  final String? emptyText;
  final bool withTitle;

  @override
  Widget build(BuildContext context) {
    final criteria = decodeCriteria(raw);
    final total = criteria.fold<double>(0, (s, r) => s + (r.weight ?? 0));
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (withTitle)
        SectionTitle(
          title,
          count: criteria.isEmpty ? null : criteria.length,
          action: canEdit ? '+ Kriteria' : null,
          onAction: canEdit ? () => editCriteriaRow(context, criteria, null, onSave) : null,
        ),
      if (criteria.isEmpty)
        _EmptyLine(canEdit
            ? (emptyText ?? 'Salin kriteria dan bobot dari guidebook supaya tim tahu bagian mana yang paling dinilai.')
            : 'Belum ada kriteria.')
      else
        _Table(
          headers: const ['Kriteria', 'Bobot', 'Catatan'],
          flex: const [5, 2, 5],
          rows: [
            for (final r in criteria) [r.name, r.weight == null ? '–' : '${formatWeight(r.weight)}%', r.note],
          ],
          footer: total > 0 ? ['Total', '${formatWeight(total)}%', total == 100 ? '' : 'Belum 100%'] : null,
          onTapRow: canEdit ? (i) => editCriteriaRow(context, criteria, i, onSave) : null,
        ),
      if (!withTitle && canEdit)
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => editCriteriaRow(context, criteria, null, onSave),
            icon: const Icon(Icons.add_rounded),
            label: const Text('Kriteria'),
          ),
        ),
    ]);
  }
}

Future<void> editCriteriaRow(
BuildContext context,
List<CriteriaRow> rows,
int? index,
Future<void> Function(List<CriteriaRow> rows) save,
) async {
  final current = index == null ? null : rows[index];
  final result = await showHihuSheet<(String, CriteriaRow?)>(
    context,
    builder: (_) => _RowSheet<CriteriaRow>(
      title: index == null ? 'Kriteria baru' : 'Ubah kriteria',
      fields: const [('Kriteria', 'Mis. Orisinalitas ide'), ('Bobot (%)', 'Mis. 30'), ('Catatan', 'Opsional')],
      initial: current == null ? null : [current.name, formatWeight(current.weight), current.note],
      numericIndex: 1,
      canDelete: index != null,
      canMove: index != null && rows.length > 1,
      onResult: (values) => values == null
          ? null
          : CriteriaRow(name: values[0], weight: double.tryParse(values[1].replaceAll(',', '.')), note: values[2]),
    ),
  );
  if (result == null || !context.mounted) return;
  final next = [...rows];
  final i = index ?? -1;
  final (action, row) = result;
  switch (action) {
    case 'save':
      if (row == null) return;
      if (index == null) {
        next.add(row);
      } else {
        next[index] = row;
      }
    case 'delete':
      if (i >= 0) next.removeAt(i);
    case 'up':
      if (i > 0) next.insert(i - 1, next.removeAt(i));
    case 'down':
      if (i >= 0 && i < next.length - 1) next.insert(i + 1, next.removeAt(i));
  }
  if (context.mounted) await runAction(context, () => save(next));
}


class ObjectiveTables extends StatelessWidget {
  const ObjectiveTables({super.key, required this.card, required this.canEdit});

  final Map<String, dynamic> card;
  final bool canEdit;

  String get _cardId => card['id'] as String;

  @override
  Widget build(BuildContext context) {
    final prizes = decodePrizes(card['prizes_table'] as String?);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      CriteriaTable(
        title: 'Kriteria umum',
        raw: card['criteria_table'] as String?,
        canEdit: canEdit,
        emptyText: 'Kriteria yang berlaku untuk semua tahap. Kriteria khusus tiap tahap diisi di tahapnya.',
        onSave: (rows) => lombaExtras.setCriteria(_cardId, rows),
      ),
      SectionTitle(
        'Hadiah',
        count: prizes.isEmpty ? null : prizes.length,
        action: canEdit ? '+ Hadiah' : null,
        onAction: canEdit ? () => _editPrize(context, prizes, null) : null,
      ),
      if (prizes.isEmpty)
        _EmptyLine(canEdit ? 'Catat hadiah tiap peringkat, mis. Juara 1, Juara 2, Best Paper.' : 'Belum ada data hadiah.')
      else
        _Table(
          headers: const ['Peringkat', 'Hadiah'],
          flex: const [4, 7],
          rows: [for (final r in prizes) [r.rank, r.prize]],
          onTapRow: canEdit ? (i) => _editPrize(context, prizes, i) : null,
        ),
    ]);
  }

  Future<void> _editPrize(BuildContext context, List<PrizeRow> rows, int? index) async {
    final current = index == null ? null : rows[index];
    final result = await showHihuSheet<(String, PrizeRow?)>(
      context,
      builder: (_) => _RowSheet<PrizeRow>(
        title: index == null ? 'Hadiah baru' : 'Ubah hadiah',
        fields: const [('Peringkat', 'Mis. Juara 1'), ('Hadiah', 'Mis. Rp5.000.000 + sertifikat')],
        initial: current == null ? null : [current.rank, current.prize],
        canDelete: index != null,
        canMove: index != null && rows.length > 1,
        onResult: (values) => values == null ? null : PrizeRow(rank: values[0], prize: values[1]),
      ),
    );
    if (result == null || !context.mounted) return;
    final next = [...rows];
    final i = index ?? -1;
    final (action, row) = result;
    switch (action) {
      case 'save':
        if (row == null) return;
        if (index == null) {
          next.add(row);
        } else {
          next[index] = row;
        }
      case 'delete':
        if (i >= 0) next.removeAt(i);
      case 'up':
        if (i > 0) next.insert(i - 1, next.removeAt(i));
      case 'down':
        if (i >= 0 && i < next.length - 1) next.insert(i + 1, next.removeAt(i));
    }
    if (context.mounted) await runAction(context, () => lombaExtras.setPrizes(_cardId, next));
  }
}

class _EmptyLine extends StatelessWidget {
  const _EmptyLine(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(text, style: context.tt.bodyMedium?.copyWith(color: context.hc.ink3));
}

/// Tabel sederhana yang muat di layar HP: kolom proporsional, teks membungkus.
class _Table extends StatelessWidget {
  const _Table({required this.headers, required this.flex, required this.rows, this.footer, this.onTapRow});

  final List<String> headers;
  final List<int> flex;
  final List<List<String>> rows;
  final List<String>? footer;
  final ValueChanged<int>? onTapRow;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    Widget line(List<String> cells, {TextStyle? style, Color? color, VoidCallback? onTap}) {
      final content = Container(
        color: color,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          for (var i = 0; i < cells.length; i++) ...[
            if (i > 0) const SizedBox(width: 10),
            Expanded(flex: flex[i], child: Text(cells[i], style: style)),
          ],
        ]),
      );
      return onTap == null ? content : InkWell(onTap: onTap, child: content);
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: BoxDecoration(color: hc.card, border: Border.all(color: hc.line), borderRadius: BorderRadius.circular(18)),
        child: Column(children: [
          line(headers, style: context.tt.labelMedium?.copyWith(color: hc.ink3), color: hc.muted),
          for (var i = 0; i < rows.length; i++) ...[
            Divider(height: 1, color: hc.line),
            line(rows[i], style: context.tt.bodyMedium, onTap: onTapRow == null ? null : () => onTapRow!(i)),
          ],
          if (footer != null) ...[
            Divider(height: 1, color: hc.line),
            line(footer!, style: context.tt.labelLarge, color: hc.muted),
          ],
        ]),
      ),
    );
  }
}

/// Lembar isian satu baris tabel. Hasil: ('save', baris) / ('delete'|'up'|'down', null).
class _RowSheet<T> extends StatefulWidget {
  const _RowSheet({
    required this.title,
    required this.fields,
    required this.onResult,
    this.initial,
    this.numericIndex,
    this.canDelete = false,
    this.canMove = false,
  });

  final String title;
  final List<(String, String)> fields;
  final List<String>? initial;
  final int? numericIndex;
  final bool canDelete;
  final bool canMove;
  final T? Function(List<String>? values) onResult;

  @override
  State<_RowSheet<T>> createState() => _RowSheetState<T>();
}

class _RowSheetState<T> extends State<_RowSheet<T>> {
  late final _controllers = [
    for (var i = 0; i < widget.fields.length; i++) TextEditingController(text: widget.initial?[i] ?? ''),
  ];

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    final values = _controllers.map((c) => c.text.trim()).toList();
    if (values.first.isEmpty) {
      showMessage(context, '${widget.fields.first.$1} wajib diisi');
      return;
    }
    Navigator.pop(context, ('save', widget.onResult(values)));
  }

  @override
  Widget build(BuildContext context) {
    return SheetBody(
      title: widget.title,
      children: [
        for (var i = 0; i < widget.fields.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TextField(
              controller: _controllers[i],
              autofocus: i == 0 && widget.initial == null,
              keyboardType: i == widget.numericIndex ? const TextInputType.numberWithOptions(decimal: true) : null,
              textCapitalization: TextCapitalization.sentences,
              maxLines: i == widget.fields.length - 1 ? 3 : 1,
              minLines: 1,
              style: context.tt.bodyLarge,
              decoration: fieldDecoration(context, label: widget.fields[i].$1, hint: widget.fields[i].$2),
            ),
          ),
        if (widget.canMove || widget.canDelete)
          Wrap(spacing: 8, runSpacing: 8, children: [
            if (widget.canMove) ...[
              PillButton(label: 'Naikkan', icon: Icons.arrow_upward_rounded, kind: PillKind.soft, onPressed: () => Navigator.pop(context, ('up', null))),
              PillButton(label: 'Turunkan', icon: Icons.arrow_downward_rounded, kind: PillKind.soft, onPressed: () => Navigator.pop(context, ('down', null))),
            ],
            if (widget.canDelete)
              PillButton(label: 'Hapus', icon: Icons.delete_outline_rounded, kind: PillKind.danger, onPressed: () => Navigator.pop(context, ('delete', null))),
          ]),
      ],
      actions: [PillButton(label: 'Simpan', icon: Icons.check_rounded, kind: PillKind.accent, large: true, expand: true, onPressed: _save)],
    );
  }
}

// ---------------------------------------------------------------------------
// Ringkasan lomba untuk grup WA
// ---------------------------------------------------------------------------

Future<String> buildLombaSummary(String cardId) async {
  final card = await cardRepo.watchCard(cardId).first;
  final stages = await taskRepo.watchStages(cardId).first;
  final tasks = await taskRepo.watchTasks(cardId).first;
  final notes = await noteRepo.watchNotes(cardId).first;
  if (card == null) return '';
  final open = tasks.where((t) => t['done_at'] == null).toList();
  final done = tasks.length - open.length;
  final next = stages.where((s) => s['outcome'] == null).toList();
  final decision = notes.where((n) => n['kind'] == 'keputusan').toList();
  final buffer = StringBuffer()
    ..writeln('*${card['title']}*')
    ..writeln('${cardKindLabels[card['kind']] ?? 'Lomba'} · ${cardStatusLabels[card['status']] ?? ''}');
  if (next.isNotEmpty) {
    final due = parseTime(next.first['due_at']);
    buffer.writeln('Tahap sekarang: ${next.first['title']}${due == null ? '' : ' (${formatDate(due)}, ${relativeDays(due).toLowerCase()})'}');
  }
  buffer.writeln('Progres: $done/${tasks.length} tugas selesai');
  if (open.isNotEmpty) {
    buffer.writeln('\nBelum selesai:');
    for (final t in open.take(10)) {
      final due = parseTime(t['due_at']);
      buffer.writeln('• ${t['title']} — ${t['assignee_name'] ?? 'belum ada PJ'}${due == null ? '' : ' (${formatDate(due)})'}');
    }
    if (open.length > 10) buffer.writeln('• +${open.length - 10} tugas lain');
  }
  if (decision.isNotEmpty) {
    final body = (decision.first['body'] as String? ?? '').replaceAll('\n', ' ');
    buffer.writeln('\nKeputusan terbaru: "${body.length > 160 ? '${body.substring(0, 160)}…' : body}"');
  }
  buffer.write('\n— dari Ngambisyuk');
  return buffer.toString();
}

Future<void> shareLombaSummary(BuildContext context, String cardId) async {
  final text = await buildLombaSummary(cardId);
  if (text.isEmpty || !context.mounted) return;
  final ok = await shareToWhatsApp(text);
  if (!ok && context.mounted) showMessage(context, 'WhatsApp tidak bisa dibuka');
}

// ---------------------------------------------------------------------------
// Duplikat lomba
// ---------------------------------------------------------------------------

/// Menyalin lomba ke tim pilihan. Mengembalikan id lomba baru.
Future<String?> duplicateLombaFlow(BuildContext context, {required String cardId, required String title}) async {
  final teams = (await teamRepo.watchMyTeams().first).where((t) => t['id'] != null).toList();
  if (!context.mounted) return null;
  if (teams.isEmpty) {
    showMessage(context, 'Kamu perlu jadi anggota tim untuk menduplikat lomba');
    return null;
  }
  String? teamId = teams.length == 1 ? teams.first['id'] as String : null;
  teamId ??= await showOptionsSheet<String>(
    context,
    title: 'Salin "$title" ke tim',
    message: 'Tahapan, tugas, kategori, folder, dan tabel objektif ikut tersalin. Tanggal, penugasan, catatan, dan berkas tidak.',
    options: [
      for (final t in teams)
        SheetOption(t['id'] as String, t['name'] as String? ?? 'Tim', Icons.groups_rounded,
            tone: toneFor(t['name'] as String?),
            leading: TeamAvatar(name: t['name'] as String?, logo: t['logo_data'] as String?)),
    ],
  );
  if (teamId == null || !context.mounted) return null;
  String? newId;
  final target = teamId;
  final ok = await runAction(
    context,
    () async => newId = await lombaExtras.duplicate(sourceCardId: cardId, teamId: target),
    success: 'Lomba disalin. Atur tanggal tahapan yang baru.',
  );
  return ok ? newId : null;
}
```

### `lib/ui/mascot.dart`
```dart
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

part 'mascot_data.dart';

/// Pose maskot. Bentuk tiap maskot (Cast) berasal dari tool/mascot.py,
/// sumber yang sama dengan ikon app dan gambar pratinjau di docs/gambar.
///
/// Siapa tampil di mana:
/// * Semi: tab Tim, anggota, undangan. Wajah tim.
/// * Heksa: tab Hari ini, catatan, simpan dari WhatsApp.
/// * Koko: tab Lomba, isi card (tahap, deadline, hasil), dan error.
/// * Bersama ([MascotGroup]): layar masuk, belum punya tim, card juara/finalis.
enum Pose { normal, halo, senang, mikir, panik, tidur, juara, baca }

class _Layer {
  const _Layer(this.role, this.d, {this.stroke = 0, this.alpha = 1, this.prop = false});

  final String role;
  final String d;
  final double stroke;
  final double alpha;

  /// Hiasan (konfeti, tanda tanya, zz). Disembunyikan saat props = false.
  final bool prop;
}

class _Eyes {
  const _Eyes(this.style, this.dx, this.dy);

  /// 'open', 'lid' (atas terpotong datar), 'wide', 'happy', 'closed', atau
  /// 'none' (wajah digambar lewat lapisan biasa).
  final String style;

  /// Arah pandang sebagai vektor satuan; (0, 0) = lurus ke depan.
  final double dx;
  final double dy;
}

class _EyeSpot {
  const _EyeSpot(this.x, this.y, this.r);

  final double x;
  final double y;
  final double r;
}

class _PoseData {
  const _PoseData({required this.eyes, required this.tilt, required this.layers});

  final _Eyes eyes;
  final double tilt;
  final List<_Layer> layers;
}

class _CastData {
  const _CastData({
    required this.name,
    required this.eyeMode,
    required this.eyeSpots,
    required this.pupilRatio,
    required this.lidCut,
    required this.arcHalf,
    required this.arcLift,
    required this.arcStroke,
    required this.variants,
    required this.poses,
  });

  final String name;

  /// 'sclera' (mata putih + pupil) atau 'dot' (mata titik tinta).
  final String eyeMode;
  final List<_EyeSpot> eyeSpots;
  final double pupilRatio;
  final double lidCut;
  final double arcHalf;
  final double arcLift;
  final double arcStroke;
  final Map<String, Map<String, int>> variants;
  final Map<Pose, _PoseData> poses;
}

/// Nama maskot untuk teks dan pembaca layar.
extension CastName on Cast {
  String get label => _cast[this]!.name;
}

final Map<String, Path> _pathCache = {};

/// Parser kecil untuk path dari tool/mascot.py: M, L, C, Q, Z, dan E (elips).
Path _parsePath(String d) => _pathCache.putIfAbsent(d, () {
      final path = Path();
      final t = d.split(' ');
      var i = 0;
      double n() => double.parse(t[i++]);
      while (i < t.length) {
        final cmd = t[i++];
        switch (cmd) {
          case 'M':
            path.moveTo(n(), n());
          case 'L':
            path.lineTo(n(), n());
          case 'C':
            path.cubicTo(n(), n(), n(), n(), n(), n());
          case 'Q':
            path.quadraticBezierTo(n(), n(), n(), n());
          case 'Z':
            path.close();
          case 'E':
            final cx = n();
            final cy = n();
            final rx = n();
            final ry = n();
            path.addOval(Rect.fromCenter(center: Offset(cx, cy), width: rx * 2, height: ry * 2));
        }
      }
      return path;
    });

class _MascotPainter extends CustomPainter {
  _MascotPainter({
    required this.who,
    required this.pose,
    required this.variant,
    required this.blink,
    required this.lift,
    required this.stretch,
    required this.look,
    required this.props,
  });

  final Cast who;
  final Pose pose;
  final String variant;
  final double blink;
  final double lift;
  final double stretch;
  final Offset? look;
  final bool props;

  _CastData get _data => _cast[who]!;

  Color _color(String role) => Color(_data.variants[variant]?[role] ?? 0xFF000000);

  @override
  void paint(Canvas canvas, Size size) {
    final data = _data.poses[pose]!;
    final s = size.shortestSide / 300;
    canvas.save();
    canvas.translate((size.width - 300 * s) / 2, (size.height - 300 * s) / 2);
    canvas.scale(s);

    canvas.translate(150, 262 - lift);
    canvas.rotate(data.tilt * math.pi / 180);
    canvas.scale(1 / stretch, stretch);
    canvas.translate(-150, -262);

    // Lapisan bernama 'eyes' menandai urutan mata (di atas badan, di bawah aksesori).
    for (final l in data.layers) {
      if (l.role == 'eyes') {
        _drawEyes(canvas, data.eyes);
      } else if (props || !l.prop) {
        _drawLayer(canvas, l);
      }
    }
    canvas.restore();
  }

  void _drawLayer(Canvas canvas, _Layer l) {
    final paint = Paint()
      ..isAntiAlias = true
      ..color = _color(l.role).withValues(alpha: l.alpha);
    if (l.stroke > 0) {
      paint
        ..style = PaintingStyle.stroke
        ..strokeWidth = l.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
    }
    canvas.drawPath(_parsePath(l.d), paint);
  }

  void _drawEyes(Canvas canvas, _Eyes e) {
    if (e.style == 'none') return;
    final cast = _data;
    final white = Paint()..color = _color('eyeWhite');
    final ink = Paint()..color = _color('pupil');
    // Arah pandang dari luar (mis. melirik teman dalam MascotGroup) hanya untuk mata terbuka.
    final dir = (look != null && (e.style == 'open' || e.style == 'lid')) ? look! : Offset(e.dx, e.dy);
    final open = 1 - 0.92 * blink;
    for (final spot in cast.eyeSpots) {
      final c = Offset(spot.x, spot.y);
      final r = spot.r;
      if (e.style == 'happy' || e.style == 'closed') {
        final half = r * cast.arcHalf;
        final lift = half * cast.arcLift * 2;
        final p = Path();
        if (e.style == 'happy') {
          p
            ..moveTo(c.dx - half, c.dy + lift / 2)
            ..cubicTo(c.dx - half * 0.6, c.dy - lift, c.dx + half * 0.6, c.dy - lift, c.dx + half, c.dy + lift / 2);
        } else {
          p
            ..moveTo(c.dx - half, c.dy)
            ..cubicTo(c.dx - half * 0.6, c.dy + lift, c.dx + half * 0.6, c.dy + lift, c.dx + half, c.dy);
        }
        canvas.drawPath(
          p,
          Paint()
            ..color = _color('eyeStroke')
            ..style = PaintingStyle.stroke
            ..strokeWidth = cast.arcStroke
            ..strokeCap = StrokeCap.round,
        );
        continue;
      }
      canvas.save();
      if (e.style == 'lid') {
        // Kelopak setengah turun: bagian atas mata terpotong datar.
        canvas.clipRect(Rect.fromLTRB(c.dx - r * 2, c.dy - r * cast.lidCut, c.dx + r * 2, c.dy + r * 3));
      }
      if (e.style == 'wide') {
        // Kaget: mata putih membesar, pupil mengecil di tengah.
        final rw = r * (cast.eyeMode == 'sclera' ? 1.12 : 1.75);
        final oval = Rect.fromCenter(center: c, width: rw * 2, height: rw * 2 * open);
        canvas.drawOval(oval, white);
        canvas.clipPath(Path()..addOval(oval));
        canvas.drawCircle(c, rw * 0.28, ink);
      } else if (cast.eyeMode == 'sclera') {
        // Mata putih; pupil menempel di tepi sesuai arah pandang.
        final oval = Rect.fromCenter(center: c, width: r * 2, height: r * 2 * open);
        canvas.drawOval(oval, white);
        canvas.clipPath(Path()..addOval(oval));
        final pr = r * cast.pupilRatio;
        canvas.drawCircle(c + dir * (r - pr), pr, ink);
      } else {
        // Mata titik tinta.
        canvas.drawOval(
          Rect.fromCenter(center: c + dir * (r * 0.35), width: r * 2, height: r * 2.3 * open),
          ink,
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_MascotPainter old) =>
      old.who != who ||
      old.pose != pose ||
      old.variant != variant ||
      old.blink != blink ||
      old.lift != lift ||
      old.stretch != stretch ||
      old.look != look ||
      old.props != props;
}

/// Satu maskot. Berkedip sesekali, dan melompat kecil saat diketuk.
/// Varian warna otomatis mengikuti latar terang atau gelap.
class Mascot extends StatefulWidget {
  const Mascot(
    this.pose, {
    super.key,
    this.who = Cast.semi,
    this.size = 96,
    this.onDark,
    this.animate = true,
    this.look,
    this.props = true,
    this.phase = 0,
    this.semanticLabel,
    this.interactive = true,
  });

  final Pose pose;
  final Cast who;
  final double size;

  /// null = ikut tema (mode gelap memakai varian 'gelap').
  final bool? onDark;
  final bool animate;

  /// Arah pandang pengganti (vektor satuan), untuk melirik maskot lain.
  final Offset? look;

  /// false = tanpa hiasan (konfeti, tanda tanya, zz).
  final bool props;

  /// Awal gerak mengambang (0..1), supaya beberapa maskot tidak bergerak serempak.
  final double phase;
  final String? semanticLabel;

  /// false = maskot tidak menangkap ketukan (dipakai di dalam tombol, avatar,
  /// dan kartu yang bisa diketuk, supaya ketukan sampai ke tombolnya).
  final bool interactive;

  @override
  State<Mascot> createState() => _MascotState();
}

class _MascotState extends State<Mascot> with TickerProviderStateMixin {
  late final AnimationController _idle =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 2800), value: widget.phase);
  late final AnimationController _blink =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 140));
  late final AnimationController _hop =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 520));
  final _random = math.Random();
  Timer? _blinkTimer;
  bool _reduced = false;

  bool get _alive => widget.animate && !_reduced;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduced = MediaQuery.disableAnimationsOf(context);
    _sync();
  }

  @override
  void didUpdateWidget(Mascot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.animate != widget.animate || oldWidget.size != widget.size) _sync();
  }

  void _sync() {
    if (_alive) {
      // Mengambang pelan hanya untuk maskot besar, supaya list tetap tenang.
      if (widget.size >= 110 && !_idle.isAnimating) _idle.repeat();
      if (widget.size < 110 && _idle.isAnimating) _idle.stop();
      _blinkTimer ??= _scheduleBlink();
    } else {
      _idle.stop();
      _blinkTimer?.cancel();
      _blinkTimer = null;
    }
  }

  Timer _scheduleBlink() => Timer(Duration(milliseconds: 2400 + _random.nextInt(3200)), () async {
        if (!mounted) return;
        await _blink.forward();
        if (!mounted) return;
        await _blink.reverse();
        if (!mounted) return;
        _blinkTimer = _alive ? _scheduleBlink() : null;
      });

  void _onTap() {
    if (!_alive) return;
    HapticFeedback.selectionClick();
    _hop.forward(from: 0);
  }

  @override
  void dispose() {
    _blinkTimer?.cancel();
    _idle.dispose();
    _blink.dispose();
    _hop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = widget.onDark ?? Theme.of(context).brightness == Brightness.dark;
    final variant = dark ? 'gelap' : 'terang';
    return Semantics(
      image: true,
      label: widget.semanticLabel ?? '${widget.who.label}, maskot Ngambisyuk',
      child: GestureDetector(
        // Tanpa onTap, maskot tidak ikut berebut ketukan dengan tombol di luarnya.
        onTap: widget.interactive && _alive ? _onTap : null,
        behavior: widget.interactive && _alive ? HitTestBehavior.opaque : HitTestBehavior.deferToChild,
        child: RepaintBoundary(
          child: AnimatedBuilder(
            animation: Listenable.merge([_idle, _blink, _hop]),
            builder: (context, _) {
              final hop = math.sin(math.pi * _hop.value);
              final bob = _idle.isAnimating ? 3 * math.sin(2 * math.pi * _idle.value) : 0.0;
              return CustomPaint(
                size: Size.square(widget.size),
                painter: _MascotPainter(
                  who: widget.who,
                  pose: widget.pose,
                  variant: variant,
                  blink: _blink.value,
                  lift: bob + 26 * hop,
                  stretch: 1 + 0.06 * hop,
                  look: widget.look,
                  props: widget.props,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Dua atau tiga maskot tampil bersama, berdiri berdempetan.
///
/// Urutan kiri ke kanan. Pada trio, yang di tengah paling besar dan paling depan;
/// pada duo, yang kanan. Hanya yang paling depan memakai hiasan; yang lain
/// melirik ke arahnya. Tiap maskot tetap bisa diketuk sendiri-sendiri.
class MascotGroup extends StatelessWidget {
  const MascotGroup(this.members, {super.key, this.size = 150, this.onDark, this.animate = true, this.semanticLabel});

  final List<(Cast, Pose)> members;

  /// Tinggi kelompok (= ukuran maskot paling depan).
  final double size;
  final bool? onDark;
  final bool animate;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final n = members.length;
    final front = n.isOdd ? n ~/ 2 : n - 1;
    final sizes = [for (var i = 0; i < n; i++) (i == front || n < 3) ? size : size * _groupSide];
    final lefts = <double>[];
    var x = 0.0;
    for (final s in sizes) {
      lefts.add(x);
      x += s * (1 - _groupOverlap);
    }
    final width = lefts.last + sizes.last;
    final order = [for (var i = 0; i < n; i++) if (i != front) i, front];
    return Semantics(
      image: true,
      label: semanticLabel ?? '${members.map((m) => m.$1.label).join(', ')}, maskot Ngambisyuk',
      child: ExcludeSemantics(
        child: SizedBox(
          width: width,
          height: size,
          child: Stack(clipBehavior: Clip.none, children: [
            for (final i in order)
              Positioned(
                left: lefts[i],
                bottom: 0,
                child: Mascot(
                  members[i].$2,
                  who: members[i].$1,
                  size: sizes[i],
                  onDark: onDark,
                  animate: animate,
                  props: i == front,
                  look: i == front ? null : Offset(i < front ? 0.925 : -0.925, -0.381),
                  phase: i / n,
                ),
              ),
          ]),
        ),
      ),
    );
  }
}
```

### `lib/ui/mascot_data.dart`
```dart
// DIBUAT OTOMATIS oleh tool/mascot.py. Jangan diedit manual:
// ubah bentuknya di tool/mascot.py lalu jalankan ulang.

part of 'mascot.dart';

/// Trio maskot Ngambisyuk.
enum Cast {
  /// Semanggi biru, wajah tim: empat lingkaran menyatu. Ramah, mata beda ukuran, suka melirik.
  semi,
  /// Segi enam lime, si kalem: rapi mencatat dan mengurus tugas harian. Mata titik.
  heksa,
  /// Kartu lomba coral, si heboh: gampang panik, paling semangat merayakan. Matanya menempel.
  koko,
}

const _cast = <Cast, _CastData>{
  Cast.semi: _CastData(
    name: 'Semi',
    eyeMode: 'sclera',
    eyeSpots: [_EyeSpot(121.0, 152.0, 25.0), _EyeSpot(172.0, 146.0, 30.0)],
    pupilRatio: 0.48,
    lidCut: 0.12,
    arcHalf: 0.72,
    arcLift: 0.5,
    arcStroke: 8.0,
    variants: {
      'terang': {
        'body': 0xFF3760F9,
        'c1': 0xFFD2FC59,
        'c2': 0xFFFF7B67,
        'c3': 0xFF3760F9,
        'drop': 0xFF3760F9,
        'eyeStroke': 0xFF17161B,
        'eyeWhite': 0xFFFFFFFF,
        'mark': 0xFF17161B,
        'mouth': 0xFF17161B,
        'paper': 0xFFFFFFFF,
        'paperLine': 0xFFB9B7F7,
        'pupil': 0xFF17161B,
        'trophy': 0xFFD2FC59,
        'trophyMark': 0xFF17161B,
      },
      'gelap': {
        'body': 0xFF4A6DFF,
        'c1': 0xFFD2FC59,
        'c2': 0xFFFF7B67,
        'c3': 0xFFDAD9FB,
        'drop': 0xFF8FA6FF,
        'eyeStroke': 0xFF17161B,
        'eyeWhite': 0xFFFFFFFF,
        'mark': 0xFFDAD9FB,
        'mouth': 0xFF17161B,
        'paper': 0xFFFFFFFF,
        'paperLine': 0xFFB9B7F7,
        'pupil': 0xFF17161B,
        'trophy': 0xFFD2FC59,
        'trophyMark': 0xFF17161B,
      },
    },
    poses: {
      Pose.normal: _PoseData(
        eyes: _Eyes('open', 0.707, -0.707),
        tilt: 0.0,
        layers: [
          _Layer('body', 'E 104 118 52 52 E 196 118 52 52 E 104 208 52 52 E 196 208 52 52 E 150 163 66 60'),
          _Layer('eyes', ''),
        ],
      ),
      Pose.halo: _PoseData(
        eyes: _Eyes('open', 0.581, 0.814),
        tilt: -8.0,
        layers: [
          _Layer('body', 'E 104 118 52 52 E 196 118 52 52 E 104 208 52 52 E 196 208 52 52 E 150 163 66 60'),
          _Layer('eyes', ''),
          _Layer('mouth', 'M 135 192 L 161 192 C 161 205.3 135 205.3 135 192 Z'),
          _Layer('mark', 'M 250.1 46.7 C 255.6 48.7 258.8 54.3 257.8 60.1 M 254.2 35.4 C 265.2 39.4 271.7 50.7 269.6 62.2', stroke: 6.0, prop: true),
        ],
      ),
      Pose.senang: _PoseData(
        eyes: _Eyes('happy', 0.0, 0.0),
        tilt: 0.0,
        layers: [
          _Layer('body', 'E 104 112.2 52 54.1 E 196 112.2 52 54.1 E 104 205.8 52 54.1 E 196 205.8 52 54.1 E 150 159 66 62.4'),
          _Layer('eyes', ''),
          _Layer('mouth', 'M 126 194 L 168 194 C 168 213.9 126 213.9 126 194 Z'),
          _Layer('c1', 'E 40 70 7 7', prop: true),
          _Layer('c2', 'M 246.7 43.5 L 265.8 54.5 C 267.5 55.5 269.6 54.9 270.6 53.2 C 271.5 51.6 271 49.4 269.3 48.5 L 250.2 37.5 C 248.5 36.5 246.4 37.1 245.4 38.8 C 244.5 40.4 245 42.6 246.7 43.5 Z', prop: true),
          _Layer('c1', 'M 272.6 110.3 L 277.1 128.1 L 259.8 123.5 Z', prop: true),
          _Layer('c3', 'M 25.4 148.5 L 39.1 136.9 C 40.6 135.7 40.8 133.4 39.6 132 C 38.3 130.5 36.1 130.3 34.6 131.5 L 20.9 143.1 C 19.4 144.3 19.2 146.6 20.4 148 C 21.7 149.5 23.9 149.7 25.4 148.5 Z', prop: true),
          _Layer('c2', 'E 64 30 5 5', prop: true),
        ],
      ),
      Pose.mikir: _PoseData(
        eyes: _Eyes('open', -0.625, -0.781),
        tilt: -6.0,
        layers: [
          _Layer('body', 'E 104 118 52 52 E 196 118 52 52 E 104 208 52 52 E 196 208 52 52 E 150 163 66 60'),
          _Layer('eyes', ''),
          _Layer('mouth', 'M 152 200 L 168 196', stroke: 6.0),
          _Layer('mark', 'M 239 46 C 239 30 262 28 262 44 C 262 54 250 54 250 65', stroke: 7.0, prop: true),
          _Layer('mark', 'E 250 78 5 5', prop: true),
        ],
      ),
      Pose.panik: _PoseData(
        eyes: _Eyes('none', 0.0, 0.0),
        tilt: 0.0,
        layers: [
          _Layer('body', 'E 104 118 52 52 E 196 118 52 52 E 104 208 52 52 E 196 208 52 52 E 150 163 66 60'),
          _Layer('eyeWhite', 'E 121 152 27 27 E 172 146 32 32'),
          _Layer('pupil', 'E 124 150 6.5 6.5'),
          _Layer('pupil', 'M 172 144 L 172.6 143.7 L 173.4 143.6 L 174.3 143.7 L 175.1 144.2 L 175.9 145 L 176.4 146 L 176.7 147.3 L 176.6 148.6 L 176 150 L 175 151.3 L 173.7 152.3 L 172 152.9 L 170.1 153 L 168.1 152.7 L 166.3 151.7 L 164.6 150.3 L 163.4 148.3 L 162.7 146 L 162.6 143.5 L 163.2 140.9 L 164.5 138.5 L 166.5 136.5 L 169.1 135 L 172 134.2 L 175.2 134.2 L 178.3 135.1 L 181.2 136.8 L 183.6 139.3 L 185.3 142.4 L 186.2 146 L 186.1 149.8 L 185 153.5 L 182.9 156.9 L 179.9 159.7 L 176.2 161.7 L 172 162.7 L 167.6 162.5 L 163.3 161.1 L 159.4 158.6 L 156.2 155.1 L 153.9 150.8 L 152.9 146 L 153.1 140.9 L 154.7 136 L 157.6 131.6 L 161.6 128 L 166.5 125.6 L 172 124.4 L 177.7 124.8 L 183.2 126.6 L 188.1 129.9 L 192.1 134.4 L 194.8 139.9 L 196 146', stroke: 4.5),
          _Layer('mouth', 'M 131 200 Q 133.8 196 136.7 200 Q 139.5 204 142.3 200 Q 145.2 196 148 200 Q 150.8 204 153.7 200 Q 156.5 196 159.3 200 Q 162.2 204 165 200', stroke: 6.0),
          _Layer('drop', 'M 246 54.4 C 250.4 64.3 257 70.9 257 77 C 257 83.5 252.1 87.4 246 87.4 C 239.9 87.4 235 83.5 235 77 C 235 70.9 241.6 64.3 246 54.4 Z', prop: true),
        ],
      ),
      Pose.tidur: _PoseData(
        eyes: _Eyes('closed', 0.0, 0.0),
        tilt: 0.0,
        layers: [
          _Layer('body', 'E 104 123.8 52 49.9 E 196 123.8 52 49.9 E 104 210.2 52 49.9 E 196 210.2 52 49.9 E 150 167 66 57.6'),
          _Layer('eyes', ''),
          _Layer('mouth', 'E 150 198 6 7'),
          _Layer('mark', 'M 224 62 L 240 62 L 224 78 L 240 78', stroke: 5.0, prop: true),
          _Layer('mark', 'M 249 25 L 271 25 L 249 47 L 271 47', stroke: 6.0, prop: true),
        ],
      ),
      Pose.juara: _PoseData(
        eyes: _Eyes('happy', 0.0, 0.0),
        tilt: 0.0,
        layers: [
          _Layer('body', 'E 104 112.2 52 54.1 E 196 112.2 52 54.1 E 104 205.8 52 54.1 E 196 205.8 52 54.1 E 150 159 66 62.4'),
          _Layer('trophy', 'M 80.3 83.1 L 72.1 54.5 L 92.2 64.7 L 98.8 27.9 L 123.9 55.6 L 135.5 36.3 L 143.7 64.9 Z'),
          _Layer('eyes', ''),
          _Layer('mouth', 'M 126 194 L 168 194 C 168 213.9 126 213.9 126 194 Z'),
          _Layer('c2', 'E 40 76 7 7', prop: true),
          _Layer('c3', 'M 254.2 60.5 L 273.3 49.5 C 275 48.6 275.5 46.4 274.6 44.8 C 273.6 43.1 271.5 42.5 269.8 43.5 L 250.7 54.5 C 249 55.4 248.5 57.6 249.4 59.2 C 250.4 60.9 252.5 61.5 254.2 60.5 Z', prop: true),
          _Layer('c1', 'M 266.3 122.2 L 277.9 136.3 L 260.2 139.5 Z', prop: true),
          _Layer('c1', 'M 24.9 146.9 L 38.6 158.5 C 40.1 159.7 42.3 159.5 43.6 158 C 44.8 156.6 44.6 154.3 43.1 153.1 L 29.4 141.5 C 27.9 140.3 25.7 140.5 24.4 142 C 23.2 143.4 23.4 145.7 24.9 146.9 Z', prop: true),
          _Layer('c3', 'E 238 18 5 5', prop: true),
        ],
      ),
      Pose.baca: _PoseData(
        eyes: _Eyes('lid', 0.1, 0.995),
        tilt: 0.0,
        layers: [
          _Layer('body', 'E 104 118 52 52 E 196 118 52 52 E 104 208 52 52 E 196 208 52 52 E 150 163 66 60'),
          _Layer('eyes', ''),
          _Layer('paper', 'M 104 196 Q 127 186 150 196 Q 173 186 196 196 L 196 250 Q 173 240 150 250 Q 127 240 104 250 Z'),
          _Layer('paperLine', 'M 114 212 Q 126 208 140 212 M 160 212 Q 174 208 186 212 M 114 224 Q 126 220 140 224 M 160 224 Q 174 220 186 224 M 114 236 Q 126 232 140 236 M 160 236 Q 174 232 186 236 M 150 200 L 150 246', stroke: 4.0),
        ],
      ),
    },
  ),
  Cast.heksa: _CastData(
    name: 'Heksa',
    eyeMode: 'dot',
    eyeSpots: [_EyeSpot(123.0, 146.0, 13.5), _EyeSpot(177.0, 146.0, 13.5)],
    pupilRatio: 0.5,
    lidCut: 0.0,
    arcHalf: 1.3,
    arcLift: 0.55,
    arcStroke: 7.0,
    variants: {
      'terang': {
        'body': 0xFFD2FC59,
        'c1': 0xFFD2FC59,
        'c2': 0xFFFF7B67,
        'c3': 0xFF3760F9,
        'drop': 0xFF3760F9,
        'eyeStroke': 0xFF17161B,
        'eyeWhite': 0xFFFFFFFF,
        'mark': 0xFF17161B,
        'mouth': 0xFF17161B,
        'paper': 0xFFFFFFFF,
        'paperLine': 0xFFB9B7F7,
        'pupil': 0xFF17161B,
        'trophy': 0xFFD2FC59,
        'trophyMark': 0xFF17161B,
      },
      'gelap': {
        'body': 0xFFD2FC59,
        'c1': 0xFFD2FC59,
        'c2': 0xFFFF7B67,
        'c3': 0xFFDAD9FB,
        'drop': 0xFF8FA6FF,
        'eyeStroke': 0xFF17161B,
        'eyeWhite': 0xFFFFFFFF,
        'mark': 0xFFDAD9FB,
        'mouth': 0xFF17161B,
        'paper': 0xFFFFFFFF,
        'paperLine': 0xFFB9B7F7,
        'pupil': 0xFF17161B,
        'trophy': 0xFFD2FC59,
        'trophyMark': 0xFF17161B,
      },
    },
    poses: {
      Pose.normal: _PoseData(
        eyes: _Eyes('open', 0.857, -0.514),
        tilt: 0.0,
        layers: [
          _Layer('body', 'M 245 145.5 Q 258 168 245 190.5 L 217 239 Q 204 261.5 178 261.5 L 122 261.5 Q 96 261.5 83 239 L 55 190.5 Q 42 168 55 145.5 L 83 97 Q 96 74.5 122 74.5 L 178 74.5 Q 204 74.5 217 97 Z'),
          _Layer('eyes', ''),
          _Layer('mouth', 'M 141 180 Q 150 187 159 180', stroke: 6.0),
        ],
      ),
      Pose.halo: _PoseData(
        eyes: _Eyes('open', 0.0, 0.0),
        tilt: 8.0,
        layers: [
          _Layer('body', 'M 245 145.5 Q 258 168 245 190.5 L 217 239 Q 204 261.5 178 261.5 L 122 261.5 Q 96 261.5 83 239 L 55 190.5 Q 42 168 55 145.5 L 83 97 Q 96 74.5 122 74.5 L 178 74.5 Q 204 74.5 217 97 Z'),
          _Layer('eyes', ''),
          _Layer('mouth', 'M 137 178 L 163 178 C 163 191.3 137 191.3 137 178 Z'),
          _Layer('mark', 'M 250.1 50.7 C 255.6 52.7 258.8 58.3 257.8 64.1 M 254.2 39.4 C 265.2 43.4 271.7 54.7 269.6 66.2', stroke: 6.0, prop: true),
        ],
      ),
      Pose.senang: _PoseData(
        eyes: _Eyes('happy', 0.0, 0.0),
        tilt: 0.0,
        layers: [
          _Layer('body', 'M 245 140.8 Q 258 164.2 245 187.7 L 217 238.1 Q 204 261.5 178 261.5 L 122 261.5 Q 96 261.5 83 238.1 L 55 187.7 Q 42 164.2 55 140.8 L 83 90.4 Q 96 67 122 67 L 178 67 Q 204 67 217 90.4 Z'),
          _Layer('eyes', ''),
          _Layer('mouth', 'M 130 176 L 170 176 C 170 195.9 130 195.9 130 176 Z'),
          _Layer('c2', 'E 38 70 7 7', prop: true),
          _Layer('c3', 'M 246.7 49.5 L 265.8 60.5 C 267.5 61.5 269.6 60.9 270.6 59.2 C 271.5 57.6 271 55.4 269.3 54.5 L 250.2 43.5 C 248.5 42.5 246.4 43.1 245.4 44.8 C 244.5 46.4 245 48.6 246.7 49.5 Z', prop: true),
          _Layer('c2', 'M 274.6 120.3 L 279.1 138.1 L 261.8 133.5 Z', prop: true),
          _Layer('c3', 'M 25.4 158.5 L 39.1 146.9 C 40.6 145.7 40.8 143.4 39.6 142 C 38.3 140.5 36.1 140.3 34.6 141.5 L 20.9 153.1 C 19.4 154.3 19.2 156.6 20.4 158 C 21.7 159.5 23.9 159.7 25.4 158.5 Z', prop: true),
        ],
      ),
      Pose.mikir: _PoseData(
        eyes: _Eyes('open', -0.625, -0.781),
        tilt: -6.0,
        layers: [
          _Layer('body', 'M 245 145.5 Q 258 168 245 190.5 L 217 239 Q 204 261.5 178 261.5 L 122 261.5 Q 96 261.5 83 239 L 55 190.5 Q 42 168 55 145.5 L 83 97 Q 96 74.5 122 74.5 L 178 74.5 Q 204 74.5 217 97 Z'),
          _Layer('eyes', ''),
          _Layer('mouth', 'M 152 184 L 168 180', stroke: 6.0),
          _Layer('mark', 'M 241 44 C 241 28 264 26 264 42 C 264 52 252 52 252 63', stroke: 7.0, prop: true),
          _Layer('mark', 'E 252 76 5 5', prop: true),
        ],
      ),
      Pose.panik: _PoseData(
        eyes: _Eyes('wide', 0.0, 0.0),
        tilt: 0.0,
        layers: [
          _Layer('body', 'M 245 149 Q 258 170.8 245 192.7 L 217 239.7 Q 204 261.5 178 261.5 L 122 261.5 Q 96 261.5 83 239.7 L 55 192.7 Q 42 170.8 55 149 L 83 101.9 Q 96 80.1 122 80.1 L 178 80.1 Q 204 80.1 217 101.9 Z'),
          _Layer('eyes', ''),
          _Layer('mouth', 'M 133 190 Q 135.8 186 138.7 190 Q 141.5 194 144.3 190 Q 147.2 186 150 190 Q 152.8 194 155.7 190 Q 158.5 186 161.3 190 Q 164.2 194 167 190', stroke: 6.0),
          _Layer('drop', 'M 246 56.4 C 250.4 66.3 257 72.9 257 79 C 257 85.5 252.1 89.4 246 89.4 C 239.9 89.4 235 85.5 235 79 C 235 72.9 241.6 66.3 246 56.4 Z', prop: true),
        ],
      ),
      Pose.tidur: _PoseData(
        eyes: _Eyes('closed', 0.0, 0.0),
        tilt: 0.0,
        layers: [
          _Layer('body', 'M 245 150.1 Q 258 171.8 245 193.4 L 217 239.9 Q 204 261.5 178 261.5 L 122 261.5 Q 96 261.5 83 239.9 L 55 193.4 Q 42 171.8 55 150.1 L 83 103.6 Q 96 82 122 82 L 178 82 Q 204 82 217 103.6 Z'),
          _Layer('eyes', ''),
          _Layer('mouth', 'E 150 186 6 7'),
          _Layer('mark', 'M 226 58 L 242 58 L 226 74 L 242 74', stroke: 5.0, prop: true),
          _Layer('mark', 'M 251 21 L 273 21 L 251 43 L 273 43', stroke: 6.0, prop: true),
        ],
      ),
      Pose.juara: _PoseData(
        eyes: _Eyes('happy', 0.0, 0.0),
        tilt: 0.0,
        layers: [
          _Layer('body', 'M 245 140.8 Q 258 164.2 245 187.7 L 217 238.1 Q 204 261.5 178 261.5 L 122 261.5 Q 96 261.5 83 238.1 L 55 187.7 Q 42 164.2 55 140.8 L 83 90.4 Q 96 67 122 67 L 178 67 Q 204 67 217 90.4 Z'),
          _Layer('eyes', ''),
          _Layer('mouth', 'M 130 176 L 170 176 C 170 195.9 130 195.9 130 176 Z'),
          _Layer('c3', 'M 115.3 73.1 L 119.7 42.4 L 134.8 60.7 L 157 28.5 L 169.4 65.6 L 189 52.2 L 184.7 82.9 Z'),
          _Layer('c3', 'E 36 76 7 7', prop: true),
          _Layer('c2', 'M 254.2 64.5 L 273.3 53.5 C 275 52.6 275.5 50.4 274.6 48.8 C 273.6 47.1 271.5 46.5 269.8 47.5 L 250.7 58.5 C 249 59.4 248.5 61.6 249.4 63.2 C 250.4 64.9 252.5 65.5 254.2 64.5 Z', prop: true),
          _Layer('c3', 'M 270.3 130.2 L 281.9 144.3 L 264.2 147.5 Z', prop: true),
          _Layer('c2', 'M 20.9 152.9 L 34.6 164.5 C 36.1 165.7 38.3 165.5 39.6 164 C 40.8 162.6 40.6 160.3 39.1 159.1 L 25.4 147.5 C 23.9 146.3 21.7 146.5 20.4 148 C 19.2 149.4 19.4 151.7 20.9 152.9 Z', prop: true),
        ],
      ),
      Pose.baca: _PoseData(
        eyes: _Eyes('lid', 0.0, 1.0),
        tilt: 0.0,
        layers: [
          _Layer('body', 'M 245 145.5 Q 258 168 245 190.5 L 217 239 Q 204 261.5 178 261.5 L 122 261.5 Q 96 261.5 83 239 L 55 190.5 Q 42 168 55 145.5 L 83 97 Q 96 74.5 122 74.5 L 178 74.5 Q 204 74.5 217 97 Z'),
          _Layer('eyes', ''),
          _Layer('paper', 'M 104 190 Q 127 180 150 190 Q 173 180 196 190 L 196 244 Q 173 234 150 244 Q 127 234 104 244 Z'),
          _Layer('paperLine', 'M 114 206 Q 126 202 140 206 M 160 206 Q 174 202 186 206 M 114 218 Q 126 214 140 218 M 160 218 Q 174 214 186 218 M 114 230 Q 126 226 140 230 M 160 230 Q 174 226 186 230 M 150 194 L 150 240', stroke: 4.0),
        ],
      ),
    },
  ),
  Cast.koko: _CastData(
    name: 'Koko',
    eyeMode: 'sclera',
    eyeSpots: [_EyeSpot(129.0, 130.0, 21.0), _EyeSpot(171.0, 130.0, 21.0)],
    pupilRatio: 0.46,
    lidCut: 0.12,
    arcHalf: 0.8,
    arcLift: 0.5,
    arcStroke: 6.5,
    variants: {
      'terang': {
        'body': 0xFFFF7B67,
        'c1': 0xFFD2FC59,
        'c2': 0xFFFF7B67,
        'c3': 0xFF3760F9,
        'drop': 0xFF3760F9,
        'eyeStroke': 0xFF17161B,
        'eyeWhite': 0xFFFFFFFF,
        'mark': 0xFF17161B,
        'mouth': 0xFF17161B,
        'paper': 0xFFFFFFFF,
        'paperLine': 0xFFB9B7F7,
        'pupil': 0xFF17161B,
        'trophy': 0xFFD2FC59,
        'trophyMark': 0xFF17161B,
      },
      'gelap': {
        'body': 0xFFFF7B67,
        'c1': 0xFFD2FC59,
        'c2': 0xFFFF7B67,
        'c3': 0xFFDAD9FB,
        'drop': 0xFF8FA6FF,
        'eyeStroke': 0xFF17161B,
        'eyeWhite': 0xFFFFFFFF,
        'mark': 0xFFDAD9FB,
        'mouth': 0xFF17161B,
        'paper': 0xFFFFFFFF,
        'paperLine': 0xFFB9B7F7,
        'pupil': 0xFF17161B,
        'trophy': 0xFFD2FC59,
        'trophyMark': 0xFF17161B,
      },
    },
    poses: {
      Pose.normal: _PoseData(
        eyes: _Eyes('open', 0.848, 0.53),
        tilt: 0.0,
        layers: [
          _Layer('body', 'M 120 66 L 180 66 C 202.1 66 220 83.9 220 106 L 220 222 C 220 244.1 202.1 262 180 262 L 120 262 C 97.9 262 80 244.1 80 222 L 80 106 C 80 83.9 97.9 66 120 66 Z'),
          _Layer('eyes', ''),
          _Layer('mouth', 'M 140 174 Q 150 182 160 174', stroke: 6.0),
        ],
      ),
      Pose.halo: _PoseData(
        eyes: _Eyes('open', 0.0, 0.0),
        tilt: -7.0,
        layers: [
          _Layer('body', 'M 120 66 L 180 66 C 202.1 66 220 83.9 220 106 L 220 222 C 220 244.1 202.1 262 180 262 L 120 262 C 97.9 262 80 244.1 80 222 L 80 106 C 80 83.9 97.9 66 120 66 Z'),
          _Layer('eyes', ''),
          _Layer('mouth', 'M 137 170 L 163 170 C 163 184.6 137 184.6 137 170 Z'),
          _Layer('mark', 'M 250.1 54.7 C 255.6 56.7 258.8 62.3 257.8 68.1 M 254.2 43.4 C 265.2 47.4 271.7 58.7 269.6 70.2', stroke: 6.0, prop: true),
        ],
      ),
      Pose.senang: _PoseData(
        eyes: _Eyes('happy', 0.0, 0.0),
        tilt: 0.0,
        layers: [
          _Layer('body', 'M 120 58.2 L 180 58.2 C 202.1 58.2 220 76.8 220 99.8 L 220 220.4 C 220 243.4 202.1 262 180 262 L 120 262 C 97.9 262 80 243.4 80 220.4 L 80 99.8 C 80 76.8 97.9 58.2 120 58.2 Z'),
          _Layer('eyes', ''),
          _Layer('mouth', 'M 131 168 L 169 168 C 169 186.6 131 186.6 131 168 Z'),
          _Layer('c1', 'E 52 54 7 7', prop: true),
          _Layer('c3', 'M 236.7 43.5 L 255.8 54.5 C 257.5 55.5 259.6 54.9 260.6 53.2 C 261.5 51.6 261 49.4 259.3 48.5 L 240.2 37.5 C 238.5 36.5 236.4 37.1 235.4 38.8 C 234.5 40.4 235 42.6 236.7 43.5 Z', prop: true),
          _Layer('c1', 'M 270.6 150.3 L 275.1 168.1 L 257.8 163.5 Z', prop: true),
          _Layer('c3', 'M 25.4 168.5 L 39.1 156.9 C 40.6 155.7 40.8 153.4 39.6 152 C 38.3 150.5 36.1 150.3 34.6 151.5 L 20.9 163.1 C 19.4 164.3 19.2 166.6 20.4 168 C 21.7 169.5 23.9 169.7 25.4 168.5 Z', prop: true),
        ],
      ),
      Pose.mikir: _PoseData(
        eyes: _Eyes('open', -0.573, -0.819),
        tilt: -5.0,
        layers: [
          _Layer('body', 'M 120 66 L 180 66 C 202.1 66 220 83.9 220 106 L 220 222 C 220 244.1 202.1 262 180 262 L 120 262 C 97.9 262 80 244.1 80 222 L 80 106 C 80 83.9 97.9 66 120 66 Z'),
          _Layer('eyes', ''),
          _Layer('mouth', 'M 144 180 L 160 176', stroke: 6.0),
          _Layer('mark', 'M 245 48 C 245 32 268 30 268 46 C 268 56 256 56 256 67', stroke: 7.0, prop: true),
          _Layer('mark', 'E 256 80 5 5', prop: true),
        ],
      ),
      Pose.panik: _PoseData(
        eyes: _Eyes('wide', 0.0, 0.0),
        tilt: 0.0,
        layers: [
          _Layer('body', 'M 120 69.9 L 180 69.9 C 202.1 69.9 220 87.5 220 109.1 L 220 222.8 C 220 244.5 202.1 262 180 262 L 120 262 C 97.9 262 80 244.5 80 222.8 L 80 109.1 C 80 87.5 97.9 69.9 120 69.9 Z'),
          _Layer('eyes', ''),
          _Layer('mouth', 'E 150 182 9 11'),
          _Layer('drop', 'M 248 40.4 C 252.4 50.3 259 56.9 259 63 C 259 69.5 254.1 73.4 248 73.4 C 241.9 73.4 237 69.5 237 63 C 237 56.9 243.6 50.3 248 40.4 Z', prop: true),
        ],
      ),
      Pose.tidur: _PoseData(
        eyes: _Eyes('closed', 0.0, 0.0),
        tilt: 0.0,
        layers: [
          _Layer('body', 'M 120 71.9 L 180 71.9 C 202.1 71.9 220 89.3 220 110.7 L 220 223.2 C 220 244.6 202.1 262 180 262 L 120 262 C 97.9 262 80 244.6 80 223.2 L 80 110.7 C 80 89.3 97.9 71.9 120 71.9 Z'),
          _Layer('eyes', ''),
          _Layer('mouth', 'E 150 178 5 6'),
          _Layer('mark', 'M 232 52 L 248 52 L 232 68 L 248 68', stroke: 5.0, prop: true),
          _Layer('mark', 'M 256 20 L 276 20 L 256 40 L 276 40', stroke: 6.0, prop: true),
        ],
      ),
      Pose.juara: _PoseData(
        eyes: _Eyes('happy', 0.0, 0.0),
        tilt: 0.0,
        layers: [
          _Layer('body', 'M 120 58.2 L 180 58.2 C 202.1 58.2 220 76.8 220 99.8 L 220 220.4 C 220 243.4 202.1 262 180 262 L 120 262 C 97.9 262 80 243.4 80 220.4 L 80 99.8 C 80 76.8 97.9 58.2 120 58.2 Z'),
          _Layer('trophy', 'M 114.4 71 L 109.9 39.1 L 130 53.1 L 142.8 14.5 L 165.7 48 L 181.2 29.1 L 185.6 61 Z'),
          _Layer('eyes', ''),
          _Layer('mouth', 'M 131 168 L 169 168 C 169 186.6 131 186.6 131 168 Z'),
          _Layer('c3', 'E 46 56 7 7', prop: true),
          _Layer('c2', 'M 248.2 58.5 L 267.3 47.5 C 269 46.6 269.5 44.4 268.6 42.8 C 267.6 41.1 265.5 40.5 263.8 41.5 L 244.7 52.5 C 243 53.4 242.5 55.6 243.4 57.2 C 244.4 58.9 246.5 59.5 248.2 58.5 Z', prop: true),
          _Layer('c1', 'M 20.9 156.9 L 34.6 168.5 C 36.1 169.7 38.3 169.5 39.6 168 C 40.8 166.6 40.6 164.3 39.1 163.1 L 25.4 151.5 C 23.9 150.3 21.7 150.5 20.4 152 C 19.2 153.4 19.4 155.7 20.9 156.9 Z', prop: true),
          _Layer('c3', 'M 268.3 150.2 L 279.9 164.3 L 262.2 167.5 Z', prop: true),
        ],
      ),
      Pose.baca: _PoseData(
        eyes: _Eyes('lid', 0.0, 1.0),
        tilt: 0.0,
        layers: [
          _Layer('body', 'M 120 66 L 180 66 C 202.1 66 220 83.9 220 106 L 220 222 C 220 244.1 202.1 262 180 262 L 120 262 C 97.9 262 80 244.1 80 222 L 80 106 C 80 83.9 97.9 66 120 66 Z'),
          _Layer('eyes', ''),
          _Layer('paper', 'M 104 184 Q 127 174 150 184 Q 173 174 196 184 L 196 238 Q 173 228 150 238 Q 127 228 104 238 Z'),
          _Layer('paperLine', 'M 114 200 Q 126 196 140 200 M 160 200 Q 174 196 186 200 M 114 212 Q 126 208 140 212 M 160 212 Q 174 208 186 212 M 114 224 Q 126 220 140 224 M 160 224 Q 174 220 186 224 M 150 188 L 150 234', stroke: 4.0),
        ],
      ),
    },
  ),
};

/// Ukuran anggota samping dan tumpukan kotak dalam MascotGroup (sama dengan pratinjau).
const _groupSide = 0.8;
const _groupOverlap = 0.42;
```

### `lib/ui/recap.dart`
```dart
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:file_selector/file_selector.dart' as fs;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../data/repositories.dart';
import '../domain/labels.dart';
import '../domain/templates.dart';
import 'kit.dart';
import 'mascot.dart';
import 'parts.dart' show base64Image;
import 'theme.dart';
import 'widgets.dart';

/// Recap per lomba dan per tahun: slide penuh layar seperti story.
///
/// Gaya sengaja tenang supaya enak dibagikan: latar warna polos (tanpa
/// gumpalan atau kilau), satu gagasan per slide, angka besar dengan satu
/// kalimat dari data, dan gerak singkat (memudar sambil naik sedikit, angka
/// menghitung). Tanpa huruf berjatuhan, kartu berputar, efek ketik, atau konfeti.
/// Poster terakhir bisa dibagikan sebagai story 9:16 atau kotak 1:1.
/// Jika "Hapus animasi" aktif di HP, slide tampil diam dan maju dengan ketukan.

// ---------------------------------------------------------------------------
// Pintu masuk
// ---------------------------------------------------------------------------

Future<void> openLombaRecap(BuildContext context, String cardId) async {
  final Map<String, dynamic> data;
  try {
    data = await recapRepo.lomba(cardId);
  } catch (e) {
    if (context.mounted) showMessage(context, errorMessage(e));
    return;
  }
  if (!context.mounted) return;
  await Navigator.push(
    context,
    PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 380),
      pageBuilder: (_, __, ___) => RecapScreen(slides: _lombaSlides(data), shareName: 'recap-lomba'),
      transitionsBuilder: (_, anim, __, child) => FadeTransition(opacity: anim, child: child),
    ),
  );
}

Future<void> openYearRecap(BuildContext context) async {
  final years = await recapRepo.years();
  if (!context.mounted) return;
  if (years.isEmpty) {
    showMessage(context, 'Belum ada lomba di timmu untuk dibuat recap.');
    return;
  }
  final year = years.length == 1
      ? years.first
      : await showOptionsSheet<int>(
          context,
          title: 'Recap tahun berapa?',
          options: [for (final y in years) SheetOption(y, 'Recap $y', Icons.auto_awesome_rounded, tone: Tone.lime)],
        );
  if (year == null || !context.mounted) return;
  final data = await recapRepo.year(year);
  if (!context.mounted) return;
  await Navigator.push(
    context,
    PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 380),
      pageBuilder: (_, __, ___) => RecapScreen(slides: _yearSlides(data), shareName: 'recap-$year'),
      transitionsBuilder: (_, anim, __, child) => FadeTransition(opacity: anim, child: child),
    ),
  );
}

// ---------------------------------------------------------------------------
// Pemutar
// ---------------------------------------------------------------------------

class RecapSlide {
  const RecapSlide({required this.background, required this.ink, this.seconds = 5.5, this.poster = false, required this.build});

  final Color background;
  final Color ink;
  final double seconds;

  /// Slide terakhir: kartu ringkasan yang bisa dibagikan sebagai gambar.
  final bool poster;
  final Widget Function(BuildContext context, double t) build;
}

class RecapScreen extends StatefulWidget {
  const RecapScreen({super.key, required this.slides, required this.shareName});

  final List<RecapSlide> slides;
  final String shareName;

  @override
  State<RecapScreen> createState() => _RecapScreenState();
}

class _RecapScreenState extends State<RecapScreen> with TickerProviderStateMixin {
  late final AnimationController _slide = AnimationController(vsync: this);
  final _posterKey = GlobalKey();
  bool _square = false;
  int _index = 0;
  bool _paused = false;
  bool _still = false;
  bool _sharing = false;

  @override
  void initState() {
    super.initState();
    _slide.addStatusListener((status) {
      if (status == AnimationStatus.completed && !_still && _index < widget.slides.length - 1) _go(_index + 1);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final still = MediaQuery.of(context).disableAnimations;
    if (still != _still || !_slide.isAnimating && _slide.value == 0) {
      _still = still;
      _start();
    }
  }

  void _start() {
    final s = widget.slides[_index];
    _slide.duration = Duration(milliseconds: (s.seconds * 1000).round());
    if (_still) {
      _slide.value = 1;
    } else {
      _slide.forward(from: 0);
    }
    HapticFeedback.selectionClick();
  }

  void _go(int index) {
    if (index < 0 || index >= widget.slides.length) return;
    setState(() {
      _index = index;
      _paused = false;
    });
    _start();
  }

  void _pause(bool paused) {
    if (_still) return;
    setState(() => _paused = paused);
    if (paused) {
      _slide.stop();
    } else {
      _slide.forward();
    }
  }

  Future<void> _share() async {
    final boundary = _posterKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return;
    setState(() => _sharing = true);
    try {
      final image = await boundary.toImage(pixelRatio: 3);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      if (data == null) throw StateError('Gambar recap gagal dibuat');
      final dir = await getTemporaryDirectory();
      final file = File(p.join(dir.path, '${widget.shareName}.png'));
      await file.writeAsBytes(data.buffer.asUint8List(), flush: true);
      await SharePlus.instance.share(ShareParams(files: [fs.XFile(file.path, mimeType: 'image/png')], text: 'Recap dari Ngambisyuk'));
    } catch (e) {
      if (mounted) showMessage(context, errorMessage(e));
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  void dispose() {
    _slide.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slide = widget.slides[_index];
    final last = _index == widget.slides.length - 1;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: slide.background.computeLuminance() > 0.5 ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: slide.background,
        // SizedBox.expand: body Scaffold hanya diberi batas longgar, jadi tanpa ini
        // Stack menyusut setinggi baris progres dan isi slide tidak kelihatan.
        body: SizedBox.expand(
          child: Stack(children: [
          Positioned.fill(
            child: AnimatedContainer(duration: const Duration(milliseconds: 300), color: slide.background),
          ),
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapUp: (d) {
                final w = MediaQuery.sizeOf(context).width;
                d.localPosition.dx < w / 3 ? _go(_index - 1) : _go(_index + 1);
              },
              onLongPressStart: (_) => _pause(true),
              onLongPressEnd: (_) => _pause(false),
              child: SafeArea(
                child: Padding(
                  // Slide poster diberi ruang bawah untuk pilihan format dan tombol Bagikan.
                  padding: EdgeInsets.fromLTRB(24, 56, 24, slide.poster ? 150 : 24),
                  child: _PosterScope(
                    square: _square,
                    boundary: _posterKey,
                    child: AnimatedBuilder(
                      animation: _slide,
                      builder: (context, _) => slide.build(context, _slide.value),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 10, 0),
              child: Row(children: [
                Expanded(
                  child: AnimatedBuilder(
                    animation: _slide,
                    builder: (context, _) => Row(children: [
                      for (var i = 0; i < widget.slides.length; i++)
                        Expanded(
                          child: Container(
                            height: 4,
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            decoration: BoxDecoration(color: slide.ink.withValues(alpha: 0.22), borderRadius: BorderRadius.circular(2)),
                            child: FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: i < _index ? 1 : (i == _index ? _slide.value : 0),
                              child: Container(decoration: BoxDecoration(color: slide.ink, borderRadius: BorderRadius.circular(2))),
                            ),
                          ),
                        ),
                    ]),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  tooltip: 'Tutup recap',
                  onPressed: () => Navigator.maybePop(context),
                  icon: Icon(Icons.close_rounded, color: slide.ink),
                ),
              ]),
            ),
            ),
          ),
          if (_paused)
            Positioned.fill(
              child: IgnorePointer(
                child: Center(child: Icon(Icons.pause_circle_filled_rounded, size: 72, color: slide.ink.withValues(alpha: 0.5))),
              ),
            ),
          if (last)
            Positioned(
              left: 24,
              right: 24,
              bottom: 24,
              child: SafeArea(
                top: false,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    ChoicePill(label: 'Story 9:16', selected: !_square, onTap: () => setState(() => _square = false)),
                    const SizedBox(width: 8),
                    ChoicePill(label: 'Kotak 1:1', selected: _square, onTap: () => setState(() => _square = true)),
                  ]),
                  const SizedBox(height: 12),
                  Row(children: [
                  Expanded(
                    child: PillButton(
                      label: 'Bagikan',
                      icon: Icons.ios_share_rounded,
                      kind: PillKind.accent,
                      large: true,
                      expand: true,
                      busy: _sharing,
                      onPressed: _share,
                    ),
                  ),
                  const SizedBox(width: 10),
                  CircleIconButton(icon: Icons.replay_rounded, tooltip: 'Putar ulang', size: 56, onPressed: () => _go(0)),
                  ]),
                ]),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Bahan tampilan
// ---------------------------------------------------------------------------

/// Kemajuan 0..1 dari bagian [a]..[b] di garis waktu slide.
double seg(double t, double a, double b, [Curve curve = Curves.easeOutCubic]) =>
    curve.transform(((t - a) / (b - a)).clamp(0.0, 1.0));

int asIntOf(Object? v) => v is int ? v : (v is num ? v.toInt() : 0);

const _ink = Brand.ink;
const _lime = Brand.lime;
const _blue = Brand.blue;
const _lavender = Brand.lavender;
const _paper = Color(0xFFF3F3F7);
const _coral = Color(0xFFFF7B67);
const _white = Colors.white;

/// Muncul: memudar masuk sambil naik 14 px. [i] = urutan, jedanya kecil.
Widget _rise(double t, int i, Widget child) {
  final v = seg(t, 0.03 + i * 0.07, 0.28 + i * 0.07);
  return Opacity(opacity: v, child: Transform.translate(offset: Offset(0, (1 - v) * 14), child: child));
}

TextStyle _big(BuildContext context, Color color, double size) =>
    (context.tt.displayLarge ?? const TextStyle()).copyWith(
      color: color,
      fontSize: size,
      fontWeight: FontWeight.w800,
      height: 1.02,
      letterSpacing: -size * 0.03,
    );

TextStyle _text(BuildContext context, Color color, {double size = 18, FontWeight weight = FontWeight.w600}) =>
    (context.tt.bodyLarge ?? const TextStyle()).copyWith(color: color, fontSize: size, fontWeight: weight, height: 1.35);

TextStyle _label(BuildContext context, Color color) => (context.tt.labelMedium ?? const TextStyle())
    .copyWith(color: color, fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 1.6);

/// Label kecil berhuruf kapital di atas tiap slide.
Widget _eyebrow(BuildContext context, double t, String text, Color color) =>
    _rise(t, 0, Text(text.toUpperCase(), style: _label(context, color)));

/// Angka yang menghitung naik dengan pelan lalu berhenti.
class _Count extends StatelessWidget {
  const _Count(this.value, {required this.t, required this.style, this.a = 0.05, this.b = 0.5});

  final int value;
  final double t;
  final TextStyle style;
  final double a;
  final double b;

  @override
  Widget build(BuildContext context) => Text('${(value * seg(t, a, b)).round()}', style: style);
}

/// Angka besar yang mengecil sendiri kalau layarnya sempit.
Widget _hero(Widget child) => FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: child);

Widget _photo(String data, {double radius = 16}) =>
    ClipRRect(borderRadius: BorderRadius.circular(radius), child: SizedBox.expand(child: base64Image(data)));

String _resultWord(Object? result, Object? rank) => switch (result) {
      'juara' => rank is num ? 'Juara ${rank.toInt()}' : 'Juara',
      'finalis' => 'Finalis',
      'tidak_lolos' => 'Belum lolos',
      'batal' => 'Batal',
      _ => 'Masih berjalan',
    };

// ---------------------------------------------------------------------------
// Recap per lomba
// ---------------------------------------------------------------------------

List<RecapSlide> _lombaSlides(Map<String, dynamic> d) {
  final title = d['title'] as String? ?? 'Lomba';
  final team = (d['team_name'] as String? ?? 'Tim').trim();
  final created = parseTime(d['created_at']) ?? DateTime.now();
  final finishedCard = d['status'] == 'selesai';
  final finished = finishedCard ? (parseTime(d['updated_at']) ?? DateTime.now()) : DateTime.now();
  final days = math.max(1, finished.difference(created).inDays + 1);
  final stages = (d['stages'] as List).cast<Map<String, dynamic>>();
  final people = (d['people'] as List).cast<Map<String, dynamic>>();
  final done = asIntOf(d['task_done']);
  final total = asIntOf(d['task_total']);
  final win = d['result'] == 'juara' || d['result'] == 'finalis';
  final kind = cardKindLabels[d['kind']] ?? 'Lomba';
  final decision = (d['decision'] as String?)?.trim();
  final decisionBy = d['decision_by'] as String?;
  final decisionAt = parseTime(d['decision_at']);
  final photos = ((d['photo_list'] as List?) ?? const [])
      .cast<Map<String, dynamic>>()
      .map((p) => p['thumb_data'] as String?)
      .whereType<String>()
      .where((s) => s.isNotEmpty)
      .toList();
  final busiest = DateTime.tryParse(d['busiest_day'] as String? ?? '');
  final busiestN = asIntOf(d['busiest_n']);
  final decisions = asIntOf(d['decisions']);
  final passed = stages.where((s) => s['outcome'] == 'lolos').length;
  final stoppedAt = stages.where((s) => s['outcome'] == 'gugur').map((s) => s['title'] as String?).whereType<String>().firstOrNull;
  final now = DateTime.now();
  final next = stages.where((s) => s['outcome'] == null && (parseTime(s['due_at'])?.isAfter(now) ?? false)).firstOrNull;
  final word = _resultWord(d['result'], d['result_rank']);
  final range = '${formatDate(created)} sampai ${finishedCard ? formatDate(finished) : 'hari ini'}';

  // Kalimat penutup dari data lomba ini.
  final closing = switch (d['result']) {
    'juara' || 'finalis' => '$done tugas dan $decisions keputusan dalam $days hari.',
    'tidak_lolos' => stoppedAt != null
        ? 'Berhenti di tahap $stoppedAt. Catatan dan berkasnya tetap tersimpan untuk lomba berikutnya.'
        : 'Catatan dan berkasnya tetap tersimpan untuk lomba berikutnya.',
    'batal' => 'Dibatalkan setelah $days hari, dengan $done tugas sempat selesai.',
    _ => next != null
        ? 'Berikutnya ${next['title']}, ${formatDate(parseTime(next['due_at']))}.'
        : (passed > 0 ? '$passed tahap sudah lolos sejauh ini.' : 'Lomba ini masih berjalan.'),
  };

  return [
    // 1. Sampul.
    RecapSlide(
      background: _ink,
      ink: _white,
      build: (context, t) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _eyebrow(context, t, 'Recap · $kind', _lime),
        const SizedBox(height: 18),
        _rise(t, 1, Text(title, maxLines: 4, overflow: TextOverflow.ellipsis, style: _big(context, _white, 40))),
        const SizedBox(height: 14),
        _rise(t, 2, Text(team, style: _text(context, _white.withValues(alpha: 0.7), size: 18))),
        const SizedBox(height: 24),
        if (photos.isNotEmpty) Expanded(child: _rise(t, 3, _photo(photos.first, radius: 22))) else const Spacer(),
        const SizedBox(height: 20),
        _rise(
          t,
          4,
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Expanded(child: Text(range, style: _text(context, _white.withValues(alpha: 0.7), size: 16))),
            if (photos.isEmpty)
              const Mascot(Pose.halo, who: Cast.koko, size: 88, animate: false, interactive: false, props: false, onDark: true),
          ]),
        ),
      ]),
    ),
    // 2. Durasi.
    RecapSlide(
      background: _blue,
      ink: _white,
      build: (context, t) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _eyebrow(context, t, 'Durasi', _white.withValues(alpha: 0.8)),
        const Spacer(),
        _rise(t, 1, _hero(_Count(days, t: t, style: _big(context, _white, 168)))),
        _rise(t, 1, Text('hari', style: _big(context, _white, 44))),
        const SizedBox(height: 24),
        _rise(t, 2, Text('$range.', style: _text(context, _white, size: 18))),
        if (busiest != null && busiestN > 0) ...[
          const SizedBox(height: 6),
          _rise(
            t,
            3,
            Text('Hari tersibuk ${formatDate(busiest)}: $busiestN tugas beres.',
                style: _text(context, _lime, size: 18, weight: FontWeight.w800)),
          ),
        ],
        const Spacer(flex: 2),
      ]),
    ),
    // 3. Tahapan.
    RecapSlide(
      background: _paper,
      ink: _ink,
      build: (context, t) {
        final shown = stages.take(6).toList();
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _eyebrow(context, t, 'Tahapan', _ink.withValues(alpha: 0.55)),
          const SizedBox(height: 14),
          _rise(
            t,
            1,
            Text(
              shown.isEmpty ? 'Belum ada tahapan tercatat' : '$passed dari ${stages.length} tahap lolos',
              style: _big(context, _ink, 36),
            ),
          ),
          const SizedBox(height: 26),
          for (var i = 0; i < shown.length; i++)
            _rise(
              t,
              i + 2,
              Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(border: Border(top: BorderSide(color: _ink.withValues(alpha: 0.12)))),
                child: Row(children: [
                  _StageChip(shown[i]['outcome'] as String?),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(shown[i]['title'] as String? ?? '',
                        maxLines: 2, overflow: TextOverflow.ellipsis, style: _text(context, _ink, size: 17, weight: FontWeight.w700)),
                  ),
                  const SizedBox(width: 10),
                  Text(formatDate(parseTime(shown[i]['due_at'])), style: _text(context, _ink.withValues(alpha: 0.55), size: 14)),
                ]),
              ),
            ),
        ]);
      },
    ),
    // 4. Tugas dan kontribusi.
    RecapSlide(
      background: _lime,
      ink: _ink,
      build: (context, t) {
        final top = people.isEmpty ? 1 : math.max(1, asIntOf(people.first['n']));
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _eyebrow(context, t, 'Tugas', _ink.withValues(alpha: 0.6)),
          const SizedBox(height: 10),
          _rise(
            t,
            1,
            _hero(Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
              _Count(done, t: t, style: _big(context, _ink, 120)),
              Text(' / $total', style: _big(context, _ink.withValues(alpha: 0.45), 44)),
            ])),
          ),
          _rise(t, 1, Text('tugas selesai', style: _text(context, _ink, size: 20, weight: FontWeight.w800))),
          const SizedBox(height: 30),
          if (people.isEmpty)
            _rise(t, 2, Text('Tandai tugas selesai supaya kontribusi tiap orang terlihat di sini.', style: _text(context, _ink)))
          else
            for (var i = 0; i < people.length && i < 5; i++)
              _rise(
                t,
                i + 2,
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Expanded(
                        child: Text(people[i]['name'] as String? ?? '',
                            maxLines: 1, overflow: TextOverflow.ellipsis, style: _text(context, _ink, size: 17, weight: FontWeight.w800)),
                      ),
                      Text('${asIntOf(people[i]['n'])}', style: _text(context, _ink, size: 17, weight: FontWeight.w800)),
                    ]),
                    const SizedBox(height: 6),
                    LayoutBuilder(
                      builder: (context, box) => Container(
                        height: 8,
                        width: box.maxWidth * (asIntOf(people[i]['n']) / top) * seg(t, 0.25 + i * 0.07, 0.7 + i * 0.07),
                        decoration: BoxDecoration(color: _ink, borderRadius: BorderRadius.circular(4)),
                      ),
                    ),
                  ]),
                ),
              ),
        ]);
      },
    ),
    // 5. Jejak: catatan, keputusan, berkas, foto.
    RecapSlide(
      background: _ink,
      ink: _white,
      seconds: 6,
      build: (context, t) {
        Widget stat(int i, int value, String label) => Expanded(
              child: _rise(
                t,
                i,
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _Count(value, t: t, a: 0.08 + i * 0.05, b: 0.45 + i * 0.05, style: _big(context, _lime, 44)),
                  const SizedBox(height: 2),
                  Text(label, style: _text(context, _white.withValues(alpha: 0.65), size: 15)),
                ]),
              ),
            );
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _eyebrow(context, t, 'Jejak tim', _lime),
          const SizedBox(height: 20),
          Row(children: [stat(1, asIntOf(d['notes']), 'catatan'), stat(2, decisions, 'keputusan')]),
          const SizedBox(height: 18),
          Row(children: [stat(3, asIntOf(d['files']), 'berkas'), stat(4, asIntOf(d['photos']), 'foto')]),
          if (photos.isNotEmpty) ...[
            const SizedBox(height: 24),
            _rise(
              t,
              5,
              SizedBox(
                height: 104,
                child: Row(children: [
                  for (var i = 0; i < photos.length && i < 3; i++) ...[
                    if (i > 0) const SizedBox(width: 8),
                    Expanded(child: _photo(photos[i], radius: 14)),
                  ],
                ]),
              ),
            ),
          ],
          const SizedBox(height: 28),
          if (decision != null && decision.isNotEmpty)
            _rise(
              t,
              6,
              Container(
                padding: const EdgeInsets.only(left: 14),
                decoration: const BoxDecoration(border: Border(left: BorderSide(color: _lime, width: 3))),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('KEPUTUSAN', style: _label(context, _lime)),
                  const SizedBox(height: 6),
                  Text(decision, maxLines: photos.isEmpty ? 5 : 3, overflow: TextOverflow.ellipsis, style: _text(context, _white, size: 18)),
                  if (decisionBy != null) ...[
                    const SizedBox(height: 6),
                    Text('$decisionBy${decisionAt == null ? '' : ', ${formatDate(decisionAt)}'}',
                        style: _text(context, _white.withValues(alpha: 0.6), size: 14)),
                  ],
                ]),
              ),
            ),
          const Spacer(),
        ]);
      },
    ),
    // 6. Hasil.
    RecapSlide(
      background: win ? _lime : _lavender,
      ink: _ink,
      build: (context, t) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _eyebrow(context, t, 'Hasil', _ink.withValues(alpha: 0.6)),
        const Spacer(),
        _rise(t, 1, _hero(Text(word, style: _big(context, _ink, 76)))),
        const SizedBox(height: 18),
        _rise(t, 2, Text(closing, style: _text(context, _ink, size: 20, weight: FontWeight.w700))),
        const Spacer(),
        Align(
          alignment: Alignment.bottomRight,
          child: _rise(
            t,
            3,
            Mascot(win ? Pose.juara : Pose.senang, who: Cast.koko, size: 104, animate: false, interactive: false, props: false, onDark: false),
          ),
        ),
      ]),
    ),
    // 7. Poster untuk dibagikan.
    RecapSlide(
      background: _paper,
      ink: _ink,
      poster: true,
      seconds: 3,
      build: (context, t) => _rise(
        t,
        0,
        _Poster(
          eyebrow: '$team · $kind',
          title: title,
          badge: word,
          win: win,
          photo: photos.firstOrNull,
          stats: [('$days', 'hari'), ('$done', 'tugas'), ('$decisions', 'keputusan')],
        ),
      ),
    ),
  ];
}

/// Status tahap dalam pil kecil: Lolos, Gugur, atau Menanti.
class _StageChip extends StatelessWidget {
  const _StageChip(this.outcome);

  final String? outcome;

  @override
  Widget build(BuildContext context) {
    final (label, bg, fg) = switch (outcome) {
      'lolos' => ('Lolos', _lime, _ink),
      'gugur' => ('Gugur', _coral, _ink),
      _ => ('Menanti', _white, _ink),
    };
    return Container(
      width: 78,
      padding: const EdgeInsets.symmetric(vertical: 5),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(99),
        border: outcome == null ? Border.all(color: _ink.withValues(alpha: 0.2)) : null,
      ),
      child: Text(label, style: _text(context, fg, size: 13, weight: FontWeight.w800)),
    );
  }
}

// ---------------------------------------------------------------------------
// Recap per tahun
// ---------------------------------------------------------------------------

List<RecapSlide> _yearSlides(Map<String, dynamic> d) {
  final year = d['year'] as int;
  final lomba = (d['lomba'] as List).cast<Map<String, dynamic>>();
  final perMonth = (d['per_month'] as List).cast<int>();
  final mates = (d['mates'] as List).cast<Map<String, dynamic>>();
  final name = (d['my_name'] as String? ?? '').trim().split(' ').first;
  final tasks = perMonth.fold<int>(0, (a, b) => a + b);
  final wins = lomba.where((l) => l['result'] == 'juara').toList();
  final finalis = lomba.where((l) => l['result'] == 'finalis').length;
  final lost = lomba.where((l) => l['result'] == 'tidak_lolos' || l['result'] == 'batal').length;
  final running = lomba.where((l) => l['status'] != 'selesai').length;
  final peak = perMonth.isEmpty ? 0 : perMonth.reduce(math.max);
  final bestMonth = tasks == 0 ? -1 : perMonth.indexOf(peak);
  final photos = ((d['photo_list'] as List?) ?? const [])
      .cast<Map<String, dynamic>>()
      .map((p) => p['thumb_data'] as String?)
      .whereType<String>()
      .where((s) => s.isNotEmpty)
      .toList();
  const months = ['J', 'F', 'M', 'A', 'M', 'J', 'J', 'A', 'S', 'O', 'N', 'D'];
  const longMonths = ['Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'];
  final kinds = <String, int>{};
  for (final l in lomba) {
    kinds.update(l['kind'] as String? ?? 'lainnya', (v) => v + 1, ifAbsent: () => 1);
  }
  final badge = wins.isNotEmpty ? '${wins.length}× juara' : (finalis > 0 ? '$finalis× finalis' : '${lomba.length} lomba');

  return [
    // 1. Sampul.
    RecapSlide(
      background: _ink,
      ink: _white,
      build: (context, t) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _eyebrow(context, t, 'Recap tahunan', _lime),
        const Spacer(),
        _rise(t, 1, _hero(Text('$year', style: _big(context, _lime, 150)))),
        const SizedBox(height: 10),
        _rise(t, 2, Text(name.isEmpty ? 'Lomba-lombamu tahun ini' : 'Lomba-lomba $name tahun ini', style: _text(context, _white, size: 22, weight: FontWeight.w700))),
        const Spacer(),
        _rise(
          t,
          3,
          const Align(
            alignment: Alignment.bottomRight,
            child: MascotGroup([(Cast.semi, Pose.halo), (Cast.heksa, Pose.senang), (Cast.koko, Pose.senang)], size: 120, onDark: true, animate: false),
          ),
        ),
      ]),
    ),
    // 2. Jumlah lomba dan jenisnya.
    RecapSlide(
      background: _blue,
      ink: _white,
      build: (context, t) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _eyebrow(context, t, 'Lomba', _white.withValues(alpha: 0.8)),
        const Spacer(),
        _rise(t, 1, _hero(_Count(lomba.length, t: t, style: _big(context, _white, 168)))),
        _rise(t, 1, Text('lomba diikuti bersama tim', style: _text(context, _white, size: 20, weight: FontWeight.w800))),
        const SizedBox(height: 24),
        for (final (i, e) in kinds.entries.indexed)
          _rise(
            t,
            i + 2,
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(border: Border(top: BorderSide(color: _white.withValues(alpha: 0.2)))),
              child: Row(children: [
                Expanded(child: Text(cardKindLabels[e.key] ?? e.key, style: _text(context, _white, size: 18))),
                Text('${e.value}', style: _text(context, _lime, size: 18, weight: FontWeight.w800)),
              ]),
            ),
          ),
        const Spacer(),
      ]),
    ),
    // 3. Hasil.
    RecapSlide(
      background: _lime,
      ink: _ink,
      build: (context, t) {
        final rows = [('Juara', wins.length), ('Finalis', finalis), ('Belum lolos', lost), ('Masih berjalan', running)];
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _eyebrow(context, t, 'Hasil', _ink.withValues(alpha: 0.6)),
          const SizedBox(height: 14),
          _rise(t, 1, Text(badge[0].toUpperCase() + badge.substring(1), style: _big(context, _ink, 52))),
          const SizedBox(height: 24),
          for (final (i, r) in rows.indexed)
            _rise(
              t,
              i + 2,
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(border: Border(top: BorderSide(color: _ink.withValues(alpha: 0.15)))),
                child: Row(children: [
                  Expanded(child: Text(r.$1, style: _text(context, _ink, size: 18))),
                  Text('${r.$2}', style: _text(context, _ink, size: 18, weight: FontWeight.w800)),
                ]),
              ),
            ),
          const SizedBox(height: 18),
          for (final (i, w) in wins.take(3).indexed)
            _rise(
              t,
              i + 6,
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  '${w['title']}${w['result_rank'] is num ? ', juara ${(w['result_rank'] as num).toInt()}' : ''}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: _text(context, _ink, size: 16, weight: FontWeight.w700),
                ),
              ),
            ),
        ]);
      },
    ),
    // 4. Tugas per bulan.
    RecapSlide(
      background: _ink,
      ink: _white,
      build: (context, t) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _eyebrow(context, t, 'Tugas', _lime),
        const SizedBox(height: 10),
        _rise(t, 1, _hero(_Count(tasks, t: t, style: _big(context, _lime, 120)))),
        _rise(t, 1, Text('tugas kamu selesaikan', style: _text(context, _white, size: 20, weight: FontWeight.w800))),
        const Spacer(),
        SizedBox(
          height: 170,
          child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            for (var m = 0; m < 12; m++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                    Container(
                      height: 4 + 130 * (peak == 0 ? 0 : perMonth[m] / peak) * seg(t, 0.2 + m * 0.025, 0.6 + m * 0.025),
                      decoration: BoxDecoration(
                        color: m == bestMonth ? _lime : _white.withValues(alpha: 0.28),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(months[m], style: _text(context, _white.withValues(alpha: 0.6), size: 12, weight: FontWeight.w700)),
                  ]),
                ),
              ),
          ]),
        ),
        const SizedBox(height: 20),
        if (bestMonth >= 0)
          _rise(t, 3, Text('Paling sibuk di ${longMonths[bestMonth]}: $peak tugas.', style: _text(context, _white, size: 18, weight: FontWeight.w700))),
      ]),
    ),
    // 5. Rekan setim.
    RecapSlide(
      background: _lavender,
      ink: _ink,
      build: (context, t) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _eyebrow(context, t, 'Rekan setim', _ink.withValues(alpha: 0.6)),
        const SizedBox(height: 14),
        _rise(
          t,
          1,
          Text(mates.isEmpty ? 'Belum ada tugas rekan yang tercatat selesai' : 'Yang paling banyak membereskan tugas',
              style: _big(context, _ink, 32)),
        ),
        const SizedBox(height: 24),
        for (var i = 0; i < mates.length && i < 5; i++)
          _rise(
            t,
            i + 2,
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(border: Border(top: BorderSide(color: _ink.withValues(alpha: 0.12)))),
              child: Row(children: [
                SizedBox(width: 28, child: Text('${i + 1}', style: _text(context, _ink.withValues(alpha: 0.5), size: 16, weight: FontWeight.w800))),
                Avatar(mates[i]['name'] as String?, size: 36),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(mates[i]['name'] as String? ?? '',
                      maxLines: 1, overflow: TextOverflow.ellipsis, style: _text(context, _ink, size: 17, weight: FontWeight.w700)),
                ),
                Text('${asIntOf(mates[i]['n'])} tugas', style: _text(context, _ink, size: 15, weight: FontWeight.w800)),
              ]),
            ),
          ),
      ]),
    ),
    // 6. Poster.
    RecapSlide(
      background: _paper,
      ink: _ink,
      poster: true,
      seconds: 3,
      build: (context, t) => _rise(
        t,
        0,
        _Poster(
          eyebrow: name.isEmpty ? 'Recap tahunan' : 'Recap tahunan $name',
          title: 'Tahun $year',
          badge: badge[0].toUpperCase() + badge.substring(1),
          win: wins.isNotEmpty || finalis > 0,
          photo: photos.firstOrNull,
          stats: [('${lomba.length}', 'lomba'), ('$tasks', 'tugas'), ('${asIntOf(d['stages_passed'])}', 'tahap lolos')],
        ),
      ),
    ),
  ];
}

// ---------------------------------------------------------------------------
// Poster
// ---------------------------------------------------------------------------

/// Format poster (9:16 atau 1:1) dan kunci gambar untuk dibagikan, diteruskan
/// dari layar recap ke poster di slide terakhir.
class _PosterScope extends InheritedWidget {
  const _PosterScope({required this.square, required this.boundary, required super.child});

  final bool square;
  final GlobalKey boundary;

  static _PosterScope? of(BuildContext context) => context.dependOnInheritedWidgetOfExactType<_PosterScope>();

  @override
  bool updateShouldNotify(_PosterScope old) => old.square != square || old.boundary != boundary;
}

/// Kartu ringkasan yang dibagikan: judul, hasil, foto dokumentasi (atau trio
/// maskot), dan tiga angka. Rapi di story 9:16 maupun kotak 1:1.
class _Poster extends StatelessWidget {
  const _Poster({required this.eyebrow, required this.title, required this.badge, required this.win, required this.stats, this.photo});

  final String eyebrow;
  final String title;
  final String badge;
  final bool win;
  final List<(String, String)> stats;
  final String? photo;

  @override
  Widget build(BuildContext context) {
    final scope = _PosterScope.of(context);
    final square = scope?.square ?? false;
    final image = photo;
    return Center(
      child: AspectRatio(
        aspectRatio: square ? 1 : 9 / 16,
        child: RepaintBoundary(
          key: scope?.boundary,
          child: Container(
            padding: EdgeInsets.all(square ? 18 : 22),
            decoration: BoxDecoration(color: _ink, borderRadius: BorderRadius.circular(28)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Text('HIHU LOMBA', style: _label(context, _lime)),
                const Spacer(),
                Text('RECAP', style: _label(context, _white.withValues(alpha: 0.5))),
              ]),
              SizedBox(height: square ? 12 : 20),
              Text(title, maxLines: square ? 2 : 3, overflow: TextOverflow.ellipsis, style: _big(context, _white, square ? 24 : 30)),
              const SizedBox(height: 6),
              Text(eyebrow, maxLines: 1, overflow: TextOverflow.ellipsis, style: _text(context, _white.withValues(alpha: 0.6), size: 13)),
              SizedBox(height: square ? 10 : 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: win ? _lime : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: win ? null : Border.all(color: _white.withValues(alpha: 0.4)),
                ),
                child: Text(badge, style: _big(context, win ? _ink : _white, square ? 18 : 22)),
              ),
              SizedBox(height: square ? 12 : 18),
              Expanded(
                child: image != null
                    ? _photo(image, radius: 18)
                    : const Center(
                        child: MascotGroup([(Cast.heksa, Pose.senang), (Cast.semi, Pose.juara), (Cast.koko, Pose.senang)],
                            size: 110, onDark: true, animate: false),
                      ),
              ),
              SizedBox(height: square ? 12 : 18),
              Row(children: [
                for (final (value, label) in stats)
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(value, style: _big(context, _lime, square ? 22 : 28)),
                      const SizedBox(height: 2),
                      Text(label, style: _text(context, _white.withValues(alpha: 0.6), size: 12)),
                    ]),
                  ),
              ]),
            ]),
          ),
        ),
      ),
    );
  }
}
```

### `lib/ui/share_intake.dart`
```dart
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';

import '../data/repositories.dart';
import '../domain/labels.dart';
import '../domain/text_clean.dart';
import 'card_screen.dart';
import 'kit.dart';
import 'mascot.dart';
import 'parts.dart';
import 'theme.dart';
import 'visuals.dart';
import 'widgets.dart';

/// Menangkap teks yang dibagikan dari aplikasi lain (mis. WhatsApp:
/// tahan pesan > Bagikan > Ngambisyuk) lalu membuka layar "Simpan ke card".
///
/// Bekerja baik saat app sedang terbuka (stream) maupun saat app dibuka
/// karena dibagikan (initial media).
class ShareIntake extends StatefulWidget {
  const ShareIntake({super.key, required this.child});

  final Widget child;

  @override
  State<ShareIntake> createState() => _ShareIntakeState();
}

class _ShareIntakeState extends State<ShareIntake> {
  StreamSubscription<List<SharedMediaFile>>? _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = ReceiveSharingIntent.instance.getMediaStream().listen(_handle);
    ReceiveSharingIntent.instance.getInitialMedia().then(_handle);
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  void _handle(List<SharedMediaFile> items) {
    // Untuk teks dan link, isi dibawa di field `path`.
    final texts = items
        .where((f) => f.type.name == 'text' || f.type.name == 'url')
        .map((f) => f.path.trim())
        .where((t) => t.isNotEmpty)
        .toList();
    ReceiveSharingIntent.instance.reset();
    if (texts.isEmpty || !mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => ShareToCardScreen(text: texts.join('\n\n'))),
    );
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// "Simpan dari WA": rapikan teks, pilih jenis, pilih card. Card yang di-pin
/// ada di atas, jadi pilihan paling mungkin paling dekat (Hick's Law).
class ShareToCardScreen extends StatefulWidget {
  const ShareToCardScreen({super.key, required this.text});

  final String text;

  @override
  State<ShareToCardScreen> createState() => _ShareToCardScreenState();
}

class _ShareToCardScreenState extends State<ShareToCardScreen> {
  late final bool _hasStamps = hasWhatsAppStamps(widget.text);
  late bool _clean = _hasStamps;
  late final _body = TextEditingController(text: _hasStamps ? cleanWhatsApp(widget.text) : widget.text);
  String _kind = 'catatan';
  String? _cardId;
  String? _teamId;
  String? _cardTitle;
  bool _busy = false;

  @override
  void dispose() {
    _body.dispose();
    super.dispose();
  }

  void _toggleClean() {
    setState(() {
      _clean = !_clean;
      _body.text = _clean ? cleanWhatsApp(widget.text) : widget.text;
    });
  }

  Future<void> _save() async {
    final cardId = _cardId;
    final teamId = _teamId;
    if (cardId == null || teamId == null || _body.text.trim().isEmpty) return;
    setState(() => _busy = true);
    final ok = await runAction(
      context,
      () => noteRepo.addNote(cardId: cardId, teamId: teamId, kind: _kind, body: _body.text),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) {
      // Navigator & messenger diambil sebelum layar ini ditutup, supaya tombol
      // "Buka" tetap bekerja setelah context layar ini tidak aktif.
      final navigator = Navigator.of(context);
      final messenger = ScaffoldMessenger.of(context);
      navigator.pop();
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(
          content: Text('Tersimpan di ${_cardTitle ?? 'lomba'}'),
          action: SnackBarAction(
            label: 'Buka',
            onPressed: () => navigator.push(MaterialPageRoute<void>(builder: (_) => CardScreen(cardId: cardId))),
          ),
        ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Scaffold(
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(hPage, 4, hPage, 20),
              children: [
                Row(children: [
                  CircleIconButton(
                    icon: Icons.close_rounded,
                    tooltip: 'Batal',
                    onPressed: () => Navigator.maybePop(context),
                  ),
                ]),
                const SizedBox(height: 14),
                Text('Simpan dari WA', style: context.tt.displaySmall),
                const SizedBox(height: 4),
                Text('Supaya hasil diskusi tidak tenggelam di grup.', style: context.tt.bodyMedium?.copyWith(color: hc.ink3)),
                const SizedBox(height: 16),
                TextField(
                  controller: _body,
                  minLines: 3,
                  maxLines: 8,
                  textCapitalization: TextCapitalization.sentences,
                  style: context.tt.bodyLarge,
                  decoration: fieldDecoration(context, hint: 'Isi catatan'),
                ),
                if (_hasStamps) ...[
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ChoicePill(
                      label: 'Hapus jam & tanggal WA',
                      icon: Icons.auto_awesome_rounded,
                      selected: _clean,
                      onTap: _toggleClean,
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                Row(children: [
                  for (final kind in const ['catatan', 'keputusan']) ...[
                    if (kind == 'keputusan') const SizedBox(width: 10),
                    Expanded(
                      child: _KindTile(
                        kind: kind,
                        selected: _kind == kind,
                        onTap: () => setState(() => _kind = kind),
                      ),
                    ),
                  ],
                ]),
                const SectionTitle('Simpan ke lomba'),
                Live<Rows>(
                  stream: shareTargetRepo.watchWritableCards,
                  builder: (context, cards) {
                    if (cards.isEmpty) {
                      return const EmptyState(
                        compact: true,
                        pose: Pose.mikir,
                        who: Cast.heksa,
                        title: 'Belum ada lomba aktif',
                        message: 'Tambah lomba dulu dari tombol + di beranda.',
                      );
                    }
                    return Column(children: [
                      for (final c in cards)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: _TargetTile(
                            card: c,
                            selected: _cardId == c['id'],
                            onTap: () => setState(() {
                              _cardId = c['id'] as String;
                              _teamId = c['team_id'] as String;
                              _cardTitle = c['title'] as String?;
                            }),
                          ),
                        ),
                    ]);
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(hPage, 8, hPage, 12),
            child: PillButton(
              label: _cardTitle == null ? 'Pilih lomba dulu' : 'Simpan ke ${_cardTitle!}',
              icon: Icons.check_rounded,
              kind: PillKind.accent,
              large: true,
              expand: true,
              busy: _busy,
              onPressed: _cardId == null ? null : _save,
            ),
          ),
        ]),
      ),
    );
  }
}

class _KindTile extends StatelessWidget {
  const _KindTile({required this.kind, required this.selected, required this.onTap});

  final String kind;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final v = noteVisual(kind);
    return Pressable(
      onTap: onTap,
      haptic: true,
      semanticLabel: noteKindLabels[kind],
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: hc.card,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: selected ? hc.ink : hc.line, width: selected ? 2 : 1),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          IconTile(v.icon, tone: v.tone, size: 38, strong: selected),
          const SizedBox(height: 10),
          Text(noteKindLabels[kind] ?? kind, style: context.tt.titleSmall),
          Text(
            kind == 'keputusan' ? 'Yang sudah disepakati' : 'Info, hasil rapat',
            style: context.tt.bodySmall?.copyWith(color: hc.ink3),
          ),
        ]),
      ),
    );
  }
}

class _TargetTile extends StatelessWidget {
  const _TargetTile({required this.card, required this.selected, required this.onTap});

  final Map<String, dynamic> card;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final v = kindVisual(card['kind'] as String?);
    return Pressable(
      onTap: onTap,
      haptic: true,
      semanticLabel: card['title'] as String?,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: hc.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? hc.ink : Colors.transparent, width: 2),
        ),
        child: Row(children: [
          IconTile(v.icon, tone: v.tone, size: 40),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(card['title'] as String? ?? '', maxLines: 1, overflow: TextOverflow.ellipsis, style: context.tt.titleSmall),
              Text(card['team_name'] as String? ?? '', maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: context.tt.bodySmall?.copyWith(color: hc.ink3)),
            ]),
          ),
          if (asInt(card['pinned']) == 1) ...[
            Icon(Icons.push_pin_rounded, size: 16, color: hc.ink3),
            const SizedBox(width: 8),
          ],
          AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: selected ? Brand.lime : Colors.transparent,
              shape: BoxShape.circle,
              border: Border.all(color: selected ? Brand.lime : hc.ink3, width: 2),
            ),
            child: selected ? const Icon(Icons.check_rounded, size: 16, color: Brand.ink) : null,
          ),
        ]),
      ),
    );
  }
}
```

### `lib/ui/sync_sheet.dart`
```dart
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:powersync/powersync.dart' hide Column;

import '../app_config.dart';
import '../data/backend.dart';
import '../domain/labels.dart';
import '../update/update_check.dart';
import 'kit.dart';
import 'theme.dart';
import 'widgets.dart';

/// Keadaan sinkron yang ditampilkan ke pengguna. "Gagal" dibedakan dari
/// "Offline" supaya salah setup tidak tersamar sebagai tidak ada sinyal.
enum SyncState { tersinkron, menyinkron, menyambung, offline, gagal }

bool _isNetworkError(Object error) {
  final text = error.toString();
  return const [
    'SocketException',
    'Failed host lookup',
    'ClientException',
    'Connection closed',
    'Connection refused',
    'Connection reset',
    'Network is unreachable',
    'HandshakeException',
    'TimeoutException',
  ].any(text.contains);
}

SyncState syncStateOf(SyncStatus? status) {
  final error = status?.anyError;
  if (error != null && !_isNetworkError(error)) return SyncState.gagal;
  if (status == null || !status.connected) {
    return status?.connecting == true ? SyncState.menyambung : SyncState.offline;
  }
  if (status.uploading || status.downloading) return SyncState.menyinkron;
  return SyncState.tersinkron;
}

String syncLabel(SyncState state) => switch (state) {
      SyncState.tersinkron => 'Tersinkron',
      SyncState.menyinkron => 'Menyinkron',
      SyncState.menyambung => 'Menyambung',
      SyncState.offline => 'Offline',
      SyncState.gagal => 'Gagal sinkron',
    };

String _syncMessage(SyncState state) => switch (state) {
      SyncState.tersinkron => 'Semua perubahan sudah sampai ke tim.',
      SyncState.menyinkron => 'Sedang bertukar data dengan tim.',
      SyncState.menyambung => 'Sedang menghubungi server sinkron.',
      SyncState.offline => 'Tidak tersambung ke server sinkron. Perubahan tetap disimpan di HP dan dikirim saat tersambung.',
      SyncState.gagal => 'Perubahanmu aman di HP ini, tapi belum bisa dikirim ke tim. Coba sambung ulang. '
          'Kalau tetap gagal, kirim info diagnosa ke ketua tim atau pengembang.',
    };

/// Petunjuk singkat untuk error yang sering muncul saat setup.
String? _syncHint(Object error) {
  final text = error.toString();
  final jwks = '${AppConfig.supabaseUrl}/auth/v1/.well-known/jwks.json';
  // Paling sering: audience "authenticated" belum diterima instance PowerSync
  // (deteksi otomatis Supabase tidak jalan, mis. karena koneksi lewat pooler).
  if (text.contains('"aud"') || text.contains("'aud'") || text.contains('audience')) {
    return 'PowerSync belum menerima token dari Supabase. Di dashboard PowerSync > Client Auth: '
        'centang "Use Supabase Auth", isi JWKS URI $jwks, lalu tambahkan "authenticated" di JWT Audience. '
        'Klik Save and Deploy, tunggu selesai, lalu tekan Sambung ulang.';
  }
  if (text.contains('PSYNC_S21') || text.contains('401') || text.contains('Unauthorized') ||
      text.toLowerCase().contains('jwt') || text.contains('kid')) {
    return 'PowerSync menolak token login. Di dashboard PowerSync > Client Auth, pastikan "Use Supabase Auth" aktif '
        'lalu deploy ulang instance. Kalau masih ditolak, tambahkan JWKS URI berikut: $jwks';
  }
  if (text.contains('404')) {
    return 'Alamat PowerSync tidak ditemukan. Variable POWERSYNC_URL harus URL instance '
        '(…powersync.journeyapps.com), bukan URL dashboard.';
  }
  if (text.contains('PSYNC_S1') || text.toLowerCase().contains('sync rules') || text.toLowerCase().contains('sync config')) {
    return 'Ada masalah di sync config PowerSync. Validasi ulang isi powersync/sync-config.yaml lalu deploy.';
  }
  if (_isNetworkError(error)) {
    return 'Tidak ada internet, atau alamat PowerSync di variable POWERSYNC_URL salah.';
  }
  return null;
}

Map<String, dynamic>? _jwtPart(String? token, int index) {
  if (token == null) return null;
  try {
    final parts = token.split('.');
    if (parts.length != 3) return null;
    final json = utf8.decode(base64Url.decode(base64Url.normalize(parts[index])));
    return jsonDecode(json) as Map<String, dynamic>;
  } catch (_) {
    return null;
  }
}

String _host(String url) => Uri.tryParse(url)?.host ?? url;

/// Ringkasan token login tanpa isi rahasianya: algoritma, kunci, audiens, kedaluwarsa.
String _tokenInfo() {
  final token = supabase.auth.currentSession?.accessToken;
  if (token == null) return 'Belum login';
  final header = _jwtPart(token, 0) ?? const <String, dynamic>{};
  final payload = _jwtPart(token, 1) ?? const <String, dynamic>{};
  final kid = header['kid'] as String?;
  final exp = payload['exp'];
  final expires = exp is int ? DateTime.fromMillisecondsSinceEpoch(exp * 1000) : null;
  return [
    'alg ${header['alg'] ?? '?'}',
    if (kid != null) 'kid ${kid.length > 8 ? '${kid.substring(0, 8)}…' : kid}',
    'aud ${payload['aud'] ?? '?'}',
    if (expires != null) 'berlaku s.d. ${formatDate(expires, withTime: true)}',
  ].join(', ');
}

String _diagnosis(SyncStatus? status, int pending) {
  final state = syncStateOf(status);
  final last = status?.lastSyncedAt;
  return [
    'Ngambisyuk build $appBuild',
    'Status: ${syncLabel(state)}${status?.connecting == true ? ' (menyambung)' : ''}',
    'Error sinkron: ${status?.anyError ?? '-'}',
    'Terakhir sinkron: ${last == null ? 'belum pernah' : formatDate(last, withTime: true)}',
    'Menunggu dikirim: $pending perubahan',
    'PowerSync: ${_host(AppConfig.powersyncUrl)}',
    'Supabase: ${_host(AppConfig.supabaseUrl)}',
    'Token: ${_tokenInfo()}',
    'Error tampilan terakhir: ${lastUiError ?? '-'}',
  ].join('\n');
}

/// Lembar "Status sinkron": alasan gagal, detail teknis, sambung ulang, dan
/// salin info untuk dilaporkan.
Future<void> showSyncSheet(BuildContext context) async {
  final pending = await pendingUploadCount();
  if (!context.mounted) return;
  await showHihuSheet<void>(
    context,
    builder: (sheetContext) => StreamBuilder<SyncStatus>(
      stream: db.statusStream,
      initialData: db.currentStatus,
      builder: (context, snapshot) {
        final status = snapshot.data;
        final state = syncStateOf(status);
        final error = status?.anyError;
        final hint = error == null ? null : _syncHint(error);
        final hc = context.hc;
        final last = status?.lastSyncedAt;
        Widget row(String label, String value) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                SizedBox(width: 120, child: Text(label, style: context.tt.bodyMedium?.copyWith(color: hc.ink3))),
                Expanded(child: SelectableText(value, style: context.tt.bodyMedium)),
              ]),
            );
        return SheetBody(
          title: syncLabel(state),
          message: _syncMessage(state),
          children: [
            FlatCard(
              radius: 20,
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
              child: Column(children: [
                row('Terakhir sinkron', last == null ? 'Belum pernah' : formatDate(last, withTime: true)),
                row('Menunggu dikirim', pending == 0 ? 'Tidak ada' : '$pending perubahan, aman di HP ini'),
              ]),
            ),
            // Detail teknis hanya berguna untuk ketua atau pengembang yang
            // mengurus server, jadi disembunyikan dari tampilan utama.
            if (error != null || state == SyncState.gagal) ...[
              const SizedBox(height: 10),
              Theme(
                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(horizontal: 4),
                  title: Text('Detail untuk admin', style: context.tt.titleSmall),
                  subtitle: Text('Untuk yang mengurus server tim', style: context.tt.bodySmall?.copyWith(color: hc.ink3)),
                  children: [
                    FlatCard(
                      color: hc.tone(Tone.neutral).soft,
                      radius: 20,
                      padding: const EdgeInsets.all(14),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        if (hint != null) ...[
                          Text(hint, style: context.tt.bodyMedium),
                          const SizedBox(height: 8),
                        ],
                        if (error != null) SelectableText('$error', style: context.tt.bodySmall?.copyWith(color: hc.ink2)),
                        const SizedBox(height: 8),
                        row('Server sinkron', _host(AppConfig.powersyncUrl)),
                        row('Token login', _tokenInfo()),
                        row('Versi app', 'build $appBuild'),
                      ]),
                    ),
                  ],
                ),
              ),
            ],
          ],
          actions: [
            PillButton(
              label: 'Sambung ulang',
              icon: Icons.refresh_rounded,
              kind: PillKind.accent,
              large: true,
              expand: true,
              onPressed: () => runAction(context, reconnectSync, success: 'Menyambung ulang…'),
            ),
            PillButton(
              label: 'Salin info diagnosa',
              icon: Icons.content_copy_rounded,
              kind: PillKind.soft,
              expand: true,
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: _diagnosis(status, pending)));
                if (context.mounted) showMessage(context, 'Info disalin. Tempel di chat untuk dicek.');
              },
            ),
          ],
        );
      },
    ),
  );
}

/// Pengganti kotak abu-abu bawaan saat sebagian layar gagal digambar.
/// Sengaja tidak bergantung pada tema, karena bisa muncul di luar MaterialApp.
class ReadableError extends StatelessWidget {
  const ReadableError(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: GestureDetector(
        onTap: () => Clipboard.setData(ClipboardData(text: message)),
        child: Container(
          color: const Color(0xFFFFE3DE),
          padding: const EdgeInsets.all(12),
          child: Text(
            'Bagian ini gagal ditampilkan. Ketuk untuk menyalin pesannya, lalu kirim ke chat.\n\n$message',
            maxLines: 12,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Color(0xFF7A1F12), fontSize: 13, height: 1.35),
          ),
        ),
      ),
    );
  }
}
```

### `lib/ui/theme.dart`
```dart
import 'package:flutter/material.dart';

/// Warna brand Ngambisyuk (palet referensi): biru, tinta, lime, lavender.
abstract final class Brand {
  static const blue = Color(0xFF3760F9);
  static const ink = Color(0xFF17161B);
  static const lime = Color(0xFFD2FC59);
  static const lavender = Color(0xFFDAD9FB);
  static const white = Color(0xFFFFFFFF);
}

/// Nada warna dengan arti yang sama di seluruh app (Law of Similarity):
///  * lime     = selesai, berhasil, aksi utama
///  * blue     = sedang berjalan, aktif
///  * lavender = info, pembimbing, sekunder
///  * coral    = mendesak, lewat tenggat, bahaya
///  * neutral  = biasa
enum Tone { lime, blue, lavender, coral, neutral }

@immutable
class ToneColors {
  const ToneColors({required this.strong, required this.soft, required this.ink, required this.onStrong});

  /// Blok berwarna penuh.
  final Color strong;

  /// Latar lembut (tile ikon, tag).
  final Color soft;

  /// Teks/ikon di atas [soft].
  final Color ink;

  /// Teks/ikon di atas [strong].
  final Color onStrong;
}

/// Token warna app. Dibaca lewat `context.hc`.
/// Desain datar: tanpa bayangan, permukaan dibedakan lewat warna.
@immutable
class Hc extends ThemeExtension<Hc> {
  const Hc({
    required this.dark,
    required this.paper,
    required this.card,
    required this.muted,
    required this.line,
    required this.ink,
    required this.ink2,
    required this.ink3,
    required this.anchor,
    required this.onAnchor,
    required this.onAnchorMuted,
    required this.tones,
  });

  final bool dark;

  /// Latar halaman.
  final Color paper;

  /// Kartu standar.
  final Color card;

  /// Chip, kolom isian, track progres.
  final Color muted;
  final Color line;
  final Color ink;
  final Color ink2;
  final Color ink3;

  /// Kartu "jangkar" gelap: ringkasan utama, nav, kode tim.
  final Color anchor;
  final Color onAnchor;
  final Color onAnchorMuted;
  final Map<Tone, ToneColors> tones;

  ToneColors tone(Tone t) => tones[t]!;

  static const light = Hc(
    dark: false,
    paper: Color(0xFFF3F3F7),
    card: Color(0xFFFFFFFF),
    muted: Color(0xFFE8E8EF),
    line: Color(0xFFDEDEE7),
    ink: Brand.ink,
    ink2: Color(0xFF4A4954),
    ink3: Color(0xFF6E6D78),
    anchor: Brand.ink,
    onAnchor: Color(0xFFFFFFFF),
    onAnchorMuted: Color(0xFFA09FAA),
    tones: {
      Tone.lime: ToneColors(strong: Brand.lime, soft: Color(0xFFEFFBC9), ink: Color(0xFF4A5E00), onStrong: Brand.ink),
      Tone.blue: ToneColors(strong: Brand.blue, soft: Color(0xFFE3E9FF), ink: Color(0xFF2342C9), onStrong: Brand.white),
      Tone.lavender: ToneColors(strong: Brand.lavender, soft: Color(0xFFEDECFD), ink: Color(0xFF4D49AE), onStrong: Brand.ink),
      Tone.coral: ToneColors(strong: Color(0xFFFF7B67), soft: Color(0xFFFFE6E1), ink: Color(0xFFB3321F), onStrong: Brand.ink),
      Tone.neutral: ToneColors(strong: Color(0xFFDCDCE5), soft: Color(0xFFE8E8EF), ink: Color(0xFF4A4954), onStrong: Brand.ink),
    },
  );

  static const darkTheme = Hc(
    dark: true,
    paper: Color(0xFF0F0F12),
    card: Color(0xFF1B1A20),
    muted: Color(0xFF26252C),
    line: Color(0xFF2E2D35),
    ink: Color(0xFFF4F3F8),
    ink2: Color(0xFFC6C5CF),
    ink3: Color(0xFF8E8D98),
    anchor: Color(0xFF2A2932),
    onAnchor: Color(0xFFF4F3F8),
    onAnchorMuted: Color(0xFFA09FAA),
    tones: {
      Tone.lime: ToneColors(strong: Brand.lime, soft: Color(0xFF262E10), ink: Brand.lime, onStrong: Brand.ink),
      Tone.blue: ToneColors(strong: Brand.blue, soft: Color(0xFF1D2547), ink: Color(0xFFA9BAFF), onStrong: Brand.white),
      Tone.lavender: ToneColors(strong: Color(0xFFB9B7F7), soft: Color(0xFF25243F), ink: Color(0xFFCFCDFC), onStrong: Brand.ink),
      Tone.coral: ToneColors(strong: Color(0xFFFF8A78), soft: Color(0xFF3A1E1A), ink: Color(0xFFFFB2A6), onStrong: Brand.ink),
      Tone.neutral: ToneColors(strong: Color(0xFF3A3942), soft: Color(0xFF26252C), ink: Color(0xFFC6C5CF), onStrong: Color(0xFFF4F3F8)),
    },
  );

  @override
  Hc copyWith() => this;

  @override
  Hc lerp(ThemeExtension<Hc>? other, double t) => (other is Hc && t >= 0.5) ? other : this;
}

extension HcContext on BuildContext {
  Hc get hc => Theme.of(this).extension<Hc>() ?? Hc.light;
  TextTheme get tt => Theme.of(this).textTheme;
}

/// Teks yang terbaca di atas warna [bg] (gelap -> terang, terang -> tinta).
Color onColor(Color bg) => bg.computeLuminance() < 0.4 ? const Color(0xFFF7F7FA) : Brand.ink;

const _font = 'PlusJakartaSans';

TextStyle _style(double size, double height, FontWeight weight, [double track = 0]) => TextStyle(
      fontFamily: _font,
      fontSize: size,
      height: height / size,
      fontWeight: weight,
      letterSpacing: track,
    );

/// Skala huruf: judul besar rapat (ala referensi), isi lega.
TextTheme _textTheme(Hc c) => TextTheme(
      displayLarge: _style(40, 44, FontWeight.w800, -1.4),
      displayMedium: _style(32, 36, FontWeight.w800, -1.0),
      displaySmall: _style(26, 30, FontWeight.w800, -0.6),
      headlineSmall: _style(22, 30, FontWeight.w700, -0.3),
      titleLarge: _style(20, 26, FontWeight.w800, -0.4),
      titleMedium: _style(16, 22, FontWeight.w700, -0.1),
      titleSmall: _style(14, 20, FontWeight.w700),
      bodyLarge: _style(16, 24, FontWeight.w400),
      bodyMedium: _style(14, 20, FontWeight.w400),
      bodySmall: _style(12, 16, FontWeight.w500),
      labelLarge: _style(14, 18, FontWeight.w700),
      labelMedium: _style(12, 16, FontWeight.w600),
      labelSmall: _style(11, 14, FontWeight.w600, 0.2),
    ).apply(bodyColor: c.ink, displayColor: c.ink);

ThemeData buildTheme(Brightness brightness) {
  final c = brightness == Brightness.dark ? Hc.darkTheme : Hc.light;
  final scheme = ColorScheme.fromSeed(seedColor: Brand.blue, brightness: brightness).copyWith(
    primary: c.ink,
    onPrimary: c.paper,
    secondary: Brand.blue,
    onSecondary: Brand.white,
    tertiary: Brand.lime,
    onTertiary: Brand.ink,
    error: c.tone(Tone.coral).ink,
    surface: c.paper,
    onSurface: c.ink,
    onSurfaceVariant: c.ink2,
    surfaceContainerLowest: c.card,
    surfaceContainerLow: c.card,
    surfaceContainer: c.card,
    surfaceContainerHigh: c.card,
    surfaceContainerHighest: c.muted,
    outline: c.line,
    outlineVariant: c.line,
    surfaceTint: Colors.transparent,
  );
  final text = _textTheme(c);
  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: c.paper,
    canvasColor: c.paper,
    fontFamily: _font,
    textTheme: text,
    extensions: [c],
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: c.dark ? c.muted : Brand.ink,
      contentTextStyle: text.bodyMedium?.copyWith(color: Brand.white),
      actionTextColor: Brand.lime,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: c.paper,
      modalBackgroundColor: c.paper,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      modalElevation: 0,
      showDragHandle: true,
      dragHandleColor: c.line,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: c.paper,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: Brand.blue,
      selectionColor: Brand.blue.withValues(alpha: 0.25),
      selectionHandleColor: Brand.blue,
    ),
  );
}
```

### `lib/ui/timeline_screen.dart`
```dart
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:file_selector/file_selector.dart' as fs;
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart' show SemanticsProperties;
import 'package:path/path.dart' as pth;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../data/repositories.dart';
import '../domain/labels.dart';
import 'calendar_picker.dart';
import 'card_screen.dart';
import 'flows.dart';
import 'kit.dart';
import 'mascot.dart';
import 'theme.dart';
import 'widgets.dart';

/// Jadwal: Gantt (batang per hari; tahap = berlian, atau batang jika punya
/// periode) dan kalender bulan dengan batang lintas tanggal.
/// [cardId] null = gabungan semua lomba aktif (tahapnya) dan tugasku.
class TimelineScreen extends StatefulWidget {
  const TimelineScreen({super.key, this.cardId, this.title});

  final String? cardId;
  final String? title;

  @override
  State<TimelineScreen> createState() => _TimelineScreenState();
}

class _TimelineScreenState extends State<TimelineScreen> {
  bool _calendar = false;

  /// Dua lapisan dalam satu kalender: jadwal resmi lomba (tahap) dan rencana
  /// tim (tugas). Lapisan yang tidak dicentang tampil samar, bukan hilang,
  /// supaya rencana tim tetap bisa dicek terhadap deadline resmi.
  static const _settingLayers = 'lapisan_jadwal';

  String _layers = 'keduanya';

  @override
  void initState() {
    super.initState();
    accountRepo.getSetting(_settingLayers).then((v) {
      if (v != null && mounted) setState(() => _layers = v);
    });
  }

  bool get _showLomba => _layers != 'tim';
  bool get _showTeam => _layers != 'lomba';

  void _toggle({required bool lomba}) {
    var showLomba = _showLomba, showTeam = _showTeam;
    if (lomba) {
      showLomba = !showLomba;
    } else {
      showTeam = !showTeam;
    }
    // Minimal satu lapisan menyala.
    if (!showLomba && !showTeam) {
      showLomba = !lomba;
      showTeam = lomba;
    }
    final next = showLomba && showTeam ? 'keduanya' : (showLomba ? 'lomba' : 'tim');
    setState(() => _layers = next);
    accountRepo.setSetting(_settingLayers, next);
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Scaffold(
      body: SafeArea(
        child: Live<Rows>(
          stream: () => timelineRepo.watch(cardId: widget.cardId),
          builder: (context, rows) {
            final items = rows.map(_Item.from).whereType<_Item>().toList();
            for (final i in items) {
              i.ghost = i.stage ? !_showLomba : !_showTeam;
            }
            return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(hPage, 4, hPage, 0),
                child: Row(children: [
                  CircleIconButton(icon: Icons.arrow_back_rounded, tooltip: 'Kembali', onPressed: () => Navigator.maybePop(context)),
                  const Spacer(),
                  CircleIconButton(
                    icon: Icons.ios_share_rounded,
                    tooltip: 'Bagikan jadwal sebagai gambar',
                    onPressed: () => _shareSchedule(context, items: items, showLomba: widget.cardId == null, title: widget.title ?? 'Jadwal'),
                  ),
                  const SizedBox(width: 8),
                  CircleIconButton(
                    icon: Icons.event_available_rounded,
                    tooltip: 'Tambah ke kalender HP',
                    onPressed: () => addToPhoneCalendarFlow(context, cardId: widget.cardId),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(color: hc.card, borderRadius: BorderRadius.circular(99)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      _Segment(label: 'Gantt', icon: Icons.view_timeline_rounded, selected: !_calendar, onTap: () => setState(() => _calendar = false)),
                      _Segment(label: 'Kalender', icon: Icons.calendar_month_rounded, selected: _calendar, onTap: () => setState(() => _calendar = true)),
                    ]),
                  ),
                ]),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(hPage, 14, hPage, 4),
                child: Text(widget.title ?? 'Jadwal', style: context.tt.displayLarge, maxLines: 2, overflow: TextOverflow.ellipsis),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(hPage, 0, hPage, 8),
                child: Text(
                  widget.cardId == null
                      ? 'Jadwal resmi lomba dan rencana tim dalam satu kalender. Ketuk untuk membuka lombanya.'
                      : 'Jadwal resmi lomba dan rencana tim dalam satu kalender. Ketuk untuk mengatur tanggal.',
                  style: context.tt.bodyMedium?.copyWith(color: hc.ink3),
                ),
              ),
              PillRow(children: [
                _LayerChip(
                  label: 'Timeline lomba',
                  color: hc.tone(Tone.blue).strong,
                  on: _showLomba,
                  onTap: () => _toggle(lomba: true),
                ),
                _LayerChip(
                  label: widget.cardId == null ? 'Timeline tim (tugasku)' : 'Timeline tim',
                  color: hc.tone(Tone.lime).strong,
                  on: _showTeam,
                  onTap: () => _toggle(lomba: false),
                ),
              ]),
              const SizedBox(height: 10),
              Expanded(
                child: items.isEmpty
                    ? ListView(padding: const EdgeInsets.symmetric(horizontal: hPage), children: const [
                        EmptyState(
                          pose: Pose.mikir,
                          who: Cast.heksa,
                          title: 'Belum ada tanggal',
                          message: 'Atur deadline tahap dan tenggat tugas, nanti semuanya tersusun di sini.',
                        ),
                      ])
                    : _calendar
                        ? _MonthCalendar(items: items, showLomba: widget.cardId == null)
                        : _Gantt(items: items, showLomba: widget.cardId == null),
              ),
            ]);
          },
        ),
      ),
    );
  }
}

/// Centang satu lapisan kalender. Yang tidak dicentang tampil samar.
class _LayerChip extends StatelessWidget {
  const _LayerChip({required this.label, required this.color, required this.on, required this.onTap});

  final String label;
  final Color color;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Semantics(
      checked: on,
      button: true,
      label: label,
      excludeSemantics: true,
      child: Pressable(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: on ? hc.card : Colors.transparent,
            borderRadius: BorderRadius.circular(99),
            border: Border.all(color: on ? color : hc.line, width: on ? 2 : 1),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(on ? Icons.check_box_rounded : Icons.check_box_outline_blank_rounded, size: 20, color: on ? color : hc.ink3),
            const SizedBox(width: 6),
            Text(label, style: context.tt.labelLarge?.copyWith(color: on ? hc.ink : hc.ink3)),
          ]),
        ),
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({required this.label, required this.icon, required this.selected, required this.onTap});

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Pressable(
      onTap: onTap,
      semanticLabel: label,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(color: selected ? hc.ink : Colors.transparent, borderRadius: BorderRadius.circular(99)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 16, color: selected ? hc.paper : hc.ink2),
          const SizedBox(width: 6),
          Text(label, style: context.tt.labelLarge?.copyWith(color: selected ? hc.paper : hc.ink2)),
        ]),
      ),
    );
  }
}

class _Item {
  _Item({
    required this.id,
    required this.cardId,
    required this.cardTitle,
    required this.stage,
    required this.title,
    required this.start,
    required this.end,
    required this.done,
    required this.outcome,
    required this.assignee,
    required this.hasStart,
  });

  final String id;
  final String cardId;
  final String cardTitle;
  final bool stage;
  final String title;
  final DateTime start;
  final DateTime end;
  final bool done;
  final String? outcome;
  final String? assignee;
  final bool hasStart;

  /// Lapisannya tidak dicentang: tetap digambar, tapi samar seperti bayangan.
  bool ghost = false;

  bool get overdue => !done && outcome == null && end.isBefore(DateTime.now());

  /// Berlangsung lebih dari satu hari (digambar sebagai batang).
  bool get spans => _day(start) != _day(end);

  /// Aktif pada [day] (antara hari mulai dan hari deadline).
  bool covers(DateTime day) => !day.isBefore(_day(start)) && !day.isAfter(_day(end));

  static _Item? from(Map<String, dynamic> r) {
    final end = parseTime(r['due_at']);
    if (end == null) return null;
    final stage = r['type'] == 'tahap';
    final explicit = parseTime(r['starts_at']);
    // Tahap tanpa tanggal mulai = satu titik di deadline; tugas tanpa tanggal
    // mulai dianggap mulai saat dibuat.
    var start = stage ? (explicit ?? end) : (explicit ?? parseTime(r['created_at']) ?? end);
    if (start.isAfter(end)) start = end;
    return _Item(
      id: r['id'] as String,
      cardId: r['card_id'] as String,
      cardTitle: r['card_title'] as String? ?? '',
      stage: stage,
      title: r['title'] as String? ?? '',
      start: start,
      end: end,
      done: r['done_at'] != null,
      outcome: r['outcome'] as String?,
      assignee: r['assignee_name'] as String?,
      hasStart: explicit != null,
    );
  }
}

DateTime _day(DateTime t) => DateTime(t.year, t.month, t.day);

Future<void> _itemActions(BuildContext context, _Item item, bool showLomba) async {
  final choice = await showOptionsSheet<String>(
    context,
    title: item.title,
    message: [
      if (showLomba) item.cardTitle,
      item.stage
          ? 'Tahap · ${item.spans ? formatPeriod(item.start, item.end) : formatDate(item.end, withTime: item.end.hour != 23)}'
          : 'Tugas · ${formatPeriod(item.start, item.end)}',
      if (item.assignee != null) 'PJ: ${item.assignee}',
    ].join('\n'),
    options: [
      const SheetOption('open', 'Buka lomba', Icons.open_in_new_rounded, tone: Tone.blue),
      if (item.stage)
        const SheetOption('period', 'Atur tanggal atau periode', Icons.date_range_rounded,
            subtitle: 'Mis. pendaftaran 7–14 Sep', tone: Tone.lime),
      if (!item.stage) ...[
        SheetOption('start', item.hasStart ? 'Ubah tanggal mulai' : 'Atur tanggal mulai', Icons.play_arrow_rounded,
            subtitle: 'Menentukan awal batang Gantt', tone: Tone.lime),
        if (item.hasStart) const SheetOption('clear', 'Hapus tanggal mulai', Icons.backspace_rounded),
      ],
    ],
  );
  if (choice == null || !context.mounted) return;
  switch (choice) {
    case 'open':
      await openCard(context, item.cardId);
    case 'start':
      final now = DateTime.now();
      final picked = await showDatePicker(
        context: context,
        helpText: 'Mulai "${item.title}"',
        initialDate: item.start.isAfter(item.end) ? item.end : item.start,
        firstDate: DateTime(now.year - 2),
        lastDate: item.end,
      );
      if (picked != null && context.mounted) await runAction(context, () => lombaExtras.setStart(item.id, picked));
    case 'clear':
      await runAction(context, () => lombaExtras.setStart(item.id, null));
    case 'period':
      final picked = await pickStageSchedule(context, title: item.title, start: item.hasStart ? item.start : null, due: item.end);
      if (picked != null && context.mounted) {
        await runAction(context, () => taskRepo.setStageSchedule(item.id, picked.$1, picked.$2));
      }
  }
}

// ---------------------------------------------------------------------------
// Gantt
// ---------------------------------------------------------------------------

/// Rentang hari Gantt: semua item plus hari ini, dengan sedikit ruang.
(DateTime, int) _ganttRange(List<_Item> items) {
  final today = _day(DateTime.now());
  var from = items.map((i) => _day(i.start)).reduce((a, b) => a.isBefore(b) ? a : b);
  var to = items.map((i) => _day(i.end)).reduce((a, b) => a.isAfter(b) ? a : b);
  if (today.isBefore(from)) from = today;
  if (today.isAfter(to)) to = today;
  from = from.subtract(const Duration(days: 2));
  to = to.add(const Duration(days: 3));
  return (from, math.max(14, to.difference(from).inDays + 1));
}

/// Gambar seluruh Gantt (bukan hanya yang terlihat di layar) lalu bagikan,
/// misalnya ke grup WA tim.
Future<void> _shareSchedule(BuildContext context, {required List<_Item> items, required bool showLomba, required String title}) async {
  if (items.isEmpty) {
    showMessage(context, 'Belum ada tanggal untuk dibagikan.');
    return;
  }
  final hc = context.hc;
  final labelStyle = context.tt.labelSmall ?? const TextStyle(fontSize: 11);
  final titleStyle = (context.tt.titleLarge ?? const TextStyle(fontSize: 20)).copyWith(color: hc.ink, fontWeight: FontWeight.w800);
  final itemStyle = (context.tt.labelLarge ?? const TextStyle(fontSize: 13)).copyWith(color: hc.ink);
  final subStyle = labelStyle.copyWith(color: hc.ink3);
  final background = Theme.of(context).scaffoldBackgroundColor;
  await runAction(context, () async {
    final (from, days) = _ganttRange(items);
    const top = 64.0, labelWidth = 160.0;
    const dayWidth = _GanttState._dayWidth, rowHeight = _GanttState._rowHeight, header = _GanttState._header;
    final chartWidth = days * dayWidth;
    final chartHeight = header + items.length * rowHeight + 16;
    final width = labelWidth + chartWidth + 16;
    final height = top + chartHeight + 36;
    final scale = math.min(2.0, 4000 / math.max(width, height));
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder)..scale(scale);
    canvas.drawRect(Rect.fromLTWH(0, 0, width, height), Paint()..color = background);
    void text(String value, Offset at, TextStyle style, double maxWidth) {
      final tp = TextPainter(
        text: TextSpan(text: value, style: style),
        textDirection: TextDirection.ltr,
        maxLines: 1,
        ellipsis: '…',
      )..layout(maxWidth: maxWidth);
      tp.paint(canvas, at);
    }

    text(title, const Offset(16, 18), titleStyle, width - 32);
    for (var i = 0; i < items.length; i++) {
      final item = items[i];
      final y = top + header + i * rowHeight;
      final color = item.ghost || item.done ? hc.ink3 : hc.ink;
      text(item.title, Offset(16, y + 7), itemStyle.copyWith(color: color, fontWeight: item.stage ? FontWeight.w800 : FontWeight.w500),
          labelWidth - 24);
      final sub = showLomba ? item.cardTitle : item.assignee;
      if (sub != null) text(sub, Offset(16, y + 25), subStyle, labelWidth - 24);
    }
    canvas.save();
    canvas.translate(labelWidth, top);
    _GanttPainter(
      items: items,
      from: from,
      days: days,
      dayWidth: dayWidth,
      rowHeight: rowHeight,
      header: header,
      hc: hc,
      labelStyle: labelStyle,
    ).paint(canvas, Size(chartWidth, chartHeight));
    canvas.restore();
    text('Dibuat dengan Ngambisyuk', Offset(16, height - 26), subStyle, 300);
    final image = await recorder.endRecording().toImage((width * scale).ceil(), (height * scale).ceil());
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    if (data == null) throw StateError('Gambar jadwal gagal dibuat');
    final dir = await getTemporaryDirectory();
    final file = File(pth.join(dir.path, 'jadwal-hihu.png'));
    await file.writeAsBytes(data.buffer.asUint8List(), flush: true);
    await SharePlus.instance.share(ShareParams(files: [fs.XFile(file.path, mimeType: 'image/png')], text: title));
  });
}

class _Gantt extends StatefulWidget {
  const _Gantt({required this.items, required this.showLomba});

  final List<_Item> items;
  final bool showLomba;

  @override
  State<_Gantt> createState() => _GanttState();
}

class _GanttState extends State<_Gantt> {
  static const _dayWidth = 38.0;
  static const _rowHeight = 44.0;
  static const _header = 50.0;
  static const _labelWidth = 132.0;
  ScrollController? _horizontal;

  late DateTime _from;
  late int _days;

  void _range() {
    final (from, days) = _ganttRange(widget.items);
    _from = from;
    _days = days;
  }

  @override
  void initState() {
    super.initState();
    _range();
    final todayOffset = _day(DateTime.now()).difference(_from).inDays;
    _horizontal = ScrollController(initialScrollOffset: math.max(0, (todayOffset - 2) * _dayWidth));
  }

  @override
  void didUpdateWidget(_Gantt oldWidget) {
    super.didUpdateWidget(oldWidget);
    _range();
  }

  @override
  void dispose() {
    _horizontal?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final items = widget.items;
    final height = _header + items.length * _rowHeight + 16;
    final width = _days * _dayWidth;
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 32),
      child: SizedBox(
        height: height,
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Kolom label tetap di kiri.
          SizedBox(
            width: _labelWidth,
            child: Column(children: [
              const SizedBox(height: _header),
              for (final item in items)
                SizedBox(
                  height: _rowHeight,
                  child: InkWell(
                    onTap: () => _itemActions(context, item, widget.showLomba),
                    child: Padding(
                      padding: const EdgeInsets.only(left: hPage, right: 8),
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(
                          item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: (item.stage ? context.tt.labelLarge : context.tt.bodySmall)?.copyWith(
                            color: item.done ? hc.ink3 : hc.ink,
                            fontWeight: item.stage ? FontWeight.w800 : null,
                            decoration: item.done ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        if (widget.showLomba || item.assignee != null)
                          Text(
                            widget.showLomba ? item.cardTitle : item.assignee!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.tt.labelSmall?.copyWith(color: hc.ink3),
                          ),
                      ]),
                    ),
                  ),
                ),
            ]),
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: _horizontal,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(right: hPage),
              child: GestureDetector(
                onTapUp: (d) {
                  final row = ((d.localPosition.dy - _header) / _rowHeight).floor();
                  if (row >= 0 && row < items.length) _itemActions(context, items[row], widget.showLomba);
                },
                child: CustomPaint(
                  size: Size(width, height),
                  painter: _GanttPainter(
                    items: items,
                    from: _from,
                    days: _days,
                    dayWidth: _dayWidth,
                    rowHeight: _rowHeight,
                    header: _header,
                    hc: hc,
                    labelStyle: context.tt.labelSmall ?? const TextStyle(fontSize: 11),
                  ),
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

class _GanttPainter extends CustomPainter {
  _GanttPainter({
    required this.items,
    required this.from,
    required this.days,
    required this.dayWidth,
    required this.rowHeight,
    required this.header,
    required this.hc,
    required this.labelStyle,
  });

  final List<_Item> items;
  final DateTime from;
  final int days;
  final double dayWidth;
  final double rowHeight;
  final double header;
  final Hc hc;
  final TextStyle labelStyle;

  static const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'];

  double _x(DateTime t) {
    final day = _day(t);
    final dayIndex = day.difference(from).inDays;
    final fraction = (t.hour * 60 + t.minute) / (24 * 60);
    return (dayIndex + fraction) * dayWidth;
  }

  void _text(Canvas canvas, String text, Offset at, TextStyle style, {bool center = true}) {
    final tp = TextPainter(text: TextSpan(text: text, style: style), textDirection: TextDirection.ltr)..layout();
    tp.paint(canvas, center ? at - Offset(tp.width / 2, 0) : at);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final today = _day(DateTime.now());
    final weekend = Paint()..color = hc.muted.withValues(alpha: hc.dark ? 0.55 : 0.8);
    final grid = Paint()
      ..color = hc.line
      ..strokeWidth = 1;

    // Kolom hari, akhir pekan diarsir, label tanggal dan bulan.
    for (var i = 0; i < days; i++) {
      final day = from.add(Duration(days: i));
      final x = i * dayWidth;
      if (day.weekday == DateTime.saturday || day.weekday == DateTime.sunday) {
        canvas.drawRect(Rect.fromLTWH(x, header - 6, dayWidth, size.height - header + 6), weekend);
      }
      final isToday = _day(day) == today;
      _text(
        canvas,
        '${day.day}',
        Offset(x + dayWidth / 2, 22),
        labelStyle.copyWith(
          color: isToday ? hc.tone(Tone.blue).ink : hc.ink3,
          fontWeight: isToday ? FontWeight.w800 : FontWeight.w600,
        ),
      );
      if (day.day == 1 || i == 0) {
        _text(canvas, '${_months[day.month - 1]} ${day.year}', Offset(x + 4, 2), labelStyle.copyWith(color: hc.ink2, fontWeight: FontWeight.w700),
            center: false);
      }
    }
    canvas.drawLine(Offset(0, header - 6), Offset(size.width, header - 6), grid);

    // Garis hari ini.
    final todayX = _x(DateTime.now());
    final todayPaint = Paint()
      ..color = hc.tone(Tone.blue).strong
      ..strokeWidth = 2;
    for (var y = header - 6; y < size.height; y += 8) {
      canvas.drawLine(Offset(todayX, y), Offset(todayX, math.min(y + 4, size.height)), todayPaint);
    }

    // Baris lapisan yang tidak dicentang digambar samar dalam satu lapisan transparan.
    for (final ghostPass in const [false, true]) {
      if (ghostPass) {
        if (!items.any((i) => i.ghost)) break;
        canvas.saveLayer(Offset.zero & size, Paint()..color = const Color(0x40000000));
      }
    for (var r = 0; r < items.length; r++) {
      final item = items[r];
      if (item.ghost != ghostPass) continue;
      final cy = header + r * rowHeight + rowHeight / 2;
      canvas.drawLine(Offset(0, header + (r + 1) * rowHeight), Offset(size.width, header + (r + 1) * rowHeight),
          grid..color = hc.line.withValues(alpha: 0.5));
      if (item.stage) {
        final x = _x(item.end);
        final color = switch (item.outcome) {
          'lolos' => hc.tone(Tone.lime).strong,
          'gugur' => hc.tone(Tone.coral).strong,
          _ => item.overdue ? hc.tone(Tone.coral).strong : hc.tone(Tone.blue).strong,
        };
        if (item.spans) {
          // Periode tahap: batang penuh dari hari mulai sampai akhir hari deadline.
          final left = _day(item.start).difference(from).inDays * dayWidth + 3;
          final right = (_day(item.end).difference(from).inDays + 1) * dayWidth - 3;
          final bar = RRect.fromRectAndRadius(Rect.fromLTRB(left, cy - 11, right, cy + 11), const Radius.circular(11));
          canvas.drawRRect(bar, Paint()..color = color);
          final title = TextPainter(
            text: TextSpan(text: item.title, style: labelStyle.copyWith(color: onColor(color), fontWeight: FontWeight.w800)),
            textDirection: TextDirection.ltr,
            maxLines: 1,
            ellipsis: '…',
          )..layout(maxWidth: math.max(0.0, right - left - 16));
          if (right - left > 40) title.paint(canvas, Offset(left + 8, cy - title.height / 2));
          _text(canvas, '${formatShort(item.start)} – ${formatShort(item.end)}', Offset(right + 6, cy - 8),
              labelStyle.copyWith(color: hc.ink2), center: false);
          continue;
        }
        final path = Path()
          ..moveTo(x, cy - 10)
          ..lineTo(x + 10, cy)
          ..lineTo(x, cy + 10)
          ..lineTo(x - 10, cy)
          ..close();
        canvas.drawPath(path, Paint()..color = color);
        _text(canvas, formatShort(item.end), Offset(x + 14, cy - 8), labelStyle.copyWith(color: hc.ink2), center: false);
      } else {
        final left = _day(item.start).difference(from).inDays * dayWidth + 3;
        final right = (_day(item.end).difference(from).inDays + 1) * dayWidth - 3;
        final tone = item.done ? Tone.neutral : (item.overdue ? Tone.coral : Tone.lime);
        final rect = RRect.fromRectAndRadius(Rect.fromLTRB(left, cy - 10, right, cy + 10), const Radius.circular(10));
        canvas.drawRRect(rect, Paint()..color = item.done ? hc.muted : hc.tone(tone).soft);
        canvas.drawRRect(
          rect,
          Paint()
            ..color = item.done ? hc.line : hc.tone(tone).strong
            ..style = PaintingStyle.stroke
            ..strokeWidth = item.hasStart ? 1.5 : 1,
        );
        if (right - left > 60) {
          final title = TextPainter(
            text: TextSpan(
              text: item.title,
              style: labelStyle.copyWith(color: item.done ? hc.ink3 : hc.tone(tone).ink, fontWeight: FontWeight.w700),
            ),
            textDirection: TextDirection.ltr,
            maxLines: 1,
            ellipsis: '…',
          )..layout(maxWidth: right - left - 16);
          title.paint(canvas, Offset(left + 8, cy - title.height / 2));
        }
        _text(canvas, item.spans ? '${formatShort(item.start)} – ${formatShort(item.end)}' : formatShort(item.end),
            Offset(right + 6, cy - 8), labelStyle.copyWith(color: hc.ink3), center: false);
      }
    }
      if (ghostPass) canvas.restore();
    }
  }

  static String formatShort(DateTime t) => '${t.day} ${_months[t.month - 1]}';

  @override
  bool shouldRepaint(_GanttPainter old) => old.items != items || old.from != from || old.days != days || old.hc != hc;

  /// Gantt digambar manual, jadi label untuk pembaca layar disusun di sini:
  /// satu label per baris tahap atau tugas.
  @override
  SemanticsBuilderCallback get semanticsBuilder => (Size size) => [
        for (var r = 0; r < items.length; r++)
          CustomPainterSemantics(
            rect: Rect.fromLTWH(0, header + r * rowHeight, size.width, rowHeight),
            properties: SemanticsProperties(
              label: '${items[r].stage ? 'Tahap' : 'Tugas'} ${items[r].title}, '
                  '${items[r].spans ? formatPeriod(items[r].start, items[r].end) : formatDate(items[r].end)}'
                  '${items[r].outcome != null ? ', ${items[r].outcome}' : ''}${items[r].done ? ', selesai' : ''}',
              textDirection: TextDirection.ltr,
            ),
          ),
      ];

  @override
  bool shouldRebuildSemantics(_GanttPainter old) => shouldRepaint(old);
}

// ---------------------------------------------------------------------------
// Kalender bulan
// ---------------------------------------------------------------------------

class _MonthCalendar extends StatefulWidget {
  const _MonthCalendar({required this.items, required this.showLomba});

  final List<_Item> items;
  final bool showLomba;

  @override
  State<_MonthCalendar> createState() => _MonthCalendarState();
}

class _MonthCalendarState extends State<_MonthCalendar> {
  late DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);
  late DateTime _selected = _day(DateTime.now());

  static const _names = ['Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'];

  void _shift(int months) => setState(() => _month = DateTime(_month.year, _month.month + months));

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final first = DateTime(_month.year, _month.month);
    final lead = (first.weekday + 6) % 7; // Senin = 0
    final daysInMonth = DateTime(_month.year, _month.month + 1, 0).day;
    final weeks = ((lead + daysInMonth) / 7).ceil();
    final gridStart = first.subtract(Duration(days: lead));
    final selectedItems = widget.items.where((i) => i.covers(_selected)).toList()
      ..sort((a, b) => a.end.compareTo(b.end));
    return ListView(padding: const EdgeInsets.fromLTRB(hPage, 0, hPage, 40), children: [
      Row(children: [
        CircleIconButton(icon: Icons.chevron_left_rounded, tooltip: 'Bulan sebelumnya', size: 40, onPressed: () => _shift(-1)),
        Expanded(
          child: Text('${_names[_month.month - 1]} ${_month.year}', textAlign: TextAlign.center, style: context.tt.titleMedium),
        ),
        CircleIconButton(icon: Icons.chevron_right_rounded, tooltip: 'Bulan berikutnya', size: 40, onPressed: () => _shift(1)),
      ]),
      const SizedBox(height: 10),
      Row(children: [
        for (final d in const ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'])
          Expanded(child: Text(d, textAlign: TextAlign.center, style: context.tt.labelSmall?.copyWith(color: hc.ink3))),
      ]),
      const SizedBox(height: 6),
      // Geser kiri/kanan untuk ganti bulan.
      GestureDetector(
        onHorizontalDragEnd: (d) {
          final v = d.primaryVelocity ?? 0;
          if (v.abs() > 250) _shift(v < 0 ? 1 : -1);
        },
        child: Container(
          decoration: BoxDecoration(color: hc.card, borderRadius: BorderRadius.circular(22)),
          clipBehavior: Clip.antiAlias,
          child: Column(children: [
            for (var w = 0; w < weeks; w++)
              _WeekRow(
                start: gridStart.add(Duration(days: w * 7)),
                month: _month.month,
                items: widget.items,
                selected: _selected,
                last: w == weeks - 1,
                onSelect: (day) => setState(() {
                  _selected = day;
                  if (day.month != _month.month) _month = DateTime(day.year, day.month);
                }),
              ),
          ]),
        ),
      ),
      const SizedBox(height: 10),
      Wrap(spacing: 14, runSpacing: 6, children: [
        _Legend(color: hc.tone(Tone.blue).strong, label: 'Tahap lomba'),
        _Legend(color: hc.tone(Tone.lime).strong, label: 'Tugas'),
        _Legend(color: hc.tone(Tone.coral).strong, label: 'Lewat deadline'),
      ]),
      const SizedBox(height: 18),
      Text(formatDate(_selected), style: context.tt.titleMedium),
      const SizedBox(height: 8),
      if (selectedItems.isEmpty)
        Text('Tidak ada jadwal.', style: context.tt.bodyMedium?.copyWith(color: hc.ink3))
      else
        for (final item in selectedItems)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Opacity(
              opacity: item.ghost ? 0.4 : 1,
              child: FlatCard(
              padding: const EdgeInsets.all(12),
              radius: 20,
              onTap: () => _itemActions(context, item, widget.showLomba),
              child: Row(children: [
                IconTile(item.stage ? Icons.flag_rounded : Icons.task_alt_rounded,
                    tone: item.stage ? Tone.blue : (item.overdue ? Tone.coral : Tone.lime), size: 38),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(item.title, style: context.tt.titleSmall?.copyWith(decoration: item.done ? TextDecoration.lineThrough : null)),
                    Text(
                      [
                        if (widget.showLomba) item.cardTitle,
                        item.spans
                            ? formatPeriod(item.start, item.end)
                            : (item.end.hour != 23 ? 'pukul ${formatDate(item.end, withTime: true).split(', ').last}' : 'deadline hari ini'),
                        if (item.spans && _day(item.end) == _selected) 'hari terakhir',
                        if (item.assignee != null) item.assignee!,
                      ].join(' · '),
                      style: context.tt.bodySmall?.copyWith(color: hc.ink3),
                    ),
                  ]),
                ),
              ]),
            ),
            ),
          ),
    ]);
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 18, height: 8, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4))),
      const SizedBox(width: 6),
      Text(label, style: context.tt.labelSmall?.copyWith(color: context.hc.ink3)),
    ]);
  }
}

/// Satu minggu di kalender: angka tanggal, lalu batang jadwal yang membentang
/// lintas hari (seperti kalender Google). Paling banyak tiga lajur; sisanya
/// ditulis "+n" di hari itu.
class _WeekRow extends StatelessWidget {
  const _WeekRow({
    required this.start,
    required this.month,
    required this.items,
    required this.selected,
    required this.last,
    required this.onSelect,
  });

  final DateTime start;
  final int month;
  final List<_Item> items;
  final DateTime selected;
  final bool last;
  final ValueChanged<DateTime> onSelect;

  static const _lanes = 3;
  static const _dayHeight = 30.0;
  static const _laneHeight = 21.0;
  static const _moreHeight = 15.0;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final today = _day(DateTime.now());
    final end = start.add(const Duration(days: 6));
    final days = [for (var i = 0; i < 7; i++) DateTime(start.year, start.month, start.day + i)];

    // Potongan batang di minggu ini, ditata ke lajur (yang mulai duluan dan
    // lebih panjang di atas; tahap sebelum tugas).
    final segments = <_Segment7>[];
    final visible = items.where((i) => !_day(i.end).isBefore(start) && !_day(i.start).isAfter(end)).toList()
      ..sort((a, b) {
        final s = _day(a.start).compareTo(_day(b.start));
        if (s != 0) return s;
        final len = _day(b.end).difference(_day(b.start)).compareTo(_day(a.end).difference(_day(a.start)));
        if (len != 0) return len;
        return (a.stage ? 0 : 1).compareTo(b.stage ? 0 : 1);
      });
    final laneEnd = List<int>.filled(_lanes, -1);
    final hidden = List<int>.filled(7, 0);
    for (final item in visible) {
      final s = _day(item.start).isBefore(start) ? start : _day(item.start);
      final e = _day(item.end).isAfter(end) ? end : _day(item.end);
      final c0 = s.difference(start).inDays;
      final c1 = e.difference(start).inDays;
      var lane = -1;
      for (var l = 0; l < _lanes; l++) {
        if (laneEnd[l] < c0) {
          lane = l;
          break;
        }
      }
      if (lane < 0) {
        for (var c = c0; c <= c1; c++) {
          hidden[c]++;
        }
        continue;
      }
      laneEnd[lane] = c1;
      segments.add(_Segment7(
        item: item,
        lane: lane,
        c0: c0,
        c1: c1,
        cutLeft: _day(item.start).isBefore(start),
        cutRight: _day(item.end).isAfter(end),
      ));
    }
    final usedLanes = segments.isEmpty ? 0 : segments.map((s) => s.lane).reduce(math.max) + 1;
    final anyHidden = hidden.any((n) => n > 0);
    final height = _dayHeight + math.max(1, usedLanes) * _laneHeight + (anyHidden ? _moreHeight : 0) + 6;

    return Container(
      height: height,
      decoration: BoxDecoration(border: last ? null : Border(bottom: BorderSide(color: hc.line.withValues(alpha: 0.6)))),
      child: LayoutBuilder(builder: (context, box) {
        final cell = box.maxWidth / 7;
        return Stack(children: [
          // Sel hari: ketuk untuk melihat agendanya.
          Row(children: [
            for (final day in days)
              Expanded(
                child: Semantics(
                  button: true,
                  label: '${formatDate(day)}, ${items.where((i) => i.covers(day)).length} jadwal',
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onSelect(day),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      color: day == selected ? hc.tone(Tone.blue).soft.withValues(alpha: 0.55) : Colors.transparent,
                    ),
                  ),
                ),
              ),
          ]),
          // Angka tanggal.
          for (var i = 0; i < 7; i++)
            Positioned(
              left: i * cell,
              width: cell,
              top: 4,
              child: IgnorePointer(
                child: Center(
                  child: Container(
                    width: 24,
                    height: 24,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: days[i] == selected ? hc.ink : (days[i] == today ? hc.tone(Tone.blue).strong : null),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${days[i].day}',
                      style: context.tt.labelMedium?.copyWith(
                        color: days[i] == selected
                            ? hc.paper
                            : days[i] == today
                                ? onColor(hc.tone(Tone.blue).strong)
                                : (days[i].month != month ? hc.ink3.withValues(alpha: 0.5) : (i >= 5 ? hc.ink3 : hc.ink)),
                        fontWeight: days[i] == today || days[i] == selected ? FontWeight.w800 : FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          // Batang jadwal.
          for (final seg in segments)
            Positioned(
              left: seg.c0 * cell + (seg.cutLeft ? 0 : 2),
              width: (seg.c1 - seg.c0 + 1) * cell - (seg.cutLeft ? 0 : 2) - (seg.cutRight ? 0 : 2),
              top: _dayHeight + seg.lane * _laneHeight + 2,
              height: _laneHeight - 4,
              child: IgnorePointer(child: _Bar(segment: seg)),
            ),
          // Jadwal yang tidak muat.
          if (anyHidden)
            for (var i = 0; i < 7; i++)
              if (hidden[i] > 0)
                Positioned(
                  left: i * cell,
                  width: cell,
                  top: _dayHeight + math.max(1, usedLanes) * _laneHeight + 1,
                  child: IgnorePointer(
                    child: Text('+${hidden[i]}',
                        textAlign: TextAlign.center, style: context.tt.labelSmall?.copyWith(color: hc.ink2, fontWeight: FontWeight.w800)),
                  ),
                ),
        ]);
      }),
    );
  }
}

class _Segment7 {
  const _Segment7({required this.item, required this.lane, required this.c0, required this.c1, required this.cutLeft, required this.cutRight});

  final _Item item;
  final int lane;
  final int c0;
  final int c1;

  /// Batang berlanjut dari minggu sebelumnya / ke minggu berikutnya.
  final bool cutLeft;
  final bool cutRight;
}

class _Bar extends StatelessWidget {
  const _Bar({required this.segment});

  final _Segment7 segment;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final item = segment.item;
    final Color bg;
    final Color fg;
    if (item.stage) {
      final tone = switch (item.outcome) { 'lolos' => Tone.lime, 'gugur' => Tone.coral, _ => item.overdue ? Tone.coral : Tone.blue };
      bg = hc.tone(tone).strong;
      fg = onColor(bg);
    } else if (item.done) {
      bg = hc.muted;
      fg = hc.ink3;
    } else {
      final tone = item.overdue ? Tone.coral : Tone.lime;
      bg = hc.tone(tone).soft;
      fg = hc.tone(tone).ink;
    }
    const r = Radius.circular(7);
    return Opacity(
      opacity: item.ghost ? 0.28 : 1,
      child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.horizontal(
          left: segment.cutLeft ? Radius.zero : r,
          right: segment.cutRight ? Radius.zero : r,
        ),
      ),
      child: Text(
        item.title,
        maxLines: 1,
        overflow: TextOverflow.clip,
        softWrap: false,
        style: context.tt.labelSmall?.copyWith(
          color: fg,
          fontSize: 10.5,
          height: 1.1,
          fontWeight: FontWeight.w700,
          decoration: item.done ? TextDecoration.lineThrough : null,
        ),
      ),
      ),
    );
  }
}

/// Membuka jadwal satu lomba.
Future<void> openTimeline(BuildContext context, {String? cardId, String? title}) => Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => TimelineScreen(cardId: cardId, title: title)),
    );
```

### `tool/android/kotlin/KalenderHp.kt`
```
package com.hihu.hihu_lomba

import android.Manifest
import android.content.ContentUris
import android.content.ContentValues
import android.content.Context
import android.content.pm.PackageManager
import android.provider.CalendarContract
import java.util.TimeZone

// Menulis tahap dan tugas ke kalender HP (CalendarContract). Id acara yang
// sudah dibuat disimpan per kalender, jadi menambah ulang memperbarui acara
// yang sama, bukan menggandakannya.
object KalenderHp {
    val PERMISSIONS = arrayOf(Manifest.permission.READ_CALENDAR, Manifest.permission.WRITE_CALENDAR)
    private const val PREFS = "hihu_kalender"

    fun granted(context: Context): Boolean =
        PERMISSIONS.all { context.checkSelfPermission(it) == PackageManager.PERMISSION_GRANTED }

    fun calendars(context: Context): List<Map<String, Any?>> {
        val out = mutableListOf<Map<String, Any?>>()
        val projection = arrayOf(
            CalendarContract.Calendars._ID,
            CalendarContract.Calendars.CALENDAR_DISPLAY_NAME,
            CalendarContract.Calendars.ACCOUNT_NAME,
            CalendarContract.Calendars.CALENDAR_COLOR,
            CalendarContract.Calendars.IS_PRIMARY,
        )
        context.contentResolver.query(
            CalendarContract.Calendars.CONTENT_URI,
            projection,
            "${CalendarContract.Calendars.CALENDAR_ACCESS_LEVEL} >= ? AND ${CalendarContract.Calendars.VISIBLE} = 1",
            arrayOf(CalendarContract.Calendars.CAL_ACCESS_CONTRIBUTOR.toString()),
            null,
        )?.use { c ->
            while (c.moveToNext()) {
                out.add(
                    mapOf(
                        "id" to c.getLong(0),
                        "nama" to (c.getString(1) ?: "Kalender"),
                        "akun" to c.getString(2),
                        "warna" to c.getInt(3),
                        "utama" to (c.getInt(4) == 1),
                    ),
                )
            }
        }
        return out
    }

    private fun alive(context: Context, eventId: Long): Boolean {
        val uri = ContentUris.withAppendedId(CalendarContract.Events.CONTENT_URI, eventId)
        context.contentResolver.query(uri, arrayOf(CalendarContract.Events.DELETED), null, null, null)?.use { c ->
            return c.moveToFirst() && c.getInt(0) == 0
        }
        return false
    }

    fun add(context: Context, calendarId: Long, events: List<Map<String, Any?>>): Map<String, Int> {
        val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        var added = 0
        var updated = 0
        for (e in events) {
            val key = e["kunci"] as? String ?: continue
            val start = (e["mulai"] as? Number)?.toLong() ?: continue
            val end = (e["selesai"] as? Number)?.toLong() ?: continue
            val allDay = e["seharian"] == true
            val values = ContentValues().apply {
                put(CalendarContract.Events.CALENDAR_ID, calendarId)
                put(CalendarContract.Events.TITLE, e["judul"] as? String ?: "Ngambisyuk")
                put(CalendarContract.Events.DESCRIPTION, e["deskripsi"] as? String ?: "")
                put(CalendarContract.Events.DTSTART, start)
                put(CalendarContract.Events.DTEND, end)
                put(CalendarContract.Events.ALL_DAY, if (allDay) 1 else 0)
                put(CalendarContract.Events.EVENT_TIMEZONE, if (allDay) "UTC" else TimeZone.getDefault().id)
            }
            val prefKey = "$calendarId:$key"
            val existing = prefs.getLong(prefKey, -1L)
            if (existing > 0 && alive(context, existing)) {
                val uri = ContentUris.withAppendedId(CalendarContract.Events.CONTENT_URI, existing)
                if (context.contentResolver.update(uri, values, null, null) > 0) {
                    updated++
                    continue
                }
            }
            val uri = context.contentResolver.insert(CalendarContract.Events.CONTENT_URI, values) ?: continue
            val id = uri.lastPathSegment?.toLongOrNull() ?: continue
            prefs.edit().putLong(prefKey, id).apply()
            val reminder = (e["pengingat"] as? Number)?.toInt()
            if (reminder != null && reminder >= 0) {
                context.contentResolver.insert(
                    CalendarContract.Reminders.CONTENT_URI,
                    ContentValues().apply {
                        put(CalendarContract.Reminders.EVENT_ID, id)
                        put(CalendarContract.Reminders.MINUTES, reminder)
                        put(CalendarContract.Reminders.METHOD, CalendarContract.Reminders.METHOD_ALERT)
                    },
                )
            }
            added++
        }
        return mapOf("ditambah" to added, "diperbarui" to updated)
    }
}
```

### `tool/android/kotlin/TugasWidget.kt`
```
package com.hihu.hihu_lomba

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import android.view.View
import android.widget.RemoteViews
import org.json.JSONObject
import java.io.File
import java.util.Calendar

// Widget layar utama "Tugasku": tahap terdekat, jumlah tugas lewat tenggat,
// dan tiga tugas terdekat milik pengguna. Datanya ditulis app ke
// files/widget_tugas.json (lib/services/widget_sync.dart). Label hari
// ("Besok", "Lewat 2 hari") dihitung di sini setiap kali widget digambar,
// jadi tetap benar setelah tengah malam walau app belum dibuka.
class TugasWidget : AppWidgetProvider() {
    override fun onUpdate(context: Context, appWidgetManager: AppWidgetManager, appWidgetIds: IntArray) {
        for (id in appWidgetIds) {
            appWidgetManager.updateAppWidget(id, build(context, rowsFor(appWidgetManager.getAppWidgetOptions(id))))
        }
    }

    // Ukuran widget diubah: jumlah baris tugas disesuaikan supaya tidak ada baris yang terpotong.
    override fun onAppWidgetOptionsChanged(context: Context, appWidgetManager: AppWidgetManager, appWidgetId: Int, newOptions: Bundle?) {
        appWidgetManager.updateAppWidget(appWidgetId, build(context, rowsFor(newOptions)))
    }

    private class Row(val title: String, val card: String, val due: Long?, val cardId: String?, val taskId: String?)

    companion object {
        private val rowIds = intArrayOf(R.id.hihu_task1, R.id.hihu_task2, R.id.hihu_task3)
        private val titles = intArrayOf(R.id.hihu_task1_title, R.id.hihu_task2_title, R.id.hihu_task3_title)
        private val infos = intArrayOf(R.id.hihu_task1_info, R.id.hihu_task2_info, R.id.hihu_task3_info)
        private val WHITE = 0xFFFFFFFF.toInt()
        private val LIME = 0xFFD2FC59.toInt()
        private val CORAL = 0xFFFF7B67.toInt()
        private val MONTHS = arrayOf("Jan", "Feb", "Mar", "Apr", "Mei", "Jun", "Jul", "Agu", "Sep", "Okt", "Nov", "Des")

        fun refreshAll(context: Context) {
            val manager = AppWidgetManager.getInstance(context)
            val ids = manager.getAppWidgetIds(ComponentName(context, TugasWidget::class.java))
            for (id in ids) {
                manager.updateAppWidget(id, build(context, rowsFor(manager.getAppWidgetOptions(id))))
            }
        }

        // Tinggi widget (dp, posisi tegak) -> berapa baris tugas yang muat utuh.
        // 2x2 (~180 dp) muat tahap + 1 tugas; 2x3 muat 2; lebih tinggi muat 3.
        private fun rowsFor(options: Bundle?): Int {
            val height = options?.getInt(AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT, 0) ?: 0
            return when {
                height <= 0 -> 3
                height < 210 -> 1
                height < 270 -> 2
                else -> 3
            }
        }

        private fun startOfDay(ms: Long): Long {
            val c = Calendar.getInstance()
            c.timeInMillis = ms
            c.set(Calendar.HOUR_OF_DAY, 0)
            c.set(Calendar.MINUTE, 0)
            c.set(Calendar.SECOND, 0)
            c.set(Calendar.MILLISECOND, 0)
            return c.timeInMillis
        }

        // Selisih hari kalender dari hari ini (negatif = sudah lewat).
        private fun daysFromToday(ms: Long): Int {
            val diff = startOfDay(ms) - startOfDay(System.currentTimeMillis())
            return Math.round(diff / 86_400_000.0).toInt()
        }

        private fun dateLabel(ms: Long): String {
            val c = Calendar.getInstance()
            c.timeInMillis = ms
            return "${c.get(Calendar.DAY_OF_MONTH)} ${MONTHS[c.get(Calendar.MONTH)]}"
        }

        private fun dueLabel(ms: Long): String {
            val d = daysFromToday(ms)
            return when {
                d < 0 -> "Lewat ${-d} hari"
                d == 0 -> "Hari ini"
                d == 1 -> "Besok"
                d < 7 -> "$d hari lagi"
                else -> dateLabel(ms)
            }
        }

        private fun stageLabel(ms: Long): String {
            val d = daysFromToday(ms)
            return when {
                d <= 0 -> "Hari ini"
                d == 1 -> "Besok"
                else -> "H-$d"
            }
        }

        private fun optLong(json: JSONObject, key: String): Long? =
            if (json.has(key) && !json.isNull(key)) json.optLong(key) else null

        private fun optText(json: JSONObject, key: String): String? =
            if (json.has(key) && !json.isNull(key)) json.optString(key).ifEmpty { null } else null

        // Membuka app langsung ke lomba (dan tugasnya) lewat link ngambisyuk://lomba.
        private fun openIntent(context: Context, cardId: String?, taskId: String?, request: Int): PendingIntent? {
            val intent: Intent = if (cardId == null) {
                context.packageManager.getLaunchIntentForPackage(context.packageName) ?: return null
            } else {
                var link = "ngambisyuk://lomba?id=" + Uri.encode(cardId)
                if (taskId != null) link += "&tugas=" + Uri.encode(taskId)
                Intent(Intent.ACTION_VIEW, Uri.parse(link))
                    .setClass(context, MainActivity::class.java)
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP)
            }
            return PendingIntent.getActivity(
                context, request, intent, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
        }

        private fun build(context: Context, maxRows: Int): RemoteViews {
            val views = RemoteViews(context.packageName, R.layout.hihu_widget)
            var heading = "Tugasku"
            var empty = "Buka Ngambisyuk untuk memuat tugas"
            var late = 0
            var stage: Row? = null
            val rows = ArrayList<Row>()
            try {
                val file = File(context.filesDir, "widget_tugas.json")
                if (file.exists()) {
                    val json = JSONObject(file.readText())
                    heading = json.optString("judul", heading)
                    empty = json.optString("kosong", empty)
                    late = json.optInt("terlambat", 0)
                    val s = json.optJSONObject("tahap")
                    if (s != null) {
                        stage = Row(s.optString("judul"), s.optString("lomba"), optLong(s, "tenggat"), optText(s, "lombaId"), null)
                    }
                    val list = json.optJSONArray("tugas")
                    if (list != null) {
                        for (i in 0 until minOf(list.length(), 3)) {
                            val item = list.optJSONObject(i) ?: continue
                            rows.add(
                                Row(
                                    item.optString("judul"),
                                    item.optString("lomba"),
                                    optLong(item, "tenggat"),
                                    optText(item, "lombaId"),
                                    optText(item, "id"),
                                )
                            )
                        }
                    }
                }
            } catch (e: Exception) {
                // Data rusak: tampilkan keadaan kosong.
            }

            views.setTextViewText(R.id.hihu_widget_title, heading)
            if (late > 0) {
                views.setViewVisibility(R.id.hihu_widget_late, View.VISIBLE)
                views.setTextViewText(R.id.hihu_widget_late, "$late lewat")
            } else {
                views.setViewVisibility(R.id.hihu_widget_late, View.GONE)
            }

            val st = stage
            if (st?.due != null) {
                views.setViewVisibility(R.id.hihu_stage, View.VISIBLE)
                views.setTextViewText(R.id.hihu_stage_title, "${stageLabel(st.due)} · ${st.title}")
                views.setTextViewText(R.id.hihu_stage_info, "${st.card} · ${dateLabel(st.due)}")
                val open = openIntent(context, st.cardId, null, 10)
                if (open != null) views.setOnClickPendingIntent(R.id.hihu_stage, open)
            } else {
                views.setViewVisibility(R.id.hihu_stage, View.GONE)
            }

            // Tanpa tahap ada ruang untuk satu baris tugas lagi.
            val shown = minOf(3, if (st?.due != null) maxRows else maxRows + 1)
            for (i in 0 until 3) {
                if (i < rows.size && i < shown) {
                    val r = rows[i]
                    val overdue = r.due != null && daysFromToday(r.due) < 0
                    views.setViewVisibility(rowIds[i], View.VISIBLE)
                    views.setTextViewText(titles[i], r.title)
                    views.setTextColor(titles[i], if (overdue) CORAL else WHITE)
                    val info = listOfNotNull(r.due?.let { dueLabel(it) }, r.card.ifEmpty { null }).joinToString(" · ")
                    views.setTextViewText(infos[i], info)
                    views.setTextColor(infos[i], if (overdue) CORAL else LIME)
                    val open = openIntent(context, r.cardId, r.taskId, 20 + i)
                    if (open != null) views.setOnClickPendingIntent(rowIds[i], open)
                } else {
                    views.setViewVisibility(rowIds[i], View.GONE)
                }
            }
            views.setViewVisibility(R.id.hihu_widget_empty, if (rows.isEmpty()) View.VISIBLE else View.GONE)
            views.setTextViewText(R.id.hihu_widget_empty, empty)

            // Ketuk di luar baris: buka app biasa.
            val launch = openIntent(context, null, null, 0)
            if (launch != null) views.setOnClickPendingIntent(R.id.hihu_widget_root, launch)
            return views
        }
    }
}
```

### `tool/android/res/layout/hihu_widget.xml`
```xml
<?xml version="1.0" encoding="utf-8"?>
<!-- Widget "Tugasku" (TugasWidget.kt): tahap terdekat, lalu tugasku.
     Tugas yang lewat tenggat berwarna coral. Tiap baris membuka lombanya. -->
<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:id="@+id/hihu_widget_root"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:background="@drawable/hihu_widget_bg"
    android:orientation="vertical"
    android:padding="14dp">

    <LinearLayout
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:gravity="center_vertical"
        android:orientation="horizontal">

        <TextView
            android:id="@+id/hihu_widget_title"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:background="@drawable/hihu_widget_pill"
            android:maxLines="1"
            android:paddingStart="10dp"
            android:paddingTop="3dp"
            android:paddingEnd="10dp"
            android:paddingBottom="3dp"
            android:text="Tugasku"
            android:textColor="#17161B"
            android:textSize="12sp"
            android:textStyle="bold" />

        <TextView
            android:id="@+id/hihu_widget_late"
            android:layout_width="wrap_content"
            android:layout_height="wrap_content"
            android:layout_marginStart="6dp"
            android:background="@drawable/hihu_widget_pill_coral"
            android:maxLines="1"
            android:paddingStart="8dp"
            android:paddingTop="3dp"
            android:paddingEnd="8dp"
            android:paddingBottom="3dp"
            android:textColor="#17161B"
            android:textSize="11sp"
            android:textStyle="bold"
            android:visibility="gone" />
    </LinearLayout>

    <LinearLayout
        android:id="@+id/hihu_stage"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:layout_marginTop="10dp"
        android:orientation="vertical"
        android:visibility="gone">

        <TextView
            android:id="@+id/hihu_stage_title"
            android:layout_width="match_parent"
            android:layout_height="wrap_content"
            android:ellipsize="end"
            android:maxLines="2"
            android:textColor="#FFFFFF"
            android:textSize="15sp"
            android:textStyle="bold" />

        <TextView
            android:id="@+id/hihu_stage_info"
            android:layout_width="match_parent"
            android:layout_height="wrap_content"
            android:ellipsize="end"
            android:maxLines="1"
            android:textColor="#B8B7C2"
            android:textSize="11sp" />
    </LinearLayout>

    <TextView
        android:id="@+id/hihu_widget_empty"
        android:layout_width="match_parent"
        android:layout_height="wrap_content"
        android:layout_marginTop="10dp"
        android:text="Buka Ngambisyuk untuk memuat tugas"
        android:textColor="#B8B7C2"
        android:textSize="13sp" />

    <LinearLayout android:id="@+id/hihu_task1" style="@style/HihuWidgetRow">
        <TextView android:id="@+id/hihu_task1_title" style="@style/HihuWidgetTitle" />
        <TextView android:id="@+id/hihu_task1_info" style="@style/HihuWidgetInfo" />
    </LinearLayout>

    <LinearLayout android:id="@+id/hihu_task2" style="@style/HihuWidgetRow">
        <TextView android:id="@+id/hihu_task2_title" style="@style/HihuWidgetTitle" />
        <TextView android:id="@+id/hihu_task2_info" style="@style/HihuWidgetInfo" />
    </LinearLayout>

    <LinearLayout android:id="@+id/hihu_task3" style="@style/HihuWidgetRow">
        <TextView android:id="@+id/hihu_task3_title" style="@style/HihuWidgetTitle" />
        <TextView android:id="@+id/hihu_task3_info" style="@style/HihuWidgetInfo" />
    </LinearLayout>
</LinearLayout>
```

### `tool/android/res/values/hihu_widget_styles.xml`
```xml
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <style name="HihuWidgetRow">
        <item name="android:layout_width">match_parent</item>
        <item name="android:layout_height">wrap_content</item>
        <item name="android:layout_marginTop">8dp</item>
        <item name="android:orientation">vertical</item>
        <item name="android:visibility">gone</item>
    </style>
    <style name="HihuWidgetTitle">
        <item name="android:layout_width">match_parent</item>
        <item name="android:layout_height">wrap_content</item>
        <item name="android:maxLines">1</item>
        <item name="android:ellipsize">end</item>
        <item name="android:textColor">#FFFFFF</item>
        <item name="android:textSize">14sp</item>
        <item name="android:textStyle">bold</item>
    </style>
    <style name="HihuWidgetInfo">
        <item name="android:layout_width">match_parent</item>
        <item name="android:layout_height">wrap_content</item>
        <item name="android:maxLines">1</item>
        <item name="android:ellipsize">end</item>
        <item name="android:textColor">#D2FC59</item>
        <item name="android:textSize">11sp</item>
    </style>
    <string name="hihu_widget_label">Tugasku (Ngambisyuk)</string>
</resources>
```

### `tool/buat_keystore.sh`
```bash
#!/usr/bin/env bash
# Membuat keystore rilis Android SEKALI SAJA, lalu menampilkan nilai yang perlu
# disalin ke GitHub Secrets dan SHA-1 untuk Google Sign-In.
#
# Butuh `keytool` (ikut terpasang bersama Java/JDK atau Android Studio).
# Tidak punya Java di laptop? Buka repo ini di GitHub Codespaces
# (tombol Code > Codespaces > Create) lalu jalankan di terminalnya:
#   bash tool/buat_keystore.sh
#
# PENTING:
#  * Simpan file .jks dan password-nya di tempat aman (mis. Google Drive pribadi).
#    Kalau hilang, app yang sudah terpasang tidak bisa di-update lagi; semua
#    anggota harus uninstall lalu pasang ulang.
#  * Jangan pernah commit file .jks (sudah diabaikan oleh .gitignore).
set -euo pipefail

OUT="${1:-hihu-lomba-release.jks}"
ALIAS="hihu"

if ! command -v keytool >/dev/null 2>&1; then
  echo "keytool tidak ditemukan. Pasang JDK 17, atau jalankan di GitHub Codespaces." >&2
  exit 1
fi
if [ -e "$OUT" ]; then
  echo "$OUT sudah ada. Pakai yang lama, atau hapus dulu kalau memang mau membuat baru." >&2
  exit 1
fi

read -r -s -p "Buat password keystore (min. 8 karakter): " PASS; echo
read -r -s -p "Ulangi password: " PASS2; echo
if [ "$PASS" != "$PASS2" ] || [ "${#PASS}" -lt 8 ]; then
  echo "Password tidak sama atau kurang dari 8 karakter." >&2
  exit 1
fi

keytool -genkeypair -v -keystore "$OUT" -storetype PKCS12 \
  -alias "$ALIAS" -keyalg RSA -keysize 2048 -validity 10000 \
  -storepass "$PASS" -keypass "$PASS" \
  -dname "CN=Ngambisyuk, O=Hihu, C=ID" >/dev/null

echo
echo "Keystore dibuat: $OUT"
echo
echo "=== Isi di GitHub: Settings > Secrets and variables > Actions > Secrets ==="
echo "ANDROID_KEY_ALIAS         = $ALIAS"
echo "ANDROID_KEYSTORE_PASSWORD = (password yang barusan kamu buat)"
echo "ANDROID_KEY_PASSWORD      = (password yang sama)"
echo "ANDROID_KEYSTORE_BASE64   = isi file berikut:"
base64 < "$OUT" | tr -d '\n' > "$OUT.base64.txt"
echo "                            $OUT.base64.txt (buka, salin semua isinya, lalu hapus file .txt ini)"
echo
echo "=== Untuk Google Cloud Console > Credentials > OAuth client ID (Android) ==="
echo "Package name : com.hihu.hihu_lomba"
keytool -list -v -keystore "$OUT" -alias "$ALIAS" -storepass "$PASS" 2>/dev/null | grep -E 'SHA1:|SHA-1:' | sed -E 's/^[[:space:]]*SHA-?1:[[:space:]]*/SHA-1        : /'
```

### `tool/make_update.py`
```python
#!/usr/bin/env python3
"""Membuat update.md dari perubahan git sejak commit tertentu.

    python3 tool/make_update.py <commit-dasar> [--judul "Judul update"] [--keluar update.md]

Isi file teks ditulis lengkap; file biner ditulis sebagai base64; file yang
dihapus ditandai "hapus". File di .github/ tidak ikut (workflow diubah manual),
dan gambar yang dibuat ulang oleh tool/mascot.py juga tidak ikut, karena
workflow "Terapkan update.md" menggambarnya ulang.
"""
from __future__ import annotations

import argparse
import base64
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LANG = {".dart": "dart", ".py": "python", ".sql": "sql", ".yaml": "yaml", ".yml": "yaml", ".md": "markdown",
        ".sh": "bash", ".json": "json", ".xml": "xml", ".toml": "toml", ".txt": "text"}
REGENERATED = ("assets/launcher/", "docs/gambar/")


def git(*args: str) -> str:
    return subprocess.run(["git", *args], cwd=ROOT, check=True, capture_output=True, text=True).stdout


def skip(path: str) -> bool:
    return path.startswith(".github/") or (path.startswith(REGENERATED) and not path.endswith(".xml"))


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("base")
    ap.add_argument("--judul", default="Update Ngambisyuk")
    ap.add_argument("--keluar", default="update.md")
    ap.add_argument("--hapus", action="append", default=[],
                    help="file yang juga dihapus walau tidak ada di git (mis. gambar lama buatan script)")
    a = ap.parse_args()

    changes = []
    for line in git("diff", "--name-status", "--no-renames", f"{a.base}..HEAD").splitlines():
        status, path = line.split("\t", 1)
        if not skip(path) or (status[0] == "D" and not path.startswith(".github/")):
            changes.append((status[0], path))
    changes += [("D", path) for path in a.hapus if ("D", path) not in changes]
    if not changes:
        sys.exit("Tidak ada perubahan.")

    head = git("rev-parse", "--short", "HEAD").strip()
    out = [
        f"# {a.judul}",
        "",
        f"Dibuat dari commit {a.base} sampai {head}. Upload file ini ke akar repo; workflow",
        '"Terapkan update.md" menerapkannya, menggambar ulang maskot, lalu menjalankan build.',
        "",
    ]
    for status, path in changes:
        if status == "D":
            out += [f"### `{path}`", "```hapus", "```", ""]
            continue
        data = (ROOT / path).read_bytes()
        try:
            text = data.decode("utf-8")
            binary = "\x00" in text
        except UnicodeDecodeError:
            binary = True
        if binary:
            b64 = base64.b64encode(data).decode()
            body = "\n".join(b64[i:i + 100] for i in range(0, len(b64), 100))
            out += [f"### `{path}`", "```base64", body, "```", ""]
            continue
        longest = max([len(m.group(1)) for m in re.finditer(r"^[ \t]*(`{3,})", text, re.M)] + [2])
        fence = "`" * max(3, longest + 1)
        lang = LANG.get(Path(path).suffix, "")
        out += [f"### `{path}`", f"{fence}{lang}", text.rstrip("\n"), fence, ""]

    Path(a.keluar).write_text("\n".join(out), encoding="utf-8")
    size = Path(a.keluar).stat().st_size
    print(f"{a.keluar}: {len(changes)} file, {size / 1024:.0f} KB")
    return 0


if __name__ == "__main__":
    sys.exit(main())
```

### `tool/mascot.py`
```python
#!/usr/bin/env python3
"""Sumber tunggal trio maskot dan ikon app Ngambisyuk.

Trio: Semi (semanggi biru, wajah tim), Heksa (segi enam lime, si kalem pencatat),
dan Koko (kartu lomba coral, si heboh). Ketiganya dipakai di app; siapa tampil di
mana diatur di kode UI (lihat docs/desain.md). IKON_APP memilih ikon launcher:
"semi", "heksa", "koko", atau "trio". Commit perubahan script ini; workflow
"Terapkan update.md" menjalankannya dan membuat build baru.

Satu spesifikasi bentuk dipakai untuk semua keluaran, jadi gambar di app,
pratinjau, dan ikon selalu sama:
  * lib/ui/mascot_data.dart      (dibaca _MascotPainter di Flutter, ketiga maskot)
  * assets/launcher/res/...      (ikon launcher Android, disalin patch_android.py)
  * docs/gambar/maskot.png       (semua pose ketiga maskot)
  * docs/gambar/trio.png         (contoh tampil bersama)
  * docs/gambar/ikon.png, opsi-ikon.png
  * assets/ikon/*.png              (pratinjau ikon pilihan di Akun > Ikon app)

Jalankan:  python3 tool/mascot.py   (butuh: pip install cairocffi)

Gaya: bentuk dasar datar tanpa garis tepi, bayangan, pipi merah, atau kilau.
Karakter datang dari bentuk badan dan mata (putih besar, pupil menempel di tepi
sesuai arah pandang, ukuran mata boleh beda).

Kanvas 300 x 300, lantai di y = 262. Path hanya memakai perintah absolut
M, L, C, Q, Z, ditambah E (elips: cx cy rx ry) supaya parser di Dart kecil.
"""
from __future__ import annotations

import math
import pathlib
import sys

IKON_APP = "semi"

ROOT = pathlib.Path(__file__).resolve().parent.parent

INK = "#17161B"
LIME = "#D2FC59"
BLUE = "#3760F9"
LAVENDER = "#DAD9FB"
LAVENDER_DEEP = "#B9B7F7"
CORAL = "#FF7B67"
WHITE = "#FFFFFF"
PAPER = "#F3F3F7"

POSES = ["normal", "halo", "senang", "mikir", "panik", "tidur", "juara", "baca"]
POSE_LABELS = {
    "normal": "Normal", "halo": "Halo", "senang": "Senang", "mikir": "Mikir",
    "panik": "Panik", "tidur": "Tidur", "juara": "Juara", "baca": "Baca",
}

# Warna bersama. Badan dan bagian khusus diatur per maskot.
_ACC_LIGHT = {"eyeWhite": WHITE, "pupil": INK, "eyeStroke": INK, "mouth": INK, "mark": INK, "drop": BLUE,
              "c1": LIME, "c2": CORAL, "c3": BLUE, "trophy": LIME, "trophyMark": INK,
              "paper": WHITE, "paperLine": LAVENDER_DEEP}
_ACC_DARK = {"eyeWhite": WHITE, "pupil": INK, "eyeStroke": INK, "mouth": INK, "mark": LAVENDER, "drop": "#8FA6FF",
             "c1": LIME, "c2": CORAL, "c3": LAVENDER, "trophy": LIME, "trophyMark": INK,
             "paper": WHITE, "paperLine": LAVENDER_DEEP}


# ---------------------------------------------------------------------------
# Pembangun path. Transformasi langsung diterapkan ke koordinat, jadi Dart
# hanya menggambar titik jadi.
# ---------------------------------------------------------------------------

class P:
    def __init__(self, ox=0.0, oy=0.0, rot=0.0, sx=1.0, sy=1.0, pivot=(0.0, 0.0)):
        self.cmds: list[tuple] = []
        self.ox, self.oy, self.rot, self.sx, self.sy, self.pivot = ox, oy, rot, sx, sy, pivot

    def _t(self, x, y):
        px, py = self.pivot
        x, y = (x - px) * self.sx, (y - py) * self.sy
        a = math.radians(self.rot)
        x, y = x * math.cos(a) - y * math.sin(a), x * math.sin(a) + y * math.cos(a)
        return x + px + self.ox, y + py + self.oy

    def M(self, x, y):
        self.cmds.append(("M", *self._t(x, y)))
        return self

    def L(self, x, y):
        self.cmds.append(("L", *self._t(x, y)))
        return self

    def C(self, x1, y1, x2, y2, x, y):
        self.cmds.append(("C", *self._t(x1, y1), *self._t(x2, y2), *self._t(x, y)))
        return self

    def Q(self, x1, y1, x, y):
        self.cmds.append(("Q", *self._t(x1, y1), *self._t(x, y)))
        return self

    def Z(self):
        self.cmds.append(("Z",))
        return self

    def E(self, cx, cy, rx, ry):
        x, y = self._t(cx, cy)
        self.cmds.append(("E", x, y, rx * abs(self.sx), ry * abs(self.sy)))
        return self

    def poly(self, pts, close=True):
        self.M(*pts[0])
        for p in pts[1:]:
            self.L(*p)
        return self.Z() if close else self

    def d(self) -> str:
        out = []
        for c in self.cmds:
            out.append(c[0])
            out.extend(f"{v:.1f}".rstrip("0").rstrip(".") for v in c[1:])
        return " ".join(out)


class Layer:
    """prop=True menandai hiasan (konfeti, tanda tanya, zz, tetes keringat). Saat tampil
    bersama (duo/trio), hiasan hanya digambar pada maskot paling depan supaya tidak ramai."""

    def __init__(self, role: str, path: P | None = None, stroke: float = 0.0, alpha: float = 1.0, prop=False):
        self.role, self.path, self.stroke, self.alpha, self.prop = role, path or P(), stroke, alpha, prop


def deco(role: str, path: P, stroke: float = 0.0) -> Layer:
    return Layer(role, path, stroke=stroke, prop=True)


EYES = Layer("eyes")  # penanda: mata digambar di posisi ini


def look(dx, dy):
    """Arah pandang sebagai vektor satuan (0, 0 = lurus ke depan)."""
    n = math.hypot(dx, dy)
    return (0.0, 0.0) if n == 0 else (round(dx / n, 3), round(dy / n, 3))


class Pose:
    """eyes = (gaya, arah x, arah y). Gaya: open, lid, wide, happy, closed, none."""

    def __init__(self, name, layers, eyes=("open", 0.0, 0.0), tilt=0.0):
        style, dx, dy = eyes
        self.name, self.layers, self.tilt = name, layers, tilt
        self.eyes = (style, *look(dx, dy))
        self.label = POSE_LABELS.get(name, name)


# ---------------------------------------------------------------------------
# Bentuk bersama
# ---------------------------------------------------------------------------

def capsule(x1, y1, x2, y2, w, **tf) -> P:
    """Batang berujung bulat dari (x1, y1) ke (x2, y2)."""
    r = w / 2
    dx, dy = x2 - x1, y2 - y1
    length = math.hypot(dx, dy) or 1
    ux, uy = dx / length, dy / length
    nx, ny = -uy, ux
    k = 0.5523 * r
    a = (x1 + nx * r, y1 + ny * r)
    b = (x2 + nx * r, y2 + ny * r)
    c = (x2 - nx * r, y2 - ny * r)
    d = (x1 - nx * r, y1 - ny * r)
    t2 = (x2 + ux * r, y2 + uy * r)
    t1 = (x1 - ux * r, y1 - uy * r)
    p = P(**tf).M(*a).L(*b)
    p.C(b[0] + ux * k, b[1] + uy * k, t2[0] + nx * k, t2[1] + ny * k, *t2)
    p.C(t2[0] - nx * k, t2[1] - ny * k, c[0] + ux * k, c[1] + uy * k, *c)
    p.L(*d)
    p.C(d[0] - ux * k, d[1] - uy * k, t1[0] - nx * k, t1[1] - ny * k, *t1)
    p.C(t1[0] + nx * k, t1[1] + ny * k, a[0] - ux * k, a[1] - uy * k, *a)
    return p.Z()


def rrect(x0, y0, x1, y1, r, p: P | None = None, top=True, bottom=True) -> P:
    p = p or P()
    k = 0.5523
    rt = r if top else 0.0
    rb = r if bottom else 0.0
    p.M(x0 + rt, y0).L(x1 - rt, y0)
    if rt:
        p.C(x1 - rt + rt * k, y0, x1, y0 + rt - rt * k, x1, y0 + rt)
    p.L(x1, y1 - rb)
    if rb:
        p.C(x1, y1 - rb + rb * k, x1 - rb + rb * k, y1, x1 - rb, y1)
    p.L(x0 + rb, y1)
    if rb:
        p.C(x0 + rb - rb * k, y1, x0, y1 - rb + rb * k, x0, y1 - rb)
    p.L(x0, y0 + rt)
    if rt:
        p.C(x0, y0 + rt - rt * k, x0 + rt - rt * k, y0, x0 + rt, y0)
    return p.Z()


def arc(cx, cy, r, a0, a1, p: P | None = None) -> P:
    """Busur lingkaran (derajat, searah jarum jam di layar) sebagai kurva kubik."""
    p = p or P()
    steps = max(1, math.ceil(abs(a1 - a0) / 90))
    da = (a1 - a0) / steps
    a = math.radians(a0)
    p.M(cx + r * math.cos(a), cy + r * math.sin(a))
    for i in range(steps):
        s, e = math.radians(a0 + da * i), math.radians(a0 + da * (i + 1))
        k = 4 / 3 * math.tan((e - s) / 4) * r
        p.C(cx + r * math.cos(s) - k * math.sin(s), cy + r * math.sin(s) + k * math.cos(s),
            cx + r * math.cos(e) + k * math.sin(e), cy + r * math.sin(e) - k * math.cos(e),
            cx + r * math.cos(e), cy + r * math.sin(e))
    return p


def smile(cx, cy, w, depth) -> P:
    return P().M(cx - w, cy).Q(cx, cy + depth, cx + w, cy)


def open_mouth(cx, cy, w, h) -> P:
    """Mulut terbuka berbentuk D (atas datar)."""
    return P().M(cx - w, cy).L(cx + w, cy).C(cx + w, cy + h * 1.33, cx - w, cy + h * 1.33, cx - w, cy).Z()


def wobble(cx, cy, w, amp=4.0, waves=3) -> P:
    p = P().M(cx - w, cy)
    seg = 2 * w / (waves * 2)
    x = cx - w
    for i in range(waves * 2):
        p.Q(x + seg / 2, cy + (amp if i % 2 else -amp), x + seg, cy)
        x += seg
    return p


def qmark(x, y, s=1.0) -> tuple[P, P]:
    hook = (P().M(x - 11 * s, y - 6 * s).C(x - 11 * s, y - 22 * s, x + 12 * s, y - 24 * s, x + 12 * s, y - 8 * s)
            .C(x + 12 * s, y + 2 * s, x, y + 2 * s, x, y + 13 * s))
    return hook, P().E(x, y + 26 * s, 5 * s, 5 * s)


def zz(cx, cy, s) -> P:
    return P().M(cx - s, cy - s).L(cx + s, cy - s).L(cx - s, cy + s).L(cx + s, cy + s)


def drop(cx, cy, s) -> P:
    return (P().M(cx, cy - s * 1.6).C(cx + s * 0.4, cy - s * 0.7, cx + s, cy - s * 0.1, cx + s, cy + s * 0.45)
            .C(cx + s, cy + s * 1.05, cx + s * 0.55, cy + s * 1.4, cx, cy + s * 1.4)
            .C(cx - s * 0.55, cy + s * 1.4, cx - s, cy + s * 1.05, cx - s, cy + s * 0.45)
            .C(cx - s, cy - s * 0.1, cx - s * 0.4, cy - s * 0.7, cx, cy - s * 1.6).Z())


def spiral(cx, cy, r, turns=2.25) -> P:
    p = P()
    n = int(turns * 24)
    for i in range(n + 1):
        t = i / n
        a = t * turns * 2 * math.pi - math.pi / 2
        rr = 2 + (r - 2) * t
        x, y = cx + rr * math.cos(a), cy + rr * math.sin(a)
        p.M(x, y) if i == 0 else p.L(x, y)
    return p


def waves(x, y) -> P:
    """Dua busur kecil: tanda gerak melambai."""
    p = arc(x, y, 12, -70, 10)
    return arc(x, y, 24, -70, 10, p)


def crown(cx, base, w, h, rot=0.0) -> P:
    return P(rot=rot, pivot=(cx, base)).poly([(cx - w / 2, base), (cx - w / 2, base - h * 0.62), (cx - w / 4, base - h * 0.3), (cx, base - h),
                     (cx + w / 4, base - h * 0.3), (cx + w / 2, base - h * 0.62), (cx + w / 2, base)])


def confetti(spots) -> list[Layer]:
    """spots: (jenis, peran warna, x, y, ukuran, sudut). jenis: dot, dash, tri."""
    out = []
    for kind, role, x, y, s, ang in spots:
        if kind == "dot":
            out.append(deco(role, P().E(x, y, s, s)))
        elif kind == "dash":
            a = math.radians(ang)
            dx, dy = math.cos(a) * s, math.sin(a) * s
            out.append(deco(role, capsule(x - dx, y - dy, x + dx, y + dy, 7)))
        else:
            out.append(deco(role, P(rot=ang, pivot=(x, y)).poly([(x, y - s), (x + s * 0.9, y + s * 0.6),
                                                                  (x - s * 0.9, y + s * 0.6)])))
    return out


def trophy(cx, top, s=1.0) -> list[Layer]:
    """Piala lime dengan bintang tinta; lebar sekitar 92 x s."""
    def t(x, y):
        return cx + (x - 150) * s, top + (y - 176) * s
    cup = P()
    cup.M(*t(116, 176)).L(*t(184, 176)).C(*t(184, 214), *t(170, 228), *t(150, 228)) \
        .C(*t(130, 228), *t(116, 214), *t(116, 176)).Z()
    cup.M(*t(143, 226)).L(*t(157, 226)).L(*t(160, 242)).L(*t(140, 242)).Z()
    cup.M(*t(126, 242)).L(*t(174, 242)).L(*t(174, 254)).L(*t(126, 254)).Z()
    handles = P().M(*t(118, 184)).C(*t(98, 182), *t(96, 206), *t(122, 208)) \
        .M(*t(182, 184)).C(*t(202, 182), *t(204, 206), *t(178, 208))
    star = P()
    pts = []
    for i in range(10):
        a = -math.pi / 2 + i * math.pi / 5
        rr = 11 if i % 2 == 0 else 5
        pts.append(t(150 + rr * math.cos(a), 199 + rr * math.sin(a)))
    star.poly(pts)
    return [Layer("trophy", handles, stroke=8 * s), Layer("trophy", cup), Layer("trophyMark", star)]


def book(cx, top) -> list[Layer]:
    ox, oy = cx - 150, top - 184
    b = P(ox=ox, oy=oy).M(104, 184).Q(127, 174, 150, 184).Q(173, 174, 196, 184).L(196, 238) \
        .Q(173, 228, 150, 238).Q(127, 228, 104, 238).Z()
    lines = P(ox=ox, oy=oy)
    for y in (200, 212, 224):
        lines.M(114, y).Q(126, y - 4, 140, y)
        lines.M(160, y).Q(174, y - 4, 186, y)
    lines.M(150, 188).L(150, 234)
    return [Layer("paper", b), Layer("paperLine", lines, stroke=4)]


# ---------------------------------------------------------------------------
# Maskot
# ---------------------------------------------------------------------------

class Species:
    key = ""
    name = ""
    concept = ""
    eye_mode = "sclera"       # "sclera" (mata putih + pupil) atau "dot" (mata titik tinta)
    eye_spots = ((127.0, 146.0, 22.0), (173.0, 146.0, 22.0))  # x, y, jari-jari
    pupil_ratio = 0.5         # jari-jari pupil terhadap mata
    lid_cut = 0.12            # gaya "lid": bagian atas mata terpotong datar di y - r x lid_cut
    arc = (0.78, 0.5, 7.0)    # mata senang/tidur: lebar setengah dan tinggi (x jari-jari), tebal garis
    icon_bg = LIME
    icon_tf = (-40.0, 70.0, 1.25)
    icon_look = (0.7, -0.7)
    light: dict = {}
    dark: dict = {}

    def colors(self, variant):
        base = dict(_ACC_LIGHT if variant == "terang" else _ACC_DARK)
        base.update(self.light if variant == "terang" else self.dark)
        return base

    def pose(self, name) -> Pose:
        raise NotImplementedError

    def icon_layers(self) -> list:
        raise NotImplementedError


class Semi(Species):
    """Semanggi: empat lingkaran yang menyatu. Tanpa tangan dan kaki."""
    key = "semi"
    name = "Semi"
    concept = "Semanggi biru, wajah tim: empat lingkaran menyatu. Ramah, mata beda ukuran, suka melirik"
    eye_spots = ((121.0, 152.0, 25.0), (172.0, 146.0, 30.0))
    pupil_ratio = 0.48
    arc = (0.72, 0.5, 8.0)
    icon_bg = LIME
    icon_tf = (-44.0, -40.0, 1.42)
    light = {"body": BLUE}
    dark = {"body": "#4A6DFF"}
    LOBES = ((104.0, 118.0), (196.0, 118.0), (104.0, 208.0), (196.0, 208.0))
    R = 52.0

    def body(self, squash=1.0) -> list[Layer]:
        p = P(sy=squash, pivot=(150, 262))
        for x, y in self.LOBES:
            p.E(x, y, self.R, self.R)
        return [Layer("body", p.E(150, 163, 66, 60))]

    def icon_layers(self):
        return self.body() + [EYES]

    def pose(self, name) -> Pose:
        b = self.body()
        if name == "normal":
            return Pose(name, b + [EYES], ("open", 1, -1))
        if name == "halo":
            return Pose(name, b + [EYES, Layer("mouth", open_mouth(148, 192, 13, 10)),
                                   deco("mark", waves(246, 58), stroke=6)], ("open", 0.25, 0.35), tilt=-8)
        if name == "senang":
            return Pose(name, self.body(1.04) + [EYES, Layer("mouth", open_mouth(147, 194, 21, 15))] + confetti([
                ("dot", "c1", 40, 70, 7, 0), ("dash", "c2", 258, 46, 11, 30), ("tri", "c1", 270, 120, 10, 15),
                ("dash", "c3", 30, 140, 9, -40), ("dot", "c2", 64, 30, 5, 0)]), ("happy", 0, 0))
        if name == "mikir":
            hook, dot = qmark(250, 52)
            return Pose(name, b + [EYES, Layer("mouth", P().M(152, 200).L(168, 196), stroke=6),
                                   deco("mark", hook, stroke=7), deco("mark", dot)], ("open", -0.8, -1), tilt=-6)
        if name == "panik":
            (lx, ly, lr), (rx, ry, rr) = self.eye_spots
            return Pose(name, b + [Layer("eyeWhite", P().E(lx, ly, lr + 2, lr + 2).E(rx, ry, rr + 2, rr + 2)),
                                   Layer("pupil", P().E(lx + 3, ly - 2, 6.5, 6.5)),
                                   Layer("pupil", spiral(rx, ry, rr - 6), stroke=4.5),
                                   Layer("mouth", wobble(148, 200, 17), stroke=6),
                                   deco("drop", drop(246, 72, 11))], ("none", 0, 0))
        if name == "tidur":
            return Pose(name, self.body(0.96) + [EYES, Layer("mouth", P().E(150, 198, 6, 7)),
                                                 deco("mark", zz(232, 70, 8), stroke=5),
                                                 deco("mark", zz(260, 36, 11), stroke=6)], ("closed", 0, 0))
        if name == "juara":
            return Pose(name, self.body(1.04) + [Layer("trophy", crown(112, 74, 66, 48, rot=-16)), EYES,
                                                Layer("mouth", open_mouth(147, 194, 21, 15))] + confetti([
                ("dot", "c2", 40, 76, 7, 0), ("dash", "c3", 262, 52, 11, -30), ("tri", "c1", 268, 132, 10, -10),
                ("dash", "c1", 34, 150, 9, 40), ("dot", "c3", 238, 18, 5, 0)]), ("happy", 0, 0))
        if name == "baca":
            return Pose(name, b + [EYES] + book(150, 196), ("lid", 0.1, 1))
        raise KeyError(name)


class Heksa(Species):
    """Segi enam lime bersudut bulat. Mata titik, tanpa tangan dan kaki."""
    key = "heksa"
    name = "Heksa"
    concept = "Segi enam lime, si kalem: rapi mencatat dan mengurus tugas harian. Mata titik"
    eye_mode = "dot"
    eye_spots = ((123.0, 146.0, 13.5), (177.0, 146.0, 13.5))
    lid_cut = 0.0
    arc = (1.3, 0.55, 7.0)
    icon_bg = INK
    icon_tf = (-40.0, -26.0, 1.38)
    icon_look = (0.8, -0.6)
    light = {"body": LIME}
    dark = {"body": LIME}

    @staticmethod
    def hexagon(squash=1.0, cx=150.0, cy=168.0, size=108.0, rad=26.0) -> P:
        pts = [(cx + size * math.cos(math.radians(a)), cy + size * math.sin(math.radians(a)))
               for a in (0, 60, 120, 180, 240, 300)]
        p = P(sy=squash, pivot=(150, 262))
        n = len(pts)
        for i in range(n):
            prev, cur, nxt = pts[i - 1], pts[i], pts[(i + 1) % n]
            def toward(a, b, d):
                length = math.hypot(b[0] - a[0], b[1] - a[1])
                return a[0] + (b[0] - a[0]) * d / length, a[1] + (b[1] - a[1]) * d / length
            a = toward(cur, prev, rad)
            b = toward(cur, nxt, rad)
            if i == 0:
                p.M(*a)
            else:
                p.L(*a)
            p.Q(cur[0], cur[1], *b)
        return p.Z()

    def body(self, squash=1.0) -> list[Layer]:
        return [Layer("body", self.hexagon(squash))]

    def icon_layers(self):
        return self.body() + [EYES]

    def pose(self, name) -> Pose:
        b = self.body()
        if name == "normal":
            return Pose(name, b + [EYES, Layer("mouth", smile(150, 180, 9, 7), stroke=6)], ("open", 0.5, -0.3))
        if name == "halo":
            return Pose(name, b + [EYES, Layer("mouth", open_mouth(150, 178, 13, 10)),
                                   deco("mark", waves(246, 62), stroke=6)], ("open", 0, 0), tilt=8)
        if name == "senang":
            return Pose(name, self.body(1.04) + [EYES, Layer("mouth", open_mouth(150, 176, 20, 15))] + confetti([
                ("dot", "c2", 38, 70, 7, 0), ("dash", "c3", 258, 52, 11, 30), ("tri", "c2", 272, 130, 10, 15),
                ("dash", "c3", 30, 150, 9, -40)]), ("happy", 0, 0))
        if name == "mikir":
            hook, dot = qmark(252, 50)
            return Pose(name, b + [EYES, Layer("mouth", P().M(152, 184).L(168, 180), stroke=6),
                                   deco("mark", hook, stroke=7), deco("mark", dot)], ("open", -0.8, -1), tilt=-6)
        if name == "panik":
            return Pose(name, self.body(0.97) + [EYES, Layer("mouth", wobble(150, 190, 17), stroke=6),
                                                 deco("drop", drop(246, 74, 11))], ("wide", 0, 0))
        if name == "tidur":
            return Pose(name, self.body(0.96) + [EYES, Layer("mouth", P().E(150, 186, 6, 7)),
                                                 deco("mark", zz(234, 66, 8), stroke=5),
                                                 deco("mark", zz(262, 32, 11), stroke=6)], ("closed", 0, 0))
        if name == "juara":
            return Pose(name, self.body(1.04) + [EYES, Layer("mouth", open_mouth(150, 176, 20, 15)),
                                                 Layer("c3", crown(150, 78, 70, 50, rot=8))] + confetti([
                ("dot", "c3", 36, 76, 7, 0), ("dash", "c2", 262, 56, 11, -30), ("tri", "c3", 272, 140, 10, -10),
                ("dash", "c2", 30, 156, 9, 40)]), ("happy", 0, 0))
        if name == "baca":
            return Pose(name, b + [EYES] + book(150, 190), ("lid", 0, 1))
        raise KeyError(name)


class Koko(Species):
    """Kartu lomba yang hidup: kotak membulat tegak, tanpa tangan dan kaki. Kedua mata menempel."""
    key = "koko"
    name = "Koko"
    concept = "Kartu lomba coral, si heboh: gampang panik, paling semangat merayakan. Matanya menempel"
    eye_spots = ((129.0, 130.0, 21.0), (171.0, 130.0, 21.0))  # jarak pusat = 2 x jari-jari: menempel
    pupil_ratio = 0.46
    arc = (0.8, 0.5, 6.5)
    icon_bg = BLUE
    icon_tf = (-36.0, 2.0, 1.3)
    light = {"body": CORAL}
    dark = {"body": CORAL}

    @staticmethod
    def card(squash=1.0) -> P:
        return rrect(80, 66, 220, 262, 40, P(sy=squash, pivot=(150, 262)))

    def body(self, squash=1.0) -> list[Layer]:
        return [Layer("body", self.card(squash))]

    def icon_layers(self):
        return self.body() + [EYES]

    def pose(self, name) -> Pose:
        b = self.body()
        if name == "normal":
            return Pose(name, b + [EYES, Layer("mouth", smile(150, 174, 10, 8), stroke=6)], ("open", 0.4, 0.25))
        if name == "halo":
            return Pose(name, b + [EYES, Layer("mouth", open_mouth(150, 170, 13, 11)),
                                   deco("mark", waves(246, 66), stroke=6)], ("open", 0, 0), tilt=-7)
        if name == "senang":
            return Pose(name, self.body(1.04) + [EYES, Layer("mouth", open_mouth(150, 168, 19, 14))] +
                        confetti([("dot", "c1", 52, 54, 7, 0), ("dash", "c3", 248, 46, 11, 30),
                                  ("tri", "c1", 268, 160, 10, 15), ("dash", "c3", 30, 160, 9, -40)]), ("happy", 0, 0))
        if name == "mikir":
            hook, dot = qmark(256, 54)
            return Pose(name, b + [EYES, Layer("mouth", P().M(144, 180).L(160, 176), stroke=6),
                                   deco("mark", hook, stroke=7), deco("mark", dot)], ("open", -0.7, -1), tilt=-5)
        if name == "panik":
            return Pose(name, self.body(0.98) + [EYES, Layer("mouth", P().E(150, 182, 9, 11)),
                                                 deco("drop", drop(248, 58, 11))], ("wide", 0, 0))
        if name == "tidur":
            return Pose(name, self.body(0.97) + [EYES, Layer("mouth", P().E(150, 178, 5, 6)),
                                                 deco("mark", zz(240, 60, 8), stroke=5),
                                                 deco("mark", zz(266, 30, 10), stroke=6)], ("closed", 0, 0))
        if name == "juara":
            return Pose(name, self.body(1.04) + [Layer("trophy", crown(150, 66, 72, 52, rot=-8)), EYES,
                                                 Layer("mouth", open_mouth(150, 168, 19, 14))] +
                        confetti([("dot", "c3", 46, 56, 7, 0), ("dash", "c2", 256, 50, 11, -30),
                                  ("dash", "c1", 30, 160, 9, 40), ("tri", "c3", 270, 160, 10, -10)]), ("happy", 0, 0))
        if name == "baca":
            return Pose(name, b + [EYES] + book(150, 184), ("lid", 0, 1))
        raise KeyError(name)


SPECIES = {s.key: s for s in (Semi(), Heksa(), Koko())}


# ---------------------------------------------------------------------------
# Render cairo (pratinjau dan ikon). Harus sama dengan _MascotPainter di Dart.
# ---------------------------------------------------------------------------

def hex_rgb(h):
    h = h.lstrip("#")
    return tuple(int(h[i:i + 2], 16) / 255 for i in (0, 2, 4))


def trace(ctx, path: P):
    for c in path.cmds:
        k = c[0]
        if k == "M":
            ctx.move_to(c[1], c[2])
        elif k == "L":
            ctx.line_to(c[1], c[2])
        elif k == "C":
            ctx.curve_to(*c[1:])
        elif k == "Q":
            x0, y0 = ctx.get_current_point()
            x1, y1, x, y = c[1:]
            ctx.curve_to(x0 + 2 / 3 * (x1 - x0), y0 + 2 / 3 * (y1 - y0),
                         x + 2 / 3 * (x1 - x), y + 2 / 3 * (y1 - y), x, y)
        elif k == "Z":
            ctx.close_path()
        elif k == "E":
            cx, cy, rx, ry = c[1:]
            ctx.new_sub_path()
            ctx.save()
            ctx.translate(cx, cy)
            ctx.scale(rx, ry)
            ctx.arc(0, 0, 1, 0, 2 * math.pi)
            ctx.restore()
            ctx.close_path()


def draw_layer(ctx, layer: Layer, colors):
    ctx.new_path()
    trace(ctx, layer.path)
    r, g, b = hex_rgb(colors.get(layer.role, "#FF00FF"))
    ctx.set_source_rgba(r, g, b, layer.alpha)
    if layer.stroke > 0:
        ctx.set_line_width(layer.stroke)
        ctx.set_line_cap(1)
        ctx.set_line_join(1)
        ctx.stroke()
    else:
        ctx.fill()


def _fill(ctx, colors, role, mono, punch=False):
    if mono:
        ctx.save()
        if punch:
            ctx.set_operator(0)  # CLEAR: lubang di siluet
        else:
            ctx.set_source_rgb(0, 0, 0)
        ctx.fill()
        ctx.restore()
    else:
        ctx.set_source_rgb(*hex_rgb(colors[role]))
        ctx.fill()


def draw_eyes(ctx, sp: Species, eyes, colors, mono=False):
    style, dx, dy = eyes
    if style == "none":
        return
    half_k, lift_k, width = sp.arc
    for (ex, ey, r) in sp.eye_spots:
        ctx.new_path()
        if style in ("happy", "closed"):
            half = r * half_k
            lift = half * lift_k * 2
            if style == "happy":
                ctx.move_to(ex - half, ey + lift / 2)
                ctx.curve_to(ex - half * 0.6, ey - lift, ex + half * 0.6, ey - lift, ex + half, ey + lift / 2)
            else:
                ctx.move_to(ex - half, ey)
                ctx.curve_to(ex - half * 0.6, ey + lift, ex + half * 0.6, ey + lift, ex + half, ey)
            ctx.set_line_width(width)
            ctx.set_line_cap(1)
            if mono:
                ctx.save()
                ctx.set_operator(0)
                ctx.stroke()
                ctx.restore()
            else:
                ctx.set_source_rgb(*hex_rgb(colors["eyeStroke"]))
                ctx.stroke()
            continue
        ctx.save()
        if style == "lid":
            ctx.rectangle(ex - r * 2, ey - r * sp.lid_cut, r * 4, r * 3)
            ctx.clip()
        if style == "wide":
            rw = r * (1.12 if sp.eye_mode == "sclera" else 1.75)
            ctx.arc(ex, ey, rw, 0, 2 * math.pi)
            _fill(ctx, colors, "eyeWhite", mono, punch=True)
            ctx.arc(ex, ey, rw * 0.28, 0, 2 * math.pi)
            _fill(ctx, colors, "pupil", mono)
        elif sp.eye_mode == "sclera":
            ctx.arc(ex, ey, r, 0, 2 * math.pi)
            _fill(ctx, colors, "eyeWhite", mono, punch=True)
            pr = r * sp.pupil_ratio
            ctx.arc(ex + dx * (r - pr), ey + dy * (r - pr), pr, 0, 2 * math.pi)
            _fill(ctx, colors, "pupil", mono)
        else:
            ctx.save()
            ctx.translate(ex + dx * r * 0.35, ey + dy * r * 0.35)
            ctx.scale(1, 1.15)
            ctx.arc(0, 0, r, 0, 2 * math.pi)
            ctx.restore()
            _fill(ctx, colors, "pupil", mono, punch=True)
        ctx.restore()


def draw_pose(ctx, sp: Species, pose: Pose, variant="terang", props=True, look_at=None):
    colors = sp.colors(variant)
    eyes = pose.eyes
    if look_at is not None and eyes[0] in ("open", "lid"):
        eyes = (eyes[0], *look(*look_at))
    if pose.tilt:
        ctx.translate(150, 262)
        ctx.rotate(math.radians(pose.tilt))
        ctx.translate(-150, -262)
    for layer in pose.layers:
        if layer.role == "eyes":
            draw_eyes(ctx, sp, eyes, colors)
        elif props or not layer.prop:
            draw_layer(ctx, layer, colors)


def group_layout(n, size):
    """Sama dengan MascotGroup di Dart: (kiri, ukuran) tiap anggota, dan urutan gambar."""
    front = n // 2 if n % 2 else n - 1
    sizes = [size if (i == front or n < 3) else size * GROUP_SIDE for i in range(n)]
    lefts, x = [], 0.0
    for sz in sizes:
        lefts.append(x)
        x += sz * (1 - GROUP_OVERLAP)
    width = lefts[-1] + sizes[-1]
    order = [i for i in range(n) if i != front] + [front]
    return lefts, sizes, width, order, front


GROUP_SIDE = 0.8      # anggota samping lebih kecil (trio)
GROUP_OVERLAP = 0.42  # kotak tiap maskot saling tumpuk 42% (badan saling menempel)


def draw_group(ctx, members, x, y, size, variant="terang"):
    """members: daftar (kunci maskot, pose). Hiasan hanya untuk anggota depan;
    anggota lain melirik ke arah anggota depan."""
    lefts, sizes, width, order, front = group_layout(len(members), size)
    for i in order:
        key, pose_name = members[i]
        sp = SPECIES[key]
        sz = sizes[i]
        look_at = None if i == front else ((0.85, -0.35) if i < front else (-0.85, -0.35))
        ctx.save()
        ctx.translate(x + lefts[i], y + size - sz)
        ctx.scale(sz / 300, sz / 300)
        draw_pose(ctx, sp, sp.pose(pose_name), variant, props=(i == front), look_at=look_at)
        ctx.restore()
    return width


def squircle(ctx, x, y, s, n=5.0):
    pts = []
    for i in range(361):
        t = math.radians(i)
        c, si = math.cos(t), math.sin(t)
        px = abs(c) ** (2 / n) * (1 if c >= 0 else -1)
        py = abs(si) ** (2 / n) * (1 if si >= 0 else -1)
        pts.append((x + s / 2 + px * s / 2, y + s / 2 + py * s / 2))
    ctx.move_to(*pts[0])
    for p in pts[1:]:
        ctx.line_to(*p)
    ctx.close_path()


def icon_foreground(ctx, key: str, size, mono=False):
    """Ikon: satu maskot mengintip dari kiri bawah, atau trio mengintip dari bawah."""
    if key == "trio":
        _trio_foreground(ctx, size, mono)
        return
    sp = SPECIES[key]
    variant = "gelap" if sp.icon_bg == INK else "terang"
    colors = sp.colors(variant)
    tx, ty, sc = sp.icon_tf
    ctx.save()
    ctx.scale(size / 300, size / 300)
    ctx.translate(tx, ty)
    ctx.scale(sc, sc)
    _icon_body(ctx, sp, colors, sp.icon_look, mono)
    ctx.restore()


def _icon_body(ctx, sp, colors, gaze, mono):
    for layer in sp.icon_layers():
        if layer.role == "eyes":
            draw_eyes(ctx, sp, ("open", *look(*gaze)), colors, mono=mono)
        elif mono:
            ctx.new_path()
            trace(ctx, layer.path)
            ctx.set_source_rgb(0, 0, 0)
            ctx.fill()
        else:
            draw_layer(ctx, layer, colors)


# Trio di ikon: (kunci, geser x, geser y, skala, arah pandang). Semi di depan.
TRIO_ICON = (("heksa", -66.0, 104.0, 0.8, (0.9, -0.45)),
             ("koko", 112.0, 95.0, 0.9, (-0.9, -0.45)),
             ("semi", 22.0, 86.0, 0.86, (0.2, -1.0)))
TRIO_ICON_BG = INK


def _trio_foreground(ctx, size, mono):
    ctx.save()
    ctx.scale(size / 300, size / 300)
    for key, tx, ty, sc, gaze in TRIO_ICON:
        sp = SPECIES[key]
        ctx.save()
        ctx.translate(tx, ty)
        ctx.scale(sc, sc)
        if mono:
            # Monokrom: siluet anggota depan dilubangi tipis supaya tetap terbaca terpisah.
            ctx.save()
            for layer in sp.icon_layers():
                if layer.role != "eyes":
                    ctx.new_path()
                    trace(ctx, layer.path)
                    ctx.set_line_width(14)
                    ctx.set_operator(0)
                    ctx.stroke()
            ctx.restore()
        _icon_body(ctx, sp, sp.colors("gelap"), gaze, mono)
        ctx.restore()
    ctx.restore()


def icon_bg(key):
    return TRIO_ICON_BG if key == "trio" else SPECIES[key].icon_bg


def icon_png(key: str, n: int):
    import cairocffi as cairo
    surf = cairo.ImageSurface(cairo.FORMAT_ARGB32, n, n)
    ctx = cairo.Context(surf)
    squircle(ctx, n * 0.04, n * 0.04, n * 0.92)
    ctx.set_source_rgb(*hex_rgb(icon_bg(key)))
    ctx.fill_preserve()
    ctx.clip()
    ctx.translate(n * 0.04, n * 0.04)
    icon_foreground(ctx, key, n * 0.92)
    return surf


# ---------------------------------------------------------------------------
# Keluaran
# ---------------------------------------------------------------------------

def _dart_pose(pose: Pose, indent: str) -> list[str]:
    style, gx, gy = pose.eyes
    out = [f"{indent}Pose.{pose.name}: _PoseData(",
           f"{indent}  eyes: _Eyes('{style}', {float(gx)}, {float(gy)}),",
           f"{indent}  tilt: {float(pose.tilt)},",
           f"{indent}  layers: ["]
    for layer in pose.layers:
        extra = ""
        if layer.stroke:
            extra += f", stroke: {float(layer.stroke)}"
        if layer.alpha != 1.0:
            extra += f", alpha: {layer.alpha}"
        if layer.prop:
            extra += ", prop: true"
        out.append(f"{indent}    _Layer('{layer.role}', '{layer.path.d()}'{extra}),")
    out += [f"{indent}  ],", f"{indent}),"]
    return out


def write_dart():
    lines = [
        "// DIBUAT OTOMATIS oleh tool/mascot.py. Jangan diedit manual:",
        "// ubah bentuknya di tool/mascot.py lalu jalankan ulang.",
        "",
        "part of 'mascot.dart';",
        "",
        "/// Trio maskot Ngambisyuk.",
        "enum Cast {",
    ]
    for sp in SPECIES.values():
        lines.append(f"  /// {sp.concept}.")
        lines.append(f"  {sp.key},")
    lines += ["}", "", "const _cast = <Cast, _CastData>{"]
    for sp in SPECIES.values():
        half_k, lift_k, width = sp.arc
        spots = ", ".join(f"_EyeSpot({float(x)}, {float(y)}, {float(r)})" for x, y, r in sp.eye_spots)
        lines += [
            f"  Cast.{sp.key}: _CastData(",
            f"    name: '{sp.name}',",
            f"    eyeMode: '{sp.eye_mode}',",
            f"    eyeSpots: [{spots}],",
            f"    pupilRatio: {float(sp.pupil_ratio)},",
            f"    lidCut: {float(sp.lid_cut)},",
            f"    arcHalf: {float(half_k)},",
            f"    arcLift: {float(lift_k)},",
            f"    arcStroke: {float(width)},",
            "    variants: {",
        ]
        for variant in ("terang", "gelap"):
            lines.append(f"      '{variant}': {{")
            for role, hexv in sorted(sp.colors(variant).items()):
                lines.append(f"        '{role}': 0xFF{hexv.lstrip('#').upper()},")
            lines.append("      },")
        lines += ["    },", "    poses: {"]
        for name in POSES:
            lines += _dart_pose(sp.pose(name), "      ")
        lines += ["    },", "  ),"]
    lines += ["};", "",
              "/// Ukuran anggota samping dan tumpukan kotak dalam MascotGroup (sama dengan pratinjau).",
              f"const _groupSide = {GROUP_SIDE};",
              f"const _groupOverlap = {GROUP_OVERLAP};"]
    out = ROOT / "lib/ui/mascot_data.dart"
    out.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("tulis", out.relative_to(ROOT), f"({', '.join(sp.name for sp in SPECIES.values())})")


def _text(ctx, x, y, s, size, bold=False, color=INK):
    ctx.select_font_face("Plus Jakarta Sans", 0, 1 if bold else 0)
    ctx.set_font_size(size)
    ctx.set_source_rgb(*hex_rgb(color))
    ctx.move_to(x, y)
    ctx.show_text(s)


def _cell(ctx, sp, pose_name, x, y, w, variant, bg):
    ctx.save()
    ctx.rectangle(x, y, w, w)
    ctx.set_source_rgb(*hex_rgb(bg))
    ctx.fill()
    ctx.translate(x + 6, y + 6)
    ctx.scale((w - 12) / 300, (w - 12) / 300)
    draw_pose(ctx, sp, sp.pose(pose_name), variant)
    ctx.restore()


# Contoh tampil bersama di app (sama dengan pemakaian di lib/ui).
TRIO_SCENES = (
    ("Layar masuk, belum punya tim", (("heksa", "normal"), ("semi", "halo"), ("koko", "normal")), "terang"),
    ("Card juara", (("heksa", "senang"), ("koko", "juara"), ("semi", "senang")), "gelap"),
    ("Card finalis", (("semi", "senang"), ("koko", "senang")), "gelap"),
)

ROLES = {
    "semi": "Tab Tim: tim, anggota, undangan",
    "heksa": "Tab Hari ini dan catatan: tugasmu, catatan, simpan dari WA",
    "koko": "Tab Lomba dan isi card: tahap, deadline, hasil. Juga saat ada error",
}


def render_previews():
    import cairocffi as cairo
    docs = ROOT / "docs/gambar"
    docs.mkdir(parents=True, exist_ok=True)

    # 1. Semua pose ketiga maskot + mode gelap.
    cw, left = 150, 24
    rh = cw + 92
    width = left * 2 + (cw + 8) * (len(POSES) + 1)
    surf = cairo.ImageSurface(cairo.FORMAT_ARGB32, width, 90 + rh * len(SPECIES))
    ctx = cairo.Context(surf)
    ctx.set_source_rgb(*hex_rgb(PAPER))
    ctx.paint()
    _text(ctx, left, 46, "Trio maskot Ngambisyuk", 28, bold=True)
    _text(ctx, left, 72, "Semua pose, latar terang dan gelap", 15, color="#4A4954")
    for r, sp in enumerate(SPECIES.values()):
        y0 = 94 + r * rh
        _text(ctx, left, y0 + 22, sp.name, 21, bold=True)
        _text(ctx, left, y0 + 44, f"{sp.concept}. {ROLES[sp.key]}.", 14, color="#4A4954")
        y = y0 + 60
        for i, name in enumerate(POSES):
            x = left + (cw + 8) * i
            _cell(ctx, sp, name, x, y, cw, "terang", WHITE)
            _text(ctx, x + 8, y + cw - 10, POSE_LABELS[name], 12, color="#8E8D98")
        x = left + (cw + 8) * len(POSES)
        _cell(ctx, sp, "halo", x, y, cw, "gelap", INK)
        _text(ctx, x + 8, y + cw - 10, "Mode gelap", 12, color="#8E8D98")
    surf.write_to_png(str(docs / "maskot.png"))

    # 2. Tampil bersama.
    gs = 210
    total = 24 + sum(group_layout(len(m), gs)[2] + 64 for _, m, _ in TRIO_SCENES)
    surf = cairo.ImageSurface(cairo.FORMAT_ARGB32, int(total), 140 + gs + 70)
    ctx = cairo.Context(surf)
    ctx.set_source_rgb(*hex_rgb(PAPER))
    ctx.paint()
    _text(ctx, 24, 46, "Tampil bersama, tidak selalu bertiga", 28, bold=True)
    _text(ctx, 24, 72, "Hiasan hanya untuk yang di depan; yang lain melirik ke arahnya.", 15, color="#4A4954")
    x = 24
    for title, members, variant in TRIO_SCENES:
        lefts, sizes, w, order, front = group_layout(len(members), gs)
        box = w + 40
        ctx.rectangle(x, 100, box, gs + 40)
        ctx.set_source_rgb(*hex_rgb(WHITE if variant == "terang" else INK))
        ctx.fill()
        draw_group(ctx, members, x + 20, 116, gs, variant)
        _text(ctx, x, 100 + gs + 66, title, 15, bold=True)
        x += box + 24
    surf.write_to_png(str(docs / "trio.png"))

    # 3. Ikon app terpilih dan semua pilihan ikon.
    icon_png(IKON_APP, 512).write_to_png(str(docs / "ikon.png"))
    keys = ["trio"] + list(SPECIES)
    cell = 200
    surf = cairo.ImageSurface(cairo.FORMAT_ARGB32, 24 * 2 + (cell + 20) * len(keys), cell + 130)
    ctx = cairo.Context(surf)
    ctx.set_source_rgb(*hex_rgb(PAPER))
    ctx.paint()
    _text(ctx, 24, 46, "Pilihan ikon app", 28, bold=True)
    _text(ctx, 24, 72, f"Ganti di tool/mascot.py: IKON_APP = \"...\"   (sekarang: {IKON_APP})", 15, color="#4A4954")
    for i, key in enumerate(keys):
        x = 24 + i * (cell + 20)
        ctx.set_source_surface(icon_png(key, cell), x, 90)
        ctx.paint()
        _text(ctx, x + 12, 90 + cell + 26, f"\"{key}\"" + ("  (dipakai)" if key == IKON_APP else ""), 15, bold=True)
    surf.write_to_png(str(docs / "opsi-ikon.png"))
    print("tulis docs/gambar/maskot.png, trio.png, ikon.png, opsi-ikon.png")


ICON_KEYS = ("semi", "heksa", "koko", "trio")


def _launcher_set(key: str, base: str):
    """Satu set ikon launcher bernama [base] (mis. ic_launcher atau ic_launcher_koko)."""
    import cairocffi as cairo
    res = ROOT / "assets/launcher/res"
    for name, f in {"mdpi": 1, "hdpi": 1.5, "xhdpi": 2, "xxhdpi": 3, "xxxhdpi": 4}.items():
        d = res / f"mipmap-{name}"
        d.mkdir(parents=True, exist_ok=True)
        icon_png(key, int(48 * f)).write_to_png(str(d / f"{base}.png"))
        n = int(108 * f)
        for suffix, mono in (("foreground", False), ("monochrome", True)):
            surf = cairo.ImageSurface(cairo.FORMAT_ARGB32, n, n)
            ctx = cairo.Context(surf)
            ctx.rectangle(0, 0, n, n)
            ctx.clip()
            ctx.translate(n * 0.12, n * 0.12)
            icon_foreground(ctx, key, n * 0.76, mono=mono)
            surf.write_to_png(str(d / f"{base}_{suffix}.png"))
    anydpi = res / "mipmap-anydpi-v26"
    anydpi.mkdir(parents=True, exist_ok=True)
    (anydpi / f"{base}.xml").write_text(
        '<?xml version="1.0" encoding="utf-8"?>\n'
        '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
        f'    <background android:drawable="@color/{base}_background" />\n'
        f'    <foreground android:drawable="@mipmap/{base}_foreground" />\n'
        f'    <monochrome android:drawable="@mipmap/{base}_monochrome" />\n'
        '</adaptive-icon>\n', encoding="utf-8")


def render_launcher(key: str):
    """Ikon utama ([key]) + empat ikon pilihan untuk Akun > Ikon app.

    Ikon pilihan dipasang sebagai <activity-alias> oleh tool/patch_android.py;
    yang aktif bawaan adalah [key]. Pratinjaunya juga ditulis ke assets/ikon/
    supaya bisa ditampilkan di app.
    """
    res = ROOT / "assets/launcher/res"
    _launcher_set(key, "ic_launcher")
    for k in ICON_KEYS:
        _launcher_set(k, f"ic_launcher_{k}")
    values = res / "values"
    values.mkdir(parents=True, exist_ok=True)
    colors = "".join(f'    <color name="ic_launcher_{k}_background">{icon_bg(k)}</color>\n' for k in ICON_KEYS)
    (values / "hihu_colors.xml").write_text(
        '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n'
        f'    <color name="ic_launcher_background">{icon_bg(key)}</color>\n'
        f'{colors}'
        '    <color name="hihu_paper">#F3F3F7</color>\n'
        '</resources>\n', encoding="utf-8")
    (values / "hihu_icon.xml").write_text(
        '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n'
        f'    <!-- Ikon bawaan (IKON_APP di tool/mascot.py) -->\n'
        f'    <string name="hihu_icon_default" translatable="false">{key}</string>\n'
        '</resources>\n', encoding="utf-8")
    preview = ROOT / "assets/ikon"
    preview.mkdir(parents=True, exist_ok=True)
    for k in ICON_KEYS:
        icon_png(k, 192).write_to_png(str(preview / f"{k}.png"))
    print("tulis assets/launcher/res/* dan assets/ikon/*", f"(ikon bawaan: {key})")


if __name__ == "__main__":
    if IKON_APP not in ("trio", *SPECIES):
        sys.exit(f"IKON_APP harus salah satu dari: trio, {', '.join(SPECIES)}")
    write_dart()
    try:
        render_previews()
        render_launcher(IKON_APP)
    except (ImportError, OSError) as e:
        print(f"Gambar dan ikon dilewati ({e}). Pasang: pip install cairocffi", file=sys.stderr)
        sys.exit(1 if "--wajib-gambar" in sys.argv else 0)
```

### `tool/patch_android.py`
```python
#!/usr/bin/env python3
"""Menyesuaikan folder android/ hasil `flutter create` untuk Ngambisyuk.

Dijalankan oleh GitHub Actions setiap build (aman dijalankan berulang kali):
  * izin INTERNET untuk build release (template Flutter hanya memberi di debug)
  * menerima teks yang dibagikan dari WhatsApp/app lain (intent SEND text/*)
  * launchMode singleTask agar share masuk ke app yang sudah terbuka
  * nama app "Ngambisyuk"
  * <queries> untuk membuka link https (url_launcher di Android 11+)
  * minSdk minimal 24 (dibutuhkan beberapa plugin)
  * ikon app Hihu (adaptif + monokrom) dari assets/launcher, dan warna layar pembuka
  * compileSdk minimal 37 (dibutuhkan receive_sharing_intent)
  * pengingat deadline: izin notifikasi, jadwal bertahan setelah HP restart
    (receiver flutter_local_notifications), dan core library desugaring
  * link undangan ngambisyuk://gabung membuka app (app_links)
  * izin pasang alarm lewat app jam bawaan (SET_ALARM)
  * membuang izin baca galeri/media yang ikut terbawa open_filex (tidak dipakai)
  * mematikan lint rilis (lintVital): lint AGP crash saat menganalisis plugin
    firebase_core (NoSuchMethodError JavaDocParser), padahal tidak memeriksa kode app.
    Analisis kode Dart tetap jalan lewat `flutter analyze` di CI.
  * widget layar utama "Tugasku": kode Kotlin dan resource dari tool/android
    (MainActivity dengan channel hihu/widget + TugasWidget)
  * mirror Maven Central milik Google dipasang sebelum mavenCentral(), karena
    Maven Central kadang menolak runner GitHub (429 Too Many Requests)
  * ikon app bisa diganti dari Akun > Ikon app: ikon launcher dipindah dari
    MainActivity ke empat <activity-alias> (Semi, Heksa, Koko, Trio); yang
    aktif bawaan sama dengan IKON_APP di tool/mascot.py
"""
from __future__ import annotations

import pathlib
import re
import shutil
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
MANIFEST = ROOT / "android/app/src/main/AndroidManifest.xml"
APP_LABEL = "Ngambisyuk"
MIN_SDK = 24
# Plugin receive_sharing_intent mewajibkan compile SDK 37 (template Flutter masih 36).
COMPILE_SDK = 37

SHARE_FILTER = """            <!-- Bagikan teks dari WhatsApp/app lain ke Ngambisyuk -->
            <intent-filter>
                <action android:name="android.intent.action.SEND" />
                <category android:name="android.intent.category.DEFAULT" />
                <data android:mimeType="text/*" />
            </intent-filter>
"""

PERMISSIONS = (
    "android.permission.RECEIVE_BOOT_COMPLETED",
    # Tambah ke kalender HP (pilih/semua); diminta saat tombolnya ditekan.
    "android.permission.READ_CALENDAR",
    "android.permission.WRITE_CALENDAR",
    "android.permission.POST_NOTIFICATIONS",
    "com.android.alarm.permission.SET_ALARM",
)

# Izin yang ikut dari plugin open_filex tetapi tidak dipakai: app ini hanya
# membuka berkas miliknya sendiri. Dibuang supaya tidak meminta akses galeri.
REMOVED_PERMISSIONS = (
    "android.permission.READ_MEDIA_IMAGES",
    "android.permission.READ_MEDIA_VIDEO",
    "android.permission.READ_MEDIA_AUDIO",
    "android.permission.READ_EXTERNAL_STORAGE",
)

LINK_FILTER = """            <!-- Link undangan: ngambisyuk://gabung?k=KODE -->
            <intent-filter>
                <action android:name="android.intent.action.VIEW" />
                <category android:name="android.intent.category.DEFAULT" />
                <category android:name="android.intent.category.BROWSABLE" />
                <data android:scheme="ngambisyuk" android:host="gabung" />
            </intent-filter>
            <!-- Link ditangani app_links, bukan navigator bawaan Flutter -->
            <meta-data android:name="flutter_deeplinking_enabled" android:value="false" />
"""

RECEIVERS = """        <!-- Pengingat deadline (flutter_local_notifications) -->
        <receiver android:exported="false" android:name="com.dexterous.flutterlocalnotifications.ScheduledNotificationReceiver" />
        <receiver android:exported="false" android:name="com.dexterous.flutterlocalnotifications.ScheduledNotificationBootReceiver">
            <intent-filter>
                <action android:name="android.intent.action.BOOT_COMPLETED"/>
                <action android:name="android.intent.action.MY_PACKAGE_REPLACED"/>
                <action android:name="android.intent.action.QUICKBOOT_POWERON"/>
                <action android:name="com.htc.intent.action.QUICKBOOT_POWERON"/>
            </intent-filter>
        </receiver>
"""

CAMERA_PROVIDER = """        <!-- Foto dari kamera (tool/android/kotlin/Berkas.kt) -->
        <provider
            android:name=".KameraProvider"
            android:authorities="${applicationId}.hihu_kamera"
            android:exported="false"
            android:grantUriPermissions="true">
            <meta-data android:name="android.support.FILE_PROVIDER_PATHS" android:resource="@xml/hihu_kamera_paths" />
        </provider>
"""

DESUGAR_LIB = "com.android.tools:desugar_jdk_libs:2.1.4"

WIDGET_RECEIVER = """        <!-- Widget layar utama "Tugasku" (tool/android/kotlin/TugasWidget.kt) -->
        <receiver android:name=".TugasWidget" android:exported="false" android:label="@string/hihu_widget_label">
            <intent-filter>
                <action android:name="android.appwidget.action.APPWIDGET_UPDATE" />
            </intent-filter>
            <meta-data android:name="android.appwidget.provider" android:resource="@xml/hihu_widget_info" />
        </receiver>
"""
NATIVE_SRC = ROOT / "tool/android"
KOTLIN_DIR = ROOT / "android/app/src/main/kotlin/com/hihu/hihu_lomba"

ICON_KEYS = ("semi", "heksa", "koko", "trio")
LAUNCHER_FILTER = re.compile(
    r'\n?[ \t]*<intent-filter>\s*<action android:name="android\.intent\.action\.MAIN"\s*/>\s*'
    r'<category android:name="android\.intent\.category\.LAUNCHER"\s*/>\s*</intent-filter>'
)


def default_icon() -> str:
    """Ikon bawaan yang ditulis tool/mascot.py (IKON_APP)."""
    f = ROOT / "assets/launcher/res/values/hihu_icon.xml"
    if f.exists():
        m = re.search(r'name="hihu_icon_default"[^>]*>(\w+)<', f.read_text(encoding="utf-8"))
        if m and m.group(1) in ICON_KEYS:
            return m.group(1)
    return "semi"


def icon_aliases(default: str) -> str:
    out = ["        <!-- Ikon app pilihan (Akun > Ikon app). Satu yang aktif; diatur AppIcon.kt -->\n"]
    for key in ICON_KEYS:
        name = "Ikon" + key.capitalize()
        out.append(
            f'        <activity-alias\n'
            f'            android:name=".{name}"\n'
            f'            android:targetActivity=".MainActivity"\n'
            f'            android:enabled="{"true" if key == default else "false"}"\n'
            f'            android:exported="true"\n'
            f'            android:icon="@mipmap/ic_launcher_{key}"\n'
            f'            android:roundIcon="@mipmap/ic_launcher_{key}">\n'
            f'            <intent-filter>\n'
            f'                <action android:name="android.intent.action.MAIN" />\n'
            f'                <category android:name="android.intent.category.LAUNCHER" />\n'
            f'            </intent-filter>\n'
            f'        </activity-alias>\n'
        )
    return "".join(out)


HTTPS_QUERY = """        <intent>
            <action android:name="android.intent.action.VIEW" />
            <data android:scheme="https" />
        </intent>
"""


def fail(message: str) -> None:
    print(f"patch_android: {message}", file=sys.stderr)
    sys.exit(1)


def insert_in_activity(text: str, activity_tag: str, block: str) -> str:
    """Menyisipkan [block] tepat sebelum </activity> milik MainActivity."""
    start = text.index(activity_tag) + len(activity_tag)
    close = text.index("</activity>", start)
    line_start = text.rfind("\n", 0, close) + 1
    # Sisipkan sebelum baris penutup bila baris itu hanya berisi spasi.
    end = line_start if text[line_start:close].strip() == "" and line_start > start else close
    return text[:end] + block + text[end:]


def patch_manifest() -> None:
    if not MANIFEST.exists():
        fail(f"{MANIFEST} tidak ditemukan. Jalankan `flutter create --platforms=android .` dulu.")
    text = MANIFEST.read_text(encoding="utf-8")

    if 'xmlns:tools=' not in text:
        text = re.sub(r"<manifest\b", '<manifest xmlns:tools="http://schemas.android.com/tools"', text, count=1)

    for permission in ("android.permission.INTERNET", *PERMISSIONS):
        if f'android:name="{permission}"' not in text:
            text = re.sub(
                r"(<manifest\b[^>]*>)",
                rf'\1\n    <uses-permission android:name="{permission}" />',
                text,
                count=1,
            )
    for permission in REMOVED_PERMISSIONS:
        if f'android:name="{permission}"' not in text:
            text = re.sub(
                r"(<manifest\b[^>]*>)",
                rf'\1\n    <uses-permission android:name="{permission}" tools:node="remove" />',
                text,
                count=1,
            )

    text = re.sub(r'android:label="[^"]*"', f'android:label="{APP_LABEL}"', text, count=1)

    activity = re.search(r'<activity\b[^>]*android:name="\.MainActivity"[^>]*>', text, re.S)
    if not activity:
        fail("tag <activity .MainActivity> tidak ditemukan di AndroidManifest.xml")
    tag = activity.group(0)
    if "android:launchMode=" in tag:
        new_tag = re.sub(r'android:launchMode="[^"]*"', 'android:launchMode="singleTask"', tag)
    else:
        new_tag = tag.replace("<activity", '<activity\n            android:launchMode="singleTask"', 1)
    text = text.replace(tag, new_tag, 1)

    if "android.intent.action.SEND" not in text:
        text = insert_in_activity(text, new_tag, SHARE_FILTER)

    if 'android:scheme="ngambisyuk"' not in text:
        text = insert_in_activity(text, new_tag, LINK_FILTER)

    if ".IkonSemi" not in text:
        # Pintu masuk launcher pindah ke alias supaya ikonnya bisa diganti.
        start = text.index(new_tag)
        close = text.index("</activity>", start)
        body = text[start:close]
        stripped = LAUNCHER_FILTER.sub("", body, count=1)
        if stripped == body:
            fail("intent-filter MAIN/LAUNCHER di MainActivity tidak ditemukan")
        text = text[:start] + stripped + text[close:]
        close = text.index("</activity>", start) + len("</activity>")
        line_end = text.find("\n", close)
        insert_at = line_end + 1 if line_end != -1 else close
        if text[close:line_end].strip():
            insert_at = close
        text = text[:insert_at] + icon_aliases(default_icon()) + text[insert_at:]

    if ".TugasWidget" not in text:
        close = text.index("</application>")
        line_start = text.rfind("\n", 0, close) + 1
        end = line_start if text[line_start:close].strip() == "" else close
        text = text[:end] + WIDGET_RECEIVER + text[end:]

    if ".KameraProvider" not in text:
        close = text.index("</application>")
        line_start = text.rfind("\n", 0, close) + 1
        end = line_start if text[line_start:close].strip() == "" else close
        text = text[:end] + CAMERA_PROVIDER + text[end:]

    if "ScheduledNotificationBootReceiver" not in text:
        close = text.index("</application>")
        line_start = text.rfind("\n", 0, close) + 1
        end = line_start if text[line_start:close].strip() == "" else close
        text = text[:end] + RECEIVERS + text[end:]

    if 'android:scheme="https"' not in text:
        if "<queries>" in text:
            text = text.replace("<queries>\n", "<queries>\n" + HTTPS_QUERY, 1)
        else:
            text = text.replace("</manifest>", "    <queries>\n" + HTTPS_QUERY + "    </queries>\n</manifest>", 1)

    MANIFEST.write_text(text, encoding="utf-8")
    print("patch_android: AndroidManifest.xml OK")


def patch_min_sdk() -> None:
    kts = ROOT / "android/app/build.gradle.kts"
    groovy = ROOT / "android/app/build.gradle"
    if kts.exists():
        text = kts.read_text(encoding="utf-8")
        text, n = re.subn(r"minSdk\s*=\s*flutter\.minSdkVersion\b", f"minSdk = maxOf({MIN_SDK}, flutter.minSdkVersion)", text)
        if n == 0 and "maxOf(" not in text:
            text, n = re.subn(r"minSdk\s*=\s*(\d+)", lambda m: f"minSdk = {max(MIN_SDK, int(m.group(1)))}", text)
        text = re.sub(r"compileSdk\s*=\s*flutter\.compileSdkVersion\b", f"compileSdk = maxOf({COMPILE_SDK}, flutter.compileSdkVersion)", text)
        text = re.sub(r"compileSdk\s*=\s*(\d+)", lambda m: f"compileSdk = {max(COMPILE_SDK, int(m.group(1)))}", text)
        # Core library desugaring (wajib untuk flutter_local_notifications).
        if "isCoreLibraryDesugaringEnabled" not in text:
            text, n = re.subn(r"(compileOptions\s*\{)", r"\1\n        isCoreLibraryDesugaringEnabled = true", text, count=1)
            if n == 0:
                text, n = re.subn(r"(\n\s*defaultConfig\s*\{)",
                                  "\n    compileOptions {\n        isCoreLibraryDesugaringEnabled = true\n    }\n\\1", text, count=1)
                if n == 0:
                    fail("blok android { compileOptions/defaultConfig } tidak ditemukan di build.gradle.kts")
        if DESUGAR_LIB not in text:
            text = text.rstrip() + f'\n\ndependencies {{\n    coreLibraryDesugaring("{DESUGAR_LIB}")\n}}\n'
        kts.write_text(text, encoding="utf-8")
    elif groovy.exists():
        text = groovy.read_text(encoding="utf-8")
        text, n = re.subn(r"minSdkVersion\s+flutter\.minSdkVersion\b", f"minSdkVersion Math.max({MIN_SDK}, flutter.minSdkVersion)", text)
        if n == 0 and "Math.max(" not in text:
            text, n = re.subn(r"minSdkVersion\s+(\d+)", lambda m: f"minSdkVersion {max(MIN_SDK, int(m.group(1)))}", text)
        text = re.sub(r"compileSdk(?:Version)?\s+flutter\.compileSdkVersion\b", f"compileSdk Math.max({COMPILE_SDK}, flutter.compileSdkVersion)", text)
        text = re.sub(r"compileSdk(?:Version)?\s+(\d+)", lambda m: f"compileSdk {max(COMPILE_SDK, int(m.group(1)))}", text)
        if "coreLibraryDesugaringEnabled" not in text:
            text, n = re.subn(r"(compileOptions\s*\{)", r"\1\n        coreLibraryDesugaringEnabled true", text, count=1)
            if n == 0:
                text, n = re.subn(r"(\n\s*defaultConfig\s*\{)",
                                  "\n    compileOptions {\n        coreLibraryDesugaringEnabled true\n    }\n\\1", text, count=1)
                if n == 0:
                    fail("blok android { compileOptions/defaultConfig } tidak ditemukan di build.gradle")
        if DESUGAR_LIB not in text:
            text = text.rstrip() + f"\n\ndependencies {{\n    coreLibraryDesugaring '{DESUGAR_LIB}'\n}}\n"
        groovy.write_text(text, encoding="utf-8")
    else:
        fail("android/app/build.gradle(.kts) tidak ditemukan")
    print(f"patch_android: minSdk >= {MIN_SDK}, compileSdk >= {COMPILE_SDK}, desugaring OK")


LINT_MARKER = "Hihu: lint rilis dimatikan"
ROOT_LINT_KTS = f"""
// {LINT_MARKER} (lihat tool/patch_android.py)
subprojects {{
    tasks.matching {{ it.name.startsWith("lintVital") }}.configureEach {{ enabled = false }}
}}
"""
ROOT_LINT_GROOVY = f"""
// {LINT_MARKER} (lihat tool/patch_android.py)
subprojects {{
    tasks.matching {{ it.name.startsWith("lintVital") }}.configureEach {{ enabled = false }}
}}
"""


def patch_lint() -> None:
    """Lint rilis Android crash di plugin firebase_core; matikan untuk semua modul."""
    for path, block, app_lint in (
        (ROOT / "android/build.gradle.kts", ROOT_LINT_KTS, "lint {\n        checkReleaseBuilds = false\n    }"),
        (ROOT / "android/build.gradle", ROOT_LINT_GROOVY, "lint {\n        checkReleaseBuilds false\n    }"),
    ):
        if not path.exists():
            continue
        text = path.read_text(encoding="utf-8")
        if LINT_MARKER not in text:
            path.write_text(text.rstrip() + "\n" + block, encoding="utf-8")
        app = ROOT / "android/app" / path.name
        if app.exists():
            app_text = app.read_text(encoding="utf-8")
            if "checkReleaseBuilds" not in app_text:
                app_text, n = re.subn(r"(\n\s*defaultConfig\s*\{)", "\n    " + app_lint.replace("\\", "\\\\") + "\n\\1", app_text, count=1)
                if n == 0:
                    fail(f"blok defaultConfig tidak ditemukan di {app}")
                app.write_text(app_text, encoding="utf-8")
        print("patch_android: lint rilis dimatikan OK")
        return
    fail("android/build.gradle(.kts) tidak ditemukan")


def install_native() -> None:
    """Menyalin kode Kotlin (MainActivity + widget) dan resource widget."""
    if not NATIVE_SRC.exists():
        fail(f"{NATIVE_SRC} tidak ditemukan")
    main = ROOT / "android/app/src/main"
    # MainActivity bawaan (Kotlin atau Java, di folder mana pun) diganti milik Hihu.
    for old in list(main.rglob("MainActivity.kt")) + list(main.rglob("MainActivity.java")):
        if old.parent != KOTLIN_DIR:
            old.unlink()
    KOTLIN_DIR.mkdir(parents=True, exist_ok=True)
    count = 0
    for src in (NATIVE_SRC / "kotlin").glob("*.kt"):
        shutil.copyfile(src, KOTLIN_DIR / src.name)
        count += 1
    for src in (NATIVE_SRC / "res").rglob("*"):
        if src.is_file():
            target = main / "res" / src.relative_to(NATIVE_SRC / "res")
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(src, target)
            count += 1
    print(f"patch_android: {count} file native (MainActivity, widget) OK")


MAVEN_MIRROR = "https://maven-central.storage-download.googleapis.com/maven2/"


def patch_maven_mirror() -> None:
    """Menambahkan mirror sebelum setiap mavenCentral() di settings dan build root."""
    changed = 0
    for name in ("settings.gradle.kts", "build.gradle.kts", "settings.gradle", "build.gradle"):
        path = ROOT / "android" / name
        if not path.exists():
            continue
        text = path.read_text(encoding="utf-8")
        if MAVEN_MIRROR in text:
            continue
        if name.endswith(".kts"):
            repl = '\\1maven { url = uri("' + MAVEN_MIRROR + '") }\n\\1mavenCentral()'
        else:
            repl = "\\1maven { url '" + MAVEN_MIRROR + "' }\n\\1mavenCentral()"
        text, n = re.subn(r"^([ \t]*)mavenCentral\(\)", repl, text, flags=re.M)
        if n:
            path.write_text(text, encoding="utf-8")
            changed += n
    print(f"patch_android: mirror Maven Central di {changed} tempat OK")


LAUNCH_BACKGROUND = """<?xml version="1.0" encoding="utf-8"?>
<!-- Layar pembuka: warna kertas Hihu (dibuat oleh tool/patch_android.py). -->
<layer-list xmlns:android="http://schemas.android.com/apk/res/android">
    <item android:drawable="@color/hihu_paper" />
</layer-list>
"""


def install_launcher_assets() -> None:
    """Menyalin ikon launcher (dibuat oleh tool/mascot.py) ke android/app/src/main/res."""
    src = ROOT / "assets/launcher/res"
    dst = ROOT / "android/app/src/main/res"
    if not src.exists():
        # Jangan gagalkan build: app tetap jadi, hanya ikonnya bawaan Flutter.
        print(f"::warning::{src} belum ada (jalankan python3 tool/mascot.py). Ikon app memakai bawaan Flutter.")
        return
    count = 0
    for f in src.rglob("*"):
        if f.is_file():
            target = dst / f.relative_to(src)
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(f, target)
            count += 1
    for folder in ("drawable", "drawable-v21"):
        bg = dst / folder / "launch_background.xml"
        if bg.parent.exists():
            bg.write_text(LAUNCH_BACKGROUND, encoding="utf-8")
    print(f"patch_android: {count} file ikon disalin, layar pembuka OK")


def set_application_id() -> None:
    """ID sendiri supaya bisa dipasang berdampingan dengan Hihu Lomba."""
    app = ROOT / "android/app"
    f = app / "build.gradle.kts"
    if not f.exists():
        f = app / "build.gradle"
    s, n = re.subn(r'(applicationId\s*=?\s*)"[^"]+"', r'\1"com.bolisa.ngambisyuk"', f.read_text(encoding="utf-8"))
    if n != 1:
        fail("applicationId tidak ditemukan di " + f.name)
    f.write_text(s, encoding="utf-8")


if __name__ == "__main__":
    set_application_id()
    patch_manifest()
    patch_min_sdk()
    patch_lint()
    patch_maven_mirror()
    install_native()
    install_launcher_assets()
```
