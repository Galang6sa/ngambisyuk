# Ngambisyuk 3: tugas kelas, kelola anggota, istilah proyek

Dibuat dari commit faa8e32 sampai 13647e4. Upload file ini ke akar repo; workflow
"Terapkan update.md" menerapkannya, menggambar ulang maskot, lalu menjalankan build.

### `README.md`
````markdown
# Ngambisyuk

Aplikasi manajemen tim lomba: tujuan, tugas, timeline, dan keputusan tim di satu card lomba.
Android dulu (Flutter), web untuk pembimbing menyusul sebagai web terpisah. Keputusan produk dan teknis ada di [docs/keputusan.md](docs/keputusan.md).

Stack: **Flutter** (Android) · **Supabase** (Postgres, Auth, Storage) · **PowerSync** (database lokal + sinkron offline) · login **Google (Gmail pribadi)** · build dan rilis di **GitHub Actions**.

## Alur kerja: semuanya di GitHub

Kamu tidak wajib memasang Flutter di laptop.

```
edit kode (github.dev / Codespaces / laptop) ──push ke main──▶ GitHub Actions
   ├─ Build Android : analyze + test + build APK + tanda tangan + terbit di Releases
   ├─ Tes database  : migration + tes izin + "aturan sinkron == RLS" (Postgres sementara)
   └─ Deploy Supabase (manual) : tes dulu, lalu `supabase db push` ke project sungguhan
                                                    │
HP anggota ◀── banner "Versi baru tersedia" ◀── app mengecek rilis terbaru di GitHub
```

- **Update dari Claude**: upload satu file `update.md` ke akar repo (lihat bagian berikut). Itu saja.
- **Edit di browser**: buka repo lalu tekan `.` (titik) untuk github.dev, edit, commit ke `main`. Build jalan otomatis.
- **Butuh terminal** (mis. membuat keystore): Code > Codespaces > Create codespace.
- **Lihat hasil build**: tab **Actions**. APK ada di halaman run (Artifacts) dan, jika keystore sudah diatur, di **Releases**.
- **Update di HP**: app memeriksa rilis terbaru saat dibuka dan menampilkan banner **Unduh**. Memasang APK tetap disetujui manual oleh pemilik HP (aturan Android).

## Update lewat satu file `update.md`

Perubahan dari Claude dikirim sebagai satu file `update.md` berisi file-file lengkap.

1. Di halaman repo: **Add file > Upload files**, seret `update.md`, lalu **Commit changes** ke `main`.
2. Workflow **Terapkan update.md** menulis semua file, membuang `update.md`, menggambar ulang maskot dan ikon,
   lalu membuat commit dari **hihu-bot**.
3. Workflow itu lalu menjalankan **Build Android** (dan **Tes database** jika ada perubahan database).
   APK baru muncul di Releases seperti biasa.

Catatan:

- Terapkan update **berurutan** dan tunggu yang sebelumnya selesai.
- File di `.github/` tidak bisa diubah lewat `update.md` (aturan GitHub untuk bot). Jika ada perubahan workflow,
  Claude akan memberikannya terpisah untuk diubah manual.
- `update.md` juga bisa berisi file biner (base64) dan file yang dihapus. Formatnya dijelaskan di `tool/apply_update.py`.
- Membuat `update.md` sendiri dari commit tertentu: `python3 tool/make_update.py <commit-dasar>`.

## Trio maskot dan ikon app

App memakai tiga maskot: Semi (semanggi biru, tab Tim), Heksa (segi enam lime, tab Hari ini dan catatan), dan Koko
(kartu coral, tab Lomba dan isi card). Mereka kumpul di layar masuk dan saat card juara atau finalis.
Pembagiannya ada di [docs/desain.md](docs/desain.md).

Ikon bawaan diatur di `tool/mascot.py`: `IKON_APP = "semi"`, `"heksa"`, `"koko"`, atau `"trio"`, lalu commit.
Pengguna juga bisa memilih sendiri di Akun > Ikon app (keempat ikon dipasang sebagai `<activity-alias>`).
Di update pertama yang memakai alias ini, ikon di layar utama mungkin hilang sekali; pasang lagi dari laci app.
Workflow **Terapkan update.md** menggambar ulang ikon dan pratinjaunya, lalu menjalankan build.

## Isi repo

| Folder / file | Isi |
| --- | --- |
| `.github/workflows/` | `android.yml` (build + rilis APK), `update.yml` (terapkan update.md), `database.yml` (tes DB), `deploy-supabase.yml` (deploy manual), `jaga-backend.yml` (pembersih berkas + penjaga backend) |
| `tool/android/` | Kode Kotlin (MainActivity, widget "Tugasku", pemilih foto) dan resource widget, dipasang oleh `patch_android.py` |
| `tool/patch_android.py` | Menyesuaikan `android/` hasil `flutter create` (izin, terima share dari WA, link undangan, pengingat, nama app, minSdk) |
| `docs/gabung/` | Halaman link undangan (GitHub Pages) yang membuka app |
| `docs/privasi/` | Halaman kebijakan privasi (GitHub Pages), ditautkan dari login dan Profil |
| `supabase/functions/` | Edge Function: `kirim-notifikasi` (push), `hapus-akun`, `bersihkan-berkas` |
| `tool/buat_keystore.sh` | Membuat keystore rilis sekali saja + menampilkan SHA-1 untuk Google Sign-In |
| `tool/mascot.py` | Sumber trio maskot dan ikon app: menulis `lib/ui/mascot_data.dart`, `assets/launcher/`, `assets/ikon/`, dan `docs/gambar/` |
| `tool/apply_update.py`, `tool/make_update.py` | Menerapkan dan membuat `update.md` |
| `assets/` | Font Plus Jakarta Sans (OFL) dan ikon launcher Android |
| `docs/desain.md` | Warna, huruf, maskot, dan penerapan 30 Laws of UX |
| `supabase/migrations/` | Skema database, RLS, trigger, fungsi RPC, bucket file, publication PowerSync |
| `supabase/manual/powersync_role.sql` | Role database untuk PowerSync (berisi password, dijalankan manual, **tidak** lewat CI) |
| `supabase/tests/` | Tes izin akses di Postgres lokal + pembanding aturan sinkron vs RLS |
| `powersync/sync-config.yaml` | Aturan sinkron PowerSync (Sync Streams) |
| `lib/data/` | Skema lokal, koneksi Supabase/PowerSync, semua akses data (`repositories.dart`) |
| `lib/domain/` | Template per jenis lomba (kategori, tahapan, persyaratan, berkas), label, progres |
| `lib/ui/` | Design system (`theme.dart`, `kit.dart`, `mascot.dart`) dan layar: masuk, Hari ini, Lomba, Tim, Card, Simpan dari WA |
| `lib/services/` | Pengingat lokal, push, link undangan, kalender dan alarm |
| `lib/update/` | Cek versi baru di GitHub Releases |
| `test/` | Tes logika (progres, template) |

Folder `android/` tidak disimpan di repo; dibuat ulang oleh workflow setiap build. Kalau suatu saat kamu
commit folder `android/` sendiri, workflow tetap memakainya dan hanya menjalankan `patch_android.py`.

## Yang sudah jalan di versi ini

- Tampilan baru: trio maskot, ikon app, mode gelap otomatis, tiga tab (Hari ini, Lomba, Tim) dengan tombol + yang memekar
  jadi panel aksi, tombol profil di tiap tab (lihat [docs/desain.md](docs/desain.md))

- Login Google (Gmail pribadi), sesi tetap tersimpan dan tahan offline
- Buat tim, gabung dengan kode 6 karakter, keluar tim, ganti peran, keluarkan anggota
- **Tamu card**: orang luar tim yang ikut satu lomba saja. Bisa mengisi to-do, catatan, dan tahapan di card itu, bisa ditugaskan, tidak bisa melihat card lain atau mengundang orang
- **Pembimbing per card**: melihat card + memberi komentar/masukan
- Undangan tamu/pembimbing dari menu card: token sekali pakai, berlaku 7 hari, akses bisa dicabut
- Card dari template jenis lomba (karya tulis, hackathon, business plan, lainnya): kategori, tahapan, persyaratan administrasi, dan berkas wajib dibuat otomatis
- Status card dengan hasil wajib saat selesai, objektif, timeline tahapan (lolos/gugur)
- To-do per kategori: penugasan, tenggat, centang, hapus; persyaratan selesai saat file atau link dilampirkan
- Catatan dan keputusan (tidak bisa diedit, bisa disematkan)
- **Simpan dari WhatsApp**: tahan pesan > Bagikan > Ngambisyuk > pilih card > simpan sebagai catatan/keputusan
- Beranda "Hari ini": tugasku, deadline terdekat, card yang di-pin; bagian "Lomba dari tim lain" di tab Tim
- Offline: semua di atas bisa dibaca dan ditulis tanpa sinyal (kecuali keanggotaan dan undangan); perubahan yang ditolak server dilaporkan ke pengguna
- Banner versi baru dari GitHub Releases
- Status sinkron di beranda: Tersinkron, Menyinkron, Offline, atau **Gagal sinkron**. Ketuk untuk melihat alasannya,
  menyambung ulang, dan menyalin info diagnosa. Bagian layar yang gagal tampil menunjukkan pesan error yang bisa disalin

- **Kelola isi lomba**: ganti nama lomba, tugas, dan tahap; urutkan dan hapus tahap; atur kategori tugas
  (tambah, ganti nama, urutkan, hapus); pindahkan tugas antar kategori
- **Tempat sampah**: ketua menghapus lomba ke tempat sampah (ikon di halaman tim), bisa dipulihkan,
  terhapus permanen otomatis setelah 30 hari (pg_cron di Supabase)
- **Berkas**: unggah file (maks. 20 MB) atau tempel link per kategori; persyaratan bisa dilampiri file;
  unggahan bisa **disimpan offline** dan dibersihkan otomatis saat lomba diarsipkan atau dihapus
- **Pengingat deadline** di HP (tanpa server): H-1/2/3/7 dan hari-H untuk tugasku dan tahap lomba, jam bisa diatur;
  izin notifikasi diminta saat pertama kali memasang deadline
- **Tambah ke kalender** dan **Pasang alarm** (lewat app kalender dan jam bawaan HP) dari tugas, tahap, dan ajakan ketemu
- **Ajakan ketemu**: 2–4 pilihan waktu, anggota menandai yang bisa, satu waktu ditetapkan, lalu tambah ke kalender
- **Minta review pembimbing**: anggota meminta review satu tugas; pembimbing melihat antreannya di Hari ini dan
  menjawab dengan masukan yang tampil di Ringkasan lomba
- **Link undangan**: kode tim dan token tamu/pembimbing dikirim lewat WA sebagai link yang langsung membuka app
  (butuh GitHub Pages, lihat setup)
- **Notifikasi push** (opsional, butuh Firebase): saat ditugaskan, diminta review, atau mendapat masukan
- **Profil & pengaturan**: ganti nama, daftar tim, prestasi, portofolio PDF, tema terang/gelap, pengingat dan ringkasan pagi,
  status sinkron, ukuran berkas offline, cek pembaruan, laporkan masalah, tips gestur, kebijakan privasi, keluar

- **Stepper** untuk membuat tim (nama, logo, undang) dan lomba baru (jenis, detail, tahapan bertanggal, bagi tugas per kategori)
- **Bedah guidebook dengan AI**: salin prompt ke ChatGPT/Gemini/Claude, tempel jawabannya, app mengisi tahapan, tanggal,
  persyaratan, kriteria, dan hadiah (pratinjau dulu). Tanpa API key di app
- **Objektif dalam tabel**: kriteria penilaian (bobot %, total) dan hadiah per peringkat
- **Folder berkas bertingkat** seperti Drive (pindah, ganti nama, hapus tanpa kehilangan isi), **galeri foto** per lomba dan per tim,
  foto dikecilkan otomatis sebelum diunggah, peringatan jika berkas offline lewat 500 MB
- **Jadwal**: Gantt (batang per hari, akhir pekan diarsir, garis hari ini) dan kalender bulan dengan batang lintas tanggal,
  per lomba dan gabungan. Tahap bisa punya periode (mis. pendaftaran 7–14 Sep) atau satu tanggal (berlian)
- **Tahan lama untuk memilih** lomba, tim, anggota, tugas, atau berkas, lalu jalankan satu aksi untuk semuanya
  (arsipkan, sematkan, ubah status, tugaskan, atur tenggat, pindah folder, hapus, keluar, **bubarkan tim**)
- **Foto profil** dari galeri atau karakter trio (bawaan: foto akun Google) dan **ikon app** pilihan (Semi, Heksa, Koko, Trio)
- **Geser tugas**: kanan = selesai (atau lampirkan), kiri = tunda ke besok
- **Cek kesiapan H-3**: persyaratan tanpa berkas diingatkan ke PJ (yang belum ada PJ ke ketua) + kartu di lomba dan pesan WA
- **Pengingat awal periode** ("Mulai hari ini: Pendaftaran")
- **Beban kerja** per anggota di halaman tim dan saat memilih PJ
- **Template tim**: simpan struktur lomba, pakai lagi saat membuat lomba baru
- **Ekspor PDF**: laporan LPJ/SKPI dan proposal permohonan bantuan dana, tiga layout (formal kampus, modern, ringkas),
  logo institusi di sampul, kop surat, kolom tanda tangan yang bisa diatur (susunan kampus/sekolah, bawaan tim). **Portofolio prestasi** dari Profil
- **Dana/RAB** per lomba (tersimpan langsung, dipakai proposal)
- **Tambah ke kalender HP**: pilih tahap/tugas atau semuanya sekaligus (izin kalender diminta saat dipakai)
- **Recap**: per lomba dan per tahun, slide penuh layar seperti story dengan gaya polos (angka besar, satu kalimat dari data,
  foto dokumentasi); poster dibagikan sebagai story 9:16 atau kotak 1:1
- Beranda selalu terisi: lomba berjalan, tugas tanpa PJ, aktivitas terbaru; **pencarian** offline; **daftar keputusan** per lomba dan per tim
- **@mention** di catatan (notifikasi ke yang disebut), notifikasi keputusan baru; **kartu profil anggota**; **logo tim dan lomba**
- **Bagikan ringkasan lomba ke WA**, **duplikat lomba** lama, **perkenalan trio** saat pertama dibuka
- **Widget layar utama** "Tugasku" (2x2: tahap terdekat, tugas lewat tenggat, tugas terdekat sebanyak yang muat; ketuk untuk membuka lombanya),
  **panduan penghemat baterai**, **hapus akun** dari dalam app
- **Aktivitas**: lonceng di Hari ini (ditugaskan, disebut, review, catatan, tugas selesai, berkas), jalan offline
- **Cek notifikasi** di Profil: izin, penghemat baterai, status push, kirim notifikasi tes dan push tes ke HP sendiri
- **Unggah foto** dari Galeri (Photo Picker Android) atau Google Photos / app lain
- Pembersih berkas Storage dan penjaga backend tetap aktif (workflow **Jaga backend**, lihat setup)

- **Tahap aktif otomatis** dari tanggal hari ini (bisa dipilih manual), tujuan + kriteria + berkas wajib per tahap,
  tab Tugas terfilter ke tahap aktif; AI guidebook mengisi kriteria dan berkas per tahap
- **To-do AI**: prompt menyusun to-do per tahap, tempel hasilnya, tugas dibuat dengan tahap, kategori, dan PJ
- **Jalan pintas di layar lomba**: Berkas, To-do AI, Jadwal, Dana, Ekspor PDF, Undang, Kalender HP, Bagikan
- **Berkas seperti Drive**: daftar/kotak, thumbnail, pratinjau gambar dan PDF di app, kamera, antrean unggah yang lanjut otomatis
- **Notifikasi bawaan HP** per jenis (tugas, review, sebutan, deadline, kesiapan, ringkasan), dikelompokkan per lomba,
  tombol Selesai/Tunda; **ringkasan pagi** (bisa diatur atau dimatikan)
- **Kalender dua lapisan** (Timeline lomba dan Timeline tim; yang tidak dicentang samar), **bagikan jadwal sebagai gambar**
- Pesan error yang manusiawi, **laporkan masalah lewat WA/email**, **kebijakan privasi**, tips gestur, lebar tablet

Belum ada: Google Drive Picker, web pembimbing, tata letak dua panel untuk tablet.

## Setup sekali jalan

Urutan: GitHub → Supabase → PowerSync → Google → keystore → isi Secrets/Variables → push.

### 1. Repo GitHub: publik atau privat?

| | Repo publik | Repo privat + repo rilis publik |
| --- | --- | --- |
| Menit build | Gratis tanpa batas (runner standar) | Kuota gratis bulanan akun Free (satu build ±10 menit) |
| Kode | Bisa dilihat siapa saja | Tertutup |
| Cek update di app | Langsung jalan | Jalan, lewat repo kedua yang publik (hanya berisi APK) |
| Setup tambahan | Tidak ada | Buat repo `hihu-lomba-rilis` (publik, centang "Add a README") + fine-grained token |

Untuk opsi privat: isi Variable `RELEASE_REPO` = `namamu/hihu-lomba-rilis` dan Secret `RELEASE_TOKEN` =
fine-grained token dengan akses hanya ke repo rilis itu, izin **Contents: Read and write**. Kalau token kedaluwarsa,
langkah "Terbitkan rilis" gagal dengan pesan jelas; buat token baru dan ganti secret-nya.

### 2. Supabase

1. Buat project baru di supabase.com (paket gratis, tanpa kartu).
2. Catat **Project URL**, **publishable key** (Project Settings > API Keys), **Project ID** (Project Settings > General),
   dan **password database** yang kamu buat.
3. Buat access token di supabase.com/dashboard/account/tokens.
4. Buka `supabase/manual/powersync_role.sql`, ganti password **di SQL Editor saja** (jangan di file repo), jalankan.
5. Migration dijalankan lewat workflow **Deploy Supabase** setelah langkah 6.

Jangan jalankan file di `supabase/tests/` pada project sungguhan; itu hanya untuk Postgres sementara.

### 3. PowerSync

1. Buat akun dan instance di powersync.com (paket gratis, tanpa kartu).
2. Sambungkan ke database Supabase memakai role `powersync_role` dan password dari langkah 2.4.
   Jika memakai tombol integrasi Supabase di dashboard PowerSync, PowerSync membuat role sendiri (`powersync_<id>`);
   migration `20261212000005` memberi semua role berawalan `powersync` izin baca untuk tabel baru.
3. Di **Client Auth**: centang **Use Supabase Auth**, isi **JWKS URI**
   `https://<project-ref>.supabase.co/auth/v1/.well-known/jwks.json`, dan tambahkan `authenticated` di **JWT Audience**,
   lalu **Save and Deploy**. Tanpa audience ini sinkron ditolak dengan `PSYNC_S2105 Unexpected "aud"` (deteksi otomatis
   Supabase tidak jalan jika koneksi database lewat alamat pooler).
4. Tempel isi `powersync/sync-config.yaml` ke bagian sync config, validasi, lalu deploy.
   (Lakukan setelah migration diterapkan, karena aturannya membaca tabel.)
5. Catat URL instance.

### 4. Keystore rilis (sekali seumur app)

Di Codespaces atau laptop yang punya Java:

```bash
bash tool/buat_keystore.sh
```

Script menampilkan nilai untuk GitHub Secrets dan **SHA-1** untuk langkah 5. Simpan file `.jks` dan password-nya
di tempat aman di luar repo. Kalau hilang, app yang sudah terpasang tidak bisa di-update; semua anggota harus pasang ulang.

### 5. Login Google

Di Google Cloud Console (satu project untuk semua client):

1. Atur **OAuth consent screen**. Selama status *Testing*, hanya akun yang didaftarkan sebagai *test user* yang bisa login,
   jadi tambahkan Gmail semua anggota, tamu, dan pembimbing. App ini hanya meminta email dan profil (scope non-sensitif).
2. Buat OAuth client **Web application**. Client ID-nya menjadi `GOOGLE_WEB_CLIENT_ID`.
3. Buat OAuth client **Android**: package name `com.hihu.hihu_lomba`, SHA-1 dari langkah 4.
4. Di Supabase > Authentication > Providers > Google: aktifkan, isi Client IDs dengan client ID Web (paling depan)
   dan client ID Android, dipisah koma.

Masalah paling umum: SHA-1 belum didaftarkan (error-nya tidak jelas). Pakai **Gmail pribadi**; akun Google kampus
sering diblokir admin kampus untuk app pihak ketiga.

### 6. Isi Secrets dan Variables di GitHub

Settings > Secrets and variables > Actions.

| Jenis | Nama | Isi |
| --- | --- | --- |
| Variable | `SUPABASE_URL` | Project URL |
| Variable | `SUPABASE_KEY` | Publishable key (memang ikut tertanam di APK; keamanan dijaga RLS) |
| Variable | `POWERSYNC_URL` | URL instance PowerSync |
| Variable | `GOOGLE_WEB_CLIENT_ID` | Client ID Web dari langkah 5.2 |
| Variable | `SUPABASE_PROJECT_REF` | Project ID Supabase |
| Variable | `RELEASE_REPO` | Hanya untuk opsi repo privat |
| Variable | `FIREBASE_API_KEY`, `FIREBASE_APP_ID`, `FIREBASE_SENDER_ID`, `FIREBASE_PROJECT_ID` | Opsional, untuk push (langkah 7) |
| Secret | `ANDROID_KEYSTORE_BASE64` | Isi file `.base64.txt` dari langkah 4 |
| Secret | `ANDROID_KEYSTORE_PASSWORD` | Password keystore |
| Secret | `ANDROID_KEY_ALIAS` | `hihu` |
| Secret | `ANDROID_KEY_PASSWORD` | Password keystore (sama) |
| Secret | `SUPABASE_ACCESS_TOKEN` | Access token Supabase |
| Secret | `SUPABASE_DB_PASSWORD` | Password database Supabase |
| Secret | `RELEASE_TOKEN` | Hanya untuk opsi repo privat |
| Secret | `CRON_SECRET` | Teks acak untuk workflow Jaga backend (langkah 7) |

Lalu: Actions > **Deploy Supabase** > Run workflow (menerapkan migration), deploy sync config PowerSync,
dan Actions > **Build Android** > Run workflow.

### 7. Fitur opsional: link undangan dan notifikasi push

**Link undangan (gratis, 1 menit).** Settings > Pages > Source: **Deploy from a branch**, branch `main`, folder `/docs`.
Halaman `docs/gabung/` lalu tersedia di `https://<pemilik>.github.io/<repo>/gabung/` dan membuka app lewat
`hihulomba://gabung`. Tanpa ini, link tetap terkirim tetapi tidak terbuka; kode di pesannya masih bisa diketik.

**Notifikasi push (gratis, ±10 menit).** Pengingat deadline jalan tanpa ini; push hanya untuk kabar dari orang lain.

1. Buat project di console.firebase.google.com (tanpa Google Analytics juga boleh).
2. Tambah app **Android** dengan package `com.hihu.hihu_lomba`. File `google-services.json` tidak perlu diunggah ke repo.
3. Project settings > General > app Android: salin **API key**, **App ID**, **Project number** (sender ID), dan **Project ID**
   ke Variables GitHub `FIREBASE_API_KEY`, `FIREBASE_APP_ID`, `FIREBASE_SENDER_ID`, `FIREBASE_PROJECT_ID`.
4. Project settings > Service accounts > **Generate new private key**. Isi file JSON-nya disimpan sebagai secret Supabase
   (Edge Functions > Secrets) bernama `FCM_SERVICE_ACCOUNT`. Jangan commit file ini.
5. Jalankan **Deploy Supabase** (men-deploy semua Edge Function) lalu **Build Android**.

**Pembersih berkas dan penjaga backend (gratis, 2 menit).** Buat satu teks acak (mis. 32 huruf/angka), lalu simpan sebagai
Secret GitHub `CRON_SECRET` dan sebagai secret Supabase (Edge Functions > Secrets) dengan nama yang sama. Workflow
**Jaga backend** tiga hari sekali menghapus berkas Storage milik berkas/lomba yang sudah dihapus, sekaligus menjaga
project Supabase gratis tidak tidur. Coba sekali lewat Actions > Jaga backend > Run workflow.

### 8. Bagikan APK ke tim (tanpa Play Store)

Sejak 30 September 2026, HP Android bersertifikat di Indonesia hanya memasang app dari developer terdaftar.
Untuk tim kecil, pakai akun **limited distribution** gratis di Android Developer Console (maksimal 20 perangkat):

1. Daftarkan package name `com.hihu.hihu_lomba` dengan APK bertanda tangan dari Releases.
2. Setiap anggota mengotorisasi HP-nya lewat QR/link dari Developer Console, lalu memasang APK dari halaman Releases.
3. Versi berikutnya cukup lewat banner **Unduh** di app.

## Mengembangkan di laptop (opsional)

```bash
flutter create --org com.hihu --project-name hihu_lomba --platforms=android .
python3 tool/patch_android.py
flutter pub get && flutter test
cp config.example.json config.json   # isi keempat nilainya; file ini tidak di-commit
flutter run --dart-define-from-file=config.json
```

Build debug memakai SHA-1 debug laptopmu; daftarkan juga sebagai client Android kedua kalau mau login dari build debug
(`cd android && ./gradlew signingReport`).

## Tes database

```bash
bash supabase/tests/run_local.sh
```

Menjalankan semua migration dan tes izin (ketua, anggota, pembimbing, tamu, orang luar, mantan anggota) di Postgres sementara,
lalu membandingkan aturan sinkron PowerSync dengan RLS. Butuh Postgres 15+ dan Python 3 dengan PyYAML.
Hasil yang diharapkan: `SEMUA TES LULUS` dan `SINKRON == RLS`. Workflow **Tes database** menjalankan ini otomatis.

Setiap kali mengubah tabel atau izin: buat migration **baru** (jangan edit file yang sudah diterapkan ke Supabase),
ubah `lib/data/schema.dart` dan `powersync/sync-config.yaml` bersamaan, lalu jalankan tes ini.

## Aturan penting untuk pengembangan

- **Semua akses data lewat `lib/data/repositories.dart`.** Layar tidak boleh memanggil Supabase atau database langsung.
- **ID dibuat di HP** (`uuid()` di SQLite), supaya data yang dibuat offline bisa langsung dipakai.
- **Aksi keanggotaan dan undangan wajib online**, lewat fungsi RPC (`create_team`, `join_team_by_code`, `accept_invite`,
  `leave_team`, `remove_member`, `set_member_role`, `regenerate_join_code`) atau insert langsung ke `invites`.
- **Pelanggaran aturan di server** memakai kode error 23xxx atau 42501, supaya konektor PowerSync membuang perubahan itu
  dan mencatatnya di `rejected_changes`, alih-alih mencoba ulang selamanya.
- **Jangan commit rahasia**: `config.json`, file `.jks`, `.base64.txt`, password database. Semuanya sudah ada di `.gitignore`.
- **Kunci API AI (nanti) tidak boleh ada di app**; taruh di Supabase Edge Function.
- **Paket gratis**: Supabase dan PowerSync nonaktif setelah 1 minggu tanpa aktivitas; aktifkan lagi dari dashboard.
  Supabase gratis tidak punya backup otomatis: lakukan backup manual berkala (`supabase db dump`).
- `supabase_flutter` sengaja dikunci di 2.x. Versi 3 sudah rilis dengan perubahan besar; migrasinya diputuskan terpisah.
````

### `lib/data/errors.dart`
```dart
import 'dart:async';
import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

/// Pesan error yang bisa dibaca manusia. Pesan RPC buatan kita sudah
/// berbahasa Indonesia; pesan bawaan Postgres, Storage, atau jaringan yang
/// berbahasa Inggris dan teknis diterjemahkan ke kalimat biasa.
String friendlyError(Object error) {
  // Kesalahan program (salah tipe, salah indeks, dll.) bukan salah pengguna;
  // pesannya teknis dan berbahasa Inggris, jadi tidak ditampilkan mentah.
  if (isProgramError(error)) return programErrorMessage;
  if (error is PostgrestException) return _postgres(error);
  if (error is AuthException) {
    final m = error.message.toLowerCase();
    if (m.contains('expired') || m.contains('jwt')) return 'Sesi masuk habis. Tutup lalu buka lagi app-nya.';
    return 'Gagal masuk: ${error.message}';
  }
  if (error is FunctionException) {
    final details = error.details;
    if (details is Map && details['error'] != null) return details['error'].toString();
    return 'Server sedang menolak permintaan. Coba lagi beberapa saat lagi.';
  }
  if (error is StorageException) {
    final code = error.statusCode ?? '';
    if (code == '413' || error.message.toLowerCase().contains('size')) return 'Berkas terlalu besar (maksimal 20 MB).';
    if (code == '403' || code == '401') return 'Kamu tidak punya izin mengubah berkas di proyek ini.';
    if (code == '404') return 'Berkas tidak ditemukan di server. Mungkin sudah dihapus.';
    return 'Berkas gagal diproses. Coba lagi saat koneksi stabil.';
  }
  if (error is SocketException || error is TimeoutException || error is HttpException) {
    return 'Tidak ada koneksi. Aksi ini butuh internet.';
  }
  final text = error.toString();
  if (text.contains('SocketException') || text.contains('ClientException') || text.contains('Failed host lookup')) {
    return 'Tidak ada koneksi. Aksi ini butuh internet.';
  }
  final clean = text.replaceFirst('Exception: ', '').replaceFirst('Bad state: ', '').trim();
  // Pesan teknis (nama kelas, kode, jejak) tidak ditampilkan mentah.
  if (RegExp(r'[A-Z][a-zA-Z]+(Exception|Error)\b|\bcode\b|\bnull\b|at line|\{|=>|is not a subtype|type \x27').hasMatch(clean)) {
    return 'Terjadi kesalahan. Coba lagi, dan kalau terus terjadi laporkan lewat Profil & pengaturan.';
  }
  return clean;
}

String _postgres(PostgrestException e) {
  final m = e.message;
  final lower = m.toLowerCase();
  if (e.code == '42501' || lower.contains('row-level security') || lower.contains('permission denied')) {
    return 'Kamu tidak punya izin untuk mengubah data ini.';
  }
  if (lower.contains('violates check constraint')) return 'Isian terlalu panjang atau tidak valid.';
  if (lower.contains('duplicate key')) return 'Data ini sudah ada.';
  if (lower.contains('violates foreign key')) return 'Data yang dirujuk sudah tidak ada. Tarik ke bawah untuk memuat ulang.';
  if (lower.contains('jwt')) return 'Sesi masuk habis. Tutup lalu buka lagi app-nya.';
  // Pesan dari fungsi database kita sudah berbahasa Indonesia.
  return m;
}

/// Pesan untuk kesalahan program. Detail teknisnya ikut di Laporkan masalah.
const programErrorMessage =
    'Ada bagian app yang salah membaca data. Laporkan lewat Profil & pengaturan > Laporkan masalah supaya cepat diperbaiki.';

/// Kesalahan dari kode app sendiri, bukan dari jaringan, server, atau isian
/// pengguna. StateError dan ArgumentError sengaja tidak masuk karena app memakai
/// keduanya untuk pesan berbahasa Indonesia (kecuali RangeError).
bool isProgramError(Object error) =>
    error is TypeError ||
    error is NoSuchMethodError ||
    error is RangeError ||
    error is ConcurrentModificationError ||
    error is UnimplementedError ||
    error is AssertionError;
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
        cardTitle: r['card_title'] as String? ?? 'Proyek',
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

### `lib/data/repositories.dart`
```dart
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../domain/guidebook_import.dart';
import '../domain/labels.dart';
import '../domain/report.dart';
import '../domain/schedule.dart';
import '../domain/templates.dart';
import '../domain/text_clean.dart';
import 'backend.dart';

part 'repo_extra.dart';

/// Semua akses data lewat file ini, bukan langsung dari layar.
/// Kalau nanti cara sinkron berubah, cukup file ini yang disesuaikan.
///
/// Dua jenis aksi:
///  * Lewat database lokal (db.*): jalan offline, otomatis terkirim saat online.
///  * Lewat Supabase langsung (supabase.*): wajib online, mis. membuat tim,
///    bergabung, keluar, dan membuat undangan. Error-nya ditampilkan ke pengguna.

typedef Rows = List<Map<String, dynamic>>;

Stream<Rows> _watch(String sql, [List<Object?> params = const []]) => db
    .watch(sql, parameters: params)
    .map((rows) => rows.map((r) => Map<String, dynamic>.of(r)).toList());

/// Ringkasan card untuk daftar: peranku, progres tugas, dan tahap berikutnya.
/// ?1 = id pengguna. Kondisi tambahan di [where] boleh memakai ?2.
String _cardSummarySql(String where) => '''
  SELECT c.id, c.team_id, c.title, c.kind, c.status, c.result, c.result_rank, c.archived_at, c.updated_at,
         t.name AS team_name,
         CASE WHEN EXISTS (SELECT 1 FROM team_members m
                           WHERE m.team_id = c.team_id AND m.user_id = ?1 AND m.status = 'aktif') THEN 'anggota'
              ELSE (SELECT a.role FROM card_access a WHERE a.card_id = c.id AND a.user_id = ?1)
         END AS my_role,
         (SELECT COUNT(*) FROM tasks x WHERE x.card_id = c.id AND x.deleted_at IS NULL) AS task_total,
         (SELECT COUNT(*) FROM tasks x
           WHERE x.card_id = c.id AND x.deleted_at IS NULL AND x.done_at IS NOT NULL) AS task_done,
         (SELECT s.title FROM card_stages s WHERE s.card_id = c.id AND s.outcome IS NULL
           ORDER BY s.position, s.due_at LIMIT 1) AS next_stage,
         (SELECT s.due_at FROM card_stages s WHERE s.card_id = c.id AND s.outcome IS NULL
           ORDER BY s.position, s.due_at LIMIT 1) AS next_due,
         EXISTS (SELECT 1 FROM card_pins p WHERE p.card_id = c.id AND p.user_id = ?1) AS pinned,
         EXISTS (SELECT 1 FROM team_members m WHERE m.team_id = c.team_id AND m.user_id = ?1
                   AND m.status = 'aktif' AND m.role = 'ketua') AS i_lead
  FROM cards c
  LEFT JOIN teams t ON t.id = c.team_id
  WHERE c.deleted_at IS NULL AND ($where)
  ORDER BY c.archived_at IS NOT NULL, c.updated_at DESC
''';

String _requireUser() {
  final id = currentUserId;
  if (id == null) throw StateError('Belum login');
  return id;
}

// ---------------------------------------------------------------------------
// Tim
// ---------------------------------------------------------------------------

class TeamRepository {
  Stream<Rows> watchMyTeams() => _watch('''
    SELECT t.id, t.name, t.join_code, t.logo_data, m.role
    FROM teams t
    JOIN team_members m ON m.team_id = t.id
    WHERE m.user_id = ? AND m.status = 'aktif'
    ORDER BY t.name COLLATE NOCASE
  ''', [currentUserId]);

  /// Tim milikku beserta jumlah lomba aktif, prestasi, dan nama anggota.
  Stream<Rows> watchMyTeamsSummary() => _watch('''
    SELECT t.id, t.name, t.join_code, t.logo_data, m.role,
           (SELECT COUNT(*) FROM cards c
             WHERE c.team_id = t.id AND c.deleted_at IS NULL AND c.archived_at IS NULL
               AND c.status != 'selesai') AS active_cards,
           (SELECT COUNT(*) FROM cards c
             WHERE c.team_id = t.id AND c.deleted_at IS NULL AND c.result IN ('juara', 'finalis')) AS achievements,
           (SELECT group_concat(COALESCE(p.display_name, '?'), '|')
              FROM team_members x LEFT JOIN profiles p ON p.id = x.user_id
             WHERE x.team_id = t.id AND x.status = 'aktif') AS member_names
    FROM teams t
    JOIN team_members m ON m.team_id = t.id
    WHERE m.user_id = ? AND m.status = 'aktif'
    ORDER BY t.name COLLATE NOCASE
  ''', [currentUserId]);

  Stream<Rows> watchTeam(String teamId) => _watch(
      'SELECT id, name, join_code FROM teams WHERE id = ?', [teamId]);

  Stream<Rows> watchMembers(String teamId) => _watch('''
    SELECT m.user_id, m.role, m.status, p.display_name
    FROM team_members m
    LEFT JOIN profiles p ON p.id = m.user_id
    WHERE m.team_id = ?
    ORDER BY m.status, m.role DESC, p.display_name COLLATE NOCASE
  ''', [teamId]);

  Stream<String?> watchMyRole(String teamId) => _watch(
        "SELECT role FROM team_members WHERE team_id = ? AND user_id = ? AND status = 'aktif'",
        [teamId, currentUserId],
      ).map((rows) => rows.isEmpty ? null : rows.first['role'] as String?);

  // --- wajib online ---

  Future<String> createTeam(String name) async =>
      await supabase.rpc('create_team', params: {'p_name': name.trim()}) as String;

  Future<String> joinByCode(String code) async =>
      await supabase.rpc('join_team_by_code', params: {'p_code': normalizeJoinCode(code)}) as String;

  Future<void> acceptInvite(String token) =>
      supabase.rpc('accept_invite', params: {'p_token': normalizeToken(token)});

  /// Satu kolom untuk kode tim (6 karakter) maupun token undangan (panjang),
  /// jadi pengguna tidak perlu tahu bedanya. Mengembalikan id tim jika
  /// bergabung lewat kode; null jika lewat token (data muncul setelah sinkron).
  Future<String?> joinWithCodeOrToken(String input) async {
    final token = normalizeToken(input);
    if (token.length > 12) {
      await acceptInvite(token);
      return null;
    }
    return joinByCode(input);
  }

  Future<void> leaveTeam(String teamId) =>
      supabase.rpc('leave_team', params: {'p_team_id': teamId});

  Future<void> removeMember(String teamId, String userId) => supabase
      .rpc('remove_member', params: {'p_team_id': teamId, 'p_user_id': userId});

  Future<void> setMemberRole(String teamId, String userId, String role) =>
      supabase.rpc('set_member_role',
          params: {'p_team_id': teamId, 'p_user_id': userId, 'p_role': role});

  Future<String> regenerateJoinCode(String teamId) async =>
      await supabase.rpc('regenerate_join_code', params: {'p_team_id': teamId}) as String;

  /// Membubarkan tim beserta seluruh isinya. Hanya ketua; [confirmName] harus
  /// sama dengan nama tim (dicek juga di server).
  Future<void> disband(String teamId, String confirmName) =>
      supabase.rpc('disband_team', params: {'p_team_id': teamId, 'p_confirm': confirmName.trim()});

  /// Ganti nama tim (ketua). Lewat database lokal, jadi jalan offline.
  Future<void> rename(String teamId, String name) =>
      db.execute('UPDATE teams SET name = ?, updated_at = ? WHERE id = ?', [name.trim(), nowIso(), teamId]);
}

// ---------------------------------------------------------------------------
// Card lomba
// ---------------------------------------------------------------------------

class CardRepository {
  /// Semua card yang ada di HP ini (tim sendiri + card tempat aku tamu/pembimbing).
  Stream<Rows> watchAllCards() => _watch(_cardSummarySql('1 = 1'), [currentUserId]);

  Stream<Rows> watchTeamCards(String teamId) =>
      _watch(_cardSummarySql('c.team_id = ?2'), [currentUserId, teamId]);

  Stream<Map<String, dynamic>?> watchCard(String cardId) => _watch('''
    SELECT c.*, t.name AS team_name, t.logo_data AS team_logo,
           EXISTS (SELECT 1 FROM card_pins p WHERE p.card_id = c.id AND p.user_id = ?) AS pinned
    FROM cards c
    LEFT JOIN teams t ON t.id = c.team_id
    WHERE c.id = ?
  ''', [currentUserId, cardId]).map((rows) => rows.isEmpty ? null : rows.first);

  /// Membuat card beserta kategori, tahapan, persyaratan, dan berkas dari
  /// template jenis lomba. Satu transaksi lokal: semua tersimpan sekaligus,
  /// lalu dikirim berurutan saat online.
  /// Lomba baru dari template bawaan jenisnya, atau dari template tim [custom].
  Future<String> createCard({
    required String teamId,
    required String title,
    required String kind,
    TeamTemplateData? custom,
  }) async {
    final userId = _requireUser();
    final now = nowIso();
    final template = custom?.structure ?? templateFor(kind);
    return db.writeTransaction((tx) async {
      Future<String> newId() async => (await tx.get('SELECT uuid() AS id'))['id'] as String;

      final cardId = await newId();
      await tx.execute('''
        INSERT INTO cards (id, team_id, title, kind, status, created_by, updated_by, created_at, updated_at)
        VALUES (?, ?, ?, ?, 'diincar', ?, ?, ?, ?)
      ''', [cardId, teamId, title.trim(), kind, userId, userId, now, now]);

      final categoryIds = <String, String>{};
      for (var i = 0; i < template.categories.length; i++) {
        final categoryId = await newId();
        categoryIds[template.categories[i]] = categoryId;
        await tx.execute('''
          INSERT INTO task_categories (id, card_id, team_id, name, position, created_at, updated_at)
          VALUES (?, ?, ?, ?, ?, ?, ?)
        ''', [categoryId, cardId, teamId, template.categories[i], i, now, now]);
      }

      for (var i = 0; i < template.stages.length; i++) {
        await tx.execute('''
          INSERT INTO card_stages (id, card_id, team_id, title, position, created_at, updated_at)
          VALUES (uuid(), ?, ?, ?, ?, ?, ?)
        ''', [cardId, teamId, template.stages[i], i, now, now]);
      }

      for (final task in template.tasks) {
        await tx.execute('''
          INSERT INTO tasks (id, card_id, team_id, category_id, title, requires_attachment,
                             created_by, updated_by, created_at, updated_at)
          VALUES (uuid(), ?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''', [
          cardId, teamId, categoryIds[task.category], task.title, task.attachment ? 1 : 0,
          userId, userId, now, now,
        ]);
      }

      if (custom != null && custom.fields.isNotEmpty) {
        final columns = custom.fields.keys.map((k) => '$k = ?').join(', ');
        await tx.execute('UPDATE cards SET $columns WHERE id = ?', [...custom.fields.values, cardId]);
      }

      // Folder berkas awal (atau struktur folder template tim); bisa diganti
      // nama, ditambah, atau dihapus.
      final paths = (custom?.structure.folders.isNotEmpty ?? false) ? custom!.structure.folders : defaultFolders;
      final folderIds = <String, String>{};
      for (var i = 0; i < paths.length; i++) {
        final parts = paths[i].split('/').map((x) => x.trim()).where((x) => x.isNotEmpty).toList();
        if (parts.isEmpty || parts.length > 12) continue;
        String? parent;
        for (var depth = 0; depth < parts.length; depth++) {
          final key = parts.sublist(0, depth + 1).join('/');
          var id = folderIds[key];
          if (id == null) {
            id = await newId();
            folderIds[key] = id;
            await tx.execute('''
              INSERT INTO file_folders (id, card_id, team_id, parent_id, name, position, created_by, created_at, updated_at)
              VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
            ''', [id, cardId, teamId, parent, parts[depth], i, userId, now, now]);
          }
          parent = id;
        }
      }
      return cardId;
    });
  }

  Future<void> updateFields(String cardId, Map<String, Object?> fields) async {
    if (fields.isEmpty) return;
    final columns = fields.keys.map((k) => '$k = ?').join(', ');
    await db.execute(
      'UPDATE cards SET $columns, updated_by = ?, updated_at = ? WHERE id = ?',
      [...fields.values, currentUserId, nowIso(), cardId],
    );
  }

  /// Status "selesai" wajib disertai hasil (aturan yang sama ada di server).
  Future<void> setStatus(String cardId, String status, {String? result, int? rank}) async {
    if (status == 'selesai' && result == null) {
      throw ArgumentError('Proyek yang selesai wajib punya hasil');
    }
    await updateFields(cardId, {
      'status': status,
      'result': status == 'selesai' ? result : null,
      'result_rank': status == 'selesai' && result == 'juara' ? rank : null,
    });
  }

  /// Peranku di card ini: 'anggota' (anggota aktif tim), 'tamu', 'pembimbing', atau null.
  Stream<String?> watchMyRole(String cardId, String teamId) => _watch('''
    SELECT CASE
      WHEN EXISTS (SELECT 1 FROM team_members
                   WHERE team_id = ? AND user_id = ? AND status = 'aktif') THEN 'anggota'
      ELSE (SELECT role FROM card_access WHERE card_id = ? AND user_id = ?)
    END AS role
  ''', [teamId, currentUserId, cardId, currentUserId])
      .map((rows) => rows.isEmpty ? null : rows.first['role'] as String?);

  /// Pembimbing dan tamu card ini.
  Stream<Rows> watchCardPeople(String cardId) => _watch('''
    SELECT a.id, a.user_id, a.role, p.display_name
    FROM card_access a
    LEFT JOIN profiles p ON p.id = a.user_id
    WHERE a.card_id = ?
    ORDER BY a.role, p.display_name COLLATE NOCASE
  ''', [cardId]);

  /// Mencabut akses pembimbing/tamu (tugas tamu yang belum selesai dilepas oleh server).
  Future<void> removeCardAccess(String accessId) =>
      db.execute('DELETE FROM card_access WHERE id = ?', [accessId]);

  /// Undangan pribadi sekali pakai untuk satu card (wajib online).
  /// kind: 'pembimbing' atau 'tamu'. Mengembalikan token untuk dibagikan.
  Future<String> createCardInvite({
    required String teamId,
    required String cardId,
    required String kind,
  }) async {
    final row = await supabase
        .from('invites')
        .insert({'team_id': teamId, 'card_id': cardId, 'kind': kind})
        .select('token')
        .single();
    return row['token'] as String;
  }

  Future<void> setArchived(String cardId, bool archived) =>
      updateFields(cardId, {'archived_at': archived ? nowIso() : null});

  Future<void> rename(String cardId, String title) => updateFields(cardId, {'title': title.trim()});

  /// Apakah lomba ini punya pembimbing (untuk tombol "Minta review").
  Future<bool> hasAdvisor(String cardId) async =>
      (await db.getOptional(
        "SELECT 1 AS x FROM card_access WHERE card_id = ? AND role = 'pembimbing' LIMIT 1",
        [cardId],
      )) !=
      null;

  /// Pindah ke tempat sampah (khusus ketua; server memeriksa hal yang sama).
  /// Dihapus permanen otomatis setelah 30 hari.
  Future<void> moveToTrash(String cardId) => updateFields(cardId, {'deleted_at': nowIso()});

  Future<void> restoreFromTrash(String cardId) => updateFields(cardId, {'deleted_at': null});

  /// Hapus permanen (khusus ketua, hanya dari tempat sampah). Berkas unggahan
  /// dihapus dari Storage lebih dulu, jadi butuh internet.
  Future<void> deletePermanently(String cardId) async {
    final rows = await db.getAll(
      "SELECT storage_path FROM files WHERE card_id = ? AND kind = 'upload' AND storage_path IS NOT NULL",
      [cardId],
    );
    final paths = [for (final r in rows) r['storage_path'] as String];
    if (paths.isNotEmpty) await supabase.storage.from(fileBucket).remove(paths);
    await offlineFiles.removeForCard(cardId);
    await db.execute('DELETE FROM cards WHERE id = ?', [cardId]);
  }

  /// Lomba di tempat sampah milik satu tim.
  Stream<Rows> watchTrash(String teamId) => _watch('''
    SELECT id, title, kind, deleted_at FROM cards
    WHERE team_id = ? AND deleted_at IS NOT NULL
    ORDER BY deleted_at DESC
  ''', [teamId]);

  Future<void> setPinned(String cardId, String teamId, bool pinned) async {
    final userId = _requireUser();
    if (pinned) {
      await db.execute('''
        INSERT INTO card_pins (id, user_id, card_id, team_id, created_at)
        SELECT uuid(), ?, ?, ?, ?
        WHERE NOT EXISTS (SELECT 1 FROM card_pins WHERE user_id = ? AND card_id = ?)
      ''', [userId, cardId, teamId, nowIso(), userId, cardId]);
    } else {
      await db.execute(
          'DELETE FROM card_pins WHERE user_id = ? AND card_id = ?', [userId, cardId]);
    }
  }
}

// ---------------------------------------------------------------------------
// Tahapan, kategori, dan to-do
// ---------------------------------------------------------------------------

class TaskRepository {
  Stream<Rows> watchStages(String cardId) => _watch('''
    SELECT * FROM card_stages WHERE card_id = ?
    ORDER BY position, due_at
  ''', [cardId]);

  Stream<Rows> watchCategories(String cardId) => _watch(
      'SELECT id, name, position FROM task_categories WHERE card_id = ? ORDER BY position',
      [cardId]);

  Stream<Rows> watchTasks(String cardId) => _watch('''
    SELECT t.*, p.display_name AS assignee_name, s.title AS stage_title, s.due_at AS stage_due
    FROM tasks t
    LEFT JOIN profiles p ON p.id = t.assignee_id
    LEFT JOIN card_stages s ON s.id = t.stage_id
    WHERE t.card_id = ? AND t.deleted_at IS NULL
    ORDER BY t.done_at IS NOT NULL, t.due_at IS NULL, t.due_at, t.created_at
  ''', [cardId]);

  /// Orang yang bisa ditugaskan di card ini: anggota aktif tim + tamu card.
  /// Orang yang bisa ditugaskan, dengan jumlah tugas aktifnya (beban kerja).
  Stream<Rows> watchAssignable(String cardId, String teamId) => _watch('''
    SELECT m.user_id, p.display_name, 'anggota' AS kind, $_openTasks AS open_tasks
    FROM team_members m
    LEFT JOIN profiles p ON p.id = m.user_id
    WHERE m.team_id = ? AND m.status = 'aktif'
    UNION
    SELECT a.user_id, p.display_name, 'tamu' AS kind, $_openTasksGuest AS open_tasks
    FROM card_access a
    LEFT JOIN profiles p ON p.id = a.user_id
    WHERE a.card_id = ? AND a.role = 'tamu'
    ORDER BY display_name COLLATE NOCASE
  ''', [teamId, cardId]);

  static const _openTasks = '''(SELECT COUNT(*) FROM tasks t JOIN cards c ON c.id = t.card_id
      WHERE t.assignee_id = m.user_id AND t.done_at IS NULL AND t.deleted_at IS NULL
        AND c.deleted_at IS NULL AND c.archived_at IS NULL AND c.status != 'selesai')''';
  static const _openTasksGuest = '''(SELECT COUNT(*) FROM tasks t JOIN cards c ON c.id = t.card_id
      WHERE t.assignee_id = a.user_id AND t.done_at IS NULL AND t.deleted_at IS NULL
        AND c.deleted_at IS NULL AND c.archived_at IS NULL AND c.status != 'selesai')''';

  Future<void> softDelete(String taskId) => db.execute(
      'UPDATE tasks SET deleted_at = ?, updated_by = ?, updated_at = ? WHERE id = ?',
      [nowIso(), currentUserId, nowIso(), taskId]);

  /// Membatalkan hapus (tombol "Batal" di snackbar).
  Future<void> restore(String taskId) => db.execute(
      'UPDATE tasks SET deleted_at = NULL, updated_by = ?, updated_at = ? WHERE id = ?',
      [currentUserId, nowIso(), taskId]);

  Future<void> setDue(String taskId, DateTime? dueAt) => db.execute(
      'UPDATE tasks SET due_at = ?, updated_by = ?, updated_at = ? WHERE id = ?',
      [dueAt?.toUtc().toIso8601String(), currentUserId, nowIso(), taskId]);

  Future<void> setStageDue(String stageId, DateTime? dueAt) => db.execute(
      'UPDATE card_stages SET due_at = ?, updated_at = ? WHERE id = ?',
      [dueAt?.toUtc().toIso8601String(), nowIso(), stageId]);

  /// Jadwal tahap: [start] null = satu tanggal saja.
  Future<void> setStageSchedule(String stageId, DateTime? start, DateTime? dueAt) => db.execute(
      'UPDATE card_stages SET starts_at = ?, due_at = ?, updated_at = ? WHERE id = ?',
      [start?.toUtc().toIso8601String(), dueAt?.toUtc().toIso8601String(), nowIso(), stageId]);

  Future<void> addStage({
    required String cardId,
    required String teamId,
    required String title,
    DateTime? dueAt,
    DateTime? startsAt,
  }) async {
    final now = nowIso();
    await db.execute('''
      INSERT INTO card_stages (id, card_id, team_id, title, starts_at, due_at, position, created_at, updated_at)
      VALUES (uuid(), ?, ?, ?, ?, ?,
              (SELECT COALESCE(MAX(position), -1) + 1 FROM card_stages WHERE card_id = ?), ?, ?)
    ''', [cardId, teamId, title.trim(), startsAt?.toUtc().toIso8601String(), dueAt?.toUtc().toIso8601String(), cardId, now, now]);
  }

  Future<void> setStageGoal(String stageId, String? goal) => db.execute(
      'UPDATE card_stages SET goal = ?, updated_at = ? WHERE id = ?',
      [goal == null || goal.trim().isEmpty ? null : goal.trim(), nowIso(), stageId]);

  Future<void> setStageCriteria(String stageId, List<CriteriaRow> rows) => db.execute(
      'UPDATE card_stages SET criteria_table = ?, updated_at = ? WHERE id = ?', [encodeCriteria(rows), nowIso(), stageId]);

  /// Tahap aktif pilihan manual; null = kembali otomatis dari tanggal.
  Future<void> setCurrentStage(String cardId, String? stageId) => db.execute(
      'UPDATE cards SET current_stage_id = ?, updated_at = ? WHERE id = ?', [stageId, nowIso(), cardId]);

  Future<void> setStageOutcome(String stageId, String? outcome) => db.execute(
      'UPDATE card_stages SET outcome = ?, updated_at = ? WHERE id = ?',
      [outcome, nowIso(), stageId]);

  Future<void> addTask({
    required String cardId,
    required String teamId,
    required String title,
    String? categoryId,
    String? stageId,
    String? assigneeId,
    DateTime? dueAt,
    DateTime? startsAt,
    String? description,
  }) async {
    final userId = _requireUser();
    final now = nowIso();
    final text = title.trim();
    await db.execute('''
      INSERT INTO tasks (id, card_id, team_id, category_id, stage_id, title, description, assignee_id, starts_at, due_at,
                         requires_attachment, created_by, updated_by, created_at, updated_at)
      VALUES (uuid(), ?, ?, ?, ?, ?, ?, ?, ?, ?, 0, ?, ?, ?, ?)
    ''', [
      cardId, teamId, categoryId, stageId, text.length > 200 ? text.substring(0, 200) : text,
      description == null || description.trim().isEmpty ? null : description.trim(), assigneeId,
      startsAt?.toUtc().toIso8601String(), dueAt?.toUtc().toIso8601String(), userId, userId, now, now,
    ]);
  }

  Future<void> renameTask(String taskId, String title) => db.execute(
      'UPDATE tasks SET title = ?, updated_by = ?, updated_at = ? WHERE id = ?',
      [title.trim(), currentUserId, nowIso(), taskId]);

  Future<void> setCategory(String taskId, String? categoryId) => db.execute(
      'UPDATE tasks SET category_id = ?, updated_by = ?, updated_at = ? WHERE id = ?',
      [categoryId, currentUserId, nowIso(), taskId]);

  /// Minta (atau batalkan) review pembimbing untuk satu tugas.
  Future<void> setReviewRequested(String taskId, bool requested) => db.execute(
      'UPDATE tasks SET review_requested_at = ?, review_requested_by = ?, updated_by = ?, updated_at = ? WHERE id = ?',
      [requested ? nowIso() : null, requested ? currentUserId : null, currentUserId, nowIso(), taskId]);

  Future<void> renameStage(String stageId, String title) => db.execute(
      'UPDATE card_stages SET title = ?, updated_at = ? WHERE id = ?', [title.trim(), nowIso(), stageId]);

  /// Menghapus tahap. Tugas yang terhubung tetap ada, hanya lepas dari tahap itu.
  Future<void> deleteStage(String stageId) => db.writeTransaction((tx) async {
        await tx.execute('UPDATE tasks SET stage_id = NULL, updated_at = ? WHERE stage_id = ?', [nowIso(), stageId]);
        await tx.execute('DELETE FROM card_stages WHERE id = ?', [stageId]);
      });

  /// Menukar urutan tahap dengan tetangganya (delta -1 = naik, +1 = turun).
  Future<void> moveStage(String cardId, String stageId, int delta) =>
      _move('card_stages', cardId, stageId, delta);

  Future<void> addCategory({required String cardId, required String teamId, required String name}) {
    final now = nowIso();
    return db.execute('''
      INSERT INTO task_categories (id, card_id, team_id, name, position, created_at, updated_at)
      VALUES (uuid(), ?, ?, ?,
              (SELECT COALESCE(MAX(position), -1) + 1 FROM task_categories WHERE card_id = ?), ?, ?)
    ''', [cardId, teamId, name.trim(), cardId, now, now]);
  }

  Future<void> renameCategory(String categoryId, String name) => db.execute(
      'UPDATE task_categories SET name = ?, updated_at = ? WHERE id = ?', [name.trim(), nowIso(), categoryId]);

  /// Menghapus kategori. Tugasnya tetap ada, pindah ke "Tanpa kategori".
  Future<void> deleteCategory(String categoryId) => db.writeTransaction((tx) async {
        await tx.execute(
            'UPDATE tasks SET category_id = NULL, updated_at = ? WHERE category_id = ?', [nowIso(), categoryId]);
        await tx.execute('DELETE FROM task_categories WHERE id = ?', [categoryId]);
      });

  Future<void> moveCategory(String cardId, String categoryId, int delta) =>
      _move('task_categories', cardId, categoryId, delta);

  /// Urutan dirapikan ulang (0, 1, 2, ...) lalu baris ditukar dengan tetangganya.
  Future<void> _move(String table, String cardId, String id, int delta) => db.writeTransaction((tx) async {
        final rows = await tx.getAll('SELECT id FROM $table WHERE card_id = ? ORDER BY position, created_at', [cardId]);
        final ids = [for (final r in rows) r['id'] as String];
        final from = ids.indexOf(id);
        final to = from + delta;
        if (from < 0 || to < 0 || to >= ids.length) return;
        ids
          ..removeAt(from)
          ..insert(to, id);
        final now = nowIso();
        for (var i = 0; i < ids.length; i++) {
          await tx.execute('UPDATE $table SET position = ?, updated_at = ? WHERE id = ? AND position IS NOT ?',
              [i, now, ids[i], i]);
        }
      });

  /// Tugas yang dimintakan review di satu lomba, beserta masukan terbaru
  /// pembimbing yang ditulis setelah permintaan (jika sudah ada).
  Stream<Rows> watchReviews(String cardId) => _watch('''
    SELECT t.id, t.title, t.review_requested_at, rp.display_name AS requester_name,
           (SELECT n.body FROM notes n
             WHERE n.task_id = t.id AND n.kind = 'masukan' AND n.deleted_at IS NULL
               AND julianday(n.created_at) >= julianday(t.review_requested_at)
             ORDER BY n.created_at DESC LIMIT 1) AS feedback,
           (SELECT ap.display_name FROM notes n LEFT JOIN profiles ap ON ap.id = n.author_id
             WHERE n.task_id = t.id AND n.kind = 'masukan' AND n.deleted_at IS NULL
               AND julianday(n.created_at) >= julianday(t.review_requested_at)
             ORDER BY n.created_at DESC LIMIT 1) AS reviewer_name
    FROM tasks t
    LEFT JOIN profiles rp ON rp.id = t.review_requested_by
    WHERE t.card_id = ? AND t.deleted_at IS NULL AND t.review_requested_at IS NOT NULL
    ORDER BY feedback IS NOT NULL, t.review_requested_at DESC
  ''', [cardId]);

  Future<void> setDone(String taskId, bool done) => db.execute(
      'UPDATE tasks SET done_at = ?, done_by = ?, updated_by = ?, updated_at = ? WHERE id = ?',
      [done ? nowIso() : null, done ? currentUserId : null, currentUserId, nowIso(), taskId]);

  Future<void> assign(String taskId, String? userId) => db.execute(
      'UPDATE tasks SET assignee_id = ?, updated_by = ?, updated_at = ? WHERE id = ?',
      [userId, currentUserId, nowIso(), taskId]);
}

// ---------------------------------------------------------------------------
// Catatan dan keputusan (selalu menambah, tidak diedit)
// ---------------------------------------------------------------------------

class NoteRepository {
  Stream<Rows> watchNotes(String cardId) => _watch('''
    SELECT n.*, p.display_name AS author_name
    FROM notes n
    LEFT JOIN profiles p ON p.id = n.author_id
    WHERE n.card_id = ? AND n.deleted_at IS NULL
    ORDER BY n.pinned_at IS NULL, n.pinned_at DESC, n.created_at DESC
  ''', [cardId]);

  Future<void> addNote({
    required String cardId,
    required String teamId,
    required String kind,
    required String body,
    String? taskId,
    List<String> mentions = const [],
  }) async {
    final userId = _requireUser();
    final now = nowIso();
    await db.execute('''
      INSERT INTO notes (id, card_id, team_id, task_id, kind, body, mentions, author_id, created_at, updated_at)
      VALUES (uuid(), ?, ?, ?, ?, ?, ?, ?, ?, ?)
    ''', [cardId, teamId, taskId, kind, body.trim(), mentions.isEmpty ? null : jsonEncode(mentions), userId, now, now]);
  }

  Future<void> setPinned(String noteId, bool pinned) => db.execute(
      'UPDATE notes SET pinned_at = ?, updated_at = ? WHERE id = ?',
      [pinned ? nowIso() : null, nowIso(), noteId]);

  Future<void> softDelete(String noteId) => db.execute(
      'UPDATE notes SET deleted_at = ?, updated_at = ? WHERE id = ?', [nowIso(), nowIso(), noteId]);

  /// Membatalkan hapus (penulis atau ketua; aturan yang sama ada di server).
  Future<void> restore(String noteId) => db.execute(
      'UPDATE notes SET deleted_at = NULL, updated_at = ? WHERE id = ?', [nowIso(), noteId]);
}

// ---------------------------------------------------------------------------
// Berkas: link atau unggahan ke Supabase Storage, bisa disimpan offline
// ---------------------------------------------------------------------------

/// Bucket privat di Supabase Storage (lihat migration storage).
const fileBucket = 'card-files';

/// Batas ukuran unggahan, sama dengan batas bucket di server.
const maxUploadBytes = 20 * 1024 * 1024;

class FileRepository {
  Stream<Rows> watchFiles(String cardId) => _watch('''
    SELECT f.*, o.local_path, p.display_name AS uploader_name
    FROM files f
    LEFT JOIN offline_files o ON o.id = f.id
    LEFT JOIN profiles p ON p.id = f.uploaded_by
    WHERE f.card_id = ? AND f.deleted_at IS NULL
    ORDER BY f.category, f.created_at DESC
  ''', [cardId]);

  /// Menautkan link (mis. Google Drive). Jika ditautkan ke persyaratan,
  /// to-do itu ikut selesai (server melakukan hal yang sama lewat trigger).
  Future<void> attachLink({
    required String cardId,
    required String teamId,
    required String title,
    required String url,
    String category = 'lampiran',
    String? taskId,
    String? folderId,
  }) async {
    final userId = _requireUser();
    final now = nowIso();
    url = normalizeUrl(url);
    await db.writeTransaction((tx) async {
      await tx.execute('''
        INSERT INTO files (id, card_id, team_id, task_id, category, folder_id, title, kind, url, uploaded_by,
                           created_at, updated_at)
        VALUES (uuid(), ?, ?, ?, ?, ?, ?, 'link', ?, ?, ?, ?)
      ''', [cardId, teamId, taskId, category, folderId, title.trim(), url.trim(), userId, now, now]);
      await _completeRequirement(tx, taskId, userId, now);
    });
  }

  /// Mengunggah file ke Storage (wajib online), lalu mencatatnya di lomba.
  /// Jalur: `<team_id>/<card_id>/<id>-<nama>`, sesuai aturan bucket.
  Future<void> upload({
    required String cardId,
    required String teamId,
    required String title,
    required String fileName,
    required Uint8List bytes,
    String? mimeType,
    String category = 'lampiran',
    String? taskId,
    String? folderId,
    String? thumbData,
  }) async {
    if (bytes.length > maxUploadBytes) {
      throw StateError('File lebih dari 20 MB. Simpan di Google Drive lalu tempel link-nya.');
    }
    final userId = _requireUser();
    final id = (await db.get('SELECT uuid() AS id'))['id'] as String;
    final path = '$teamId/$cardId/$id-${_safeName(fileName)}';
    await supabase.storage.from(fileBucket).uploadBinary(
          path,
          bytes,
          fileOptions: FileOptions(contentType: mimeType, upsert: false),
        );
    final now = nowIso();
    await db.writeTransaction((tx) async {
      await tx.execute('''
        INSERT INTO files (id, card_id, team_id, task_id, category, folder_id, title, kind, storage_path, size_bytes,
                           mime_type, thumb_data, uploaded_by, created_at, updated_at)
        VALUES (?, ?, ?, ?, ?, ?, ?, 'upload', ?, ?, ?, ?, ?, ?, ?)
      ''', [id, cardId, teamId, taskId, category, folderId, title.trim(), path, bytes.length, mimeType, thumbData, userId, now, now]);
      await _completeRequirement(tx, taskId, userId, now);
    });
  }

  Future<void> _completeRequirement(dynamic tx, String? taskId, String userId, String now) async {
    if (taskId == null) return;
    await tx.execute('''
      UPDATE tasks SET done_at = ?, done_by = ?, updated_at = ?
      WHERE id = ? AND requires_attachment = 1 AND done_at IS NULL
    ''', [now, userId, now, taskId]);
  }

  /// Isi berkas unggahan, untuk pratinjau di dalam app.
  Future<Uint8List> download(String storagePath) => supabase.storage.from(fileBucket).download(storagePath);

  Future<void> rename(String fileId, String title) => db.execute(
      'UPDATE files SET title = ?, updated_at = ? WHERE id = ?', [title.trim(), nowIso(), fileId]);

  /// Link sementara (10 menit) untuk membuka berkas unggahan lewat browser.
  Future<String> signedUrl(String storagePath) =>
      supabase.storage.from(fileBucket).createSignedUrl(storagePath, 600);

  /// Menghapus berkas dari lomba. Berkas unggahan juga dihapus dari Storage
  /// bila sedang online (kalau gagal, cukup barisnya yang hilang dari app).
  Future<void> delete(Map<String, dynamic> file) async {
    final id = file['id'] as String;
    final path = file['storage_path'] as String?;
    if (file['kind'] == 'upload' && path != null) {
      try {
        await supabase.storage.from(fileBucket).remove([path]);
      } catch (_) {
        // Offline atau sudah terhapus: lanjutkan.
      }
    }
    await offlineFiles.remove(id);
    await db.execute('UPDATE files SET deleted_at = ?, updated_at = ? WHERE id = ?', [nowIso(), nowIso(), id]);
  }

  String _safeName(String name) {
    final cleaned = name.replaceAll(RegExp(r'[^A-Za-z0-9._-]+'), '_');
    final trimmed = cleaned.length > 80 ? cleaned.substring(cleaned.length - 80) : cleaned;
    return trimmed.isEmpty ? 'berkas' : trimmed;
  }
}

/// Salinan berkas di HP untuk dibuka tanpa sinyal. Dibersihkan saat lombanya
/// diarsipkan, dihapus, atau berkasnya dihapus.
class OfflineFiles {
  Future<Directory> _dir() async {
    final base = await getApplicationSupportDirectory();
    final dir = Directory(p.join(base.path, 'berkas'));
    if (!dir.existsSync()) await dir.create(recursive: true);
    return dir;
  }

  /// Mengunduh berkas unggahan ke HP (wajib online). Mengembalikan jalurnya.
  Future<String> save(Map<String, dynamic> file) async {
    final id = file['id'] as String;
    final storagePath = file['storage_path'] as String?;
    if (storagePath == null) throw StateError('Hanya berkas unggahan yang bisa disimpan offline.');
    final bytes = await supabase.storage.from(fileBucket).download(storagePath);
    final dir = await _dir();
    final name = storagePath.split('/').last;
    final target = File(p.join(dir.path, name));
    await target.writeAsBytes(bytes, flush: true);
    await db.execute('''
      INSERT OR REPLACE INTO offline_files (id, card_id, local_path, size_bytes, saved_at)
      VALUES (?, ?, ?, ?, ?)
    ''', [id, file['card_id'], target.path, bytes.length, nowIso()]);
    return target.path;
  }

  Future<void> remove(String fileId) async {
    final row = await db.getOptional('SELECT local_path FROM offline_files WHERE id = ?', [fileId]);
    final path = row?['local_path'] as String?;
    if (path != null) {
      final f = File(path);
      if (f.existsSync()) await f.delete();
    }
    await db.execute('DELETE FROM offline_files WHERE id = ?', [fileId]);
  }

  Future<void> removeForCard(String cardId) async {
    final rows = await db.getAll('SELECT id FROM offline_files WHERE card_id = ?', [cardId]);
    for (final r in rows) {
      await remove(r['id'] as String);
    }
  }

  /// Membersihkan salinan milik lomba yang diarsipkan/dihapus atau berkas yang
  /// sudah dihapus. Dipanggil saat app dibuka dan setelah lomba diarsipkan.
  Future<void> cleanUp() async {
    final rows = await db.getAll('''
      SELECT o.id FROM offline_files o
      LEFT JOIN files f ON f.id = o.id
      LEFT JOIN cards c ON c.id = o.card_id
      WHERE f.id IS NULL OR f.deleted_at IS NOT NULL OR c.id IS NULL
         OR c.archived_at IS NOT NULL OR c.deleted_at IS NOT NULL
    ''');
    for (final r in rows) {
      await remove(r['id'] as String);
    }
  }

  /// Menghapus semua salinan offline di HP ini (berkas aslinya tetap di server).
  Future<void> removeAll() async {
    final rows = await db.getAll('SELECT id FROM offline_files');
    for (final r in rows) {
      await remove(r['id'] as String);
    }
  }

  /// Total ukuran salinan offline (untuk layar Akun).
  Stream<int> watchTotalBytes() => _watch('SELECT COALESCE(SUM(size_bytes), 0) AS n FROM offline_files')
      .map((rows) => rows.isEmpty ? 0 : (rows.first['n'] as num? ?? 0).toInt());
}

// ---------------------------------------------------------------------------
// Ajakan ketemu: polling waktu per lomba (khusus anggota tim)
// ---------------------------------------------------------------------------

class PollRepository {
  Stream<Rows> watchPolls(String cardId) => _watch('''
    SELECT q.*, p.display_name AS creator_name,
           (SELECT o.starts_at FROM meeting_poll_options o WHERE o.id = q.decided_option_id) AS decided_at
    FROM meeting_polls q
    LEFT JOIN profiles p ON p.id = q.created_by
    WHERE q.card_id = ?
    ORDER BY q.decided_option_id IS NOT NULL, q.created_at DESC
  ''', [cardId]);

  /// Pilihan waktu satu polling, dengan jumlah suara, pemilih, dan suaraku.
  Stream<Rows> watchOptions(String pollId) => _watch('''
    SELECT o.id, o.starts_at,
           (SELECT COUNT(*) FROM meeting_poll_votes v WHERE v.option_id = o.id) AS votes,
           (SELECT group_concat(COALESCE(p.display_name, '?'), ', ')
              FROM meeting_poll_votes v LEFT JOIN profiles p ON p.id = v.user_id
             WHERE v.option_id = o.id) AS voters,
           EXISTS (SELECT 1 FROM meeting_poll_votes v WHERE v.option_id = o.id AND v.user_id = ?) AS mine
    FROM meeting_poll_options o
    WHERE o.poll_id = ?
    ORDER BY o.starts_at
  ''', [currentUserId, pollId]);

  Future<void> create({
    required String cardId,
    required String teamId,
    required String title,
    required List<DateTime> options,
  }) async {
    final userId = _requireUser();
    final now = nowIso();
    await db.writeTransaction((tx) async {
      final pollId = (await tx.get('SELECT uuid() AS id'))['id'] as String;
      await tx.execute('''
        INSERT INTO meeting_polls (id, team_id, card_id, title, created_by, created_at, updated_at)
        VALUES (?, ?, ?, ?, ?, ?, ?)
      ''', [pollId, teamId, cardId, title.trim(), userId, now, now]);
      for (final start in options) {
        await tx.execute('''
          INSERT INTO meeting_poll_options (id, poll_id, team_id, starts_at, created_at)
          VALUES (uuid(), ?, ?, ?, ?)
        ''', [pollId, teamId, start.toUtc().toIso8601String(), now]);
      }
    });
  }

  Future<void> toggleVote({required String pollId, required String optionId, required String teamId}) async {
    final userId = _requireUser();
    final existing =
        await db.getOptional('SELECT id FROM meeting_poll_votes WHERE option_id = ? AND user_id = ?', [optionId, userId]);
    if (existing != null) {
      await db.execute('DELETE FROM meeting_poll_votes WHERE id = ?', [existing['id']]);
    } else {
      await db.execute('''
        INSERT INTO meeting_poll_votes (id, poll_id, option_id, team_id, user_id, created_at)
        VALUES (uuid(), ?, ?, ?, ?, ?)
      ''', [pollId, optionId, teamId, userId, nowIso()]);
    }
  }

  Future<void> decide(String pollId, String? optionId) => db.execute(
      'UPDATE meeting_polls SET decided_option_id = ?, updated_at = ? WHERE id = ?', [optionId, nowIso(), pollId]);

  Future<void> delete(String pollId) => db.writeTransaction((tx) async {
        await tx.execute('DELETE FROM meeting_poll_votes WHERE poll_id = ?', [pollId]);
        await tx.execute('DELETE FROM meeting_poll_options WHERE poll_id = ?', [pollId]);
        await tx.execute('DELETE FROM meeting_polls WHERE id = ?', [pollId]);
      });
}

// ---------------------------------------------------------------------------
// Akun: profil, tim, prestasi, dan pengaturan di HP ini
// ---------------------------------------------------------------------------

class AccountRepository {
  Future<void> rename(String name) {
    final userId = _requireUser();
    return db.execute('UPDATE profiles SET display_name = ?, updated_at = ? WHERE id = ?', [name.trim(), nowIso(), userId]);
  }

  /// Foto profil: [photo] = JPEG base64 dari galeri, [preset] = "semi:lime"
  /// (karakter) atau "inisial:nama". Keduanya null = foto akun Google (jika ada).
  Future<void> setAvatar({String? photo, String? preset}) {
    final userId = _requireUser();
    return db.execute('UPDATE profiles SET avatar_data = ?, avatar_preset = ?, updated_at = ? WHERE id = ?',
        [photo, preset, nowIso(), userId]);
  }

  /// Semua profil yang tersinkron (aku, rekan setim, tamu) untuk foto profil.
  Stream<Rows> watchAvatars() =>
      _watch('SELECT id, display_name, avatar_url, avatar_data, avatar_preset FROM profiles');

  Stream<Rows> watchMyProfile() => _watch(
      'SELECT id, display_name, avatar_url, avatar_data, avatar_preset FROM profiles WHERE id = ?', [currentUserId]);

  /// Lomba juara dan finalis dari semua timku.
  Stream<Rows> watchAchievements() => _watch('''
    SELECT c.id, c.title, c.result, c.result_rank, t.name AS team_name
    FROM cards c
    JOIN team_members m ON m.team_id = c.team_id AND m.user_id = ? AND m.status = 'aktif'
    LEFT JOIN teams t ON t.id = c.team_id
    WHERE c.deleted_at IS NULL AND c.result IN ('juara', 'finalis')
    ORDER BY c.updated_at DESC
  ''', [currentUserId]);

  Stream<String?> watchSetting(String key) => _watch('SELECT value FROM app_settings WHERE id = ?', [key])
      .map((rows) => rows.isEmpty ? null : rows.first['value'] as String?);

  Future<String?> getSetting(String key) async =>
      (await db.getOptional('SELECT value FROM app_settings WHERE id = ?', [key]))?['value'] as String?;

  Future<void> setSetting(String key, String? value) => value == null
      ? db.execute('DELETE FROM app_settings WHERE id = ?', [key])
      : db.execute('INSERT OR REPLACE INTO app_settings (id, value) VALUES (?, ?)', [key, value]);
}

// ---------------------------------------------------------------------------
// Beranda "Hari ini" (lintas tim dan card)
// ---------------------------------------------------------------------------

class TodayRepository {
  /// Tugas terbuka milikku dari semua card aktif.
  Stream<Rows> watchMyOpenTasks() => _watch('''
    SELECT t.id, t.title, t.due_at, t.card_id, t.team_id, t.requires_attachment, t.stage_id,
           c.title AS card_title, tm.name AS team_name, s.title AS stage_title, s.due_at AS stage_due
    FROM tasks t
    JOIN cards c ON c.id = t.card_id
    LEFT JOIN teams tm ON tm.id = c.team_id
    LEFT JOIN card_stages s ON s.id = t.stage_id
    WHERE t.assignee_id = ? AND t.done_at IS NULL AND t.deleted_at IS NULL
      AND c.archived_at IS NULL AND c.deleted_at IS NULL
    ORDER BY t.due_at IS NULL, t.due_at, t.created_at
  ''', [currentUserId]);

  /// Semua tahapan lomba berjalan di timku (untuk kartu "Tahap sekarang"),
  /// lengkap dengan jumlah tugas per tahap. Tahap aktif dipilih di Dart.
  Stream<Rows> watchStageNow() => _watch('''
    SELECT c.id AS card_id, c.title AS card_title, c.kind, c.logo_data, c.current_stage_id, c.team_id,
           s.id, s.title, s.starts_at, s.due_at, s.position, s.outcome, s.goal,
           (SELECT COUNT(*) FROM tasks t WHERE t.stage_id = s.id AND t.deleted_at IS NULL) AS total,
           (SELECT COUNT(*) FROM tasks t WHERE t.stage_id = s.id AND t.deleted_at IS NULL
              AND t.done_at IS NOT NULL) AS done
    FROM cards c
    JOIN team_members m ON m.team_id = c.team_id AND m.user_id = ? AND m.status = 'aktif'
    JOIN card_stages s ON s.card_id = c.id
    WHERE c.deleted_at IS NULL AND c.archived_at IS NULL AND c.status != 'selesai'
    ORDER BY c.updated_at DESC
  ''', [currentUserId]);

  /// Tahapan yang belum ada hasilnya, berurutan dari deadline terdekat.
  Stream<Rows> watchUpcomingStages() => _watch('''
    SELECT s.id, s.title, s.due_at, s.card_id, c.title AS card_title
    FROM card_stages s
    JOIN cards c ON c.id = s.card_id
    WHERE s.outcome IS NULL AND s.due_at IS NOT NULL
      AND c.archived_at IS NULL AND c.deleted_at IS NULL
    ORDER BY s.due_at
    LIMIT 20
  ''');

  /// Untuk pembimbing: tugas yang diminta direview dan belum diberi masukan
  /// sejak permintaan itu.
  Stream<Rows> watchReviewQueue() => _watch('''
    SELECT t.id, t.title, t.card_id, c.title AS card_title, t.review_requested_at,
           rp.display_name AS requester_name
    FROM tasks t
    JOIN cards c ON c.id = t.card_id
    JOIN card_access a ON a.card_id = t.card_id AND a.user_id = ? AND a.role = 'pembimbing'
    LEFT JOIN profiles rp ON rp.id = t.review_requested_by
    WHERE t.deleted_at IS NULL AND t.review_requested_at IS NOT NULL
      AND c.deleted_at IS NULL AND c.archived_at IS NULL
      AND NOT EXISTS (
        SELECT 1 FROM notes n
        WHERE n.task_id = t.id AND n.kind = 'masukan' AND n.deleted_at IS NULL
          AND julianday(n.created_at) >= julianday(t.review_requested_at))
    ORDER BY t.review_requested_at
  ''', [currentUserId]);

  Stream<Rows> watchPinnedCards() => _watch(
      _cardSummarySql(
          'c.archived_at IS NULL AND EXISTS (SELECT 1 FROM card_pins q WHERE q.card_id = c.id AND q.user_id = ?1)'),
      [currentUserId]);

  /// Jumlah lomba yang masih berjalan (belum selesai, tidak diarsipkan).
  Stream<int> watchActiveCount() => _watch(
        "SELECT COUNT(*) AS n FROM cards WHERE deleted_at IS NULL AND archived_at IS NULL AND status != 'selesai'",
      ).map((rows) => rows.isEmpty ? 0 : (rows.first['n'] as num? ?? 0).toInt());

  /// Nama tampilan pengguna yang sedang login (untuk sapaan).
  Stream<String?> watchMyName() => _watch('SELECT display_name FROM profiles WHERE id = ?', [currentUserId])
      .map((rows) => rows.isEmpty ? null : rows.first['display_name'] as String?);
}

// ---------------------------------------------------------------------------
// Tujuan "bagikan dari WA": card aktif yang bisa kutulisi
// ---------------------------------------------------------------------------

class ShareTargetRepository {
  Stream<Rows> watchWritableCards() => _watch('''
    SELECT c.id, c.team_id, c.title, c.kind, t.name AS team_name,
           EXISTS (SELECT 1 FROM card_pins p WHERE p.card_id = c.id AND p.user_id = ?) AS pinned
    FROM cards c
    LEFT JOIN teams t ON t.id = c.team_id
    WHERE c.archived_at IS NULL AND c.deleted_at IS NULL
      AND (
        EXISTS (SELECT 1 FROM team_members m
                WHERE m.team_id = c.team_id AND m.user_id = ? AND m.status = 'aktif')
        OR EXISTS (SELECT 1 FROM card_access a
                   WHERE a.card_id = c.id AND a.user_id = ? AND a.role = 'tamu')
      )
    ORDER BY pinned DESC, c.updated_at DESC
  ''', [currentUserId, currentUserId, currentUserId]);
}

// ---------------------------------------------------------------------------
// Perubahan yang ditolak server
// ---------------------------------------------------------------------------

class RejectedChangesRepository {
  Stream<Rows> watch() =>
      _watch('SELECT * FROM rejected_changes ORDER BY created_at DESC');

  Future<void> clear() => db.execute('DELETE FROM rejected_changes');
}

/// Folder awal setiap lomba baru.
const defaultFolders = ['Administrasi', 'Referensi', 'Data primer', 'Data sekunder', 'Deliverable', 'Dokumentasi'];

final teamRepo = TeamRepository();
final cardRepo = CardRepository();
final taskRepo = TaskRepository();
final noteRepo = NoteRepository();
final fileRepo = FileRepository();
final offlineFiles = OfflineFiles();
final pollRepo = PollRepository();
final accountRepo = AccountRepository();
final todayRepo = TodayRepository();
final rejectedRepo = RejectedChangesRepository();
final shareTargetRepo = ShareTargetRepository();
```

### `lib/domain/morning_summary.dart`
```dart
/// Ringkasan pagi (notifikasi lokal): dihitung dari tugasku dan tahap lomba.
library;

/// Judul dan isi ringkasan pagi untuk [day], atau null jika hari itu tidak
/// ada yang perlu diingat (tidak ada tenggat, tugas lewat, atau tahap dekat).
(String, String)? morningSummary({
  required DateTime day,
  required List<(String, DateTime?)> tasks,
  required List<(String, DateTime?)> stages,
}) {
  final start = DateTime(day.year, day.month, day.day);
  final end = start.add(const Duration(days: 1));
  final today = [for (final t in tasks) if (t.$2 != null && !t.$2!.isBefore(start) && t.$2!.isBefore(end)) t.$1];
  final overdue = tasks.where((t) => t.$2 != null && t.$2!.isBefore(start)).length;
  final near = <String>[];
  for (final s in stages) {
    final due = s.$2;
    if (due == null || due.isBefore(start)) continue;
    final gap = DateTime(due.year, due.month, due.day).difference(start).inDays;
    if (gap <= 2) near.add(gap == 0 ? '${s.$1} hari ini' : '${s.$1} $gap hari lagi');
  }
  if (today.isEmpty && overdue == 0 && near.isEmpty) return null;
  final title = today.isEmpty
      ? (overdue > 0 ? '$overdue tugas lewat tenggat' : 'Tahap proyek sudah dekat')
      : '${today.length} tugas bertenggat hari ini';
  final parts = [
    if (today.isNotEmpty) today.take(3).join(', ') + (today.length > 3 ? ', +${today.length - 3} lagi' : ''),
    if (overdue > 0 && today.isNotEmpty) '$overdue lewat tenggat',
    if (near.isNotEmpty) 'Tahap: ${near.take(2).join('; ')}',
  ];
  return (title, '${parts.join('. ')}.');
}
```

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
    ..writeln('Kamu membantu tim mahasiswa menyusun to-do proyek untuk aplikasi Ngambisyuk.')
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
      pw.Text('${rows.length} proyek diikuti · $wins juara · dibuat ${_longDate(DateTime.now())}',
          style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700)),
      pw.SizedBox(height: 14),
      if (rows.isEmpty)
        pw.Text('Belum ada proyek yang selesai.', style: const pw.TextStyle(fontSize: 11))
      else
        pw.TableHelper.fromTextArray(
          headers: ['No', 'Proyek', 'Penyelenggara', 'Tingkat', 'Tahun', 'Peran', 'Capaian'],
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

  String get lomba => (card['title'] as String? ?? 'Proyek').trim();
  String get tim => (card['team_name'] as String? ?? 'Tim').trim();
  String get jenis => cardKindLabels[card['kind']] ?? 'Proyek';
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

### `lib/services/reminders.dart`
```dart
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../data/backend.dart';
import '../data/repositories.dart';
import '../domain/labels.dart';
import '../domain/morning_summary.dart';
import '../domain/schedule.dart';
import 'app_events.dart';
import 'widget_sync.dart';

/// Pengingat deadline lokal: dijadwalkan di HP, jadi tetap jalan tanpa sinyal
/// dan tanpa server. Memakai jadwal tidak tepat waktu (bisa mundur beberapa
/// menit) supaya tidak perlu izin alarm tepat waktu.
///
/// Pengaturan (di layar Akun): nyala/mati, jam pengingat, dan berapa hari
/// sebelum deadline. Setiap tugasku dan tahap lomba yang bertanggal dapat dua
/// pengingat: H-n dan hari-H, pada jam yang dipilih.

const settingReminders = 'pengingat';
const settingReminderHour = 'pengingat_jam';
const settingReminderDays = 'pengingat_hari';

/// Jam ringkasan pagi ('5'..'9'), atau 'mati'. Bawaan: jam 6.
const settingMorningSummary = 'ringkasan_pagi';


const _maxScheduled = 60;

final _plugin = FlutterLocalNotificationsPlugin();
bool _ready = false;
StreamSubscription<Object?>? _watch;
Timer? _debounce;

/// Kanal notifikasi per jenis: tiap jenis bisa dimatikan sendiri di
/// pengaturan notifikasi HP. Push dari server memakai id kanal yang sama.
const _channels = <String, (String, String, String)>{
  'tugas': ('tugas', 'Tugas untukmu', 'Tugas baru yang ditugaskan kepadamu'),
  'review': ('review', 'Review dan masukan', 'Permintaan review dan masukan pembimbing'),
  'sebutan': ('sebutan', 'Sebutan di catatan', 'Saat namamu disebut di catatan tim'),
  'deadline': ('deadline', 'Pengingat deadline', 'Tugas dan tahap proyek yang mendekati deadline'),
  'kesiapan': ('kesiapan', 'Cek kesiapan', 'Persyaratan yang belum ada berkasnya, H-3'),
  'ringkasan': ('ringkasan', 'Ringkasan pagi', 'Satu ringkasan tugas setiap pagi'),
};

AndroidNotificationDetails _details(String kind, {String? group, bool taskActions = false}) {
  final c = _channels[kind] ?? _channels['tugas']!;
  final quiet = kind == 'ringkasan';
  return AndroidNotificationDetails(
    c.$1,
    c.$2,
    channelDescription: c.$3,
    importance: quiet ? Importance.defaultImportance : Importance.high,
    priority: quiet ? Priority.defaultPriority : Priority.high,
    // Dikelompokkan per lomba supaya tidak membanjiri layar.
    groupKey: group == null ? null : 'hihu.lomba.$group',
    actions: taskActions
        ? const [
            AndroidNotificationAction('selesai', 'Selesai', showsUserInterface: true),
            AndroidNotificationAction('tunda', 'Tunda besok', showsUserInterface: true),
          ]
        : null,
  );
}

/// Diisi HomeShell: pesan setelah tombol di notifikasi ditekan.
void Function(String message)? onReminderAction;

Future<void> _runAction(String action, String taskId) async {
  try {
    if (action == 'selesai') {
      await taskRepo.setDone(taskId, true);
      onReminderAction?.call('Tugas ditandai selesai');
    } else {
      final row = await db.getOptional('SELECT due_at FROM tasks WHERE id = ?', [taskId]);
      final next = postponeDue(parseTime(row?['due_at']));
      await taskRepo.setDue(taskId, next);
      onReminderAction?.call('Tugas ditunda ke ${formatDate(next, withTime: next.hour != 23)}');
    }
  } catch (e) {
    onReminderAction?.call('Aksi dari notifikasi gagal. Buka tugasnya di app.');
  }
}

void _onResponse(NotificationResponse response) {
  final target = OpenTarget.decode(response.payload);
  final action = response.actionId;
  if ((action == 'selesai' || action == 'tunda') && target?.taskId != null) {
    unawaited(_runAction(action!, target!.taskId!));
    return;
  }
  _openPayload(response.payload);
}

void _openPayload(String? payload) {
  if (payload != null && payload.isNotEmpty) pendingOpenCard.value = payload;
}

/// Dipanggil sekali saat app dibuka.
Future<void> initReminders() async {
  if (_ready) return;
  try {
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher_monochrome'),
      ),
      onDidReceiveNotificationResponse: _onResponse,
    );
    // Kanal dibuat di awal supaya push dari server langsung masuk kanal yang benar.
    for (final c in _channels.values) {
      await _android?.createNotificationChannel(AndroidNotificationChannel(
        c.$1,
        c.$2,
        description: c.$3,
        importance: c.$1 == 'ringkasan' ? Importance.defaultImportance : Importance.high,
      ));
    }
    await _android?.deleteNotificationChannel(channelId: 'aktivitas');
    final launch = await _plugin.getNotificationAppLaunchDetails();
    final response = launch?.notificationResponse;
    if ((launch?.didNotificationLaunchApp ?? false) && response != null) _onResponse(response);
    _ready = true;
  } catch (e) {
    debugPrint('Pengingat tidak aktif: $e');
  }
}

AndroidFlutterLocalNotificationsPlugin? get _android =>
    _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

/// Apakah notifikasi diizinkan di setelan HP.
Future<bool> notificationsAllowed() async => (await _android?.areNotificationsEnabled()) ?? false;

/// Meminta izin notifikasi (Android 13+). Mengembalikan true jika diizinkan.
Future<bool> requestNotificationPermission() async =>
    (await _android?.requestNotificationsPermission()) ?? false;

Future<void> openNotificationSettings() async {
  try {
    await _plugin.openAppNotificationSettings();
  } catch (_) {
    // Tidak didukung di HP ini.
  }
}

/// Menampilkan notifikasi segera (mis. push yang masuk saat app terbuka).
Future<void> showActivityNotification({required String title, required String body, OpenTarget? target, String? kind}) async {
  if (!_ready) return;
  await _plugin.show(
    id: DateTime.now().millisecondsSinceEpoch.remainder(1 << 30),
    title: title,
    body: body,
    notificationDetails: NotificationDetails(android: _details(kind ?? 'tugas', group: target?.cardId)),
    payload: target?.encode(),
  );
}

/// Mulai menyesuaikan jadwal pengingat setiap kali tugas, tahap, atau
/// pengaturannya berubah. Dipanggil setelah login.
void startReminderSync() {
  _watch?.cancel();
  _watch = db
      .watch('''
        SELECT (SELECT COUNT(*) || ':' || COALESCE(MAX(updated_at), '') FROM tasks) AS t,
               (SELECT COUNT(*) || ':' || COALESCE(MAX(updated_at), '') FROM card_stages) AS s,
               (SELECT COUNT(*) || ':' || COALESCE(MAX(updated_at), '') FROM cards) AS c,
               (SELECT COUNT(*) || ':' || COALESCE(MAX(updated_at), '') FROM files) AS f,
               (SELECT group_concat(id || '=' || value) FROM app_settings) AS g
      ''')
      .listen((_) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(seconds: 3), () => unawaited(rescheduleReminders()));
  });
}

/// Berhenti dan menghapus semua jadwal (saat logout).
Future<void> stopReminders() async {
  await _watch?.cancel();
  _watch = null;
  _debounce?.cancel();
  if (_ready) await _plugin.cancelAllPendingNotifications();
}

class _Item {
  const _Item(this.when, this.title, this.body, this.cardId, {this.taskId, this.kind = 'deadline', this.taskActions = false});

  final DateTime when;
  final String title;
  final String body;

  /// null untuk ringkasan pagi (ketukan membuka layar Hari ini).
  final String? cardId;
  final String? taskId;

  /// Kanal notifikasi: deadline, kesiapan, atau ringkasan.
  final String kind;

  /// Tombol "Selesai" dan "Tunda besok" (tugas tanpa wajib lampiran).
  final bool taskActions;
}

/// Menyusun ulang semua jadwal pengingat dari data di HP.
Future<void> rescheduleReminders() async {
  // Widget layar utama ikut diperbarui setiap data tugas berubah.
  unawaited(updateHomeWidget());
  if (!_ready || currentUserId == null) return;
  try {
    await _plugin.cancelAllPendingNotifications();
    final enabled = (await accountRepo.getSetting(settingReminders)) != 'mati';
    if (!enabled) return;
    final hour = int.tryParse(await accountRepo.getSetting(settingReminderHour) ?? '') ?? 7;
    final days = int.tryParse(await accountRepo.getSetting(settingReminderDays) ?? '') ?? 1;

    final tasks = await db.getAll('''
      SELECT t.id, t.title, t.due_at, t.card_id, t.requires_attachment, c.title AS card_title
      FROM tasks t JOIN cards c ON c.id = t.card_id
      WHERE t.assignee_id = ? AND t.done_at IS NULL AND t.deleted_at IS NULL AND t.due_at IS NOT NULL
        AND c.archived_at IS NULL AND c.deleted_at IS NULL
    ''', [currentUserId]);
    final stages = await db.getAll('''
      SELECT s.title, s.due_at, s.card_id, c.title AS card_title
      FROM card_stages s JOIN cards c ON c.id = s.card_id
      WHERE s.outcome IS NULL AND s.due_at IS NOT NULL
        AND c.archived_at IS NULL AND c.deleted_at IS NULL AND c.status != 'selesai'
    ''');

    final now = DateTime.now();
    final items = <_Item>[];
    void plan(String title, String lomba, Object? dueRaw, String cardId, String kind, {String? taskId, bool actions = false}) {
      final due = parseTime(dueRaw);
      if (due == null || due.isBefore(now)) return;
      final day = DateTime(due.year, due.month, due.day, hour);
      final early = day.subtract(Duration(days: days));
      for (final when in {if (days > 0) early, day}) {
        if (when.isAfter(now.add(const Duration(minutes: 1))) && when.isBefore(due)) {
          // Teks dihitung dari saat notifikasi muncul, bukan saat dijadwalkan.
          final gap = DateTime(due.year, due.month, due.day).difference(DateTime(when.year, when.month, when.day)).inDays;
          final rel = switch (gap) { 0 => 'Hari ini', 1 => 'Besok', _ => '$gap hari lagi' };
          items.add(_Item(when, '$kind: $title', '$rel, ${formatDate(due, withTime: true)} · $lomba', cardId,
              taskId: taskId, taskActions: actions));
        }
      }
    }

    for (final t in tasks) {
      plan(t['title'] as String? ?? 'Tugas', t['card_title'] as String? ?? 'Proyek', t['due_at'], t['card_id'] as String,
          'Tugas', taskId: t['id'] as String?, actions: (t['requires_attachment'] as int? ?? 0) == 0);
    }
    for (final s in stages) {
      plan(s['title'] as String? ?? 'Tahap', s['card_title'] as String? ?? 'Proyek', s['due_at'], s['card_id'] as String,
          'Tahap');
    }

    // Awal periode tahap: "Pendaftaran dibuka hari ini".
    final starts = await db.getAll('''
      SELECT s.title, s.starts_at, s.card_id, c.title AS card_title
      FROM card_stages s JOIN cards c ON c.id = s.card_id
      WHERE s.outcome IS NULL AND s.starts_at IS NOT NULL
        AND c.archived_at IS NULL AND c.deleted_at IS NULL AND c.status != 'selesai'
    ''');
    for (final s in starts) {
      final start = parseTime(s['starts_at']);
      if (start == null) continue;
      final when = DateTime(start.year, start.month, start.day, hour);
      if (when.isAfter(now.add(const Duration(minutes: 1)))) {
        items.add(_Item(when, 'Mulai hari ini: ${s['title'] ?? 'Tahap'}', s['card_title'] as String? ?? 'Proyek',
            s['card_id'] as String));
      }
    }

    // Cek kesiapan H-3: persyaratan yang belum ada berkasnya, ke PJ-nya
    // (yang belum ada PJ ke ketua tim).
    for (final r in await readinessRepo.mine()) {
      final deadline = r.deadline;
      if (deadline == null || deadline.isBefore(now)) continue;
      final h3 = DateTime(deadline.year, deadline.month, deadline.day - 3, hour);
      final when = h3.isAfter(now.add(const Duration(minutes: 1))) ? h3 : null;
      if (when == null) continue;
      final who = r.assigneeId == null ? ' (belum ada PJ)' : '';
      items.add(_Item(when, 'Cek kesiapan: ${r.title}$who',
          'Belum ada berkasnya, deadline 3 hari lagi · ${r.cardTitle}', r.cardId, taskId: r.taskId, kind: 'kesiapan'));
    }
    // Ringkasan pagi: satu notifikasi tenang per hari yang ada isinya, untuk
    // 7 hari ke depan. Isinya dihitung ulang setiap data berubah.
    final summary = await accountRepo.getSetting(settingMorningSummary);
    final summaryHour = summary == 'mati' ? null : (int.tryParse(summary ?? '') ?? 6);
    final morning = <_Item>[];
    if (summaryHour != null) {
      for (var i = 0; i < 7; i++) {
        final day = DateTime(now.year, now.month, now.day + i);
        final when = DateTime(day.year, day.month, day.day, summaryHour);
        if (!when.isAfter(now.add(const Duration(minutes: 1)))) continue;
        final text = morningSummary(
          day: day,
          tasks: [for (final t in tasks) (t['title'] as String? ?? 'Tugas', parseTime(t['due_at']))],
          stages: [for (final s in stages) (s['title'] as String? ?? 'Tahap', parseTime(s['due_at']))],
        );
        if (text != null) morning.add(_Item(when, text.$1, text.$2, null, kind: 'ringkasan'));
      }
    }
    items.sort((a, b) => a.when.compareTo(b.when));

    var id = 1;
    for (final item in items.take(_maxScheduled)) {
      await _plugin.zonedSchedule(
        id: id++,
        scheduledDate: tz.TZDateTime.from(item.when.toUtc(), tz.UTC),
        notificationDetails: NotificationDetails(
          android: _details(item.kind, group: item.cardId, taskActions: item.taskActions),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: item.title,
        body: item.body,
        payload: item.cardId == null ? null : OpenTarget(item.cardId!, taskId: item.taskId).encode(),
      );
    }
    for (final item in morning) {
      await _plugin.zonedSchedule(
        id: 900 + item.when.difference(DateTime(now.year, now.month, now.day)).inDays,
        scheduledDate: tz.TZDateTime.from(item.when.toUtc(), tz.UTC),
        notificationDetails: NotificationDetails(android: _details('ringkasan')),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: item.title,
        body: item.body,
      );
    }
  } catch (e) {
    debugPrint('Gagal menjadwalkan pengingat: $e');
  }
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
      showMessage(context, 'Belum ada proyek yang selesai. Tandai hasil proyek dulu di halaman lombanya.');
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
                    Text('Proyek, hasil, tugas, dan rekan terbaik tahun ini dalam animasi.',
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
                subtitle: 'Semua proyek selesai milikmu, untuk SKPI, beasiswa, atau CV',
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
                              ? 'Tugasmu dan tahap proyek, H-$days dan di hari-H'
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

### `lib/ui/action_panel.dart`
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'kit.dart';
import 'theme.dart';

/// Isi panel tombol +: delapan aksi dalam kotak 4 kolom. Urutan mengikuti
/// seberapa sering dipakai (tugas dan berkas di baris pertama).
const actionPanelItems = <(String, String, IconData)>[
  ('tugas', 'Tugas', Icons.add_task_rounded),
  ('unggah', 'Unggah', Icons.upload_file_rounded),
  ('catatan', 'Catatan', Icons.sticky_note_2_rounded),
  ('todo_ai', 'To-do AI', Icons.auto_awesome_rounded),
  ('lomba', 'Proyek', Icons.emoji_events_rounded),
  ('guidebook', 'Guidebook', Icons.menu_book_rounded),
  ('tim', 'Buat tim', Icons.group_add_rounded),
  ('gabung', 'Gabung', Icons.login_rounded),
];

const _actionHints = {
  'tugas': 'Tugas baru di proyek pilihanmu',
  'unggah': 'Unggah berkas ke proyek',
  'catatan': 'Tulis catatan atau keputusan',
  'todo_ai': 'Susun to-do dengan AI',
  'lomba': 'Proyek baru',
  'guidebook': 'Proyek baru dari guidebook dengan AI',
  'tim': 'Buat tim baru',
  'gabung': 'Gabung tim atau proyek dengan kode',
};

/// Isi panel tombol + di dalam wadah tab bar (lihat _MorphBar di home_shell.dart).
/// Ubin muncul berurutan saat [visible] menjadi true, dan memudar bersama
/// saat false (sebelum wadahnya menyusut).
class ActionPanel extends StatefulWidget {
  const ActionPanel({super.key, required this.onPick, required this.visible});

  final ValueChanged<String> onPick;
  final bool visible;

  @override
  State<ActionPanel> createState() => _ActionPanelState();
}

class _ActionPanelState extends State<ActionPanel> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 340),
    reverseDuration: const Duration(milliseconds: 140),
  );

  @override
  void initState() {
    super.initState();
    if (widget.visible) _c.forward();
  }

  @override
  void didUpdateWidget(ActionPanel old) {
    super.didUpdateWidget(old);
    if (widget.visible != old.visible) widget.visible ? _c.forward() : _c.reverse();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  /// Ubin ke-[i]: masuk 20 ms setelah ubin sebelumnya, naik sedikit sambil muncul.
  Widget _staggered(int i, Widget child) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    final start = (0.15 + i * 0.06).clamp(0.0, 0.7);
    final anim = CurvedAnimation(parent: _c, curve: Interval(start, (start + 0.4).clamp(0.0, 1.0), curve: Curves.easeOutCubic));
    return FadeTransition(
      opacity: anim,
      child: SlideTransition(position: Tween(begin: const Offset(0, 0.25), end: Offset.zero).animate(anim), child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 6),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        _staggered(
          0,
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 10),
            child: Text('Buat atau tambah', style: context.tt.labelLarge?.copyWith(color: hc.onAnchorMuted)),
          ),
        ),
        for (var row = 0; row < actionPanelItems.length; row += 4)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(children: [
              for (final (i, item) in actionPanelItems.indexed.skip(row).take(4))
                Expanded(
                  child: _staggered(
                    i + 1,
                    _Tile(id: item.$1, label: item.$2, icon: item.$3, onTap: () => widget.onPick(item.$1)),
                  ),
                ),
            ]),
          ),
        Divider(height: 14, color: hc.onAnchor.withValues(alpha: 0.12)),
      ]),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.id, required this.label, required this.icon, required this.onTap});

  final String id;
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Semantics(
      button: true,
      label: _actionHints[id] ?? label,
      excludeSemantics: true,
      child: Pressable(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        scale: 0.92,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: hc.onAnchor.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(icon, color: hc.onAnchor, size: 24),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: context.tt.labelMedium?.copyWith(color: hc.onAnchorMuted),
            ),
          ]),
        ),
      ),
    );
  }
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
                        Text('Proyek', style: tt.labelLarge),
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
                        child: Text('Proyek tim,\njadi rapi.', style: tt.displayLarge?.copyWith(fontSize: 44, height: 1.05)),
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

### `lib/ui/budget_screen.dart`
```dart
import 'package:flutter/material.dart';

import '../data/repositories.dart';
import '../domain/report.dart';
import 'export_pdf.dart';
import 'kit.dart';
import 'mascot.dart';
import 'theme.dart';
import 'widgets.dart';

/// Dana lomba (RAB): tersimpan langsung setiap baris diubah, terpisah dari
/// ekspor PDF supaya bisa diisi kapan saja. Dipakai proposal dan laporan.
Future<void> openBudget(BuildContext context, {required String cardId, required bool canEdit}) => Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => BudgetScreen(cardId: cardId, canEdit: canEdit)),
    );

class BudgetScreen extends StatelessWidget {
  const BudgetScreen({super.key, required this.cardId, required this.canEdit});

  final String cardId;
  final bool canEdit;

  Future<void> _edit(BuildContext context, List<BudgetRow> rows, [int? index]) async {
    final result = await showHihuSheet<Object>(context, builder: (_) => BudgetRowSheet(initial: index == null ? null : rows[index]));
    if (result == null || !context.mounted) return;
    final next = [...rows];
    if (result == 'hapus' && index != null) {
      next.removeAt(index);
    } else if (result is BudgetRow) {
      if (index == null) {
        next.add(result);
      } else {
        next[index] = result;
      }
    } else {
      return;
    }
    await runAction(context, () => cardRepo.updateFields(cardId, {'budget_table': encodeBudget(next)}));
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Scaffold(
      body: SafeArea(
        child: Live<Map<String, dynamic>?>(
          stream: () => cardRepo.watchCard(cardId),
          builder: (context, card) {
            final rows = decodeBudget(card?['budget_table'] as String?);
            return ListView(padding: const EdgeInsets.fromLTRB(hPage, 4, hPage, 40), children: [
              Row(children: [
                CircleIconButton(icon: Icons.arrow_back_rounded, tooltip: 'Kembali', onPressed: () => Navigator.maybePop(context)),
                const Spacer(),
                if (canEdit)
                  CircleIconButton(
                    icon: Icons.add_rounded,
                    tooltip: 'Tambah biaya',
                    background: Brand.lime,
                    foreground: Brand.ink,
                    onPressed: () => _edit(context, rows),
                  ),
              ]),
              const SizedBox(height: 12),
              Text('Dana proyek', style: context.tt.displayLarge),
              const SizedBox(height: 4),
              Text(
                'Rencana anggaran (RAB) ${card?['title'] ?? ''}. Tersimpan otomatis dan dipakai di proposal serta laporan.',
                style: context.tt.bodyMedium?.copyWith(color: hc.ink3),
              ),
              const SizedBox(height: 16),
              if (rows.isEmpty)
                EmptyState(
                  pose: Pose.mikir,
                  who: Cast.koko,
                  compact: true,
                  title: 'Belum ada biaya',
                  message: canEdit
                      ? 'Tambahkan biaya pendaftaran, transportasi, akomodasi, cetak, dan lainnya.'
                      : 'Belum ada rencana anggaran.',
                  action: canEdit
                      ? PillButton(label: 'Tambah biaya', icon: Icons.add_rounded, kind: PillKind.accent, onPressed: () => _edit(context, rows))
                      : null,
                )
              else
                FlatCard(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  child: Column(children: [
                    for (var i = 0; i < rows.length; i++)
                      Pressable(
                        onTap: canEdit ? () => _edit(context, rows, i) : null,
                        semanticLabel: '${rows[i].item}, ${formatRupiah(rows[i].subtotal)}',
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Row(children: [
                            Expanded(
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text(rows[i].item, style: context.tt.titleSmall),
                                Text(
                                  '${rows[i].qty}${rows[i].unit.isEmpty ? '' : ' ${rows[i].unit}'} × ${formatRupiah(rows[i].price)}',
                                  style: context.tt.bodySmall?.copyWith(color: hc.ink3),
                                ),
                              ]),
                            ),
                            Text(formatRupiah(rows[i].subtotal), style: context.tt.labelLarge),
                          ]),
                        ),
                      ),
                    Divider(color: hc.line),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(children: [
                        Expanded(child: Text('Total', style: context.tt.titleSmall)),
                        Text(formatRupiah(budgetTotal(rows)), style: context.tt.titleMedium),
                      ]),
                    ),
                  ]),
                ),
              const SizedBox(height: 18),
              PillButton(
                label: 'Buat proposal bantuan dana',
                icon: Icons.picture_as_pdf_rounded,
                kind: PillKind.soft,
                expand: true,
                onPressed: () => openExportPdf(context, cardId: cardId, canSave: canEdit, proposal: true),
              ),
            ]);
          },
        ),
      ),
    );
  }
}

/// Isian satu baris RAB. Hasil: [BudgetRow], 'hapus', atau null.
class BudgetRowSheet extends StatefulWidget {
  const BudgetRowSheet({super.key, this.initial});

  final BudgetRow? initial;

  @override
  State<BudgetRowSheet> createState() => _BudgetRowSheetState();
}

class _BudgetRowSheetState extends State<BudgetRowSheet> {
  late final _item = TextEditingController(text: widget.initial?.item ?? '');
  late final _qty = TextEditingController(text: '${widget.initial?.qty ?? 1}');
  late final _unit = TextEditingController(text: widget.initial?.unit ?? '');
  late final _price = TextEditingController(text: widget.initial == null ? '' : '${widget.initial!.price}');

  @override
  void dispose() {
    for (final c in [_item, _qty, _unit, _price]) {
      c.dispose();
    }
    super.dispose();
  }

  int _num(TextEditingController c) => int.tryParse(c.text.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

  void _save() {
    if (_item.text.trim().isEmpty) {
      showMessage(context, 'Uraian wajib diisi');
      return;
    }
    Navigator.pop(
      context,
      BudgetRow(item: _item.text.trim(), qty: _num(_qty).clamp(1, 100000), unit: _unit.text.trim(), price: _num(_price)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SheetBody(
      title: widget.initial == null ? 'Tambah biaya' : 'Ubah biaya',
      children: [
        TextField(
          controller: _item,
          autofocus: widget.initial == null,
          textCapitalization: TextCapitalization.sentences,
          decoration: fieldDecoration(context, label: 'Uraian', hint: 'Mis. Tiket kereta Surabaya–Malang PP'),
        ),
        const SizedBox(height: 10),
        Row(children: [
          Expanded(
            child: TextField(
              controller: _qty,
              keyboardType: TextInputType.number,
              decoration: fieldDecoration(context, label: 'Jumlah'),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(controller: _unit, decoration: fieldDecoration(context, label: 'Satuan', hint: 'orang')),
          ),
        ]),
        const SizedBox(height: 10),
        TextField(
          controller: _price,
          keyboardType: TextInputType.number,
          decoration: fieldDecoration(context, label: 'Harga satuan (Rp)', hint: '150000'),
        ),
        const SizedBox(height: 16),
        PillButton(label: 'Simpan', icon: Icons.check_rounded, kind: PillKind.primary, expand: true, onPressed: _save),
        if (widget.initial != null) ...[
          const SizedBox(height: 8),
          TextButton(onPressed: () => Navigator.pop(context, 'hapus'), child: const Text('Hapus baris ini')),
        ],
      ],
    );
  }
}
```

### `lib/ui/bulk_actions.dart`
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/repositories.dart';
import '../domain/labels.dart';
import '../services/links.dart';
import 'flows.dart';
import 'kit.dart';
import 'lomba_extras.dart';
import 'mascot.dart';
import 'selection.dart';
import 'theme.dart';
import 'widgets.dart';

/// Aksi mode pilih (tahan lama) untuk lomba, tim, dan anggota.

typedef Rec = Map<String, dynamic>;

bool _truthy(Object? v) => v == true || v == 1;

/// Menjalankan [action] untuk tiap item; berhenti di error pertama.
Future<bool> _each(BuildContext context, List<Rec> items, Future<void> Function(Rec item) action, {String? success}) =>
    runAction(context, () async {
      for (final item in items) {
        await action(item);
      }
    }, success: success);

String _count(List<Rec> items, String noun) => items.length == 1 ? '"${items.first['title'] ?? items.first['name']}"' : '${items.length} $noun';

// ---------------------------------------------------------------------------
// Lomba
// ---------------------------------------------------------------------------

List<BulkAction<Rec>> lombaActions() {
  bool writable(List<Rec> items) => items.every((c) => c['my_role'] != 'pembimbing');
  bool allArchived(List<Rec> items) => items.every((c) => c['archived_at'] != null);
  bool allPinned(List<Rec> items) => items.every((c) => _truthy(c['pinned']));

  return [
    BulkAction(
      label: 'Sematkan di Hari ini',
      icon: Icons.push_pin_rounded,
      tone: Tone.lime,
      when: (items) => !allPinned(items),
      run: (context, items) => _each(context, items, (c) => cardRepo.setPinned(c['id'] as String, c['team_id'] as String, true),
          success: 'Disematkan di Hari ini'),
    ),
    BulkAction(
      label: 'Lepas sematan',
      icon: Icons.push_pin_outlined,
      when: allPinned,
      run: (context, items) => _each(context, items, (c) => cardRepo.setPinned(c['id'] as String, c['team_id'] as String, false)),
    ),
    BulkAction(
      label: 'Arsipkan',
      icon: Icons.archive_rounded,
      when: (items) => writable(items) && items.every((c) => c['archived_at'] == null),
      run: (context, items) async {
        final ok = await _each(context, items, (c) => cardRepo.setArchived(c['id'] as String, true));
        if (ok && context.mounted) {
          showMessage(context, '${_count(items, 'lomba')} diarsipkan', actionLabel: 'Batal', onAction: () async {
            for (final c in items) {
              await cardRepo.setArchived(c['id'] as String, false);
            }
          });
        }
        return ok;
      },
    ),
    BulkAction(
      label: 'Keluarkan dari arsip',
      icon: Icons.unarchive_rounded,
      when: (items) => writable(items) && allArchived(items),
      run: (context, items) =>
          _each(context, items, (c) => cardRepo.setArchived(c['id'] as String, false), success: 'Kembali ke daftar aktif'),
    ),
    BulkAction(
      label: 'Pindahkan ke sampah',
      icon: Icons.delete_outline_rounded,
      danger: true,
      when: (items) => items.every((c) => _truthy(c['i_lead'])),
      run: (context, items) async {
        final ok = await confirmDialog(
          context,
          title: 'Pindahkan ${_count(items, 'lomba')} ke sampah?',
          message: 'Bisa dipulihkan dari Tempat sampah di halaman tim selama 30 hari.',
          confirm: 'Pindahkan',
          pose: Pose.panik,
          who: Cast.koko,
        );
        if (!ok || !context.mounted) return false;
        final done = await _each(context, items, (c) => cardRepo.moveToTrash(c['id'] as String));
        if (done && context.mounted) {
          showMessage(context, '${_count(items, 'lomba')} di tempat sampah', actionLabel: 'Batal', onAction: () async {
            for (final c in items) {
              await cardRepo.restoreFromTrash(c['id'] as String);
            }
          });
        }
        return done;
      },
    ),
    BulkAction(
      label: 'Ubah status',
      icon: Icons.flag_rounded,
      tone: Tone.blue,
      when: (items) => writable(items) && items.every((c) => c['archived_at'] == null),
      run: (context, items) async {
        final status = await showOptionsSheet<String>(
          context,
          title: 'Status ${_count(items, 'lomba')}',
          message: 'Untuk menandai selesai beserta hasilnya, buka lombanya.',
          options: const [
            SheetOption('diincar', 'Diincar', Icons.visibility_rounded, tone: Tone.lavender),
            SheetOption('persiapan', 'Persiapan', Icons.construction_rounded, tone: Tone.blue),
            SheetOption('berjalan', 'Berjalan', Icons.directions_run_rounded, tone: Tone.lime),
          ],
        );
        if (status == null || !context.mounted) return false;
        return _each(context, items, (c) => cardRepo.setStatus(c['id'] as String, status),
            success: 'Status diubah ke ${cardStatusLabels[status] ?? status}');
      },
    ),
    BulkAction(
      label: 'Buka',
      icon: Icons.open_in_new_rounded,
      single: true,
      run: (context, items) async {
        await openCard(context, items.first['id'] as String);
        return true;
      },
    ),
    BulkAction(
      label: 'Bagikan ringkasan ke WA',
      icon: Icons.send_rounded,
      single: true,
      run: (context, items) async {
        await shareLombaSummary(context, items.first['id'] as String);
        return true;
      },
    ),
    BulkAction(
      label: 'Duplikat untuk tahun depan',
      icon: Icons.copy_all_rounded,
      single: true,
      when: (items) => items.first['my_role'] == 'anggota',
      run: (context, items) async {
        final id = await duplicateLombaFlow(context, cardId: items.first['id'] as String, title: items.first['title'] as String? ?? 'Proyek');
        if (id != null && context.mounted) await openCard(context, id);
        return true;
      },
    ),
  ];
}

// ---------------------------------------------------------------------------
// Tim
// ---------------------------------------------------------------------------

List<BulkAction<Rec>> teamActions() {
  bool leader(List<Rec> items) => items.every((t) => t['role'] == 'ketua');
  return [
    BulkAction(
      label: 'Ganti nama tim',
      icon: Icons.edit_rounded,
      single: true,
      when: leader,
      run: (context, items) async {
        final t = items.first;
        final name = await askText(context, title: 'Ganti nama tim', initial: t['name'] as String?, confirm: 'Simpan');
        if (name == null || !context.mounted) return false;
        return runAction(context, () => teamRepo.rename(t['id'] as String, name), success: 'Nama tim diganti');
      },
    ),
    BulkAction(
      label: 'Ganti logo',
      icon: Icons.image_rounded,
      single: true,
      when: leader,
      run: (context, items) async {
        final t = items.first;
        await logoFlow(context, hasLogo: t['logo_data'] != null, save: (data) => lombaExtras.setTeamLogo(t['id'] as String, data));
        return true;
      },
    ),
    BulkAction(
      label: 'Bubarkan tim',
      icon: Icons.delete_forever_rounded,
      danger: true,
      single: true,
      when: leader,
      run: (context, items) async {
        await disbandTeamFlow(context, teamId: items.first['id'] as String, name: items.first['name'] as String? ?? '');
        return true;
      },
    ),
    BulkAction(
      label: 'Kirim undangan lewat WA',
      icon: Icons.send_rounded,
      single: true,
      run: (context, items) async {
        final t = items.first;
        final ok = await shareToWhatsApp(inviteMessage(what: 'tim ${t['name']}', codeOrToken: t['join_code'] as String? ?? ''));
        if (!ok && context.mounted) showMessage(context, 'WhatsApp tidak bisa dibuka');
        return true;
      },
    ),
    BulkAction(
      label: 'Salin kode tim',
      icon: Icons.content_copy_rounded,
      single: true,
      run: (context, items) async {
        await Clipboard.setData(ClipboardData(text: items.first['join_code'] as String? ?? ''));
        if (context.mounted) showMessage(context, 'Kode tim disalin');
        return true;
      },
    ),
    BulkAction(
      label: 'Keluar dari tim',
      icon: Icons.logout_rounded,
      danger: true,
      run: (context, items) async {
        final ok = await confirmDialog(
          context,
          title: 'Keluar dari ${_count(items, 'tim')}?',
          message: 'Kamu tidak bisa melihat proyek tim itu lagi sampai bergabung kembali.',
          confirm: 'Keluar',
          pose: Pose.panik,
          who: Cast.semi,
        );
        if (!ok || !context.mounted) return false;
        return _each(context, items, (t) => teamRepo.leaveTeam(t['id'] as String), success: 'Kamu sudah keluar');
      },
    ),
  ];
}

/// Membubarkan tim: dua lapis konfirmasi, yang kedua mengetik nama tim.
/// Mengembalikan true jika tim benar-benar dibubarkan.
Future<bool> disbandTeamFlow(BuildContext context, {required String teamId, required String name}) async {
  final sure = await confirmDialog(
    context,
    title: 'Bubarkan tim "$name"?',
    message: 'Semua proyek, tugas, catatan, polling, folder, dan berkas tim ini terhapus permanen untuk semua anggota. '
        'Tidak bisa dibatalkan. Kalau hanya ingin berhenti, pilih "Keluar dari tim".',
    confirm: 'Lanjut',
    pose: Pose.panik,
    who: Cast.semi,
  );
  if (!sure || !context.mounted) return false;
  final typed = await askText(
    context,
    title: 'Ketik nama tim',
    message: 'Ketik "$name" untuk membubarkan tim. Butuh internet.',
    hint: name,
    confirm: 'Bubarkan permanen',
    capitalization: TextCapitalization.none,
  );
  if (typed == null || !context.mounted) return false;
  if (typed.trim().toLowerCase() != name.trim().toLowerCase()) {
    showMessage(context, 'Nama tim tidak cocok. Tim tidak dibubarkan.');
    return false;
  }
  final ok = await runAction(context, () => teamRepo.disband(teamId, typed));
  if (ok && context.mounted) {
    HapticFeedback.heavyImpact();
    showMessage(context, 'Tim "$name" dibubarkan');
  }
  return ok;
}

// ---------------------------------------------------------------------------
// Anggota tim (untuk ketua)
// ---------------------------------------------------------------------------

List<BulkAction<Rec>> memberActions(String teamId) => [
      BulkAction(
        label: 'Jadikan ketua',
        icon: Icons.star_rounded,
        tone: Tone.lime,
        single: true,
        when: (items) => items.first['role'] != 'ketua',
        run: (context, items) => runAction(
          context,
          () => teamRepo.setMemberRole(teamId, items.first['user_id'] as String, 'ketua'),
          success: '${items.first['display_name'] ?? 'Anggota'} sekarang ketua',
        ),
      ),
      BulkAction(
        label: 'Jadikan anggota biasa',
        icon: Icons.star_border_rounded,
        single: true,
        when: (items) => items.first['role'] == 'ketua',
        run: (context, items) => runAction(context, () => teamRepo.setMemberRole(teamId, items.first['user_id'] as String, 'anggota')),
      ),
      BulkAction(
        label: 'Keluarkan dari tim',
        icon: Icons.person_remove_rounded,
        danger: true,
        run: (context, items) async {
          final who = items.length == 1 ? (items.first['display_name'] as String? ?? 'anggota') : '${items.length} anggota';
          final ok = await confirmDialog(
            context,
            title: 'Keluarkan $who?',
            message: 'Tugasnya yang belum selesai menjadi belum ditugaskan. Catatannya tetap tersimpan.',
            confirm: 'Keluarkan',
          );
          if (!ok || !context.mounted) return false;
          return _each(context, items, (m) => teamRepo.removeMember(teamId, m['user_id'] as String));
        },
      ),
    ];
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
            lomba: r['card_title'] as String? ?? 'Proyek',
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
                      title: 'Proyek ini belum ada di HP',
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
      title: card['title'] as String? ?? 'Proyek',
      message: 'Berkas, jadwal, dana, ekspor, dan undangan ada di baris pintasan di bawah judul.',
      options: [
        const SheetOption('recap', 'Putar recap', Icons.auto_awesome_rounded, subtitle: 'Animasi perjalanan proyek ini', tone: Tone.lavender),
        if (guidebook != null && guidebook.isNotEmpty)
          const SheetOption('guidebook', 'Buka guidebook', Icons.open_in_new_rounded, tone: Tone.blue),
        if (_canWrite)
          const SheetOption('import', 'Isi dari guidebook (AI)', Icons.auto_fix_high_rounded,
              subtitle: 'Tahapan, persyaratan, kriteria, hadiah', tone: Tone.lime),
        if (_canWrite)
          const SheetOption('rename', 'Ganti nama proyek', Icons.edit_rounded, tone: Tone.blue),
        if (_canWrite) const SheetOption('logo', 'Logo proyek', Icons.image_rounded),
        if (_isMember) const SheetOption('duplicate', 'Duplikat proyek', Icons.copy_all_rounded, subtitle: 'Untuk proyek yang diikuti lagi'),
        if (_isMember)
          const SheetOption('template', 'Simpan sebagai template tim', Icons.bookmark_add_rounded,
              subtitle: 'Struktur proyek ini bisa dipakai saat membuat proyek baru'),
        if (_isMember || role == 'tamu')
          SheetOption(
            'archive',
            _archived ? 'Pulihkan dari arsip' : 'Arsipkan proyek',
            _archived ? Icons.unarchive_rounded : Icons.inventory_2_rounded,
            subtitle: _archived ? null : 'Jadi baca-saja, bisa dipulihkan kapan saja',
          ),
        if (isLeader && !waitingSync)
          const SheetOption('trash', 'Hapus proyek', Icons.delete_outline_rounded,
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
        final id = await duplicateLombaFlow(context, cardId: _cardId, title: card['title'] as String? ?? 'Proyek');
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
              success: 'Template "$name" tersimpan. Pakai lewat + > Proyek baru.');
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
        final title = await askText(context, title: 'Ganti nama proyek', initial: card['title'] as String?, confirm: 'Simpan');
        if (title != null && context.mounted) await runAction(context, () => cardRepo.rename(_cardId, title));
      case 'archive':
        final ok = await runAction(
          context,
          () => cardRepo.setArchived(_cardId, !_archived),
          success: _archived ? 'Proyek dipulihkan' : 'Proyek diarsipkan',
        );
        // Salinan berkas offline lomba yang diarsipkan dibersihkan.
        if (ok && !_archived) await offlineFiles.cleanUp();
      case 'trash':
        final moved = await moveToTrashFlow(context, cardId: _cardId, title: card['title'] as String? ?? 'proyek ini');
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
                    semanticLabel: 'Logo proyek',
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
                      ? () => runAction(context, () => cardRepo.setArchived(_cardId, false), success: 'Proyek dipulihkan')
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
      title: 'Undang ke proyek ini',
      options: const [
        SheetOption('pembimbing', 'Pembimbing', Icons.school_rounded,
            subtitle: 'Bisa membaca dan memberi masukan', tone: Tone.lavender),
        SheetOption('tamu', 'Tamu', Icons.person_add_alt_1_rounded,
            subtitle: 'Orang luar tim yang ikut proyek ini saja', tone: Tone.lavender),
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
        ? (Icons.inventory_2_rounded, Tone.neutral, 'Proyek ini diarsipkan dan hanya bisa dibaca.')
        : waitingSync
            ? (
                Icons.sync_problem_rounded,
                Tone.blue,
                role == null
                    ? 'Data tim proyek ini belum sampai di HP. Tunggu sinkron berhasil.'
                    : 'Data tim belum sampai di HP. Isian proyek ini tersimpan di HP dan terkirim setelah sinkron berhasil.',
              )
            : role == 'pembimbing'
                ? (Icons.school_rounded, Tone.lavender, 'Kamu pembimbing proyek ini: bisa membaca dan memberi masukan di Catatan.')
                : role == 'tamu'
                    ? (Icons.person_add_alt_1_rounded, Tone.lavender, 'Kamu tamu di proyek ini: bisa mengisi proyek ini saja.')
                    : (Icons.lock_clock_rounded, Tone.coral, 'Aksesmu ke proyek ini sudah tidak aktif.');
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
              final ok = await shareToWhatsApp(inviteMessage(what: 'sebagai $who proyek', codeOrToken: token!));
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
              await Clipboard.setData(ClipboardData(text: inviteMessage(what: 'sebagai $who proyek', codeOrToken: token!)));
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
        showMessage(context, 'Tercatat. Tulis pelajarannya di Catatan supaya proyek berikutnya lebih kuat.');
      default:
        showMessage(context, 'Proyek ditandai selesai.');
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
                    Tag(cardKindLabels[card['kind']] ?? 'Proyek', tone: kind.tone, icon: kind.icon),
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
                  lomba: card['title'] as String? ?? 'Proyek',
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
                          Text('Recap proyek ini', style: context.tt.titleMedium?.copyWith(color: context.hc.onAnchor)),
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
                          message: 'Tambahkan tahap dari guidebook proyek, lengkap dengan deadline-nya.',
                        )
                      : FlatCard(
                          padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
                          child: Column(children: [
                            for (var i = 0; i < stages.length; i++)
                              _StageRow(
                                stage: stages[i],
                                cardTitle: card['title'] as String? ?? 'Proyek',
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
                const SectionTitle('Detail proyek'),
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
          Text('Hasil proyek', style: context.tt.labelLarge?.copyWith(color: hc.onAnchorMuted)),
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
        await runAction(context, () => addToCalendar(title: '$title · $cardTitle', start: due!, details: 'Deadline tahap proyek'));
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
            success: 'Tercatat. Jangan lupa tandai hasil akhir proyek ini.');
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
                  ? 'Pembimbing bisa membaca dan memberi masukan. Tamu adalah orang luar tim yang ikut proyek ini saja.'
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
                              message: 'Dia tidak bisa membuka proyek ini lagi. Tugas tamu yang belum selesai menjadi belum ditugaskan.',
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
          title: 'Semua tugas beres!', message: 'Proyek ini tidak punya tugas terbuka lagi.', who: Cast.koko);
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
        await runAction(context, () => addToCalendar(title: title, start: due!, details: 'Tenggat tugas proyek'));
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

### `lib/ui/cards_screen.dart`
```dart
import 'package:flutter/material.dart';

import '../data/repositories.dart';
import '../domain/labels.dart';
import 'bulk_actions.dart';
import 'flows.dart';
import 'kit.dart';
import 'mascot.dart';
import 'parts.dart';
import 'selection.dart';
import 'widgets.dart';

/// Tab "Lomba": semua card dari semua tim dalam satu daftar.
/// Bawaannya hanya yang aktif (Pareto: itu yang dibuka setiap hari); yang lain
/// lewat filter yang sedikit pilihannya (Hick's Law).
class CardsScreen extends StatefulWidget {
  const CardsScreen({super.key});

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

enum _Filter { aktif, berjalan, persiapan, diincar, selesai, arsip }

const _filterLabels = {
  _Filter.aktif: 'Aktif',
  _Filter.berjalan: 'Berjalan',
  _Filter.persiapan: 'Persiapan',
  _Filter.diincar: 'Diincar',
  _Filter.selesai: 'Selesai',
  _Filter.arsip: 'Arsip',
};

bool _matches(Map<String, dynamic> c, _Filter f) {
  final archived = c['archived_at'] != null;
  final status = c['status'] as String?;
  return switch (f) {
    _Filter.aktif => !archived && status != 'selesai',
    _Filter.arsip => archived,
    _Filter.berjalan => !archived && status == 'berjalan',
    _Filter.persiapan => !archived && status == 'persiapan',
    _Filter.diincar => !archived && status == 'diincar',
    _Filter.selesai => !archived && status == 'selesai',
  };
}

/// Urutan status di filter "Aktif": yang paling mendesak dulu.
const _statusOrder = ['berjalan', 'persiapan', 'diincar'];

class _CardsScreenState extends State<CardsScreen> {
  _Filter _filter = _Filter.aktif;
  final _selection = SelectionController<Rec>();
  final _actions = lombaActions();
  Rows _visible = const [];

  @override
  void dispose() {
    _selection.dispose();
    super.dispose();
  }

  Widget _card(Map<String, dynamic> c) => BulkItem<Rec>(
        controller: _selection,
        id: c['id'] as String,
        item: c,
        radius: 28,
        child: CompetitionCard(card: c, onTap: () => openCard(context, c['id'] as String)),
      );

  @override
  Widget build(BuildContext context) {
    return SelectionScope<Rec>(
      controller: _selection,
      actions: _actions,
      noun: 'lomba',
      all: () => {for (final c in _visible) c['id'] as String: c},
      child: SafeArea(
      bottom: false,
      child: AppearScope(
        child: Live<Rows>(
          stream: cardRepo.watchAllCards,
          builder: (context, all) {
            final active = all.where((c) => _matches(c, _Filter.aktif)).length;
            final teams = all.map((c) => c['team_id']).toSet().length;
            final list = all.where((c) => _matches(c, _filter)).toList();
            _visible = list;
            _selection.sync({for (final c in all) c['id'] as String: c});
            final children = <Widget>[];
            if (_filter == _Filter.aktif) {
              // Dikelompokkan per status, berjalan di atas.
              for (final status in _statusOrder) {
                final group = list.where((c) => c['status'] == status).toList()
                  ..sort((a, b) => _dueKey(a).compareTo(_dueKey(b)));
                if (group.isEmpty) continue;
                children.add(SectionTitle(cardStatusLabels[status] ?? status, count: group.length, top: 18));
                for (final c in group) {
                  children.add(Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Appear(index: children.length, child: _card(c)),
                  ));
                }
              }
            } else {
              children.add(const SizedBox(height: 14));
              for (final c in list) {
                children.add(Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Appear(index: children.length, child: _card(c)),
                ));
              }
            }

            return ListView(
              padding: const EdgeInsets.only(top: 8, bottom: hNavClearance),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: hPage),
                  child: Appear(
                    index: 0,
                    child: ScreenTitle(
                      'Proyek',
                      trailing: [if (all.isNotEmpty) PickButton<Rec>(controller: _selection), const ProfileButton()],
                      subtitle: all.isEmpty ? 'Belum ada proyek' : '$active aktif dari $teams tim · tahan lama untuk memilih',
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                if (all.isNotEmpty)
                  PillRow(children: [
                    for (final f in _Filter.values)
                      ChoicePill(
                        label: _filterLabels[f]!,
                        count: all.where((c) => _matches(c, f)).length,
                        selected: _filter == f,
                        onTap: () {
                          _selection.clear();
                          setState(() => _filter = f);
                        },
                      ),
                  ]),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: hPage),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (all.isEmpty)
                        EmptyState(
                          pose: Pose.mikir,
                          who: Cast.koko,
                          title: 'Belum ada proyek',
                          message: 'Tambahkan proyek yang sedang diincar. Tahap, tugas, dan persyaratannya dibuat otomatis.',
                          action: PillButton(
                            label: 'Proyek baru',
                            icon: Icons.add_rounded,
                            kind: PillKind.accent,
                            onPressed: () => startNewCard(context),
                          ),
                        )
                      else if (list.isEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 14),
                          child: EmptyState(
                            compact: true,
                            pose: _filter == _Filter.selesai ? Pose.juara : Pose.tidur,
                            who: Cast.koko,
                            title: 'Kosong',
                            message: 'Belum ada proyek dengan status "${_filterLabels[_filter]}".',
                          ),
                        )
                      else
                        ...children,
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
      ),
    );
  }

  /// Tahap bertanggal paling dekat di atas; tanpa tanggal di bawah.
  String _dueKey(Map<String, dynamic> c) => (c['next_due'] as String?) ?? '9999';
}
```

### `lib/ui/decisions_screen.dart`
```dart
import 'package:flutter/material.dart';

import '../data/repositories.dart';
import '../domain/labels.dart';
import 'flows.dart';
import 'kit.dart';
import 'mascot.dart';
import 'theme.dart';
import 'widgets.dart';

/// Daftar keputusan dari semua lomba satu tim, dikelompokkan per lomba.
class TeamDecisionsScreen extends StatelessWidget {
  const TeamDecisionsScreen({super.key, required this.teamId});

  final String teamId;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Scaffold(
      body: SafeArea(
        child: Live<Rows>(
          stream: () => activityRepo.watchTeamDecisions(teamId),
          builder: (context, rows) {
            final groups = <String, List<Map<String, dynamic>>>{};
            for (final r in rows) {
              groups.putIfAbsent(r['card_id'] as String, () => []).add(r);
            }
            return ListView(
              padding: const EdgeInsets.fromLTRB(hPage, 4, hPage, 40),
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: CircleIconButton(icon: Icons.arrow_back_rounded, tooltip: 'Kembali', onPressed: () => Navigator.maybePop(context)),
                ),
                const SizedBox(height: 14),
                Text('Keputusan tim', style: context.tt.displayLarge),
                const SizedBox(height: 6),
                Text('${rows.length} keputusan dari ${groups.length} lomba. Ketuk untuk membuka lombanya.',
                    style: context.tt.bodyLarge?.copyWith(color: hc.ink3)),
                const SizedBox(height: 10),
                if (rows.isEmpty)
                  const EmptyState(
                    pose: Pose.mikir,
                    who: Cast.heksa,
                    title: 'Belum ada keputusan',
                    message: 'Pilih jenis "Keputusan" saat menulis catatan di proyek supaya hasil rapat terkumpul di sini.',
                  ),
                for (final entry in groups.entries) ...[
                  SectionTitle(entry.value.first['card_title'] as String? ?? 'Proyek', count: entry.value.length),
                  for (final d in entry.value)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: FlatCard(
                        padding: const EdgeInsets.all(14),
                        onTap: () => openCard(context, d['card_id'] as String),
                        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          IconTile(d['pinned_at'] != null ? Icons.push_pin_rounded : Icons.gavel_rounded, tone: Tone.lavender, size: 36),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(d['body'] as String? ?? '', style: context.tt.bodyLarge),
                              const SizedBox(height: 4),
                              Text(
                                '${d['author_name'] ?? 'Anggota'} · ${formatDate(parseTime(d['created_at']))}',
                                style: context.tt.bodySmall?.copyWith(color: hc.ink3),
                              ),
                            ]),
                          ),
                        ]),
                      ),
                    ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}
```

### `lib/ui/export_pdf.dart`
```dart
import 'dart:io';

import 'package:file_selector/file_selector.dart' as fs;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:open_filex/open_filex.dart';
import 'package:share_plus/share_plus.dart';

import '../data/repositories.dart';
import '../domain/report.dart';
import '../services/pdf_export.dart';
import 'budget_screen.dart';
import 'kit.dart';
import 'lomba_extras.dart';
import 'mascot.dart';
import 'theme.dart';
import 'widgets.dart';

/// Ekspor PDF lomba: laporan keikutsertaan (LPJ/SKPI) atau proposal
/// permohonan bantuan dana, dengan tiga layout, logo di sampul, kop surat,
/// dan kolom tanda tangan yang bisa diatur. Isian disimpan di lomba; kop dan
/// penanda tangan bisa dijadikan bawaan tim oleh ketua.
Future<void> openExportPdf(BuildContext context, {required String cardId, required bool canSave, bool proposal = false}) =>
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => ExportPdfScreen(cardId: cardId, canSave: canSave, proposal: proposal)),
    );

/// Bagikan berkas PDF yang sudah jadi (dipakai juga portofolio).
Future<void> showPdfReady(BuildContext context, File file) async {
  HapticFeedback.mediumImpact();
  await showHihuSheet<void>(
    context,
    builder: (sheetContext) => SheetBody(
      leading: const Mascot(Pose.juara, who: Cast.heksa, size: 84),
      title: 'PDF siap',
      message: '${file.uri.pathSegments.last}\nPeriksa lagi isinya sebelum dikirim.',
      children: [
        PillButton(
          label: 'Buka',
          icon: Icons.picture_as_pdf_rounded,
          kind: PillKind.primary,
          expand: true,
          onPressed: () async {
            final r = await OpenFilex.open(file.path, type: 'application/pdf');
            if (r.type != ResultType.done && sheetContext.mounted) {
              showMessage(sheetContext, r.type == ResultType.noAppToOpen ? 'Tidak ada app pembuka PDF' : r.message);
            }
          },
        ),
        const SizedBox(height: 10),
        PillButton(
          label: 'Bagikan (WA, email, Drive)',
          icon: Icons.ios_share_rounded,
          kind: PillKind.soft,
          expand: true,
          onPressed: () => SharePlus.instance.share(ShareParams(files: [fs.XFile(file.path, mimeType: 'application/pdf')])),
        ),
      ],
    ),
  );
}

class ExportPdfScreen extends StatefulWidget {
  const ExportPdfScreen({super.key, required this.cardId, required this.canSave, this.proposal = false});

  final String cardId;

  /// Isian disimpan ke lomba (anggota/tamu, lomba belum diarsipkan).
  final bool canSave;

  /// Langsung memilih proposal (dari layar Dana).
  final bool proposal;

  @override
  State<ExportPdfScreen> createState() => _ExportPdfScreenState();
}

class _ExportPdfScreenState extends State<ExportPdfScreen> {
  Map<String, dynamic>? _data;
  PdfKind _kind = PdfKind.laporan;
  ReportMeta _meta = const ReportMeta();
  List<Signer> _signers = const [];
  bool _signersOwn = false;
  bool _busy = false;
  final _kampus = TextEditingController();
  final _kota = TextEditingController();
  final _kepada = TextEditingController();
  final _lokasi = TextEditingController();
  final Map<String, TextEditingController> _nim = {};

  Map<String, dynamic> get _card => _data!['card'] as Map<String, dynamic>;
  bool get _isLeader => (_card['i_lead'] as int? ?? 0) == 1;
  String get _teamId => _card['team_id'] as String;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    for (final c in [_kampus, _kota, _kepada, _lokasi, ..._nim.values]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _load({bool keepInputs = false}) async {
    final data = await reportRepo.gather(widget.cardId);
    if (!mounted) return;
    final card = data['card'] as Map<String, dynamic>;
    final meta = keepInputs ? _currentMeta : ReportMeta.decode(card['report_meta'] as String?);
    final people = [...(data['team'] as List), ...(data['advisors'] as List)].cast<Map<String, dynamic>>();
    setState(() {
      _data = data;
      if (keepInputs) return;
      _meta = meta;
      _signersOwn = meta.signers.isNotEmpty;
      _signers = resolveSigners(own: meta.signers, teamDefault: decodeSigners(card['team_signers']), kepada: meta.kepada);
      if (widget.proposal || card['status'] == 'diincar' || card['status'] == 'persiapan') _kind = PdfKind.proposal;
      _kampus.text = meta.kampus.isNotEmpty ? meta.kampus : (card['institution_name'] as String? ?? '');
      _kota.text = meta.kota;
      _kepada.text = meta.kepada;
      _lokasi.text = meta.lokasi;
      for (final p in people) {
        final id = p['id'] as String?;
        if (id != null) _nim[id] = TextEditingController(text: meta.nim[id] ?? '');
      }
    });
  }

  ReportMeta get _currentMeta => _meta.copyWith(
        kampus: _kampus.text,
        kota: _kota.text,
        kepada: _kepada.text,
        lokasi: _lokasi.text,
        nim: {for (final e in _nim.entries) e.key: e.value.text},
        signers: _signersOwn ? _signers : const [],
      );

  Future<void> _generate() async {
    final data = _data;
    if (data == null) return;
    setState(() => _busy = true);
    final meta = _currentMeta;
    final budget = decodeBudget(_card['budget_table'] as String?);
    File? file;
    final ok = await runAction(context, () async {
      if (widget.canSave) await cardRepo.updateFields(widget.cardId, {'report_meta': meta.encode()});
      file = await buildLombaPdf(data: data, kind: _kind, meta: meta, budget: budget);
    });
    if (!mounted) return;
    setState(() => _busy = false);
    final result = file;
    if (ok && result != null) await showPdfReady(context, result);
  }

  // -- Tanda tangan ------------------------------------------------------------

  void _setSigners(List<Signer> next) => setState(() {
        _signers = next;
        _signersOwn = true;
      });

  Future<void> _editSigner([int? index]) async {
    final result = await showHihuSheet<Object>(context, builder: (_) => _SignerSheet(initial: index == null ? null : _signers[index]));
    if (!mounted || result == null) return;
    final next = [..._signers];
    if (result == 'hapus' && index != null) {
      next.removeAt(index);
    } else if (result == 'naik' && index != null && index > 0) {
      next.insert(index - 1, next.removeAt(index));
    } else if (result is Signer) {
      if (index == null) {
        next.add(result);
      } else {
        next[index] = result;
      }
    } else {
      return;
    }
    _setSigners(next);
  }

  Future<void> _preset() async {
    final key = await showOptionsSheet<String>(
      context,
      title: 'Pakai susunan',
      message: 'Jabatan tiap kampus atau sekolah berbeda. Susunan ini titik awal yang bisa diubah.',
      options: const [
        SheetOption('kampus', 'Kampus', Icons.account_balance_rounded,
            subtitle: 'Ketua, dosen pembimbing, BEM, wakil dekan, wakil rektor', tone: Tone.blue),
        SheetOption('sekolah', 'Sekolah', Icons.school_rounded,
            subtitle: 'Ketua, guru pembimbing, pembina OSIS, wakasek, kepala sekolah', tone: Tone.lime),
      ],
    );
    if (key != null) _setSigners([...signerPresets[key]!]);
  }

  Future<void> _saveTeamDefault() async {
    final ok = await runAction(
      context,
      () => reportRepo.setTeamReport(_teamId, signers: _signers),
      success: 'Jadi bawaan tim. Proyek lain di tim ini memakai susunan yang sama.',
    );
    if (ok) await _load(keepInputs: true);
  }

  // -- Kop ---------------------------------------------------------------------

  Future<void> _editInstitution() async {
    final name = await askText(
      context,
      title: 'Nama institusi',
      message: 'Tampil di kop surat dan sampul, mis. "Universitas Negeri Surabaya" atau "SMA Negeri 5 Malang".',
      initial: _card['institution_name'] as String?,
      capitalization: TextCapitalization.words,
    );
    if (name == null || !mounted) return;
    final ok = await runAction(context, () => reportRepo.setTeamReport(_teamId, institutionName: name));
    if (ok) await _load(keepInputs: true);
  }

  Future<void> _editInstitutionLogo() async {
    final has = _card['institution_logo'] != null;
    if (has) {
      final choice = await showOptionsSheet<String>(
        context,
        title: 'Logo institusi',
        options: const [
          SheetOption('ganti', 'Ganti logo', Icons.image_rounded, tone: Tone.blue),
          SheetOption('hapus', 'Hapus logo', Icons.delete_outline_rounded, danger: true),
        ],
      );
      if (choice == null || !mounted) return;
      if (choice == 'hapus') {
        final ok = await runAction(context, () => reportRepo.setTeamReport(_teamId, clearLogo: true));
        if (ok) await _load(keepInputs: true);
        return;
      }
    }
    final logo = await pickLogo(context);
    if (logo == null || !mounted) return;
    final ok = await runAction(context, () => reportRepo.setTeamReport(_teamId, institutionLogo: logo));
    if (ok) await _load(keepInputs: true);
  }

  Widget _field(TextEditingController c, String label, String hint) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: TextField(
          controller: c,
          textCapitalization: TextCapitalization.words,
          decoration: fieldDecoration(context, label: label, hint: hint),
        ),
      );

  Widget _choice<T>({
    required T value,
    required T group,
    required String title,
    required String subtitle,
    required IconData icon,
    required Tone tone,
    required VoidCallback onTap,
  }) {
    final hc = context.hc;
    final selected = value == group;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Pressable(
        onTap: onTap,
        semanticLabel: title,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: selected ? hc.tone(tone).soft : hc.card,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: selected ? hc.ink : hc.line, width: selected ? 2 : 1),
          ),
          child: Row(children: [
            IconTile(icon, tone: tone, size: 42),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: context.tt.titleSmall),
                Text(subtitle, style: context.tt.bodySmall?.copyWith(color: hc.ink3)),
              ]),
            ),
            if (selected) Icon(Icons.check_circle_rounded, color: hc.ink),
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final data = _data;
    if (data == null) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    final people = [...(data['team'] as List), ...(data['advisors'] as List)].cast<Map<String, dynamic>>();
    final budget = decodeBudget(_card['budget_table'] as String?);
    final institution = (_card['institution_name'] as String? ?? '').trim();
    return Scaffold(
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.fromLTRB(hPage, 4, hPage, 40), children: [
          Row(children: [
            CircleIconButton(icon: Icons.arrow_back_rounded, tooltip: 'Kembali', onPressed: () => Navigator.maybePop(context)),
            const SizedBox(width: 8),
            Expanded(child: Text('Ekspor PDF', style: context.tt.headlineMedium)),
          ]),
          const SizedBox(height: 14),
          _choice(
            value: PdfKind.laporan,
            group: _kind,
            title: 'Laporan proyek (LPJ/SKPI)',
            subtitle: 'Identitas, tim, kronologi, capaian, ringkasan SKPI, pengesahan',
            icon: Icons.description_rounded,
            tone: Tone.blue,
            onTap: () => setState(() => _kind = PdfKind.laporan),
          ),
          _choice(
            value: PdfKind.proposal,
            group: _kind,
            title: 'Proposal bantuan dana',
            subtitle: 'Sampul, pengesahan, latar belakang, deskripsi, tim, RAB, penutup',
            icon: Icons.request_quote_rounded,
            tone: Tone.lime,
            onTap: () => setState(() => _kind = PdfKind.proposal),
          ),
          const SectionTitle('Layout'),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final l in PdfLayout.values)
              ChoicePill(
                label: pdfLayoutLabels[l]!,
                selected: _meta.layout == l,
                onTap: () => setState(() => _meta = _meta.copyWith(layout: l)),
              ),
          ]),
          const SizedBox(height: 6),
          Text(pdfLayoutHints[_meta.layout]!, style: context.tt.bodySmall?.copyWith(color: hc.ink3)),
          const SectionTitle('Kop dan logo sampul'),
          FlatCard(
            padding: const EdgeInsets.all(14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Pressable(
                  onTap: _isLeader ? _editInstitutionLogo : null,
                  semanticLabel: 'Logo institusi',
                  child: LogoBadge(
                    data: _card['institution_logo'] as String?,
                    size: 52,
                    fallback: IconTile(Icons.account_balance_rounded, tone: Tone.blue, size: 52),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(institution.isEmpty ? 'Nama institusi belum diisi' : institution, style: context.tt.titleSmall),
                    Text(
                      _isLeader ? 'Ketuk logo atau ubah nama. Dipakai semua proyek di tim ini.' : 'Diatur ketua tim, dipakai semua proyek tim.',
                      style: context.tt.bodySmall?.copyWith(color: hc.ink3),
                    ),
                  ]),
                ),
                if (_isLeader) IconButton(tooltip: 'Ubah nama institusi', icon: const Icon(Icons.edit_rounded), onPressed: _editInstitution),
              ]),
              const SizedBox(height: 8),
              Text(
                'Sampul memakai logo institusi di kiri dan logo proyek atau tim di kanan. Kalau hanya ada satu, logonya di tengah.',
                style: context.tt.bodySmall?.copyWith(color: hc.ink3),
              ),
            ]),
          ),
          const SectionTitle('Isian dokumen'),
          Text('Tingkat proyek', style: context.tt.labelLarge),
          const SizedBox(height: 6),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final e in tingkatLabels.entries)
              ChoicePill(
                label: e.value,
                selected: _meta.tingkat == e.key,
                onTap: () => setState(() => _meta = _meta.tingkat == e.key ? _meta.copyWith(clearTingkat: true) : _meta.copyWith(tingkat: e.key)),
              ),
          ]),
          const SizedBox(height: 14),
          _field(_kampus, 'Kampus, sekolah, atau ormawa', 'Mis. BEM Universitas Negeri Surabaya'),
          _field(_kota, 'Kota (untuk tanggal pengesahan)', 'Mis. Surabaya'),
          _field(_lokasi, 'Tempat proyek', 'Mis. Daring, atau Universitas X, Malang'),
          if (_kind == PdfKind.proposal) _field(_kepada, 'Ditujukan kepada', 'Mis. Wakil Rektor III Bidang Kemahasiswaan'),
          SectionTitle('Tanda tangan', count: _signers.length, action: '+ Penanda tangan', onAction: () => _editSigner()),
          Text(
            _signersOwn
                ? 'Susunan khusus proyek ini.'
                : (decodeSigners(_card['team_signers']).isNotEmpty ? 'Memakai bawaan tim.' : 'Susunan sederhana. Ketuk untuk mengubah.'),
            style: context.tt.bodySmall?.copyWith(color: hc.ink3),
          ),
          const SizedBox(height: 8),
          FlatCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            child: Column(children: [
              for (var i = 0; i < _signers.length; i++)
                Pressable(
                  onTap: () => _editSigner(i),
                  semanticLabel: _signers[i].jabatan,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(children: [
                      Tag(signerGroups[_signers[i].kelompok] ?? '', tone: switch (_signers[i].kelompok) {
                        'mengetahui' => Tone.lavender,
                        'menyetujui' => Tone.coral,
                        _ => Tone.blue,
                      }),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(_signers[i].jabatan, style: context.tt.titleSmall),
                          Text(
                            _signers[i].nama.isEmpty ? 'Nama otomatis atau dikosongkan' : _signers[i].nama,
                            style: context.tt.bodySmall?.copyWith(color: hc.ink3),
                          ),
                        ]),
                      ),
                      Icon(Icons.chevron_right_rounded, color: hc.ink3),
                    ]),
                  ),
                ),
            ]),
          ),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [
            PillButton(label: 'Pakai susunan kampus/sekolah', icon: Icons.auto_fix_high_rounded, kind: PillKind.soft, onPressed: _preset),
            if (_isLeader)
              PillButton(label: 'Jadikan bawaan tim', icon: Icons.groups_rounded, kind: PillKind.soft, onPressed: _saveTeamDefault),
          ]),
          if (people.isNotEmpty) ...[
            const SectionTitle('NIM/NIP'),
            for (final p in people)
              if (_nim[p['id']] != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: TextField(
                    controller: _nim[p['id']],
                    keyboardType: TextInputType.number,
                    decoration: fieldDecoration(context, label: '${p['display_name'] ?? 'Anggota'} · ${p['peran'] ?? 'Pembimbing'}'),
                  ),
                ),
          ],
          SectionTitle(
            _kind == PdfKind.proposal ? 'Rencana anggaran (RAB)' : 'Rincian dana (opsional)',
            action: 'Ubah di Dana',
            onAction: () async {
              await openBudget(context, cardId: widget.cardId, canEdit: widget.canSave);
              if (mounted) await _load(keepInputs: true);
            },
          ),
          Text(
            budget.isEmpty
                ? 'Belum ada. Isi di Dana: biaya pendaftaran, transportasi, akomodasi, cetak, dan lainnya.'
                : '${budget.length} biaya · total ${formatRupiah(budgetTotal(budget))}',
            style: context.tt.bodyMedium?.copyWith(color: budget.isEmpty ? hc.ink3 : hc.ink),
          ),
          const SizedBox(height: 20),
          if (!widget.canSave)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text('Isian ini tidak disimpan ke proyek (proyek diarsipkan atau kamu pembimbing).',
                  style: context.tt.bodySmall?.copyWith(color: hc.ink3)),
            ),
          PillButton(
            label: 'Buat PDF',
            icon: Icons.picture_as_pdf_rounded,
            kind: PillKind.accent,
            large: true,
            expand: true,
            busy: _busy,
            onPressed: _busy ? null : _generate,
          ),
          const SizedBox(height: 8),
          Text('Data diambil dari proyek ini: tahapan, tim, pembimbing, keputusan, berkas, kriteria, dan hadiah.',
              textAlign: TextAlign.center, style: context.tt.bodySmall?.copyWith(color: hc.ink3)),
        ]),
      ),
    );
  }
}

/// Isian satu penanda tangan. Hasil: [Signer], 'hapus', 'naik', atau null.
class _SignerSheet extends StatefulWidget {
  const _SignerSheet({this.initial});

  final Signer? initial;

  @override
  State<_SignerSheet> createState() => _SignerSheetState();
}

class _SignerSheetState extends State<_SignerSheet> {
  late final _jabatan = TextEditingController(text: widget.initial?.jabatan ?? '');
  late final _nama = TextEditingController(text: widget.initial?.nama ?? '');
  late final _nomor = TextEditingController(text: widget.initial?.nomor ?? '');
  late String _group = widget.initial?.kelompok ?? 'pengusul';

  @override
  void dispose() {
    for (final c in [_jabatan, _nama, _nomor]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    if (_jabatan.text.trim().isEmpty) {
      showMessage(context, 'Jabatan wajib diisi');
      return;
    }
    Navigator.pop(context, Signer(jabatan: _jabatan.text.trim(), nama: _nama.text.trim(), nomor: _nomor.text.trim(), kelompok: _group));
  }

  @override
  Widget build(BuildContext context) {
    return SheetBody(
      title: widget.initial == null ? 'Penanda tangan baru' : 'Ubah penanda tangan',
      message: 'Nama "Ketua Tim" dan "Pembimbing" yang dikosongkan diisi otomatis dari data lomba.',
      children: [
        TextField(
          controller: _jabatan,
          autofocus: widget.initial == null,
          textCapitalization: TextCapitalization.words,
          decoration: fieldDecoration(context, label: 'Jabatan', hint: 'Mis. Wakil Dekan Bidang Kemahasiswaan'),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _nama,
          textCapitalization: TextCapitalization.words,
          decoration: fieldDecoration(context, label: 'Nama (opsional)', hint: 'Kosongkan jika belum tahu'),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _nomor,
          decoration: fieldDecoration(context, label: 'NIP/NIM (opsional)'),
        ),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final e in signerGroups.entries)
            ChoicePill(label: e.value, selected: _group == e.key, onTap: () => setState(() => _group = e.key)),
        ]),
        const SizedBox(height: 16),
        PillButton(label: 'Simpan', icon: Icons.check_rounded, kind: PillKind.primary, expand: true, onPressed: _save),
        if (widget.initial != null) ...[
          const SizedBox(height: 8),
          Row(children: [
            Expanded(child: TextButton(onPressed: () => Navigator.pop(context, 'naik'), child: const Text('Pindah ke atas'))),
            Expanded(child: TextButton(onPressed: () => Navigator.pop(context, 'hapus'), child: const Text('Hapus'))),
          ]),
        ],
      ],
    );
  }
}
```

### `lib/ui/flows.dart`
```dart
import 'package:flutter/material.dart';

import '../data/repositories.dart';
import 'card_screen.dart';
import 'kit.dart';
import 'lomba_files.dart';
import 'task_sheet.dart';
import 'todo_ai.dart';
import 'visuals.dart';
import 'steppers.dart';
import 'mascot.dart';
import 'teams_screen.dart';
import 'widgets.dart';

/// Alur yang bisa dimulai dari beberapa layar (tombol +, layar kosong, dll.).

/// Buka halaman lomba, opsional langsung ke tab tertentu. Lomba yang dibuka
/// diingat supaya muncul paling atas saat memilih lomba dari panel +.
Future<void> openCard(BuildContext context, String cardId, {int tab = cardTabSummary, String? focusTaskId}) {
  accountRepo.setSetting(_settingLastLomba, cardId);
  return Navigator.push(
    context,
    MaterialPageRoute<void>(builder: (_) => CardScreen(cardId: cardId, initialTab: tab, focusTaskId: focusTaskId)),
  );
}

Future<void> openTeam(BuildContext context, String teamId) =>
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => TeamScreen(teamId: teamId)));

/// Aksi dari panel tombol + (lihat action_panel.dart).
Future<void> runPanelAction(BuildContext context, String action) async {
  switch (action) {
    case 'tugas':
      final card = await pickLomba(context, title: 'Tugas baru untuk proyek mana?');
      if (card != null && context.mounted) {
        await openNewTaskSheet(context, cardId: card['id'] as String, teamId: card['team_id'] as String);
      }
    case 'unggah':
      final card = await pickLomba(context, title: 'Unggah ke proyek mana?');
      if (card != null && context.mounted) {
        await uploadChoiceFlow(context, cardId: card['id'] as String, teamId: card['team_id'] as String);
      }
    case 'catatan':
      final card = await pickLomba(context, title: 'Catatan untuk proyek mana?');
      if (card != null && context.mounted) await openCard(context, card['id'] as String, tab: cardTabNotes);
    case 'todo_ai':
      final card = await pickLomba(context, title: 'Susun to-do untuk proyek mana?');
      if (card != null && context.mounted) await openTodoAi(context, card['id'] as String);
    case 'lomba':
      await startNewCard(context);
    case 'guidebook':
      await startNewCard(context, withImport: true);
    case 'tim':
      await createTeamFlow(context);
    case 'gabung':
      await joinFlow(context);
  }
}

const _settingLastLomba = 'lomba_terakhir';

/// Pilih lomba tujuan. Satu lomba: langsung dipakai. Lomba yang terakhir
/// dibuka ditaruh paling atas.
Future<Map<String, dynamic>?> pickLomba(BuildContext context, {required String title}) async {
  final cards = await shareTargetRepo.watchWritableCards().first;
  final last = await accountRepo.getSetting(_settingLastLomba);
  if (!context.mounted) return null;
  if (cards.isEmpty) {
    showMessage(context, 'Belum ada lomba. Buat dulu lewat tombol + lalu Lomba.');
    return null;
  }
  if (cards.length == 1) return cards.first;
  final sorted = [...cards]..sort((a, b) => (b['id'] == last ? 1 : 0) - (a['id'] == last ? 1 : 0));
  final id = await showOptionsSheet<String>(
    context,
    title: title,
    options: [
      for (final c in sorted)
        SheetOption(
          c['id'] as String,
          c['title'] as String? ?? 'Proyek',
          kindVisual(c['kind'] as String?).icon,
          subtitle: c['id'] == last ? 'Terakhir dibuka · ${c['team_name'] ?? 'Tim'}' : c['team_name'] as String?,
          tone: kindVisual(c['kind'] as String?).tone,
        ),
    ],
  );
  if (id == null) return null;
  for (final c in cards) {
    if (c['id'] == id) return c;
  }
  return null;
}

Future<void> createTeamFlow(BuildContext context) =>
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const CreateTeamStepper()));

/// Satu kolom untuk kode tim maupun token undangan (Tesler's Law: app yang
/// membedakan, bukan pengguna).
Future<void> joinFlow(BuildContext context) async {
  final input = await askText(
    context,
    title: 'Gabung',
    message: 'Tempel kode tim (6 huruf/angka) dari ketua, atau token undangan untuk satu lomba.',
    hint: 'Mis. K7PQ2M',
    confirm: 'Gabung',
    capitalization: TextCapitalization.characters,
  );
  if (input == null || !context.mounted) return;
  await _join(context, input);
}

/// Link undangan yang membuka app: tampilkan kodenya dan minta konfirmasi
/// dulu, supaya pengguna tidak tergabung tanpa sengaja.
Future<void> joinFromLink(BuildContext context, String code) async {
  final ok = await confirmDialog(
    context,
    title: 'Gabung lewat undangan?',
    message: code.length <= 8
        ? 'Kamu diundang ke sebuah tim dengan kode ${code.toUpperCase()}.'
        : 'Kamu diundang ke sebuah lomba. Token undangan hanya berlaku untuk satu orang.',
    confirm: 'Gabung',
    danger: false,
    pose: Pose.halo,
    who: Cast.semi,
  );
  if (ok && context.mounted) await _join(context, code);
}

Future<void> _join(BuildContext context, String input) async {
  String? teamId;
  final ok = await runAction(context, () async => teamId = await teamRepo.joinWithCodeOrToken(input));
  if (!ok || !context.mounted) return;
  if (teamId != null) {
    await openTeam(context, teamId!);
  } else {
    showMessage(context, 'Undangan diterima. Lombanya muncul setelah sinkron.');
  }
}

/// Mulai lomba baru lewat stepper. Belum punya tim: ajak buat tim dulu.
/// [withImport]: langsung buka bedah guidebook dengan AI.
Future<void> startNewCard(BuildContext context, {String? teamId, bool withImport = false}) async {
  final teams = await teamRepo.watchMyTeams().first;
  if (!context.mounted) return;
  if (teams.isEmpty) {
    final create = await confirmDialog(
      context,
      title: 'Buat tim dulu',
      message: 'Setiap proyek milik satu tim, supaya tugas dan catatannya bisa dibagi.',
      confirm: 'Buat tim',
      danger: false,
      pose: Pose.mikir,
      who: Cast.semi,
    );
    if (create && context.mounted) await createTeamFlow(context);
    return;
  }
  await Navigator.push(
    context,
    MaterialPageRoute<void>(builder: (_) => NewLombaStepper(teams: teams, teamId: teamId, withImport: withImport)),
  );
}

/// Sheet card baru: nama + jenis. Template mengisi sisanya (Tesler's Law), dan
/// isinya ditampilkan sebelum dibuat supaya tidak ada kejutan.
/// Melampirkan link ke persyaratan; persyaratannya langsung selesai.
Future<void> attachLinkFlow(
  BuildContext context, {
  required String cardId,
  required String teamId,
  required String taskId,
  required String title,
}) async {
  final url = await askText(
    context,
    title: 'Lampirkan link',
    message: '"$title". Tempel link Google Drive atau lainnya. Pastikan aksesnya dibuka untuk tim.',
    hint: 'drive.google.com/...',
    confirm: 'Lampirkan',
    capitalization: TextCapitalization.none,
    keyboardType: TextInputType.url,
  );
  if (url == null || !context.mounted) return;
  await runAction(
    context,
    () => fileRepo.attachLink(
      cardId: cardId,
      teamId: teamId,
      title: title,
      url: url,
      category: 'administrasi',
      taskId: taskId,
    ),
    success: 'Terlampir. Persyaratan ditandai selesai.',
  );
}
```

### `lib/ui/gallery.dart`
```dart
import 'dart:io';

import 'package:flutter/material.dart';

import '../data/repositories.dart';
import '../domain/labels.dart';
import 'kit.dart';
import 'lomba_files.dart';
import 'mascot.dart';
import 'theme.dart';
import 'widgets.dart';

/// Galeri foto dokumentasi: satu lomba ([cardId]) atau semua lomba satu tim.
class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key, this.cardId, required this.teamId, this.canUpload = false, this.title});

  final String? cardId;
  final String teamId;
  final bool canUpload;
  final String? title;

  Future<void> _upload(BuildContext context) async {
    final id = cardId;
    if (id == null) return;
    final folderId = await folderRepo.ensureRoot(cardId: id, teamId: teamId, name: 'Dokumentasi');
    if (!context.mounted) return;
    await photoUploadFlow(context, cardId: id, teamId: teamId, folderId: folderId);
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Scaffold(
      body: SafeArea(
        child: Live<Rows>(
          stream: () => folderRepo.watchPhotos(cardId: cardId, teamId: cardId == null ? teamId : null),
          builder: (context, photos) => CustomScrollView(slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(hPage, 4, hPage, 0),
              sliver: SliverToBoxAdapter(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    CircleIconButton(icon: Icons.arrow_back_rounded, tooltip: 'Kembali', onPressed: () => Navigator.maybePop(context)),
                    const Spacer(),
                    if (canUpload && cardId != null)
                      PillButton(
                        label: 'Unggah foto',
                        icon: Icons.add_photo_alternate_rounded,
                        kind: PillKind.accent,
                        onPressed: () => _upload(context),
                      ),
                  ]),
                  const SizedBox(height: 14),
                  Text(title ?? 'Galeri', style: context.tt.displayLarge),
                  const SizedBox(height: 4),
                  Text(
                    photos.isEmpty
                        ? 'Foto dokumentasi proyek tampil di sini.'
                        : '${photos.length} foto · dikecilkan otomatis saat diunggah',
                    style: context.tt.bodyMedium?.copyWith(color: hc.ink3),
                  ),
                  const SizedBox(height: 16),
                  if (photos.isEmpty)
                    EmptyState(
                      pose: Pose.senang,
                      who: Cast.koko,
                      title: 'Belum ada foto',
                      message: canUpload && cardId != null
                          ? 'Unggah foto kegiatan, poster, atau momen pengumuman. Masuk ke folder Dokumentasi.'
                          : 'Foto dari setiap proyek tim akan dikumpulkan di sini.',
                    ),
                ]),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(hPage, 0, hPage, 40),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, mainAxisSpacing: 6, crossAxisSpacing: 6),
                delegate: SliverChildBuilderDelegate(
                  (context, i) => Pressable(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute<void>(builder: (_) => _PhotoViewer(photos: photos, initial: i)),
                    ),
                    semanticLabel: 'Foto ${photos[i]['title']}',
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: PhotoImage(photo: photos[i], thumbnail: true),
                    ),
                  ),
                  childCount: photos.length,
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Foto dari salinan offline, atau dari Storage lewat link sementara.
class PhotoImage extends StatefulWidget {
  const PhotoImage({super.key, required this.photo, this.thumbnail = false, this.fit = BoxFit.cover});

  final Map<String, dynamic> photo;
  final bool thumbnail;
  final BoxFit fit;

  @override
  State<PhotoImage> createState() => _PhotoImageState();
}

class _PhotoImageState extends State<PhotoImage> {
  // Link sementara berlaku 10 menit; disimpan 8 menit supaya tidak diminta ulang terus.
  static final _urls = <String, (String, DateTime)>{};
  Future<String>? _url;

  @override
  void initState() {
    super.initState();
    _resolve();
  }

  @override
  void didUpdateWidget(PhotoImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.photo['id'] != widget.photo['id']) _resolve();
  }

  void _resolve() {
    final path = widget.photo['storage_path'] as String?;
    if (widget.photo['local_path'] != null || path == null) {
      _url = null;
      return;
    }
    final cached = _urls[path];
    if (cached != null && DateTime.now().difference(cached.$2) < const Duration(minutes: 8)) {
      _url = Future.value(cached.$1);
      return;
    }
    _url = fileRepo.signedUrl(path).then((u) {
      _urls[path] = (u, DateTime.now());
      return u;
    });
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final cache = widget.thumbnail ? 360 : null;
    Widget broken() => Container(
          color: hc.muted,
          alignment: Alignment.center,
          child: Icon(Icons.image_not_supported_rounded, color: hc.ink3),
        );
    final local = widget.photo['local_path'] as String?;
    if (local != null) {
      return Image.file(File(local), fit: widget.fit, cacheWidth: cache, errorBuilder: (_, __, ___) => broken());
    }
    final future = _url;
    if (future == null) return broken();
    return FutureBuilder<String>(
      future: future,
      builder: (context, snap) {
        if (snap.hasError) return broken();
        if (!snap.hasData) return Container(color: hc.muted);
        return Image.network(
          snap.data!,
          fit: widget.fit,
          cacheWidth: cache,
          errorBuilder: (_, __, ___) => broken(),
          loadingBuilder: (context, child, progress) => progress == null ? child : Container(color: hc.muted),
        );
      },
    );
  }
}

class _PhotoViewer extends StatefulWidget {
  const _PhotoViewer({required this.photos, required this.initial});

  final Rows photos;
  final int initial;

  @override
  State<_PhotoViewer> createState() => _PhotoViewerState();
}

class _PhotoViewerState extends State<_PhotoViewer> {
  late final _controller = PageController(initialPage: widget.initial);
  late int _index = widget.initial;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final photo = widget.photos[_index];
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(children: [
        PageView.builder(
          controller: _controller,
          itemCount: widget.photos.length,
          onPageChanged: (i) => setState(() => _index = i),
          itemBuilder: (context, i) => InteractiveViewer(
            maxScale: 4,
            child: Center(child: PhotoImage(photo: widget.photos[i], fit: BoxFit.contain)),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
            child: Row(children: [
              CircleIconButton(
                icon: Icons.close_rounded,
                tooltip: 'Tutup',
                background: Colors.white.withValues(alpha: 0.14),
                foreground: Colors.white,
                onPressed: () => Navigator.maybePop(context),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(photo['title'] as String? ?? '', maxLines: 1, overflow: TextOverflow.ellipsis,
                      style: context.tt.titleSmall?.copyWith(color: Colors.white)),
                  Text(
                    [
                      if (photo['card_title'] != null) photo['card_title'] as String,
                      formatDate(parseTime(photo['created_at'])),
                    ].join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.tt.bodySmall?.copyWith(color: Colors.white70),
                  ),
                ]),
              ),
              CircleIconButton(
                icon: Icons.download_for_offline_rounded,
                tooltip: 'Simpan offline',
                background: Colors.white.withValues(alpha: 0.14),
                foreground: Colors.white,
                onPressed: photo['local_path'] != null ? null : () => saveOffline(context, photo),
              ),
            ]),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 24,
          child: SafeArea(
            top: false,
            child: Text('${_index + 1} / ${widget.photos.length}',
                textAlign: TextAlign.center, style: context.tt.labelLarge?.copyWith(color: Colors.white70)),
          ),
        ),
      ]),
    );
  }
}
```

### `lib/ui/home_shell.dart`
```dart
import 'kelas_screen.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/repositories.dart';
import '../services/app_events.dart';
import '../services/push.dart';
import '../services/reminders.dart';
import '../services/upload_queue.dart';
import '../update/update_check.dart';
import 'account_screen.dart';
import 'action_panel.dart';
import 'card_screen.dart';
import 'cards_screen.dart';
import 'flows.dart';
import 'kit.dart';
import 'reminder_prompt.dart';
import 'parts.dart';
import 'share_intake.dart';
import 'teams_screen.dart';
import 'theme.dart';
import 'today_screen.dart';
import 'tutorial.dart';

/// Kerangka utama: tiga tab + tombol tambah, di nav mengambang bawah
/// (jangkauan jempol, Fitts's Law). Pola tab bawah dipakai karena sudah akrab
/// dari app lain (Jakob's Law).
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

enum _Tab { today, cards, teams, kelas }

class _HomeShellState extends State<HomeShell> {
  _Tab _tab = _Tab.today;
  AvailableUpdate? _update;
  bool _menuOpen = false;

  /// Sekali saja: tujuan pemakaian menentukan tab pembuka.
  Future<void> _askGoal() async {
    final data = await Pribadi.load();
    var goal = data['goal'] as String?;
    if (goal == null && mounted) {
      goal = await showDialog<String>(
        context: context,
        builder: (c) => SimpleDialog(
          title: const Text('Mau pakai Ngambisyuk untuk apa?'),
          children: [
            for (final o in const [('kelas', 'Urusan kelas'), ('pribadi', 'Tugas pribadi'), ('tim', 'Tim dan proyek')])
              SimpleDialogOption(onPressed: () => Navigator.pop(c, o.$1), child: Text(o.$2)),
          ],
        ),
      );
      if (goal != null) await Pribadi.save({...data, 'goal': goal});
    }
    if (mounted && goal != null && goal != 'tim') setState(() => _tab = _Tab.kelas);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _askGoal());
    checkForUpdate().then((update) {
      if (mounted && update != null) setState(() => _update = update);
    });
    pendingOpenCard.addListener(_handleOpenCard);
    pendingJoinCode.addListener(_handleJoinCode);
    openProfileHook = _openAccount;
    onReminderAction = showGlobalMessage;
    AvatarBook.listen(accountRepo.watchAvatars());
    unawaited(_startServices());
    // Notifikasi atau link yang membuka app sebelum layar ini siap.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _handleOpenCard();
      _handleJoinCode();
      unawaited(_firstPrompts());
    });
  }

  /// Setelah masuk: izin notifikasi (dengan penjelasan, sekali saja), baru
  /// push disambungkan, lalu tips gestur. Berurutan supaya dialog tidak bertumpuk.
  Future<void> _firstPrompts() async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (mounted && ModalRoute.of(context)?.isCurrent == true) await askReminderPermissionOnce(context);
    await startPush();
    if (mounted && ModalRoute.of(context)?.isCurrent == true) await showGestureTutorialOnce(context);
  }

  @override
  void dispose() {
    pendingOpenCard.removeListener(_handleOpenCard);
    pendingJoinCode.removeListener(_handleJoinCode);
    if (openProfileHook == _openAccount) openProfileHook = null;
    super.dispose();
  }

  /// Layanan yang butuh login: pengingat, push, dan pembersihan berkas offline.
  Future<void> _startServices() async {
    startReminderSync();
    unawaited(rescheduleReminders());
    unawaited(offlineFiles.cleanUp());
    // Antrean unggah: hasilnya diumumkan walau layar asalnya sudah ditutup.
    uploadQueue.onFinished = (job, error) => showGlobalMessage(error == null
        ? (job.taskId == null ? 'Terunggah: ${job.title}' : 'Terunggah: ${job.title}. Persyaratan ditandai selesai.')
        : 'Gagal mengunggah ${job.title}. Buka Berkas proyek untuk mencoba lagi.');
    unawaited(uploadQueue.start());
    // Push disambungkan di _firstPrompts, setelah izin notifikasi ditanyakan.
  }

  /// Notifikasi diketuk: buka lomba di tab yang tepat, dan tugas yang
  /// dimaksud langsung ditampilkan.
  void _handleOpenCard() {
    final target = OpenTarget.decode(pendingOpenCard.value);
    if (target == null || !mounted) return;
    pendingOpenCard.value = null;
    unawaited(openCard(
      context,
      target.cardId,
      tab: target.taskId != null ? cardTabTodo : (target.noteId != null ? cardTabNotes : cardTabSummary),
      focusTaskId: target.taskId,
    ));
  }

  void _handleJoinCode() {
    final code = pendingJoinCode.value;
    if (code == null || !mounted) return;
    pendingJoinCode.value = null;
    unawaited(joinFromLink(context, code));
  }

  void _openAccount() => Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (_) => AccountScreen(
            onUpdate: (update) {
              setState(() => _update = update);
              unawaited(_openUpdate(update));
            },
          ),
        ),
      );

  Future<void> _openUpdate(AvailableUpdate update) async {
    final ok = await launchUrl(Uri.parse(update.url), mode: LaunchMode.externalApplication);
    if (!ok && mounted) showMessage(context, 'Tidak bisa membuka link unduhan');
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_menuOpen,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _closeMenu();
      },
      child: ShareIntake(
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: IndexedStack(
                index: _tab.index,
                children: [
                  TodayScreen(
                    update: _update,
                    onUpdate: _openUpdate,
                    onDismissUpdate: () => setState(() => _update = null),
                    onProfile: _openAccount,
                  ),
                  const CardsScreen(),
                  const TeamsScreen(),
                  const KelasScreen(),
                ],
              ),
            ),
            // Layar diredupkan saat panel + terbuka; ketuk di luar untuk menutup.
            Positioned.fill(
              child: IgnorePointer(
                ignoring: !_menuOpen,
                child: AnimatedOpacity(
                  opacity: _menuOpen ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: GestureDetector(
                    onTap: _closeMenu,
                    child: ColoredBox(color: Colors.black.withValues(alpha: 0.45)),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: LayoutBuilder(builder: (context, box) {
                    final panelWidth = (box.maxWidth - 74).clamp(240.0, 420.0);
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Satu wadah gelap: tab bar yang sama tumbuh ke atas menjadi
                        // panel aksi, jadi mata mengikuti satu benda (opsi A).
                        _MorphBar(
                          open: _menuOpen,
                          panelWidth: panelWidth,
                          onPick: _pick,
                          nav: _FloatingNav(current: _tab, onSelect: (t) => setState(() => _tab = t)),
                        ),
                        const SizedBox(width: 10),
                        // Satu-satunya elemen lime di bar: aksi utama mudah ditemukan (Von Restorff).
                        // Tombol + berputar menjadi × selama panel terbuka.
                        AnimatedRotation(
                          turns: _menuOpen ? 0.125 : 0,
                          duration: const Duration(milliseconds: 260),
                          curve: Curves.easeOutBack,
                          child: CircleIconButton(
                            icon: Icons.add_rounded,
                            tooltip: _menuOpen ? 'Tutup' : 'Tambah',
                            size: 64,
                            background: Brand.lime,
                            foreground: Brand.ink,
                            onPressed: () => setState(() => _menuOpen = !_menuOpen),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }

  void _closeMenu() {
    if (_menuOpen) setState(() => _menuOpen = false);
  }

  Future<void> _pick(String action) async {
    _closeMenu();
    await runPanelAction(context, action);
  }
}

/// Wadah gelap tab bar. Saat tombol + ditekan, wadah yang sama melebar dan
/// meninggi; ubin aksi muncul berurutan di atas baris tab. Saat ditutup, ubin
/// memudar dulu, lalu wadah menyusut kembali.
class _MorphBar extends StatefulWidget {
  const _MorphBar({required this.open, required this.panelWidth, required this.onPick, required this.nav});

  final bool open;
  final double panelWidth;
  final ValueChanged<String> onPick;
  final Widget nav;

  @override
  State<_MorphBar> createState() => _MorphBarState();
}

class _MorphBarState extends State<_MorphBar> {
  static const _grow = Duration(milliseconds: 320);
  static const _fadeOut = Duration(milliseconds: 140);

  late bool _panel = widget.open;
  Timer? _hide;

  @override
  void didUpdateWidget(_MorphBar old) {
    super.didUpdateWidget(old);
    if (widget.open == old.open) return;
    _hide?.cancel();
    if (widget.open) {
      setState(() => _panel = true);
    } else {
      // Ubin memudar dulu, baru wadahnya menyusut.
      _hide = Timer(_fadeOut, () {
        if (mounted) setState(() => _panel = false);
      });
    }
  }

  @override
  void dispose() {
    _hide?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final reduce = MediaQuery.disableAnimationsOf(context);
    return AnimatedContainer(
      duration: reduce ? Duration.zero : const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(color: hc.anchor, borderRadius: BorderRadius.circular(_panel ? 30 : 99)),
      child: AnimatedSize(
        duration: reduce ? Duration.zero : _grow,
        curve: Curves.easeOutCubic,
        alignment: Alignment.bottomCenter,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          if (_panel)
            SizedBox(
              width: widget.panelWidth - 12,
              child: ActionPanel(visible: widget.open, onPick: widget.onPick),
            ),
          widget.nav,
        ]),
      ),
    );
  }
}

class _FloatingNav extends StatelessWidget {
  const _FloatingNav({required this.current, required this.onSelect});

  final _Tab current;
  final ValueChanged<_Tab> onSelect;

  static const _items = [
    (_Tab.today, 'Hari ini', Icons.today_rounded),
    (_Tab.cards, 'Proyek', Icons.emoji_events_rounded),
    (_Tab.teams, 'Tim', Icons.groups_rounded),
    (_Tab.kelas, 'Kelas', Icons.school_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    // Layar sempit atau huruf diperbesar: label disembunyikan supaya bar tidak meluber.
    final compact = MediaQuery.sizeOf(context).width < 370 || MediaQuery.textScalerOf(context).scale(14) > 16;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final item in _items) ...[
          if (item.$1 != _Tab.today) const SizedBox(width: 4),
          _NavItem(
            label: item.$2,
            icon: item.$3,
            selected: item.$1 == current,
            showLabel: !compact,
            onTap: () => onSelect(item.$1),
          ),
        ],
      ],
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.showLabel,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final bool showLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final fg = selected ? hc.anchor : hc.onAnchorMuted;
    return Semantics(
      selected: selected,
      button: true,
      label: label,
      excludeSemantics: true,
      child: Pressable(
        onTap: onTap,
        haptic: true,
        scale: 0.92,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          height: 52,
          padding: EdgeInsets.symmetric(horizontal: selected ? 18 : 15),
          decoration: BoxDecoration(
            color: selected ? hc.onAnchor : Colors.transparent,
            borderRadius: BorderRadius.circular(99),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 22, color: fg),
            // Label hanya pada tab aktif: posisi jelas tanpa memenuhi bar.
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              child: selected && showLabel
                  ? Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Text(label, style: context.tt.labelLarge?.copyWith(color: fg)),
                    )
                  : const SizedBox.shrink(),
            ),
          ]),
        ),
      ),
    );
  }
}
```

### `lib/ui/import_ai.dart`
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/repositories.dart';
import '../domain/guidebook_import.dart';
import '../domain/labels.dart';
import '../domain/templates.dart';
import 'kit.dart';
import 'mascot.dart';
import 'theme.dart';
import 'widgets.dart';

/// Bedah guidebook dengan AI pilihan pengguna (ChatGPT, Gemini, dll.):
/// salin prompt, tempel hasilnya, cek pratinjau, lalu terapkan.
///
/// Dengan [cardId]: hasilnya langsung diterapkan ke lomba itu.
/// Tanpa [cardId]: layar ditutup dengan [GuidebookImport] (dipakai stepper lomba baru).
class ImportGuidebookScreen extends StatefulWidget {
  const ImportGuidebookScreen({super.key, this.cardId, this.teamId});

  final String? cardId;
  final String? teamId;

  @override
  State<ImportGuidebookScreen> createState() => _ImportGuidebookScreenState();
}

class _ImportGuidebookScreenState extends State<ImportGuidebookScreen> with WidgetsBindingObserver {
  final _answer = TextEditingController();
  GuidebookImport? _result;
  String? _error;
  bool _replaceStages = true;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _answer.dispose();
    super.dispose();
  }

  /// Kembali dari app AI dengan jawaban di clipboard: langsung dibaca, tidak
  /// perlu menekan tombol tempel.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || _answer.text.trim().isNotEmpty || _result != null) return;
    Clipboard.getData(Clipboard.kTextPlain).then((data) {
      final text = data?.text ?? '';
      if (!mounted || text == guidebookPrompt || !text.contains('{') || !text.contains('tahapan')) return;
      _answer.text = text;
      _read();
      if (_result != null) showMessage(context, 'Jawaban AI dari clipboard sudah dibaca. Cek pratinjaunya.');
    });
  }

  Future<void> _copyPrompt() async {
    await Clipboard.setData(const ClipboardData(text: guidebookPrompt));
    if (mounted) showMessage(context, 'Prompt disalin. Tempel di AI, lalu lampirkan guidebook-nya.');
  }

  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text;
    if (text == null || text.isEmpty) {
      if (mounted) showMessage(context, 'Clipboard kosong');
      return;
    }
    _answer.text = text;
    _read();
  }

  void _read() {
    setState(() {
      try {
        final result = parseGuidebookJson(_answer.text);
        if (result.isEmpty) {
          _error = 'Jawaban terbaca, tapi isinya kosong. Pastikan guidebook ikut dikirim ke AI.';
          _result = null;
        } else {
          _result = result;
          _error = null;
        }
      } on FormatException catch (e) {
        _result = null;
        _error = e.message;
      }
    });
  }

  Future<void> _apply() async {
    final result = _result;
    if (result == null) return;
    final cardId = widget.cardId;
    final teamId = widget.teamId;
    if (cardId == null || teamId == null) {
      Navigator.pop(context, result);
      return;
    }
    setState(() => _busy = true);
    final ok = await runAction(
      context,
      () => lombaExtras.applyImport(cardId: cardId, teamId: teamId, data: result, replaceStages: _replaceStages),
      success: 'Isi guidebook diterapkan',
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) Navigator.pop(context, result);
  }

  Future<void> _open(String url) async {
    final ok = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    if (!ok && mounted) showMessage(context, 'Tidak bisa membuka $url');
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final result = _result;
    Widget step(int n, String title, String body, List<Widget> actions) => FlatCard(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: hc.ink, shape: BoxShape.circle),
                child: Text('$n', style: context.tt.labelLarge?.copyWith(color: hc.paper)),
              ),
              const SizedBox(width: 10),
              Expanded(child: Text(title, style: context.tt.titleMedium)),
            ]),
            const SizedBox(height: 8),
            Text(body, style: context.tt.bodyMedium?.copyWith(color: hc.ink2)),
            if (actions.isNotEmpty) ...[
              const SizedBox(height: 12),
              Wrap(spacing: 8, runSpacing: 8, children: actions),
            ],
          ]),
        );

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
              Expanded(child: Text('Bedah guidebook', style: context.tt.displayLarge)),
              const Mascot(Pose.baca, who: Cast.heksa, size: 72),
            ]),
            const SizedBox(height: 6),
            Text(
              'AI membaca guidebook, app mengisi tahapan, tanggal, persyaratan, kriteria, dan hadiah. '
              'Gratis, pakai akun AI-mu sendiri.',
              style: context.tt.bodyLarge?.copyWith(color: hc.ink3),
            ),
            const SizedBox(height: 16),
            step(1, 'Salin prompt', 'Prompt ini meminta AI menjawab dalam format yang dibaca app.', [
              PillButton(label: 'Salin prompt', icon: Icons.content_copy_rounded, kind: PillKind.accent, onPressed: _copyPrompt),
            ]),
            const SizedBox(height: 10),
            step(2, 'Kirim ke AI bersama guidebook', 'Tempel prompt, lalu lampirkan PDF guidebook atau tempel isinya di bawah prompt.', [
              PillButton(label: 'ChatGPT', icon: Icons.open_in_new_rounded, kind: PillKind.soft, onPressed: () => _open('https://chatgpt.com')),
              PillButton(label: 'Gemini', icon: Icons.open_in_new_rounded, kind: PillKind.soft, onPressed: () => _open('https://gemini.google.com/app')),
              PillButton(label: 'Claude', icon: Icons.open_in_new_rounded, kind: PillKind.soft, onPressed: () => _open('https://claude.ai')),
            ]),
            const SizedBox(height: 10),
            step(3, 'Tempel jawaban AI', 'Salin seluruh jawabannya (termasuk tanda { dan }), lalu tempel di sini.', [
              PillButton(label: 'Tempel dari clipboard', icon: Icons.content_paste_rounded, kind: PillKind.accent, onPressed: _paste),
            ]),
            const SizedBox(height: 10),
            TextField(
              controller: _answer,
              minLines: 3,
              maxLines: 8,
              style: context.tt.bodySmall,
              decoration: fieldDecoration(context, hint: '{ "nama_lomba": ... }'),
              onChanged: (_) => setState(() => _error = null),
            ),
            const SizedBox(height: 10),
            PillButton(label: 'Baca hasil', icon: Icons.auto_awesome_rounded, kind: PillKind.primary, expand: true, onPressed: _read),
            if (_error != null) ...[
              const SizedBox(height: 12),
              FlatCard(
                color: hc.tone(Tone.coral).soft,
                padding: const EdgeInsets.all(14),
                child: Text(_error!, style: context.tt.bodyMedium?.copyWith(color: hc.tone(Tone.coral).ink)),
              ),
            ],
            if (result != null) ...[
              const SectionTitle('Pratinjau'),
              _Preview(data: result),
              if (widget.cardId != null && result.stages.isNotEmpty) ...[
                const SizedBox(height: 12),
                FlatCard(
                  padding: const EdgeInsets.fromLTRB(14, 6, 8, 6),
                  child: Row(children: [
                    Expanded(
                      child: Text('Ganti tahapan proyek dengan tahapan dari guidebook',
                          style: context.tt.bodyMedium),
                    ),
                    Switch(value: _replaceStages, onChanged: (v) => setState(() => _replaceStages = v)),
                  ]),
                ),
              ],
              const SizedBox(height: 16),
              PillButton(
                label: widget.cardId == null ? 'Pakai hasil ini' : 'Terapkan ke proyek',
                icon: Icons.check_rounded,
                kind: PillKind.accent,
                large: true,
                expand: true,
                busy: _busy,
                onPressed: _apply,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Preview extends StatelessWidget {
  const _Preview({required this.data});

  final GuidebookImport data;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    Widget group(String title, List<String> items) => items.isEmpty
        ? const SizedBox.shrink()
        : Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: context.tt.labelLarge?.copyWith(color: hc.ink3)),
              const SizedBox(height: 4),
              for (final i in items) Text('• $i', style: context.tt.bodyMedium),
            ]),
          );
    return FlatCard(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (data.title != null) Text(data.title!, style: context.tt.titleLarge),
        Wrap(spacing: 6, runSpacing: 6, children: [
          if (data.kind != null) Tag(cardKindLabels[data.kind] ?? data.kind!, tone: Tone.blue),
          if (data.organizer != null) Tag(data.organizer!, icon: Icons.apartment_rounded),
        ]),
        if (data.theme != null) ...[
          const SizedBox(height: 8),
          Text('Tema: ${data.theme}', style: context.tt.bodyMedium),
        ],
        group('Tahapan', [
          for (final s in data.stages)
            [
              '${s.title}${s.due == null ? '' : ' — ${formatDate(s.due, withTime: s.due!.hour != 23)}'}',
              if (s.criteria.isNotEmpty) '${s.criteria.length} kriteria khusus',
              if (s.deliverables.isNotEmpty) 'berkas: ${s.deliverables.join(', ')}',
            ].join(' · '),
        ]),
        group('Persyaratan (jadi to-do yang selesai saat dilampiri)', data.requirements),
        group('Berkas wajib', data.deliverables),
        group('Kriteria penilaian', [
          for (final c in data.criteria) '${c.name}${c.weight == null ? '' : ' (${formatWeight(c.weight)}%)'}',
        ]),
        group('Hadiah', [for (final p in data.prizes) '${p.rank}: ${p.prize}']),
        group('Catatan penting (disimpan sebagai catatan)', data.notes),
      ]),
    );
  }
}
```

### `lib/ui/kelas_screen.dart`
```dart
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

import '../data/backend.dart';

/// Data lokal per akun: tujuan pemakaian dan to-do pribadi (tidak disinkron).
class Pribadi {
  static Future<File> _file() async => File(
      '${(await getApplicationDocumentsDirectory()).path}/pribadi_${supabase.auth.currentUser?.id}.json');

  static Future<Map<String, dynamic>> load() async {
    final f = await _file();
    if (!await f.exists()) return {};
    return jsonDecode(await f.readAsString()) as Map<String, dynamic>;
  }

  static Future<void> save(Map<String, dynamic> data) async => (await _file()).writeAsString(jsonEncode(data));
}

Future<String?> _ask(BuildContext context, String title) {
  var value = '';
  return showDialog<String>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(title),
      content: TextField(autofocus: true, onChanged: (v) => value = v),
      actions: [FilledButton(onPressed: () => Navigator.pop(c, value.trim()), child: const Text('Simpan'))],
    ),
  ).then((v) => (v ?? '').isEmpty ? null : v);
}

class KelasScreen extends StatefulWidget {
  const KelasScreen({super.key});

  @override
  State<KelasScreen> createState() => _KelasScreenState();
}

class _KelasScreenState extends State<KelasScreen> {
  List<Map<String, dynamic>> _classes = [];
  Map<String, dynamic> _local = {};
  String? _error;

  List<dynamic> get _todos => _local.putIfAbsent('todos', () => <dynamic>[]) as List<dynamic>;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    try {
      _local = await Pribadi.load();
      if (mounted) setState(() {});
      final rows = await supabase.from('classes').select('*, class_members(*), class_tasks(*)').order('created_at');
      if (mounted) {
        setState(() {
          _classes = rows;
          _error = null;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = 'Kelas belum bisa dimuat (butuh internet).');
    }
  }

  Future<void> _run(Future<dynamic> Function() action) async {
    try {
      await action();
      await _reload();
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal: $e')));
    }
  }

  Future<void> _enter({required bool create}) async {
    final first = await _ask(context, create ? 'Nama kelas' : 'Kode kelas');
    if (first == null || !mounted) return;
    final me = await _ask(context, 'Namamu di kelas');
    if (me == null) return;
    await _run(() => supabase.rpc(create ? 'create_class' : 'join_class',
        params: {create ? 'p_name' : 'p_code': first, 'p_me': me}));
  }

  Future<void> _shuffle(String id) async {
    final n = int.tryParse(await _ask(context, 'Jumlah kelompok') ?? '');
    if (n == null) return;
    await _run(() => supabase.rpc('shuffle_class', params: {'p_class': id, 'p_groups': n}));
  }

  String? get _me => supabase.auth.currentUser?.id;

  Future<dynamic> _remove(Map<String, dynamic> k, String user) async =>
      supabase.from('class_members').delete().eq('class_id', k['id'] as String).eq('user_id', user);

  Future<bool> _sure(String question) async =>
      await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(title: Text(question), actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Batal')),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Ya')),
        ]),
      ) ??
      false;

  Future<DateTime?> _date() => showDatePicker(
      context: context, firstDate: DateTime(2026), lastDate: DateTime(2035), helpText: 'Tenggat (boleh batal)');

  Future<void> _addTask(String id) async {
    final title = await _ask(context, 'Judul tugas');
    if (title == null || !mounted) return;
    final due = await _date();
    await _run(() async => supabase
        .from('class_tasks')
        .insert({'class_id': id, 'title': title, 'due': due?.toIso8601String().substring(0, 10)}));
  }

  Widget _class(Map<String, dynamic> k) {
    final members = [...k['class_members'] as List<dynamic>]
      ..sort((a, b) => ((a['group_no'] ?? 0) as int).compareTo((b['group_no'] ?? 0) as int));
    return Card(
      child: ExpansionTile(
        title: Text(k['name'] as String),
        subtitle: Text('Kode ${k['code']} · ${members.length} anggota'),
        children: [
          for (final m in members)
            ListTile(
              dense: true,
              title: Text(m['display_name'] as String),
              subtitle: Text(m['user_id'] == k['owner']
                  ? 'Komting'
                  : m['group_no'] == null
                      ? 'Belum ada kelompok'
                      : 'Kelompok ${m['group_no']}'),
              trailing: k['owner'] != _me || m['user_id'] == _me
                  ? null
                  : PopupMenuButton<String>(
                      onSelected: (v) async {
                        if (!await _sure('${v == 'komting' ? 'Jadikan komting' : 'Keluarkan'}: ${m['display_name']}?')) return;
                        await _run(() => v == 'komting'
                            ? supabase.rpc('transfer_class', params: {'p_class': k['id'], 'p_user': m['user_id']})
                            : _remove(k, m['user_id'] as String));
                      },
                      itemBuilder: (_) => const [
                        PopupMenuItem(value: 'komting', child: Text('Jadikan komting')),
                        PopupMenuItem(value: 'keluarkan', child: Text('Keluarkan')),
                      ],
                    ),
            ),
          for (final t in k['class_tasks'] as List<dynamic>)
            ListTile(
              leading: const Icon(Icons.assignment_outlined),
              title: Text(t['title'] as String),
              subtitle: t['due'] == null ? null : Text('Tenggat ${t['due']}'),
              trailing: k['owner'] != _me
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => _run(() => supabase.from('class_tasks').delete().eq('id', t['id'] as String)),
                    ),
            ),
          if (k['owner'] == _me)
            Wrap(children: [
              TextButton(onPressed: () => _addTask(k['id'] as String), child: const Text('Tambah tugas')),
              TextButton(onPressed: () => _shuffle(k['id'] as String), child: const Text('Acak kelompok')),
              TextButton(
                onPressed: () async {
                  if (await _sure('Hapus kelas ${k['name']}?')) {
                    await _run(() => supabase.from('classes').delete().eq('id', k['id'] as String));
                  }
                },
                child: const Text('Hapus kelas'),
              ),
            ])
          else
            TextButton(
              onPressed: () async {
                if (await _sure('Keluar dari ${k['name']}?')) await _run(() => _remove(k, _me!));
              },
              child: const Text('Keluar kelas'),
            ),
        ],
      ),
    );
  }

  Future<void> _saveTodos() async {
    setState(() {});
    await Pribadi.save(_local);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: RefreshIndicator(
        onRefresh: _reload,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
          children: [
            Text('Kelas', style: Theme.of(context).textTheme.headlineSmall),
            if (_error != null) Text(_error!),
            for (final k in _classes) _class(k),
            Wrap(spacing: 8, children: [
              FilledButton(onPressed: () => _enter(create: true), child: const Text('Buat kelas')),
              OutlinedButton(onPressed: () => _enter(create: false), child: const Text('Gabung kelas')),
            ]),
            TextButton(
              onPressed: () async {
                final goal = await showDialog<String>(
                  context: context,
                  builder: (c) => SimpleDialog(title: const Text('Tab pembuka'), children: [
                    for (final o in const [('kelas', 'Kelas dan pribadi'), ('tim', 'Hari ini')])
                      SimpleDialogOption(onPressed: () => Navigator.pop(c, o.$1), child: Text(o.$2)),
                  ]),
                );
                if (goal == null) return;
                _local['goal'] = goal;
                await Pribadi.save(_local);
              },
              child: const Text('Ubah tujuan pemakaian'),
            ),
            const SizedBox(height: 24),
            Text('Pribadi (hanya di HP ini)', style: Theme.of(context).textTheme.titleLarge),
            for (final t in _todos)
              CheckboxListTile(
                title: Text(t['text'] as String),
                subtitle: t['due'] == null ? null : Text('Tenggat ${t['due']}'),
                value: t['done'] as bool,
                onChanged: (v) {
                  t['done'] = v;
                  _saveTodos();
                },
                secondary: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    _todos.remove(t);
                    _saveTodos();
                  },
                ),
              ),
            TextButton(
              onPressed: () async {
                final text = await _ask(context, 'To-do baru');
                if (text == null || !mounted) return;
                final due = await _date();
                _todos.add({'text': text, 'done': false, 'due': due?.toIso8601String().substring(0, 10)});
                await _saveTodos();
              },
              child: const Text('Tambah to-do'),
            ),
          ],
        ),
      ),
    );
  }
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
    showMessage(context, 'Kamu perlu jadi anggota tim untuk menduplikat proyek');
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
    success: 'Proyek disalin. Atur tanggal tahapan yang baru.',
  );
  return ok ? newId : null;
}
```

### `lib/ui/lomba_files.dart`
```dart
import 'dart:typed_data';

import 'package:file_selector/file_selector.dart' as fs;
import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/backend.dart';
import '../data/repositories.dart';
import '../domain/labels.dart';
import '../domain/text_clean.dart';
import '../services/camera.dart';
import '../services/image_tools.dart';
import '../services/photo_picker.dart';
import '../services/upload_queue.dart';
import 'file_preview.dart';
import 'gallery.dart';
import 'kit.dart';
import 'mascot.dart';
import 'parts.dart';
import 'selection.dart';
import 'theme.dart';
import 'widgets.dart';

/// Berkas lomba dalam folder bertingkat seperti Drive: tampilan daftar atau
/// kotak, thumbnail gambar, dan pratinjau gambar/PDF di dalam app. Unggahan
/// masuk antrean: tetap jalan walau layar ditutup dan menunggu saat offline.
/// Unggahan bisa disimpan offline per berkas; salinannya dibersihkan saat
/// lomba diarsipkan atau dihapus.

/// Batas yang memicu peringatan berkas offline di HP.
const offlineWarnBytes = 500 * 1024 * 1024;

const _settingView = 'tampilan_berkas';

String formatBytes(num bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(0)} KB';
  if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
}

IconData fileIcon(Map<String, dynamic> f) {
  if (f['kind'] == 'link') return Icons.link_rounded;
  final mime = f['mime_type'] as String? ?? '';
  if (mime.startsWith('image/')) return Icons.image_rounded;
  if (mime.contains('pdf')) return Icons.picture_as_pdf_rounded;
  if (mime.contains('sheet') || mime.contains('excel')) return Icons.table_chart_rounded;
  if (mime.contains('presentation') || mime.contains('powerpoint')) return Icons.slideshow_rounded;
  return Icons.description_rounded;
}


// ---------------------------------------------------------------------------
// Penjelajah berkas (tab Berkas dan layar folder)
// ---------------------------------------------------------------------------

/// Layar satu folder (dibuka dari tab Berkas).
class FolderScreen extends StatelessWidget {
  const FolderScreen({super.key, required this.cardId, required this.teamId, this.folderId, required this.readOnly});

  final String cardId;
  final String teamId;

  /// null = akar lomba.
  final String? folderId;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FilesBrowser(cardId: cardId, teamId: teamId, folderId: folderId, readOnly: readOnly),
      ),
    );
  }
}

/// Isi satu folder: folder dan berkas dalam tampilan daftar atau kotak,
/// ditambah berkas yang masih di antrean unggah. Tahan lama (atau tombol
/// Pilih) untuk memilih folder maupun berkas, lalu jalankan aksi sekaligus.
class FilesBrowser extends StatefulWidget {
  const FilesBrowser({
    super.key,
    required this.cardId,
    required this.teamId,
    this.folderId,
    required this.readOnly,
    this.embedded = false,
  });

  final String cardId;
  final String teamId;
  final String? folderId;
  final bool readOnly;

  /// Di dalam tab halaman lomba: tanpa tombol kembali dan judul besar.
  final bool embedded;

  @override
  State<FilesBrowser> createState() => _FilesBrowserState();
}

class _FilesBrowserState extends State<FilesBrowser> {
  String get cardId => widget.cardId;
  String get teamId => widget.teamId;
  String? get folderId => widget.folderId;
  bool get readOnly => widget.readOnly;

  final _selection = SelectionController<Map<String, dynamic>>();
  late final _actions = _bulkActions();
  Map<String, Map<String, dynamic>> _all = const {};

  @override
  void dispose() {
    _selection.dispose();
    super.dispose();
  }

  static bool _isFolder(Map<String, dynamic> item) => item['_type'] == 'folder';

  List<BulkAction<Map<String, dynamic>>> _bulkActions() {
    String what(List<Map<String, dynamic>> items) {
      if (items.length == 1) return '"${items.first['title'] ?? items.first['name']}"';
      final folders = items.where(_isFolder).length;
      final files = items.length - folders;
      return [if (folders > 0) '$folders folder', if (files > 0) '$files berkas'].join(' dan ');
    }

    return [
      BulkAction(
        label: 'Buka',
        icon: Icons.open_in_new_rounded,
        single: true,
        run: (context, items) async {
          final item = items.first;
          if (_isFolder(item)) {
            await _openFolder(context, item['id'] as String);
          } else {
            await openLombaFile(context, item);
          }
          return true;
        },
      ),
      if (!readOnly)
        BulkAction(
          label: 'Pindahkan',
          icon: Icons.drive_file_move_rounded,
          tone: Tone.blue,
          run: (context, items) async {
            final excluded = <String>{};
            for (final f in items.where(_isFolder)) {
              excluded
                ..add(f['id'] as String)
                ..addAll(await folderRepo.descendants(f['id'] as String));
            }
            if (!context.mounted) return false;
            final target = await pickFolder(context, cardId: cardId, title: 'Pindahkan ${what(items)} ke', excluded: excluded);
            if (target == null || !context.mounted) return false;
            return runAction(context, () async {
              for (final f in items) {
                if (_isFolder(f)) {
                  await folderRepo.moveFolder(f['id'] as String, target.isEmpty ? null : target);
                } else {
                  await folderRepo.moveFile(f['id'] as String, target.isEmpty ? null : target);
                }
              }
            }, success: '${what(items)} dipindahkan');
          },
        ),
      if (!readOnly)
        BulkAction(
          label: 'Ganti nama',
          icon: Icons.edit_rounded,
          single: true,
          run: (context, items) async {
            final item = items.first;
            final folder = _isFolder(item);
            final current = (folder ? item['name'] : item['title']) as String? ?? '';
            final value = await askText(context, title: folder ? 'Ganti nama folder' : 'Ganti nama berkas', initial: current);
            if (value == null || value.trim().isEmpty || !context.mounted) return false;
            return runAction(
              context,
              () => folder ? folderRepo.rename(item['id'] as String, value) : fileRepo.rename(item['id'] as String, value),
            );
          },
        ),
      BulkAction(
        label: 'Simpan offline',
        icon: Icons.download_for_offline_rounded,
        tone: Tone.lime,
        when: (items) => items.any((f) => !_isFolder(f) && f['kind'] == 'upload' && f['local_path'] == null),
        run: (context, items) async {
          for (final f in items.where((f) => !_isFolder(f) && f['kind'] == 'upload' && f['local_path'] == null)) {
            if (!context.mounted) break;
            await saveOffline(context, f);
          }
          return true;
        },
      ),
      BulkAction(
        label: 'Hapus salinan offline',
        icon: Icons.cloud_off_rounded,
        when: (items) => items.every((f) => !_isFolder(f) && f['local_path'] != null),
        run: (context, items) => runAction(context, () async {
          for (final f in items) {
            await offlineFiles.remove(f['id'] as String);
          }
        }, success: 'Salinan offline dihapus'),
      ),
      if (!readOnly)
        BulkAction(
          label: 'Hapus',
          icon: Icons.delete_outline_rounded,
          danger: true,
          run: (context, items) async {
            final hasFolder = items.any(_isFolder);
            final ok = await confirmDialog(
              context,
              title: 'Hapus ${what(items)}?',
              message: [
                if (items.any((f) => !_isFolder(f))) 'Berkas unggahan dihapus untuk semua anggota tim; link dihapus dari lomba.',
                if (hasFolder) 'Isi folder yang dihapus pindah ke folder di atasnya, tidak ikut terhapus.',
              ].join(' '),
              confirm: 'Hapus',
            );
            if (!ok || !context.mounted) return false;
            return runAction(context, () async {
              for (final f in items) {
                if (_isFolder(f)) {
                  await folderRepo.delete(f['id'] as String);
                } else {
                  await fileRepo.delete(f);
                }
              }
            }, success: '${what(items)} dihapus');
          },
        ),
    ];
  }

  Future<void> _openFolder(BuildContext context, String id) => Navigator.push(
        context,
        MaterialPageRoute<void>(builder: (_) => FolderScreen(cardId: cardId, teamId: teamId, folderId: id, readOnly: readOnly)),
      );

  @override
  Widget build(BuildContext context) {
    return SelectionScope<Map<String, dynamic>>(
      controller: _selection,
      actions: _actions,
      noun: 'item',
      all: () => _all,
      child: Live<String?>(
        stream: () => accountRepo.watchSetting(_settingView),
        builder: (context, view) => Live<Rows>(
          stream: () => folderRepo.watchChildren(cardId, folderId),
          builder: (context, folderRows) => Live<Rows>(
            stream: () => folderRepo.watchFiles(cardId, folderId),
            builder: (context, files) {
              final folders = [for (final f in folderRows) {...f, '_type': 'folder', 'title': f['name']}];
              _all = {
                for (final f in folders) 'folder:${f['id']}': f,
                for (final f in files) 'file:${f['id']}': f,
              };
              _selection.sync(_all);
              final grid = view == 'kotak';
              return ValueListenableBuilder<List<UploadJob>>(
                valueListenable: uploadQueue.jobs,
                builder: (context, jobs, _) {
                  final pending = jobs.where((j) => j.cardId == cardId && j.folderId == folderId).toList();
                  return ListView(
                    padding: EdgeInsets.fromLTRB(hPage, widget.embedded ? 12 : 4, hPage, widget.embedded ? 120 : 40),
                    children: [
                      _header(context, grid),
                      const SizedBox(height: 14),
                      if (folders.isEmpty && files.isEmpty && pending.isEmpty)
                        EmptyState(
                          pose: Pose.baca,
                          who: Cast.koko,
                          compact: true,
                          title: folderId == null ? 'Belum ada berkas' : 'Folder kosong',
                          message: readOnly
                              ? 'Belum ada isi.'
                              : 'Tekan + untuk membuat folder, memotret, mengunggah, atau menempel link Drive.',
                        ),
                      for (final job in pending) _PendingRow(job: job),
                      if (grid)
                        _grid(context, folders, files)
                      else ...[
                        for (final f in folders)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: BulkItem<Map<String, dynamic>>(
                              controller: _selection,
                              id: 'folder:${f['id']}',
                              item: f,
                              radius: 20,
                              child: _FolderRow(folder: f, onTap: () => _openFolder(context, f['id'] as String)),
                            ),
                          ),
                        if (files.isNotEmpty)
                          FlatCard(
                            padding: const EdgeInsets.all(6),
                            child: Column(children: [
                              for (final f in files)
                                BulkItem<Map<String, dynamic>>(
                                  controller: _selection,
                                  id: 'file:${f['id']}',
                                  item: f,
                                  row: true,
                                  radius: 18,
                                  child: FileRow(file: f, readOnly: readOnly, selectable: true),
                                ),
                            ]),
                          ),
                      ],
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context, bool grid) {
    final hc = context.hc;
    final buttons = <Widget>[
      CircleIconButton(
        icon: grid ? Icons.view_list_rounded : Icons.grid_view_rounded,
        tooltip: grid ? 'Tampilan daftar' : 'Tampilan kotak',
        onPressed: () => accountRepo.setSetting(_settingView, grid ? 'daftar' : 'kotak'),
      ),
      const SizedBox(width: 8),
      PickButton<Map<String, dynamic>>(controller: _selection),
      const SizedBox(width: 8),
      CircleIconButton(
        icon: Icons.photo_library_rounded,
        tooltip: 'Galeri foto',
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute<void>(builder: (_) => GalleryScreen(cardId: cardId, teamId: teamId, canUpload: !readOnly)),
        ),
      ),
      if (!readOnly) ...[
        const SizedBox(width: 8),
        CircleIconButton(
          icon: Icons.add_rounded,
          tooltip: 'Tambah',
          background: Brand.lime,
          foreground: Brand.ink,
          onPressed: () => addFileFlow(context, cardId: cardId, teamId: teamId, folderId: folderId),
        ),
      ],
    ];
    if (widget.embedded && folderId == null) {
      return Row(children: [
        Expanded(
          child: Text('Tahan lama untuk memilih', style: context.tt.bodySmall?.copyWith(color: hc.ink3)),
        ),
        ...buttons,
      ]);
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        if (!widget.embedded)
          CircleIconButton(icon: Icons.arrow_back_rounded, tooltip: 'Kembali', onPressed: () => Navigator.maybePop(context)),
        const Spacer(),
        ...buttons,
      ]),
      const SizedBox(height: 12),
      _Breadcrumb(cardId: cardId, teamId: teamId, folderId: folderId, readOnly: readOnly),
    ]);
  }

  Widget _grid(BuildContext context, List<Map<String, dynamic>> folders, Rows files) {
    return LayoutBuilder(builder: (context, box) {
      final columns = box.maxWidth >= 720 ? 5 : (box.maxWidth >= 520 ? 4 : (box.maxWidth >= 340 ? 3 : 2));
      final items = [...folders, ...files];
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: columns,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.78,
        ),
        itemCount: items.length,
        itemBuilder: (context, i) {
          final item = items[i];
          final folder = _isFolder(item);
          return BulkItem<Map<String, dynamic>>(
            controller: _selection,
            id: folder ? 'folder:${item['id']}' : 'file:${item['id']}',
            item: item,
            radius: 20,
            child: folder
                ? _FolderTile(folder: item, onTap: () => _openFolder(context, item['id'] as String))
                : FileTile(file: item),
          );
        },
      );
    });
  }
}

class _FolderRow extends StatelessWidget {
  const _FolderRow({required this.folder, required this.onTap});

  final Map<String, dynamic> folder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return FlatCard(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      radius: 20,
      onTap: onTap,
      semanticLabel: 'Folder ${folder['name']}',
      child: Row(children: [
        IconTile(Icons.folder_rounded, tone: toneFor(folder['name'] as String?), size: 40),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(folder['name'] as String? ?? '', style: context.tt.titleSmall),
            Text(_folderMeta(folder), style: context.tt.bodySmall?.copyWith(color: hc.ink3)),
          ]),
        ),
        Icon(Icons.chevron_right_rounded, color: hc.ink3),
      ]),
    );
  }
}

String _folderMeta(Map<String, dynamic> f) => [
      if (asInt(f['folder_count']) > 0) '${asInt(f['folder_count'])} folder',
      '${asInt(f['file_count'])} berkas',
    ].join(' · ');

class _FolderTile extends StatelessWidget {
  const _FolderTile({required this.folder, required this.onTap});

  final Map<String, dynamic> folder;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final tone = toneFor(folder['name'] as String?);
    return FlatCard(
      onTap: onTap,
      padding: const EdgeInsets.all(10),
      radius: 20,
      semanticLabel: 'Folder ${folder['name']}',
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(color: hc.tone(tone).soft, borderRadius: BorderRadius.circular(14)),
            child: Center(child: Icon(Icons.folder_rounded, size: 40, color: hc.tone(tone).strong)),
          ),
        ),
        const SizedBox(height: 8),
        Text(folder['name'] as String? ?? '', maxLines: 1, overflow: TextOverflow.ellipsis, style: context.tt.titleSmall),
        Text(_folderMeta(folder), maxLines: 1, overflow: TextOverflow.ellipsis,
            style: context.tt.bodySmall?.copyWith(color: hc.ink3)),
      ]),
    );
  }
}

/// Berkas di antrean unggah: menunggu internet, sedang diunggah, atau gagal.
class _PendingRow extends StatelessWidget {
  const _PendingRow({required this.job});

  final UploadJob job;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final failed = job.error != null;
    final status = failed
        ? 'Gagal: ${job.error}'
        : (job.running ? 'Mengunggah… ${formatBytes(job.size)}' : 'Menunggu internet · terunggah otomatis');
    final thumb = job.thumb;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: FlatCard(
        padding: const EdgeInsets.fromLTRB(10, 8, 6, 8),
        radius: 20,
        color: failed ? hc.tone(Tone.coral).soft : null,
        child: Row(children: [
          SizedBox(
            width: 40,
            height: 40,
            child: thumb != null
                ? ClipRRect(borderRadius: BorderRadius.circular(12), child: base64Image(thumb, fit: BoxFit.cover))
                : IconTile(Icons.upload_file_rounded, tone: failed ? Tone.coral : Tone.blue, size: 40),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(job.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: context.tt.titleSmall),
              Text(status, maxLines: 2, overflow: TextOverflow.ellipsis,
                  style: context.tt.bodySmall?.copyWith(color: failed ? hc.tone(Tone.coral).ink : hc.ink3)),
            ]),
          ),
          if (job.running)
            const Padding(
              padding: EdgeInsets.all(10),
              child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2.4)),
            )
          else ...[
            if (failed)
              IconButton(tooltip: 'Coba lagi', icon: const Icon(Icons.refresh_rounded), onPressed: () => uploadQueue.retry(job.id)),
            IconButton(tooltip: 'Batalkan unggahan', icon: const Icon(Icons.close_rounded), onPressed: () => uploadQueue.cancel(job.id)),
          ],
        ]),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Baris dan kotak berkas
// ---------------------------------------------------------------------------

String _fileMeta(Map<String, dynamic> file) {
  final size = file['size_bytes'];
  return [
    if (file['kind'] == 'link') Uri.tryParse(file['url'] as String? ?? '')?.host ?? 'link',
    if (size is num) formatBytes(size),
    if (file['local_path'] != null) 'offline',
  ].join(' · ');
}

class FileRow extends StatelessWidget {
  const FileRow({super.key, required this.file, required this.readOnly, this.selectable = false});

  final Map<String, dynamic> file;
  final bool readOnly;

  /// Di dalam daftar yang bisa dipilih: tahan lama untuk memilih (diatur
  /// BulkItem), menu satu berkas lewat tombol ⋯.
  final bool selectable;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final offline = file['local_path'] != null;
    final meta = _fileMeta(file);
    final thumb = file['thumb_data'] as String?;
    return Pressable(
      onTap: () => openLombaFile(context, file),
      semanticLabel: 'Buka ${file['title']}',
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        child: Row(children: [
          SizedBox(
            width: 40,
            height: 40,
            child: thumb != null
                ? ClipRRect(borderRadius: BorderRadius.circular(12), child: base64Image(thumb, fit: BoxFit.cover))
                : IconTile(fileIcon(file), tone: offline ? Tone.lime : Tone.lavender, size: 40),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(file['title'] as String? ?? '', maxLines: 1, overflow: TextOverflow.ellipsis, style: context.tt.titleSmall),
              if (meta.isNotEmpty)
                Text(meta, maxLines: 1, overflow: TextOverflow.ellipsis, style: context.tt.bodySmall?.copyWith(color: hc.ink3)),
            ]),
          ),
          CircleIconButton(
            icon: Icons.more_horiz_rounded,
            tooltip: 'Pilihan berkas',
            size: 40,
            onPressed: () => _fileOptions(context, file, readOnly),
          ),
        ]),
      ),
    );
  }
}

/// Berkas dalam tampilan kotak: thumbnail untuk gambar, ikon untuk lainnya.
class FileTile extends StatelessWidget {
  const FileTile({super.key, required this.file});

  final Map<String, dynamic> file;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final thumb = file['thumb_data'] as String?;
    final offline = file['local_path'] != null;
    final tone = offline ? Tone.lime : Tone.lavender;
    return FlatCard(
      onTap: () => openLombaFile(context, file),
      padding: const EdgeInsets.all(8),
      radius: 20,
      semanticLabel: 'Buka ${file['title']}',
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: thumb != null
                ? SizedBox.expand(child: base64Image(thumb, fit: BoxFit.cover))
                : Container(
                    color: hc.tone(tone).soft,
                    child: Center(child: Icon(fileIcon(file), size: 34, color: hc.tone(tone).strong)),
                  ),
          ),
        ),
        const SizedBox(height: 8),
        Text(file['title'] as String? ?? '', maxLines: 2, overflow: TextOverflow.ellipsis, style: context.tt.labelLarge),
      ]),
    );
  }
}

/// Membuka berkas. Gambar dan PDF tampil di dalam app; link dibuka di app
/// yang sesuai (mis. Google Drive); berkas lain diunduh lalu dibuka dengan
/// app yang terpasang, bukan lewat browser.
Future<void> openLombaFile(BuildContext context, Map<String, dynamic> file) async {
  try {
    if (file['kind'] == 'link') {
      final ok = await launchUrl(Uri.parse(normalizeUrl(file['url'] as String? ?? '')), mode: LaunchMode.externalApplication);
      if (!ok && context.mounted) showMessage(context, 'Link tidak bisa dibuka');
      return;
    }
    if (canPreview(file)) {
      await Navigator.push(context, MaterialPageRoute<void>(builder: (_) => FilePreviewScreen(file: file)));
      return;
    }
    if (file['local_path'] == null) showMessage(context, 'Mengunduh ${file['title'] ?? 'berkas'}…');
    final path = await fileLocalCopy(file);
    final result = await OpenFilex.open(path);
    if (result.type != ResultType.done && context.mounted) {
      showMessage(context, result.type == ResultType.noAppToOpen ? 'Tidak ada app untuk membuka berkas ini' : result.message);
    }
  } catch (e) {
    if (context.mounted) showMessage(context, errorMessage(e));
  }
}

/// Jalur folder: Berkas › Deliverable › Draf. Ketuk bagian jalur untuk naik.
class _Breadcrumb extends StatelessWidget {
  const _Breadcrumb({required this.cardId, required this.teamId, required this.folderId, required this.readOnly});

  final String cardId;
  final String teamId;
  final String? folderId;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final id = folderId;
    if (id == null) return Text('Berkas', style: context.tt.displayLarge);
    return FutureBuilder<Rows>(
      future: folderRepo.path(id),
      builder: (context, snap) {
        final path = snap.data ?? const <Map<String, dynamic>>[];
        final name = path.isEmpty ? 'Folder' : path.last['name'] as String? ?? 'Folder';
        final parents = path.length > 1 ? path.sublist(0, path.length - 1) : const <Map<String, dynamic>>[];
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Wrap(crossAxisAlignment: WrapCrossAlignment.center, children: [
            Text('Berkas', style: context.tt.labelLarge?.copyWith(color: hc.ink3)),
            for (final p in parents) ...[
              Icon(Icons.chevron_right_rounded, size: 16, color: hc.ink3),
              Text(p['name'] as String? ?? '', style: context.tt.labelLarge?.copyWith(color: hc.ink3)),
            ],
          ]),
          const SizedBox(height: 4),
          Text(name, style: context.tt.displayLarge),
        ]);
      },
    );
  }

}

/// Menyimpan salinan offline, lalu mengingatkan jika total salinan sudah besar.
Future<void> saveOffline(BuildContext context, Map<String, dynamic> file) async {
  showMessage(context, 'Mengunduh…');
  final ok = await runAction(context, () => offlineFiles.save(file), success: 'Tersimpan offline');
  if (!ok || !context.mounted) return;
  final total = await offlineFiles.watchTotalBytes().first;
  if (total > offlineWarnBytes && context.mounted) {
    showMessage(context, 'Berkas offline sudah ${formatBytes(total)}. Hapus yang tidak perlu di Akun > Data dan sinkron.');
  }
}

Future<void> _fileOptions(BuildContext context, Map<String, dynamic> file, bool readOnly) async {
  final offline = file['local_path'] != null;
  final upload = file['kind'] == 'upload';
  final choice = await showOptionsSheet<String>(
    context,
    title: file['title'] as String? ?? 'Berkas',
    message: file['uploader_name'] == null
        ? null
        : 'Ditambahkan oleh ${file['uploader_name']} · ${formatDate(parseTime(file['created_at']))}',
    options: [
      SheetOption('open', canPreview(file) ? 'Lihat' : 'Buka', Icons.visibility_rounded, tone: Tone.blue),
      if (upload && !offline)
        const SheetOption('offline', 'Simpan offline', Icons.download_for_offline_rounded,
            subtitle: 'Bisa dibuka tanpa sinyal di HP ini', tone: Tone.lime),
      if (offline) const SheetOption('unoffline', 'Hapus salinan offline', Icons.cloud_off_rounded),
      if (!readOnly) const SheetOption('rename', 'Ganti nama', Icons.edit_rounded),
      if (!readOnly) const SheetOption('move', 'Pindahkan ke folder', Icons.drive_file_move_rounded),
      if (!readOnly) const SheetOption('delete', 'Hapus berkas', Icons.delete_outline_rounded, danger: true),
    ],
  );
  if (choice == null || !context.mounted) return;
  switch (choice) {
    case 'open':
      await openLombaFile(context, file);
    case 'offline':
      await saveOffline(context, file);
    case 'unoffline':
      await runAction(context, () => offlineFiles.remove(file['id'] as String), success: 'Salinan offline dihapus');
    case 'rename':
      final value = await askText(context, title: 'Ganti nama berkas', initial: file['title'] as String?);
      if (value != null && value.trim().isNotEmpty && context.mounted) {
        await runAction(context, () => fileRepo.rename(file['id'] as String, value));
      }
    case 'move':
      final target = await pickFolder(context, cardId: file['card_id'] as String, title: 'Pindahkan ke folder');
      if (target != null && context.mounted) {
        await runAction(context, () => folderRepo.moveFile(file['id'] as String, target.isEmpty ? null : target),
            success: 'Berkas dipindahkan');
      }
    case 'delete':
      final ok = await confirmDialog(
        context,
        title: 'Hapus berkas?',
        message: upload ? 'Berkas dihapus untuk semua anggota tim.' : 'Link ini dihapus dari lomba.',
        confirm: 'Hapus',
      );
      if (ok && context.mounted) await runAction(context, () => fileRepo.delete(file), success: 'Berkas dihapus');
  }
}

// ---------------------------------------------------------------------------
// Menambah isi
// ---------------------------------------------------------------------------

/// Tombol + di folder: subfolder, kamera, foto, unggah file, atau link.
Future<void> addFileFlow(BuildContext context, {required String cardId, required String teamId, String? folderId}) =>
    uploadChoiceFlow(context, cardId: cardId, teamId: teamId, folderId: folderId, withFolder: true);

/// Pilihan cara menambah berkas (juga dipakai panel tombol +).
Future<void> uploadChoiceFlow(
  BuildContext context, {
  required String cardId,
  required String teamId,
  String? folderId,
  bool withFolder = false,
}) async {
  final how = await showOptionsSheet<String>(
    context,
    title: 'Tambah berkas',
    options: [
      if (withFolder) const SheetOption('folder', 'Folder baru', Icons.create_new_folder_rounded, tone: Tone.blue),
      const SheetOption('camera', 'Kamera', Icons.photo_camera_rounded,
          subtitle: 'Potret dokumen atau momen, langsung dikecilkan', tone: Tone.coral),
      const SheetOption('photo', 'Galeri', Icons.add_photo_alternate_rounded,
          subtitle: 'Pilih beberapa foto sekaligus, dikecilkan otomatis', tone: Tone.lime),
      const SheetOption('photo_app', 'Google Photos atau app lain', Icons.photo_library_rounded,
          subtitle: 'Untuk foto yang hanya ada di cloud', tone: Tone.lime),
      const SheetOption('upload', 'Unggah file', Icons.upload_file_rounded,
          subtitle: 'PDF, Word, dan lainnya. Maks. 20 MB', tone: Tone.lime),
      const SheetOption('link', 'Tempel link', Icons.link_rounded,
          subtitle: 'Google Drive atau link lain, cocok untuk file besar', tone: Tone.lavender),
    ],
  );
  if (how == null || !context.mounted) return;
  switch (how) {
    case 'folder':
      final name = await askText(context, title: 'Folder baru', hint: 'Mis. Deliverable', confirm: 'Buat');
      if (name != null && name.trim().isNotEmpty && context.mounted) {
        await runAction(context, () => folderRepo.create(cardId: cardId, teamId: teamId, parentId: folderId, name: name));
      }
    case 'camera':
      await cameraUploadFlow(context, cardId: cardId, teamId: teamId, folderId: folderId);
    case 'photo':
      await photoUploadFlow(context, cardId: cardId, teamId: teamId, folderId: folderId, source: PhotoSource.galeri);
    case 'photo_app':
      await photoUploadFlow(context, cardId: cardId, teamId: teamId, folderId: folderId, source: PhotoSource.appLain);
    case 'upload':
      await uploadFlow(context, cardId: cardId, teamId: teamId, folderId: folderId);
    case 'link':
      await linkFlow(context, cardId: cardId, teamId: teamId, folderId: folderId);
  }
}

/// Pesan setelah berkas masuk antrean: online = sedang diunggah, offline =
/// terunggah otomatis nanti. Hasil akhirnya diumumkan lewat pesan global.
void _queuedMessage(BuildContext context, String what) {
  final online = db.currentStatus.connected;
  showMessage(
    context,
    online ? 'Mengunggah $what. Boleh tinggalkan layar ini.' : 'Belum ada internet. $what terunggah otomatis saat online.',
  );
}

/// Memilih lalu mengunggah satu file lewat antrean. Untuk persyaratan,
/// [taskId] diisi dan persyaratannya selesai begitu unggahan berhasil.
Future<void> uploadFlow(
  BuildContext context, {
  required String cardId,
  required String teamId,
  String? folderId,
  String? taskId,
  String? title,
}) async {
  final fs.XFile? picked;
  try {
    picked = await fs.openFile();
  } catch (e) {
    if (context.mounted) showMessage(context, errorMessage(e));
    return;
  }
  if (picked == null || !context.mounted) return;
  final file = picked;
  final size = await file.length();
  if (!context.mounted) return;
  if (size > maxUploadBytes) {
    showMessage(context, 'File ${formatBytes(size)}, lebih dari 20 MB. Simpan di Drive lalu tempel link-nya.');
    return;
  }
  final ok = await runAction(
    context,
    () async => uploadQueue.enqueue(
      cardId: cardId,
      teamId: teamId,
      title: title ?? file.name,
      fileName: file.name,
      bytes: await file.readAsBytes(),
      mimeType: file.mimeType,
      category: taskId == null ? 'lampiran' : 'administrasi',
      taskId: taskId,
      folderId: folderId,
    ),
  );
  if (ok && context.mounted) _queuedMessage(context, file.name);
}

Future<void> _enqueuePhoto(
  Uint8List original,
  String name, {
  required String cardId,
  required String teamId,
  String? folderId,
  String? taskId,
  String? title,
  String category = 'dokumentasi',
}) async {
  final small = await compressPhoto(original);
  final bytes = small ?? original;
  final base = name.contains('.') ? name.substring(0, name.lastIndexOf('.')) : name;
  await uploadQueue.enqueue(
    cardId: cardId,
    teamId: teamId,
    title: title ?? base,
    fileName: small == null ? name : '$base.jpg',
    bytes: bytes,
    mimeType: 'image/jpeg',
    category: category,
    taskId: taskId,
    folderId: folderId,
  );
}

/// Memilih beberapa foto, mengecilkannya (sisi terpanjang 1600 px), lalu
/// memasukkannya ke antrean unggah. Tanpa [source], pengguna memilih dulu:
/// galeri HP atau Google Photos/app lain.
Future<void> photoUploadFlow(
  BuildContext context, {
  required String cardId,
  required String teamId,
  String? folderId,
  PhotoSource? source,
}) async {
  final from = source ??
      await showOptionsSheet<PhotoSource>(
        context,
        title: 'Ambil foto dari',
        options: const [
          SheetOption(PhotoSource.galeri, 'Galeri', Icons.add_photo_alternate_rounded,
              subtitle: 'Pilih beberapa foto sekaligus', tone: Tone.lime),
          SheetOption(PhotoSource.appLain, 'Google Photos atau app lain', Icons.photo_library_rounded,
              subtitle: 'Untuk foto yang hanya ada di cloud', tone: Tone.lime),
        ],
      );
  if (from == null || !context.mounted) return;
  final List<PickedPhoto> picked;
  try {
    picked = await pickPhotos(source: from);
  } catch (e) {
    if (context.mounted) showMessage(context, errorMessage(e));
    return;
  }
  if (picked.isEmpty) return;
  if (context.mounted) showMessage(context, 'Menyiapkan ${picked.length} foto…');
  var failed = 0;
  for (final photo in picked) {
    try {
      await _enqueuePhoto(photo.bytes, photo.name, cardId: cardId, teamId: teamId, folderId: folderId);
    } catch (_) {
      failed++;
    }
  }
  if (context.mounted) {
    _queuedMessage(context, failed == 0 ? '${picked.length} foto' : '${picked.length - failed} foto ($failed tidak terbaca)');
  }
}

/// Memotret langsung dari kamera. Untuk persyaratan (mis. foto KTM),
/// [taskId] diisi dan persyaratannya selesai begitu unggahan berhasil.
Future<void> cameraUploadFlow(
  BuildContext context, {
  required String cardId,
  required String teamId,
  String? folderId,
  String? taskId,
  String? title,
}) async {
  final Uint8List? bytes;
  try {
    bytes = await takePhoto();
  } catch (e) {
    if (context.mounted) showMessage(context, errorMessage(e));
    return;
  }
  if (bytes == null || !context.mounted) return;
  final stamp = DateTime.now();
  final name = 'Foto ${formatDate(stamp)} ${stamp.hour.toString().padLeft(2, '0')}.${stamp.minute.toString().padLeft(2, '0')}';
  final ok = await runAction(
    context,
    () => _enqueuePhoto(
      bytes!,
      '$name.jpg',
      cardId: cardId,
      teamId: teamId,
      folderId: folderId,
      taskId: taskId,
      title: title ?? name,
      category: taskId == null ? 'dokumentasi' : 'administrasi',
    ),
  );
  if (ok && context.mounted) _queuedMessage(context, 'foto');
}

/// Pemilih folder tujuan. Mengembalikan id folder, '' untuk akar, atau null jika batal.
Future<String?> pickFolder(
  BuildContext context, {
  required String cardId,
  required String title,
  Set<String> excluded = const {},
}) async {
  final all = await folderRepo.watchAll(cardId).first;
  if (!context.mounted) return null;
  final byParent = <String?, List<Map<String, dynamic>>>{};
  for (final f in all) {
    byParent.putIfAbsent(f['parent_id'] as String?, () => []).add(f);
  }
  final known = all.map((f) => f['id'] as String).toSet();
  // Folder yang induknya belum tersinkron ditampilkan di akar.
  for (final f in all) {
    final parent = f['parent_id'] as String?;
    if (parent != null && !known.contains(parent)) byParent.putIfAbsent(null, () => []).add(f);
  }
  final ordered = <(Map<String, dynamic>, int)>[];
  void walk(String? parent, int depth) {
    for (final f in byParent[parent] ?? const <Map<String, dynamic>>[]) {
      if (excluded.contains(f['id'])) continue;
      ordered.add((f, depth));
      if (depth < 12) walk(f['id'] as String, depth + 1);
    }
  }

  walk(null, 0);
  return showOptionsSheet<String>(
    context,
    title: title,
    options: [
      const SheetOption('', 'Berkas (akar proyek)', Icons.home_rounded, tone: Tone.blue),
      for (final (f, depth) in ordered)
        SheetOption(
          f['id'] as String,
          '${'   ' * depth}${depth > 0 ? '└ ' : ''}${f['name']}',
          Icons.folder_rounded,
          tone: toneFor(f['name'] as String?),
        ),
    ],
  );
}

Future<void> linkFlow(
  BuildContext context, {
  required String cardId,
  required String teamId,
  String? folderId,
  String? taskId,
  String? title,
}) async {
  final url = await askText(
    context,
    title: taskId == null ? 'Tempel link' : 'Lampirkan link',
    message: '${title == null ? '' : '"$title". '}Pastikan aksesnya dibuka untuk tim.',
    hint: 'drive.google.com/...',
    confirm: 'Lanjut',
    capitalization: TextCapitalization.none,
    keyboardType: TextInputType.url,
  );
  if (url == null || url.trim().isEmpty || !context.mounted) return;
  final name = title ?? await askText(context, title: 'Nama berkas', hint: 'Mis. Proposal final', confirm: 'Simpan');
  if (name == null || name.trim().isEmpty || !context.mounted) return;
  await runAction(
    context,
    () => fileRepo.attachLink(
      cardId: cardId,
      teamId: teamId,
      title: name,
      url: url,
      category: taskId == null ? 'lampiran' : 'administrasi',
      taskId: taskId,
      folderId: folderId,
    ),
    success: taskId == null ? 'Link tersimpan' : 'Terlampir. Persyaratan ditandai selesai.',
  );
}

/// Melampirkan berkas ke persyaratan: foto dari kamera, unggah file, atau
/// tempel link. Berkasnya masuk folder "Administrasi" jika ada.
Future<void> attachFlow(
  BuildContext context, {
  required String cardId,
  required String teamId,
  required String taskId,
  required String title,
}) async {
  final how = await showOptionsSheet<String>(
    context,
    title: 'Lampirkan',
    message: title,
    options: const [
      SheetOption('camera', 'Foto dengan kamera', Icons.photo_camera_rounded,
          subtitle: 'Cocok untuk KTM, surat, atau bukti bayar', tone: Tone.coral),
      SheetOption('upload', 'Unggah file', Icons.upload_file_rounded, subtitle: 'Maks. 20 MB', tone: Tone.lime),
      SheetOption('link', 'Tempel link', Icons.link_rounded, subtitle: 'Google Drive atau link lain', tone: Tone.blue),
    ],
  );
  if (how == null || !context.mounted) return;
  final folderId = await folderRepo.findRoot(cardId, 'Administrasi');
  if (!context.mounted) return;
  switch (how) {
    case 'camera':
      await cameraUploadFlow(context, cardId: cardId, teamId: teamId, folderId: folderId, taskId: taskId, title: title);
    case 'upload':
      await uploadFlow(context, cardId: cardId, teamId: teamId, folderId: folderId, taskId: taskId, title: title);
    default:
      await linkFlow(context, cardId: cardId, teamId: teamId, folderId: folderId, taskId: taskId, title: title);
  }
}
```

### `lib/ui/manage.dart`
```dart
import 'package:flutter/material.dart';

import '../data/repositories.dart';
import '../domain/labels.dart';
import 'kit.dart';
import 'mascot.dart';
import 'theme.dart';
import 'visuals.dart';
import 'widgets.dart';

/// Mengatur isi lomba: kategori tugas dan tempat sampah.

/// Sheet "Atur kategori": tambah, ganti nama, urutkan, dan hapus.
Future<void> showCategoryManager(BuildContext context, {required String cardId, required String teamId}) {
  return showHihuSheet<void>(
    context,
    builder: (sheetContext) => Live<Rows>(
      stream: () => taskRepo.watchCategories(cardId),
      builder: (context, cats) => SheetBody(
        title: 'Kategori tugas',
        message: 'Menghapus kategori tidak menghapus tugasnya; tugas pindah ke "Tanpa kategori".',
        children: [
          for (var i = 0; i < cats.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: FlatCard(
                radius: 20,
                padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
                child: Row(children: [
                  Expanded(child: Text(cats[i]['name'] as String? ?? '', style: context.tt.titleSmall)),
                  CircleIconButton(
                    icon: Icons.arrow_upward_rounded,
                    tooltip: 'Naikkan',
                    size: 36,
                    onPressed: i == 0
                        ? null
                        : () => runAction(context, () => taskRepo.moveCategory(cardId, cats[i]['id'] as String, -1)),
                  ),
                  CircleIconButton(
                    icon: Icons.arrow_downward_rounded,
                    tooltip: 'Turunkan',
                    size: 36,
                    onPressed: i == cats.length - 1
                        ? null
                        : () => runAction(context, () => taskRepo.moveCategory(cardId, cats[i]['id'] as String, 1)),
                  ),
                  CircleIconButton(
                    icon: Icons.edit_rounded,
                    tooltip: 'Ganti nama',
                    size: 36,
                    onPressed: () async {
                      final name = await askText(context,
                          title: 'Ganti nama kategori', initial: cats[i]['name'] as String?, confirm: 'Simpan');
                      if (name != null && context.mounted) {
                        await runAction(context, () => taskRepo.renameCategory(cats[i]['id'] as String, name));
                      }
                    },
                  ),
                  CircleIconButton(
                    icon: Icons.delete_outline_rounded,
                    tooltip: 'Hapus kategori',
                    size: 36,
                    onPressed: () async {
                      final ok = await confirmDialog(
                        context,
                        title: 'Hapus "${cats[i]['name']}"?',
                        message: 'Tugas di kategori ini tetap ada.',
                        confirm: 'Hapus kategori',
                      );
                      if (ok && context.mounted) {
                        await runAction(context, () => taskRepo.deleteCategory(cats[i]['id'] as String));
                      }
                    },
                  ),
                ]),
              ),
            ),
        ],
        actions: [
          PillButton(
            label: 'Tambah kategori',
            icon: Icons.add_rounded,
            kind: PillKind.accent,
            large: true,
            expand: true,
            onPressed: () async {
              final name = await askText(context, title: 'Kategori baru', hint: 'Mis. Desain poster', confirm: 'Tambah');
              if (name != null && context.mounted) {
                await runAction(context, () => taskRepo.addCategory(cardId: cardId, teamId: teamId, name: name));
              }
            },
          ),
        ],
      ),
    ),
  );
}

/// Memindahkan lomba ke tempat sampah (khusus ketua).
Future<bool> moveToTrashFlow(BuildContext context, {required String cardId, required String title}) async {
  final ok = await confirmDialog(
    context,
    title: 'Hapus "$title"?',
    message: 'Proyek pindah ke tempat sampah tim dan terhapus permanen setelah 30 hari. '
        'Selama itu, ketua bisa memulihkannya.',
    confirm: 'Pindah ke tempat sampah',
    pose: Pose.panik,
    who: Cast.koko,
  );
  if (!ok || !context.mounted) return false;
  return runAction(context, () => cardRepo.moveToTrash(cardId), success: 'Dipindah ke tempat sampah');
}

/// Tempat sampah satu tim: lomba yang dihapus ketua dalam 30 hari terakhir.
class TrashScreen extends StatelessWidget {
  const TrashScreen({super.key, required this.teamId});

  final String teamId;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Scaffold(
      body: SafeArea(
        child: Live<String?>(
          stream: () => teamRepo.watchMyRole(teamId),
          builder: (context, role) {
            final leader = role == 'ketua';
            return Live<Rows>(
              stream: () => cardRepo.watchTrash(teamId),
              builder: (context, cards) => ListView(
                padding: const EdgeInsets.fromLTRB(hPage, 4, hPage, 40),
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
                  Text('Tempat sampah', style: context.tt.displayLarge),
                  const SizedBox(height: 6),
                  Text(
                    leader
                        ? 'Proyek di sini terhapus permanen 30 hari setelah dihapus. Pulihkan jika masih dibutuhkan.'
                        : 'Hanya ketua yang bisa memulihkan atau menghapus permanen.',
                    style: context.tt.bodyLarge?.copyWith(color: hc.ink3),
                  ),
                  const SizedBox(height: 18),
                  if (cards.isEmpty)
                    const EmptyState(
                      pose: Pose.tidur,
                      who: Cast.koko,
                      title: 'Kosong',
                      message: 'Tidak ada proyek yang dihapus.',
                    )
                  else
                    for (final c in cards) _TrashRow(card: c, leader: leader),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TrashRow extends StatelessWidget {
  const _TrashRow({required this.card, required this.leader});

  final Map<String, dynamic> card;
  final bool leader;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final deleted = parseTime(card['deleted_at']);
    final daysLeft = deleted == null ? null : 30 - DateTime.now().difference(deleted).inDays;
    final kind = kindVisual(card['kind'] as String?);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: FlatCard(
        padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
        child: Row(children: [
          IconTile(kind.icon, tone: Tone.neutral, size: 40),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(card['title'] as String? ?? '', style: context.tt.titleSmall),
              if (daysLeft != null)
                Text(
                  daysLeft > 0 ? 'Terhapus permanen dalam $daysLeft hari' : 'Segera terhapus permanen',
                  style: context.tt.bodySmall?.copyWith(color: hc.ink3),
                ),
            ]),
          ),
          if (leader)
            CircleIconButton(
              icon: Icons.more_horiz_rounded,
              tooltip: 'Pilihan',
              size: 40,
              onPressed: () => _options(context),
            ),
        ]),
      ),
    );
  }

  Future<void> _options(BuildContext context) async {
    final id = card['id'] as String;
    final choice = await showOptionsSheet<String>(
      context,
      title: card['title'] as String? ?? 'Proyek',
      options: const [
        SheetOption('restore', 'Pulihkan', Icons.restore_from_trash_rounded, tone: Tone.lime),
        SheetOption('delete', 'Hapus permanen', Icons.delete_forever_rounded,
            subtitle: 'Tugas, catatan, dan berkasnya ikut hilang', danger: true),
      ],
    );
    if (choice == null || !context.mounted) return;
    if (choice == 'restore') {
      await runAction(context, () => cardRepo.restoreFromTrash(id), success: 'Proyek dipulihkan');
      return;
    }
    final ok = await confirmDialog(
      context,
      title: 'Hapus permanen?',
      message: 'Tidak bisa dibatalkan. Berkas unggahannya juga dihapus. Butuh internet.',
      confirm: 'Hapus permanen',
      pose: Pose.panik,
      who: Cast.koko,
    );
    if (ok && context.mounted) {
      await runAction(context, () => cardRepo.deletePermanently(id), success: 'Proyek dihapus permanen');
    }
  }
}
```

### `lib/ui/onboarding.dart`
```dart
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'kit.dart';
import 'mascot.dart';
import 'theme.dart';

/// Perkenalan trio: tiga layar singkat sebelum masuk pertama kali. Disimpan
/// sebagai berkas kecil (bukan di database) supaya tidak muncul lagi setelah logout.
Future<File> _flag() async => File(p.join((await getApplicationSupportDirectory()).path, 'perkenalan_selesai'));

Future<bool> introSeen() async {
  try {
    return (await _flag()).existsSync();
  } catch (_) {
    return true;
  }
}

Future<void> markIntroSeen() async {
  try {
    await (await _flag()).writeAsString('1');
  } catch (_) {}
}

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  final _pages = PageController();
  int _page = 0;

  static const _slides = [
    (
      Cast.heksa,
      Pose.halo,
      Tone.lime,
      'Halo, aku Heksa',
      'Aku menjaga halaman Hari ini: tugasmu, deadline terdekat, dan apa yang baru di tim.',
    ),
    (
      Cast.koko,
      Pose.senang,
      Tone.coral,
      'Aku Koko, si kartu proyek',
      'Setiap proyek punya halaman sendiri: tahapan, tugas, berkas, catatan, dan keputusan. Tidak tenggelam di grup chat.',
    ),
    (
      Cast.semi,
      Pose.juara,
      Tone.blue,
      'Dan aku Semi',
      'Aku urusan tim: ajak anggota lewat link, bagi tugas, lalu rayakan hasilnya lewat recap.',
    ),
  ];

  Future<void> _finish() async {
    await markIntroSeen();
    widget.onDone();
  }

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final last = _page == _slides.length - 1;
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(onPressed: _finish, child: const Text('Lewati')),
          ),
          Expanded(
            child: PageView.builder(
              controller: _pages,
              itemCount: _slides.length,
              onPageChanged: (i) => setState(() => _page = i),
              itemBuilder: (context, i) {
                final (who, pose, tone, title, body) = _slides[i];
                return AnimatedBuilder(
                  animation: _pages,
                  builder: (context, child) {
                    final offset = _pages.hasClients && _pages.position.haveDimensions ? (_pages.page ?? 0.0) - i : 0.0;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: hPage),
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Transform.translate(
                          offset: Offset(offset * -120, 0),
                          child: Container(
                            width: 250,
                            height: 250,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(color: hc.tone(tone).soft, shape: BoxShape.circle),
                            child: Mascot(pose, who: who, size: 190),
                          ),
                        ),
                        const SizedBox(height: 34),
                        Opacity(
                          opacity: (1 - offset.abs()).clamp(0.0, 1.0),
                          child: Column(children: [
                            Text(title, textAlign: TextAlign.center, style: context.tt.displayMedium),
                            const SizedBox(height: 12),
                            Text(body, textAlign: TextAlign.center, style: context.tt.bodyLarge?.copyWith(color: hc.ink2)),
                          ]),
                        ),
                      ]),
                    );
                  },
                );
              },
            ),
          ),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            for (var i = 0; i < _slides.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                width: i == _page ? 26 : 8,
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(color: i == _page ? hc.ink : hc.line, borderRadius: BorderRadius.circular(4)),
              ),
          ]),
          Padding(
            padding: const EdgeInsets.fromLTRB(hPage, 20, hPage, 16),
            child: PillButton(
              label: last ? 'Mulai' : 'Lanjut',
              icon: Icons.arrow_forward_rounded,
              kind: PillKind.accent,
              large: true,
              expand: true,
              onPressed: last
                  ? _finish
                  : () => _pages.nextPage(duration: const Duration(milliseconds: 320), curve: Curves.easeOutCubic),
            ),
          ),
        ]),
      ),
    );
  }
}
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
    showMessage(context, 'Belum ada proyek di timmu untuk dibuat recap.');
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
  final title = d['title'] as String? ?? 'Proyek';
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
  final kind = cardKindLabels[d['kind']] ?? 'Proyek';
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
        ? 'Berhenti di tahap $stoppedAt. Catatan dan berkasnya tetap tersimpan untuk proyek berikutnya.'
        : 'Catatan dan berkasnya tetap tersimpan untuk proyek berikutnya.',
    'batal' => 'Dibatalkan setelah $days hari, dengan $done tugas sempat selesai.',
    _ => next != null
        ? 'Berikutnya ${next['title']}, ${formatDate(parseTime(next['due_at']))}.'
        : (passed > 0 ? '$passed tahap sudah lolos sejauh ini.' : 'Proyek ini masih berjalan.'),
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
  final badge = wins.isNotEmpty ? '${wins.length}× juara' : (finalis > 0 ? '$finalis× finalis' : '${lomba.length} proyek');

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
        _eyebrow(context, t, 'Proyek', _white.withValues(alpha: 0.8)),
        const Spacer(),
        _rise(t, 1, _hero(_Count(lomba.length, t: t, style: _big(context, _white, 168)))),
        _rise(t, 1, Text('proyek diikuti bersama tim', style: _text(context, _white, size: 20, weight: FontWeight.w800))),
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

### `lib/ui/search_screen.dart`
```dart
import 'dart:async';

import 'package:flutter/material.dart';

import '../data/repositories.dart';
import 'flows.dart';
import 'kit.dart';
import 'mascot.dart';
import 'theme.dart';

/// Cari lomba, tugas, catatan, berkas, dan folder. Jalan offline (database HP).
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _query = TextEditingController();
  Timer? _debounce;
  Rows _results = const [];
  bool _searched = false;

  @override
  void dispose() {
    _debounce?.cancel();
    _query.dispose();
    super.dispose();
  }

  void _changed(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), () async {
      final rows = await searchRepo.search(text);
      if (mounted) {
        setState(() {
          _results = rows;
          _searched = text.trim().length >= 2;
        });
      }
    });
  }

  static const _types = {
    'lomba': ('Proyek', Icons.emoji_events_rounded, Tone.blue),
    'tugas': ('Tugas', Icons.task_alt_rounded, Tone.lime),
    'catatan': ('Catatan', Icons.sticky_note_2_rounded, Tone.lavender),
    'berkas': ('Berkas', Icons.description_rounded, Tone.lavender),
    'folder': ('Folder', Icons.folder_rounded, Tone.neutral),
  };

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(hPage, 4, hPage, 8),
            child: Row(children: [
              CircleIconButton(icon: Icons.arrow_back_rounded, tooltip: 'Kembali', onPressed: () => Navigator.maybePop(context)),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _query,
                  autofocus: true,
                  textInputAction: TextInputAction.search,
                  style: context.tt.bodyLarge,
                  decoration: fieldDecoration(context, hint: 'Cari proyek, tugas, catatan, berkas…', prefixIcon: const Icon(Icons.search_rounded)),
                  onChanged: _changed,
                ),
              ),
            ]),
          ),
          Expanded(
            child: !_searched
                ? ListView(padding: const EdgeInsets.all(hPage), children: const [
                    EmptyState(
                      pose: Pose.mikir,
                      who: Cast.heksa,
                      compact: true,
                      title: 'Cari apa saja',
                      message: 'Ketik minimal 2 huruf. Pencarian jalan tanpa sinyal.',
                    ),
                  ])
                : _results.isEmpty
                    ? ListView(padding: const EdgeInsets.all(hPage), children: const [
                        EmptyState(pose: Pose.tidur, who: Cast.koko, compact: true, title: 'Tidak ketemu', message: 'Coba kata lain.'),
                      ])
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(hPage, 4, hPage, 40),
                        itemCount: _results.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, i) {
                          final r = _results[i];
                          final type = _types[r['type']] ?? ('Hasil', Icons.search_rounded, Tone.neutral);
                          return FlatCard(
                            padding: const EdgeInsets.all(12),
                            radius: 20,
                            onTap: () => openCard(context, r['card_id'] as String),
                            child: Row(children: [
                              IconTile(type.$2, tone: type.$3, size: 40),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text(r['title'] as String? ?? '', maxLines: 2, overflow: TextOverflow.ellipsis, style: context.tt.titleSmall),
                                  Text(
                                    [type.$1, if ((r['detail'] as String? ?? '').isNotEmpty) r['detail'] as String].join(' · '),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: context.tt.bodySmall?.copyWith(color: hc.ink3),
                                  ),
                                ]),
                              ),
                            ]),
                          );
                        },
                      ),
          ),
        ]),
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
                const SectionTitle('Simpan ke proyek'),
                Live<Rows>(
                  stream: shareTargetRepo.watchWritableCards,
                  builder: (context, cards) {
                    if (cards.isEmpty) {
                      return const EmptyState(
                        compact: true,
                        pose: Pose.mikir,
                        who: Cast.heksa,
                        title: 'Belum ada proyek aktif',
                        message: 'Tambah proyek dulu dari tombol + di beranda.',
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
              label: _cardTitle == null ? 'Pilih proyek dulu' : 'Simpan ke ${_cardTitle!}',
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

### `lib/ui/steppers.dart`
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/backend.dart';
import '../data/repositories.dart';
import '../domain/guidebook_import.dart';
import '../domain/labels.dart';
import '../domain/templates.dart';
import '../services/links.dart';
import 'card_screen.dart';
import 'import_ai.dart';
import 'kit.dart';
import 'lomba_extras.dart';
import 'mascot.dart';
import 'teams_screen.dart';
import 'theme.dart';
import 'visuals.dart';
import 'widgets.dart';

/// Kerangka stepper layar penuh: progres di atas, satu pertanyaan per langkah,
/// tombol utama di jangkauan jempol (Hick's Law, Goal-Gradient Effect).
class _StepFrame extends StatelessWidget {
  const _StepFrame({
    required this.step,
    required this.total,
    required this.title,
    required this.subtitle,
    required this.mascot,
    required this.child,
    required this.nextLabel,
    required this.onNext,
    this.onBack,
    this.busy = false,
    this.secondary,
  });

  final int step;
  final int total;
  final String title;
  final String subtitle;
  final Widget mascot;
  final Widget child;
  final String nextLabel;
  final VoidCallback? onNext;
  final VoidCallback? onBack;
  final bool busy;
  final Widget? secondary;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Scaffold(
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(hPage, 4, hPage, 0),
            child: Row(children: [
              CircleIconButton(
                icon: onBack == null ? Icons.close_rounded : Icons.arrow_back_rounded,
                tooltip: onBack == null ? 'Tutup' : 'Kembali',
                onPressed: onBack ?? () => Navigator.maybePop(context),
              ),
              const SizedBox(width: 14),
              Expanded(child: ProgressSegments(done: step + 1, total: total)),
              const SizedBox(width: 12),
              Text('${step + 1}/$total', style: context.tt.labelMedium?.copyWith(color: hc.ink3)),
            ]),
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              transitionBuilder: (child, anim) => FadeTransition(
                opacity: anim,
                child: SlideTransition(
                  position: Tween(begin: const Offset(0.06, 0), end: Offset.zero).animate(anim),
                  child: child,
                ),
              ),
              child: ListView(
                key: ValueKey(step),
                padding: const EdgeInsets.fromLTRB(hPage, 18, hPage, 24),
                children: [
                  Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Expanded(child: Text(title, style: context.tt.displayLarge)),
                    mascot,
                  ]),
                  const SizedBox(height: 6),
                  Text(subtitle, style: context.tt.bodyLarge?.copyWith(color: hc.ink3)),
                  const SizedBox(height: 20),
                  child,
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(hPage, 8, hPage, 16),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              if (secondary != null) ...[secondary!, const SizedBox(height: 8)],
              PillButton(
                label: nextLabel,
                icon: Icons.arrow_forward_rounded,
                kind: PillKind.accent,
                large: true,
                expand: true,
                busy: busy,
                onPressed: onNext,
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Buat tim: nama → logo → undang
// ---------------------------------------------------------------------------

class CreateTeamStepper extends StatefulWidget {
  const CreateTeamStepper({super.key});

  @override
  State<CreateTeamStepper> createState() => _CreateTeamStepperState();
}

class _CreateTeamStepperState extends State<CreateTeamStepper> {
  final _name = TextEditingController();
  int _step = 0;
  String? _logo;
  String? _teamId;
  String? _code;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _name.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    setState(() => _busy = true);
    String? id;
    final ok = await runAction(context, () async => id = await teamRepo.createTeam(_name.text.trim()));
    if (!mounted) return;
    if (!ok || id == null) {
      setState(() => _busy = false);
      return;
    }
    final teamId = id!;
    if (_logo != null) {
      try {
        await lombaExtras.setTeamLogo(teamId, _logo);
      } catch (_) {
        // Logo bisa dipasang lagi dari halaman tim.
      }
    }
    String? code;
    try {
      code = await lombaExtras.joinCode(teamId);
    } catch (_) {}
    if (!mounted) return;
    HapticFeedback.mediumImpact();
    setState(() {
      _busy = false;
      _teamId = teamId;
      _code = code;
      _step = 2;
    });
  }

  void _finish() {
    final teamId = _teamId;
    if (teamId == null) return;
    Navigator.pushReplacement(context, MaterialPageRoute<void>(builder: (_) => TeamScreen(teamId: teamId)));
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final name = _name.text.trim();
    switch (_step) {
      case 0:
        return _StepFrame(
          step: 0,
          total: 3,
          title: 'Nama tim',
          subtitle: 'Nama yang dikenal anggota. Satu tim bisa ikut banyak lomba.',
          mascot: const Mascot(Pose.halo, who: Cast.semi, size: 76),
          nextLabel: 'Lanjut',
          onNext: name.isEmpty ? null : () => setState(() => _step = 1),
          child: TextField(
            controller: _name,
            autofocus: true,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            style: context.tt.titleLarge,
            decoration: fieldDecoration(context, hint: 'Mis. Tim Riset Kampus'),
            onSubmitted: (_) {
              if (_name.text.trim().isNotEmpty) setState(() => _step = 1);
            },
          ),
        );
      case 1:
        return _StepFrame(
          step: 1,
          total: 3,
          title: 'Logo tim',
          subtitle: 'Opsional. Muncul di halaman tim dan recap. Bisa diganti kapan saja.',
          mascot: const Mascot(Pose.senang, who: Cast.semi, size: 76),
          nextLabel: _logo == null ? 'Lewati dan buat tim' : 'Buat tim',
          busy: _busy,
          onBack: _busy ? null : () => setState(() => _step = 0),
          onNext: _busy ? null : _create,
          child: Center(
            child: Column(children: [
              Pressable(
                onTap: () async {
                  final logo = await pickLogo(context);
                  if (logo != null && mounted) setState(() => _logo = logo);
                },
                semanticLabel: 'Pilih logo tim',
                child: LogoBadge(
                  data: _logo,
                  size: 140,
                  radius: 36,
                  fallback: Container(
                    decoration: BoxDecoration(color: hc.card, borderRadius: BorderRadius.circular(36), border: Border.all(color: hc.line)),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Icon(Icons.add_photo_alternate_rounded, size: 36, color: hc.ink3),
                      const SizedBox(height: 6),
                      Text('Pilih gambar', style: context.tt.labelMedium?.copyWith(color: hc.ink3)),
                    ]),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(name, style: context.tt.titleLarge),
              if (_logo != null)
                TextButton(onPressed: () => setState(() => _logo = null), child: const Text('Hapus logo')),
            ]),
          ),
        );
      default:
        final code = _code;
        final message = code == null ? null : inviteMessage(what: 'tim $name', codeOrToken: code);
        return _StepFrame(
          step: 2,
          total: 3,
          title: 'Ajak anggota',
          subtitle: 'Kirim undangan ke grup WA tim. Anggota memasang app, masuk, lalu membuka link-nya.',
          mascot: const MascotGroup([(Cast.heksa, Pose.senang), (Cast.semi, Pose.juara), (Cast.koko, Pose.senang)], size: 96),
          nextLabel: 'Selesai, buka tim',
          onNext: _finish,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            FlatCard(
              color: hc.anchor,
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Kode tim', style: context.tt.labelLarge?.copyWith(color: hc.onAnchorMuted)),
                const SizedBox(height: 4),
                Text(
                  code == null ? 'Menunggu…' : (code.length == 6 ? '${code.substring(0, 3)} ${code.substring(3)}' : code),
                  style: context.tt.displayMedium?.copyWith(color: Brand.lime, letterSpacing: 4),
                ),
                const SizedBox(height: 4),
                Text(
                  code == null ? 'Kode tampil di halaman tim setelah tersinkron.' : 'Berlaku sampai ketua menggantinya.',
                  style: context.tt.bodyMedium?.copyWith(color: hc.onAnchorMuted),
                ),
              ]),
            ),
            const SizedBox(height: 12),
            if (message != null)
              Wrap(spacing: 8, runSpacing: 8, children: [
                PillButton(
                  label: 'Kirim lewat WA',
                  icon: Icons.send_rounded,
                  kind: PillKind.primary,
                  onPressed: () async {
                    final ok = await shareToWhatsApp(message);
                    if (!ok && context.mounted) showMessage(context, 'WhatsApp tidak bisa dibuka');
                  },
                ),
                PillButton(
                  label: 'Salin undangan',
                  icon: Icons.content_copy_rounded,
                  kind: PillKind.soft,
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: message));
                    if (context.mounted) showMessage(context, 'Undangan disalin');
                  },
                ),
              ]),
          ]),
        );
    }
  }
}

// ---------------------------------------------------------------------------
// Lomba baru: jenis → detail → tahapan → bagi tugas → cek
// ---------------------------------------------------------------------------

class NewLombaStepper extends StatefulWidget {
  const NewLombaStepper({super.key, required this.teams, this.teamId, this.withImport = false});

  /// Tim yang bisa dipilih (anggota aktif).
  final Rows teams;
  final String? teamId;

  /// Langsung membuka bedah guidebook dengan AI.
  final bool withImport;

  @override
  State<NewLombaStepper> createState() => _NewLombaStepperState();
}

class _NewLombaStepperState extends State<NewLombaStepper> {
  static const _total = 5;
  final _title = TextEditingController();
  final _organizer = TextEditingController();
  final _link = TextEditingController();
  final _target = TextEditingController();
  int _step = 0;
  late String? _teamId = widget.teamId ?? (widget.teams.length == 1 ? widget.teams.first['id'] as String : null);
  String _kind = 'karya_tulis';
  GuidebookImport? _imported;
  List<ImportedStage> _stages = templateFor('karya_tulis').stages.map((s) => ImportedStage(s, null)).toList();
  final Map<String, String> _assign = {};
  bool _busy = false;

  /// Template tim yang dipakai (null = template bawaan jenis lomba).
  String? _templateId;
  TeamTemplateData? _template;

  @override
  void initState() {
    super.initState();
    _title.addListener(() => setState(() {}));
    if (widget.withImport) WidgetsBinding.instance.addPostFrameCallback((_) => _importGuidebook());
  }

  @override
  void dispose() {
    _title.dispose();
    _organizer.dispose();
    _link.dispose();
    _target.dispose();
    super.dispose();
  }

  void _setKind(String kind) {
    setState(() {
      _kind = kind;
      _templateId = null;
      _template = null;
      if (_imported == null || _imported!.stages.isEmpty) {
        _stages = templateFor(kind).stages.map((s) => ImportedStage(s, null)).toList();
      }
    });
  }

  void _useTemplate(Map<String, dynamic> row) {
    final data = TemplateRepository.parse(row);
    if (data == null) {
      showMessage(context, 'Template ini rusak. Hapus lalu simpan ulang dari lombanya.');
      return;
    }
    setState(() {
      _templateId = row['id'] as String;
      _template = data;
      _kind = data.kind;
      if (_imported == null || _imported!.stages.isEmpty) {
        _stages = data.structure.stages.map((s) => ImportedStage(s, null)).toList();
      }
      if (_organizer.text.trim().isEmpty) _organizer.text = data.fields['organizer'] ?? '';
      if (_link.text.trim().isEmpty) _link.text = data.fields['guidebook_url'] ?? '';
    });
  }

  Future<void> _templateOptions(Map<String, dynamic> row) async {
    final id = row['id'] as String;
    final choice = await showOptionsSheet<String>(
      context,
      title: row['name'] as String? ?? 'Template',
      options: const [
        SheetOption('rename', 'Ganti nama', Icons.edit_rounded),
        SheetOption('delete', 'Hapus template', Icons.delete_outline_rounded, danger: true),
      ],
    );
    if (choice == null || !mounted) return;
    if (choice == 'rename') {
      final name = await askText(context, title: 'Nama template', initial: row['name'] as String?, confirm: 'Simpan');
      if (name != null && mounted) await runAction(context, () => templateRepo.rename(id, name));
    } else {
      final ok = await confirmDialog(context,
          title: 'Hapus template "${row['name']}"?', message: 'Proyek yang sudah dibuat dari template ini tidak berubah.', confirm: 'Hapus');
      if (!ok || !mounted) return;
      if (await runAction(context, () => templateRepo.delete(id), success: 'Template dihapus') && _templateId == id && mounted) {
        _setKind(_kind);
      }
    }
  }

  Future<void> _importGuidebook() async {
    final result = await Navigator.push<GuidebookImport>(
      context,
      MaterialPageRoute(builder: (_) => const ImportGuidebookScreen()),
    );
    if (result == null || !mounted) return;
    setState(() {
      _imported = result;
      if (result.kind != null) _kind = result.kind!;
      if ((result.title ?? '').isNotEmpty) _title.text = result.title!;
      if ((result.organizer ?? '').isNotEmpty) _organizer.text = result.organizer!;
      if ((result.guidebookUrl ?? '').isNotEmpty) _link.text = result.guidebookUrl!;
      _stages = result.stages.isNotEmpty
          ? List.of(result.stages)
          : templateFor(_kind).stages.map((s) => ImportedStage(s, null)).toList();
      _step = 1;
    });
    showMessage(context, 'Terisi dari guidebook. Cek lagi tiap langkah.');
  }

  Future<void> _create() async {
    final teamId = _teamId;
    if (teamId == null) return;
    setState(() => _busy = true);
    String? cardId;
    final ok = await runAction(context, () async {
      final id = await cardRepo.createCard(teamId: teamId, title: _title.text.trim(), kind: _kind, custom: _template);
      cardId = id;
      await lombaExtras.setupNewLomba(
        cardId: id,
        teamId: teamId,
        stages: _stages,
        fields: {
          if (_organizer.text.trim().isNotEmpty) 'organizer': _organizer.text.trim(),
          if (_link.text.trim().isNotEmpty) 'guidebook_url': _link.text.trim(),
          if (_target.text.trim().isNotEmpty) 'target': _target.text.trim(),
        },
        imported: _imported,
        assignments: _assign,
      );
    });
    if (!mounted) return;
    setState(() => _busy = false);
    final id = cardId;
    if (ok && id != null) {
      HapticFeedback.mediumImpact();
      Navigator.pushReplacement(context, MaterialPageRoute<void>(builder: (_) => CardScreen(cardId: id)));
    }
  }

  void _back() => setState(() => _step--);

  @override
  Widget build(BuildContext context) {
    return switch (_step) {
      0 => _kindStep(context),
      1 => _detailStep(context),
      2 => _stageStep(context),
      3 => _assignStep(context),
      _ => _reviewStep(context),
    };
  }

  Widget _kindStep(BuildContext context) {
    final hc = context.hc;
    return _StepFrame(
      step: 0,
      total: _total,
      title: 'Proyek apa?',
      subtitle: 'Jenisnya menentukan tahapan, tugas, dan persyaratan awal.',
      mascot: const Mascot(Pose.mikir, who: Cast.koko, size: 76),
      nextLabel: 'Lanjut',
      onNext: _teamId == null ? null : () => setState(() => _step = 1),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Pressable(
          onTap: _importGuidebook,
          semanticLabel: 'Isi otomatis dari guidebook dengan AI',
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: hc.anchor, borderRadius: BorderRadius.circular(hRadius)),
            child: Row(children: [
              const IconTile(Icons.auto_awesome_rounded, tone: Tone.lime, size: 44, strong: true),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Punya guidebook?', style: context.tt.titleMedium?.copyWith(color: hc.onAnchor)),
                  Text('Isi otomatis pakai AI: tahapan, tanggal, persyaratan, kriteria.',
                      style: context.tt.bodySmall?.copyWith(color: hc.onAnchorMuted)),
                ]),
              ),
              Icon(Icons.chevron_right_rounded, color: hc.onAnchor),
            ]),
          ),
        ),
        if (_imported != null) ...[
          const SizedBox(height: 8),
          const Tag('Terisi dari guidebook', tone: Tone.lime, icon: Icons.check_rounded, strong: true),
        ],
        if (widget.teamId == null && widget.teams.length > 1) ...[
          const SizedBox(height: 20),
          Text('Untuk tim', style: context.tt.titleSmall),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final t in widget.teams)
              ChoicePill(
                label: t['name'] as String? ?? 'Tim',
                leading: TeamAvatar(name: t['name'] as String?, logo: t['logo_data'] as String?, size: 22, radius: 11),
                selected: _teamId == t['id'],
                onTap: () => setState(() => _teamId = t['id'] as String),
              ),
          ]),
        ],
        Live<Rows>(
          stream: templateRepo.watchMine,
          builder: (context, templates) {
            if (templates.isEmpty) return const SizedBox.shrink();
            return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const SizedBox(height: 20),
              Text('Template tim', style: context.tt.titleSmall),
              Text('Ketuk ⋯ untuk ganti nama atau hapus.', style: context.tt.bodySmall?.copyWith(color: context.hc.ink3)),
              const SizedBox(height: 8),
              for (final t in templates)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(children: [
                    Expanded(
                    child: _ChoiceCard(
                      title: t['name'] as String? ?? 'Template',
                      subtitle: [
                        if (widget.teams.length > 1) t['team_name'] as String? ?? '',
                        (TemplateRepository.parse(t)?.structure.stages ?? const <String>[]).join(' → '),
                      ].where((x) => x.isNotEmpty).join(' · '),
                      visual: kindVisual(t['kind'] as String?),
                      selected: _templateId == t['id'],
                      onTap: () => _useTemplate(t),
                    ),
                    ),
                    IconButton(
                      tooltip: 'Pilihan template',
                      icon: const Icon(Icons.more_horiz_rounded),
                      onPressed: () => _templateOptions(t),
                    ),
                  ]),
                ),
            ]);
          },
        ),
        const SizedBox(height: 20),
        Text(_templateId == null ? 'Jenis proyek' : 'Atau pakai template bawaan', style: context.tt.titleSmall),
        const SizedBox(height: 8),
        for (final e in cardKindLabels.entries)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _ChoiceCard(
              title: e.value,
              subtitle: templateFor(e.key).stages.join(' → '),
              visual: kindVisual(e.key),
              selected: _templateId == null && _kind == e.key,
              onTap: () => _setKind(e.key),
            ),
          ),
      ]),
    );
  }

  Widget _detailStep(BuildContext context) {
    return _StepFrame(
      step: 1,
      total: _total,
      title: 'Detail proyek',
      subtitle: 'Cukup nama dulu; sisanya bisa dilengkapi nanti.',
      mascot: const Mascot(Pose.baca, who: Cast.koko, size: 76),
      nextLabel: 'Lanjut',
      onBack: _back,
      onNext: _title.text.trim().isEmpty ? null : () => setState(() => _step = 2),
      busy: _busy,
      // Jalur cepat: tahapan bawaan tanpa tanggal, bisa dilengkapi di halaman lomba.
      secondary: TextButton.icon(
        onPressed: _title.text.trim().isEmpty || _busy ? null : _create,
        icon: const Icon(Icons.bolt_rounded),
        label: const Text('Buat sekarang, lengkapi nanti'),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        TextField(
          controller: _title,
          onChanged: (_) => setState(() {}),
          autofocus: _title.text.isEmpty,
          textCapitalization: TextCapitalization.sentences,
          style: context.tt.bodyLarge,
          decoration: fieldDecoration(context, label: 'Nama proyek', hint: 'Mis. LKTI OLIVIA 2027'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _organizer,
          textCapitalization: TextCapitalization.words,
          style: context.tt.bodyLarge,
          decoration: fieldDecoration(context, label: 'Penyelenggara', hint: 'Opsional'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _link,
          keyboardType: TextInputType.url,
          style: context.tt.bodyLarge,
          decoration: fieldDecoration(context, label: 'Link guidebook', hint: 'Opsional'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _target,
          textCapitalization: TextCapitalization.sentences,
          style: context.tt.bodyLarge,
          decoration: fieldDecoration(context, label: 'Target tim', hint: 'Mis. Lolos final'),
        ),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final t in const ['Lolos final', 'Juara 1', 'Juara 1–3', 'Belajar dulu'])
            ChoicePill(label: t, selected: _target.text == t, onTap: () => setState(() => _target.text = t)),
        ]),
      ]),
    );
  }

  Widget _stageStep(BuildContext context) {
    final hc = context.hc;
    return _StepFrame(
      step: 2,
      total: _total,
      title: 'Tahapan',
      subtitle: 'Isi tanggal dari guidebook supaya pengingat dan timeline jalan. Tahap bisa satu tanggal atau periode (mis. 7–14 Sep). Yang belum tahu boleh dikosongkan.',
      mascot: const Mascot(Pose.mikir, who: Cast.heksa, size: 76),
      nextLabel: 'Lanjut',
      onBack: _back,
      onNext: () => setState(() => _step = 3),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < _stages.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: FlatCard(
              padding: const EdgeInsets.fromLTRB(14, 8, 6, 8),
              radius: 20,
              child: Row(children: [
                Container(
                  width: 26,
                  height: 26,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: hc.tone(Tone.blue).soft, shape: BoxShape.circle),
                  child: Text('${i + 1}', style: context.tt.labelMedium?.copyWith(color: hc.tone(Tone.blue).ink)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(_stages[i].title, style: context.tt.titleSmall),
                    Text(
                      _stages[i].due == null
                          ? 'Belum bertanggal'
                          : (_stages[i].start != null
                              ? formatPeriod(_stages[i].start, _stages[i].due)
                              : formatDate(_stages[i].due, withTime: _stages[i].due!.hour != 23)),
                      style: context.tt.bodySmall?.copyWith(color: _stages[i].due == null ? hc.ink3 : hc.tone(Tone.blue).ink),
                    ),
                  ]),
                ),
                CircleIconButton(
                  icon: Icons.date_range_rounded,
                  tooltip: 'Atur tanggal atau periode',
                  size: 40,
                  onPressed: () async {
                    final s = _stages[i];
                    final picked = await pickStageSchedule(context, title: s.title, start: s.start, due: s.due);
                    if (picked != null && mounted) {
                      setState(() => _stages[i] = ImportedStage(s.title, picked.$2, start: picked.$1, criteria: s.criteria, deliverables: s.deliverables));
                    }
                  },
                ),
                CircleIconButton(
                  icon: Icons.close_rounded,
                  tooltip: 'Hapus tahap',
                  size: 40,
                  onPressed: () => setState(() => _stages.removeAt(i)),
                ),
              ]),
            ),
          ),
        Align(
          alignment: Alignment.centerLeft,
          child: PillButton(
            label: 'Tambah tahap',
            icon: Icons.add_rounded,
            kind: PillKind.soft,
            onPressed: () async {
              final name = await askText(context, title: 'Tahap baru', hint: 'Mis. Technical meeting', confirm: 'Tambah');
              if (name != null && name.trim().isNotEmpty && mounted) setState(() => _stages.add(ImportedStage(name.trim(), null)));
            },
          ),
        ),
      ]),
    );
  }

  Widget _assignStep(BuildContext context) {
    final teamId = _teamId;
    final categories = [
      ...(_template?.structure ?? templateFor(_kind)).categories,
      if (_imported != null && _imported!.deliverables.isNotEmpty) 'Berkas wajib',
    ];
    return _StepFrame(
      step: 3,
      total: _total,
      title: 'Bagi tugas',
      subtitle: 'Pilih penanggung jawab tiap kategori. Semua tugas di kategori itu langsung jadi miliknya.',
      mascot: const MascotGroup([(Cast.semi, Pose.senang), (Cast.koko, Pose.halo)], size: 84),
      nextLabel: 'Lanjut',
      onBack: _back,
      onNext: () => setState(() => _step = 4),
      secondary: TextButton(
        onPressed: () => setState(() {
          _assign.clear();
          _step = 4;
        }),
        child: const Text('Nanti saja'),
      ),
      child: teamId == null
          ? const SizedBox.shrink()
          : Live<Rows>(
              stream: () => teamRepo.watchMembers(teamId),
              builder: (context, all) {
                final members = all.where((m) => m['status'] == 'aktif').toList();
                return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  for (var i = 0; i < categories.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          IconTile(categoryVisual(categories[i], i).icon, tone: categoryVisual(categories[i], i).tone, size: 30),
                          const SizedBox(width: 8),
                          Text(categories[i], style: context.tt.titleSmall),
                        ]),
                        const SizedBox(height: 8),
                        Wrap(spacing: 8, runSpacing: 8, children: [
                          for (final m in members)
                            ChoicePill(
                              label: m['user_id'] == currentUserId ? 'Aku' : (m['display_name'] as String? ?? 'Anggota'),
                              selected: _assign[categories[i]] == m['user_id'],
                              onTap: () => setState(() {
                                final id = m['user_id'] as String;
                                if (_assign[categories[i]] == id) {
                                  _assign.remove(categories[i]);
                                } else {
                                  _assign[categories[i]] = id;
                                }
                              }),
                            ),
                        ]),
                      ]),
                    ),
                  if (members.length <= 1)
                    Text('Anggota lain muncul di sini setelah bergabung ke tim.',
                        style: context.tt.bodySmall?.copyWith(color: context.hc.ink3)),
                ]);
              },
            ),
    );
  }

  Widget _reviewStep(BuildContext context) {
    final hc = context.hc;
    final template = _template?.structure ?? templateFor(_kind);
    final team = widget.teams.where((t) => t['id'] == _teamId).toList();
    final dated = _stages.where((s) => s.due != null).length;
    final imported = _imported;
    final extra = imported == null ? 0 : imported.requirements.length + imported.deliverables.length;
    Widget line(IconData icon, String text) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(children: [
            Icon(icon, size: 20, color: hc.ink2),
            const SizedBox(width: 10),
            Expanded(child: Text(text, style: context.tt.bodyLarge)),
          ]),
        );
    return _StepFrame(
      step: 4,
      total: _total,
      title: 'Siap?',
      subtitle: 'Semua bisa diubah lagi di halaman lomba.',
      mascot: const MascotGroup([(Cast.heksa, Pose.juara), (Cast.semi, Pose.senang), (Cast.koko, Pose.juara)], size: 96),
      nextLabel: 'Buat proyek',
      busy: _busy,
      onBack: _busy ? null : _back,
      onNext: _busy ? null : _create,
      child: FlatCard(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(_title.text.trim(), style: context.tt.titleLarge),
          const SizedBox(height: 6),
          Wrap(spacing: 6, runSpacing: 6, children: [
            Tag(cardKindLabels[_kind] ?? 'Proyek', tone: kindVisual(_kind).tone, icon: kindVisual(_kind).icon),
            if (team.isNotEmpty)
              Tag(team.first['name'] as String? ?? '',
                  leading: TeamAvatar(
                      name: team.first['name'] as String?, logo: team.first['logo_data'] as String?, size: 18, radius: 9)),
          ]),
          const SizedBox(height: 16),
          line(Icons.flag_rounded, '${_stages.length} tahap, $dated sudah bertanggal'),
          line(Icons.checklist_rounded, '${template.tasks.length + extra} tugas dan persyaratan dari template${imported == null ? '' : ' + guidebook'}'),
          line(Icons.person_rounded, _assign.isEmpty ? 'Penanggung jawab diatur nanti' : '${_assign.length} kategori sudah ada PJ'),
          if (imported != null && imported.criteria.isNotEmpty) line(Icons.table_chart_rounded, '${imported.criteria.length} kriteria penilaian'),
          if (_target.text.trim().isNotEmpty) line(Icons.emoji_events_rounded, 'Target: ${_target.text.trim()}'),
        ]),
      ),
    );
  }
}

class _ChoiceCard extends StatelessWidget {
  const _ChoiceCard({required this.title, required this.subtitle, required this.visual, required this.selected, required this.onTap});

  final String title;
  final String subtitle;
  final Visual visual;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Pressable(
      onTap: onTap,
      haptic: true,
      semanticLabel: title,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: hc.card,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: selected ? hc.ink : hc.line, width: selected ? 2 : 1),
        ),
        child: Row(children: [
          IconTile(visual.icon, tone: visual.tone, size: 42, strong: selected),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: context.tt.titleSmall),
              Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis, style: context.tt.bodySmall?.copyWith(color: hc.ink3)),
            ]),
          ),
          if (selected) Icon(Icons.check_circle_rounded, color: hc.ink),
        ]),
      ),
    );
  }
}
```

### `lib/ui/teams_screen.dart`
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/backend.dart';
import '../data/repositories.dart';
import '../services/links.dart';
import 'bulk_actions.dart';
import 'flows.dart';
import 'kit.dart';
import 'decisions_screen.dart';
import 'gallery.dart';
import 'lomba_extras.dart';
import 'manage.dart';
import 'member_card.dart';
import 'mascot.dart';
import 'parts.dart';
import 'selection.dart';
import 'sync_sheet.dart';
import 'theme.dart';
import 'visuals.dart';
import 'widgets.dart';

/// Tab "Tim": tim milikku sebagai map berwarna (model mental: tim = map berisi
/// lomba), plus lomba dari tim lain tempat aku tamu atau pembimbing.
class TeamsScreen extends StatefulWidget {
  const TeamsScreen({super.key});

  @override
  State<TeamsScreen> createState() => _TeamsScreenState();
}

class _TeamsScreenState extends State<TeamsScreen> {
  final _selection = SelectionController<Rec>();
  final _actions = teamActions();
  Rows _teams = const [];

  @override
  void dispose() {
    _selection.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SelectionScope<Rec>(
      controller: _selection,
      actions: _actions,
      noun: 'tim',
      all: () => {for (final t in _teams) t['id'] as String: t},
      child: SafeArea(
      bottom: false,
      child: AppearScope(
        child: Live<Rows>(
          stream: teamRepo.watchMyTeamsSummary,
          builder: (context, teams) {
            _teams = teams;
            _selection.sync({for (final t in teams) t['id'] as String: t});
            return ListView(
            padding: const EdgeInsets.fromLTRB(hPage, 8, hPage, hNavClearance),
            children: [
              Appear(
                index: 0,
                child: ScreenTitle('Tim', subtitle: teams.isEmpty ? null : '${teams.length} tim', trailing: [if (teams.isNotEmpty) PickButton<Rec>(controller: _selection), const ProfileButton()]),
              ),
              const SizedBox(height: 14),
              // Aksi langsung terlihat, bukan tersembunyi di menu.
              Appear(
                index: 1,
                child: Row(children: [
                  Expanded(
                    child: PillButton(
                      label: 'Buat tim',
                      icon: Icons.group_add_rounded,
                      expand: true,
                      onPressed: () => createTeamFlow(context),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: PillButton(
                      label: 'Gabung',
                      icon: Icons.key_rounded,
                      kind: PillKind.soft,
                      expand: true,
                      onPressed: () => joinFlow(context),
                    ),
                  ),
                ]),
              ),
              const SizedBox(height: 18),
              if (teams.isEmpty)
                const EmptyState(
                  pose: Pose.halo,
                  group: [(Cast.heksa, Pose.normal), (Cast.semi, Pose.halo), (Cast.koko, Pose.normal)],
                  title: 'Mulai dari tim',
                  message: 'Buat tim lalu bagikan kodenya ke anggota, atau minta kode tim ke ketuamu.',
                )
              else
                Appear(
                  index: 2,
                  child: TwoColumnGrid(children: [
                    for (final t in teams)
                      BulkItem<Rec>(
                        controller: _selection,
                        id: t['id'] as String,
                        item: t,
                        radius: 26,
                        child: _TeamFolder(team: t),
                      ),
                  ]),
                ),
              if (teams.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text('Tahan lama sebuah tim untuk ganti nama, logo, keluar, atau bubarkan.',
                      style: context.tt.bodySmall?.copyWith(color: context.hc.ink3)),
                ),
              const _SharedCards(),
            ],
          );
          },
        ),
      ),
      ),
    );
  }
}

class _TeamFolder extends StatelessWidget {
  const _TeamFolder({required this.team});

  final Map<String, dynamic> team;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final name = team['name'] as String? ?? 'Tim';
    final bg = hc.tone(toneFor(name)).strong;
    final fg = onColor(bg);
    final members = (team['member_names'] as String? ?? '').split('|').where((s) => s.isNotEmpty).toList();
    final active = asInt(team['active_cards']);
    final wins = asInt(team['achievements']);
    return FolderCard(
      color: bg,
      onTap: () => openTeam(context, team['id'] as String),
      semanticLabel: 'Buka tim $name',
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Foto/logo tim selalu tampil di daftar; tanpa logo, inisial berwarna.
        TeamAvatar(name: name, logo: team['logo_data'] as String?, size: 40, radius: 12),
        const SizedBox(height: 10),
        Text(name, maxLines: 2, overflow: TextOverflow.ellipsis, style: context.tt.titleLarge?.copyWith(color: fg)),
        const SizedBox(height: 4),
        Text(
          [
            '$active proyek aktif',
            if (wins > 0) '$wins prestasi',
          ].join(' · '),
          style: context.tt.bodySmall?.copyWith(color: fg.withValues(alpha: 0.75)),
        ),
        const Spacer(),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(child: Align(alignment: Alignment.centerLeft, child: AvatarStack(members, size: 28, ring: bg))),
          if (team['role'] == 'ketua') Icon(Icons.star_rounded, size: 18, color: fg),
        ]),
      ]),
    );
  }
}

class _SharedCards extends StatelessWidget {
  const _SharedCards();

  @override
  Widget build(BuildContext context) {
    return Live<Rows>(
      stream: cardRepo.watchAllCards,
      builder: (context, cards) {
        final shared = cards.where((c) => c['my_role'] == 'tamu' || c['my_role'] == 'pembimbing').toList();
        if (shared.isEmpty) return const SizedBox.shrink();
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SectionTitle('Proyek dari tim lain', count: shared.length),
          for (final c in shared)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: CompetitionCard(card: c, onTap: () => openCard(context, c['id'] as String)),
            ),
        ]);
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Satu tim
// ---------------------------------------------------------------------------

enum _TeamFilter { aktif, selesai, arsip }

/// Satu tim: prestasi (cap), daftar card, dan tombol card baru di bawah.
class TeamScreen extends StatefulWidget {
  const TeamScreen({super.key, required this.teamId});

  final String teamId;

  @override
  State<TeamScreen> createState() => _TeamScreenState();
}

class _TeamScreenState extends State<TeamScreen> {
  _TeamFilter _filter = _TeamFilter.aktif;
  final _selection = SelectionController<Rec>();
  final _actions = lombaActions();
  Rows _list = const [];

  @override
  void dispose() {
    _selection.dispose();
    super.dispose();
  }

  bool _matches(Map<String, dynamic> c) {
    final archived = c['archived_at'] != null;
    final done = c['status'] == 'selesai';
    return switch (_filter) {
      _TeamFilter.aktif => !archived && !done,
      _TeamFilter.selesai => !archived && done,
      _TeamFilter.arsip => archived,
    };
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Scaffold(
      body: SafeArea(
        child: AppearScope(
          child: Live<Rows>(
            stream: () => teamRepo.watchTeam(widget.teamId),
            builder: (context, rows) {
              final team = rows.isEmpty ? null : rows.first;
              if (team == null) return const _TeamWaiting();
              return Live<Rows>(
                stream: () => cardRepo.watchTeamCards(widget.teamId),
                builder: (context, cards) {
                  final list = cards.where(_matches).toList();
                  _list = list;
                  _selection.sync({for (final c in cards) c['id'] as String: c});
                  final wins = cards.where((c) => c['result'] == 'juara' || c['result'] == 'finalis').toList();
                  return SelectionScope<Rec>(
                    controller: _selection,
                    actions: _actions,
                    noun: 'lomba',
                    all: () => {for (final c in _list) c['id'] as String: c},
                    child: Stack(children: [
                    ListView(
                      padding: const EdgeInsets.fromLTRB(hPage, 4, hPage, 110),
                      children: [
                        Row(children: [
                          CircleIconButton(
                            icon: Icons.arrow_back_rounded,
                            tooltip: 'Kembali',
                            onPressed: () => Navigator.maybePop(context),
                          ),
                          const Spacer(),
                          CircleIconButton(
                            icon: Icons.gavel_rounded,
                            tooltip: 'Keputusan tim',
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute<void>(builder: (_) => TeamDecisionsScreen(teamId: widget.teamId)),
                            ),
                          ),
                          const SizedBox(width: 8),
                          CircleIconButton(
                            icon: Icons.photo_library_rounded,
                            tooltip: 'Galeri tim',
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute<void>(
                                builder: (_) => GalleryScreen(teamId: widget.teamId, title: 'Galeri ${team['name'] ?? 'tim'}'),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          CircleIconButton(
                            icon: Icons.delete_outline_rounded,
                            tooltip: 'Tempat sampah',
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute<void>(builder: (_) => TrashScreen(teamId: widget.teamId)),
                            ),
                          ),
                          const SizedBox(width: 8),
                          CircleIconButton(
                            icon: Icons.group_rounded,
                            tooltip: 'Anggota dan kode tim',
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute<void>(builder: (_) => MembersScreen(teamId: widget.teamId)),
                            ),
                          ),
                        ]),
                        const SizedBox(height: 14),
                        Appear(
                          index: 0,
                          child: Live<String?>(
                            stream: () => teamRepo.watchMyRole(widget.teamId),
                            builder: (context, role) {
                              final leader = role == 'ketua';
                              final logo = team['logo_data'] as String?;
                              return Row(children: [
                                if (logo != null || leader) ...[
                                  Pressable(
                                    onTap: leader
                                        ? () => logoFlow(context,
                                            hasLogo: logo != null, save: (data) => lombaExtras.setTeamLogo(widget.teamId, data))
                                        : null,
                                    semanticLabel: leader ? 'Atur logo tim' : 'Logo tim',
                                    child: LogoBadge(
                                      data: logo,
                                      size: 56,
                                      radius: 18,
                                      fallback: Container(
                                        decoration: BoxDecoration(
                                          color: hc.card,
                                          borderRadius: BorderRadius.circular(18),
                                          border: Border.all(color: hc.line),
                                        ),
                                        child: Icon(Icons.add_photo_alternate_rounded, color: hc.ink3),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                ],
                                Expanded(
                                  child: Text(team['name'] as String? ?? 'Tim', style: context.tt.displayLarge, maxLines: 3),
                                ),
                              ]);
                            },
                          ),
                        ),
                        const SizedBox(height: 8),
                        Appear(index: 1, child: _JoinCodeChip(code: team['join_code'] as String? ?? '')),
                        if (wins.isNotEmpty) ...[
                          SectionTitle('Prestasi', count: wins.length),
                          SizedBox(
                            height: 168,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              clipBehavior: Clip.none,
                              itemCount: wins.length,
                              separatorBuilder: (_, __) => const SizedBox(width: 10),
                              itemBuilder: (context, i) {
                                final c = wins[i];
                                final v = resultVisual(c['result'] as String?);
                                return Pressable(
                                  onTap: () => openCard(context, c['id'] as String),
                                  child: Stamp(
                                    label: resultText(c['result'] as String?, c['result_rank']),
                                    caption: c['title'] as String? ?? '',
                                    icon: v.icon,
                                    tone: v.tone,
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                        _Workload(teamId: widget.teamId),
                        const SizedBox(height: 18),
                        PillRow(padding: EdgeInsets.zero, children: [
                          for (final f in _TeamFilter.values)
                            ChoicePill(
                              label: switch (f) {
                                _TeamFilter.aktif => 'Aktif',
                                _TeamFilter.selesai => 'Selesai',
                                _TeamFilter.arsip => 'Arsip',
                              },
                              count: cards.where((c) {
                                final archived = c['archived_at'] != null;
                                final done = c['status'] == 'selesai';
                                return switch (f) {
                                  _TeamFilter.aktif => !archived && !done,
                                  _TeamFilter.selesai => !archived && done,
                                  _TeamFilter.arsip => archived,
                                };
                              }).length,
                              selected: _filter == f,
                              onTap: () {
                                _selection.clear();
                                setState(() => _filter = f);
                              },
                            ),
                        ]),
                        const SizedBox(height: 14),
                        if (cards.isEmpty)
                          const EmptyState(
                            pose: Pose.mikir,
                            who: Cast.semi,
                            title: 'Belum ada proyek',
                            message: 'Tambahkan proyek yang sedang diincar tim ini lewat tombol di bawah.',
                          )
                        else if (list.isEmpty)
                          EmptyState(
                            compact: true,
                            pose: Pose.tidur,
                            who: Cast.semi,
                            title: 'Kosong',
                            message: _filter == _TeamFilter.arsip ? 'Belum ada proyek yang diarsipkan.' : 'Belum ada proyek di sini.',
                          )
                        else
                          for (var i = 0; i < list.length; i++)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Appear(
                                index: i + 2,
                                child: BulkItem<Rec>(
                                  controller: _selection,
                                  id: list[i]['id'] as String,
                                  item: list[i],
                                  radius: 28,
                                  child: CompetitionCard(
                                    card: list[i],
                                    showTeam: false,
                                    onTap: () => openCard(context, list[i]['id'] as String),
                                  ),
                                ),
                              ),
                            ),
                      ],
                    ),
                    // Aksi utama di zona jempol, satu-satunya elemen lime (Von Restorff).
                    Positioned(
                      left: hPage,
                      right: hPage,
                      bottom: 16,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(color: hc.paper, width: 4),
                        ),
                        child: PillButton(
                          label: 'Proyek baru',
                          icon: Icons.add_rounded,
                          kind: PillKind.accent,
                          large: true,
                          expand: true,
                          onPressed: () => startNewCard(context, teamId: widget.teamId),
                        ),
                      ),
                    ),
                  ]),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Tim sudah dibuat di server, tapi datanya belum sampai di HP (sinkron
/// belum berhasil). Lebih jujur daripada halaman tim kosong tanpa nama.
class _TeamWaiting extends StatelessWidget {
  const _TeamWaiting();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(hPage, 4, hPage, 40),
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: CircleIconButton(
            icon: Icons.arrow_back_rounded,
            tooltip: 'Kembali',
            onPressed: () => Navigator.maybePop(context),
          ),
        ),
        const SizedBox(height: 24),
        EmptyState(
          pose: Pose.mikir,
          who: Cast.semi,
          title: 'Data tim belum sampai',
          message: 'Timnya sudah tersimpan di server. Isinya muncul di sini setelah sinkron berhasil.',
          action: PillButton(
            label: 'Lihat status sinkron',
            icon: Icons.sync_problem_rounded,
            kind: PillKind.soft,
            onPressed: () => showSyncSheet(context),
          ),
        ),
      ],
    );
  }
}

/// Kode tim yang bisa diketuk untuk disalin. Ditulis berkelompok "K7P Q2M"
/// supaya mudah dibacakan (Chunking).
class _JoinCodeChip extends StatelessWidget {
  const _JoinCodeChip({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final pretty = code.length == 6 ? '${code.substring(0, 3)} ${code.substring(3)}' : code;
    return Align(
      alignment: Alignment.centerLeft,
      child: Pressable(
        onTap: () async {
          await Clipboard.setData(ClipboardData(text: code));
          if (context.mounted) showMessage(context, 'Kode tim disalin. Kirim ke anggota baru lewat WA.');
        },
        semanticLabel: 'Salin kode tim $code',
        child: Container(
          constraints: const BoxConstraints(minHeight: 40),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(color: hc.card, borderRadius: BorderRadius.circular(99)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text('Kode tim  ', style: context.tt.labelMedium?.copyWith(color: hc.ink3)),
            Text(pretty, style: context.tt.labelLarge?.copyWith(letterSpacing: 1.5)),
            const SizedBox(width: 8),
            Icon(Icons.content_copy_rounded, size: 16, color: hc.ink3),
          ]),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Anggota
// ---------------------------------------------------------------------------

/// Anggota tim, kode tim, dan keluar dari tim.
class MembersScreen extends StatefulWidget {
  const MembersScreen({super.key, required this.teamId});

  final String teamId;

  @override
  State<MembersScreen> createState() => _MembersScreenState();
}

class _MembersScreenState extends State<MembersScreen> {
  String get teamId => widget.teamId;
  final _selection = SelectionController<Rec>();
  late final _actions = memberActions(widget.teamId);
  Rows _manageable = const [];

  @override
  void dispose() {
    _selection.dispose();
    super.dispose();
  }

  Future<void> _memberActions(BuildContext context, Map<String, dynamic> m) async {
    final userId = m['user_id'] as String;
    final name = m['display_name'] as String? ?? 'anggota';
    final isLeader = m['role'] == 'ketua';
    final action = await showOptionsSheet<String>(
      context,
      title: name,
      options: [
        SheetOption('role', isLeader ? 'Jadikan anggota biasa' : 'Jadikan ketua', Icons.star_rounded, tone: Tone.lime),
        const SheetOption('remove', 'Keluarkan dari tim', Icons.person_remove_rounded, danger: true),
      ],
    );
    if (!context.mounted || action == null) return;
    if (action == 'role') {
      await runAction(context, () => teamRepo.setMemberRole(teamId, userId, isLeader ? 'anggota' : 'ketua'));
    } else if (action == 'remove') {
      final ok = await confirmDialog(
        context,
        title: 'Keluarkan $name?',
        message: 'Tugasnya yang belum selesai menjadi belum ditugaskan. Catatannya tetap tersimpan.',
        confirm: 'Keluarkan',
      );
      if (ok && context.mounted) await runAction(context, () => teamRepo.removeMember(teamId, userId));
    }
  }

  Future<void> _leave(BuildContext context) async {
    final ok = await confirmDialog(
      context,
      title: 'Keluar dari tim?',
      message: 'Kamu tidak bisa melihat proyek tim ini lagi sampai bergabung kembali.',
      confirm: 'Keluar dari tim',
      pose: Pose.panik,
      who: Cast.semi,
    );
    if (!ok || !context.mounted) return;
    final done = await runAction(context, () => teamRepo.leaveTeam(teamId));
    if (done && context.mounted) Navigator.of(context).popUntil((r) => r.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Scaffold(
      body: SelectionScope<Rec>(
        controller: _selection,
        actions: _actions,
        noun: 'anggota',
        all: () => {for (final m in _manageable) m['user_id'] as String: m},
        child: SafeArea(
        child: Live<String?>(
          stream: () => teamRepo.watchMyRole(teamId),
          builder: (context, myRole) => ListView(
            padding: const EdgeInsets.fromLTRB(hPage, 4, hPage, 32),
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
              Text('Anggota', style: context.tt.displayLarge),
              const SizedBox(height: 16),
              Live<Rows>(
                stream: () => teamRepo.watchTeam(teamId),
                builder: (context, rows) {
                  if (rows.isEmpty) return const SizedBox.shrink();
                  final code = rows.first['join_code'] as String? ?? '';
                  final pretty = code.length == 6 ? '${code.substring(0, 3)} ${code.substring(3)}' : code;
                  return FlatCard(
                    color: hc.anchor,
                    padding: const EdgeInsets.all(20),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Kode tim', style: context.tt.labelLarge?.copyWith(color: hc.onAnchorMuted)),
                      const SizedBox(height: 4),
                      Text(pretty, style: context.tt.displayMedium?.copyWith(color: Brand.lime, letterSpacing: 4)),
                      const SizedBox(height: 4),
                      Text(
                        'Kirim link undangan ke anggota baru, atau minta mereka mengetik kode ini di tombol + > Gabung.',
                        style: context.tt.bodyMedium?.copyWith(color: hc.onAnchorMuted),
                      ),
                      const SizedBox(height: 14),
                      Wrap(spacing: 8, runSpacing: 8, children: [
                        PillButton(
                          label: 'Kirim lewat WA',
                          icon: Icons.send_rounded,
                          kind: PillKind.accent,
                          onPressed: () async {
                            final name = rows.first['name'] as String? ?? 'tim';
                            final ok = await shareToWhatsApp(inviteMessage(what: 'tim $name', codeOrToken: code));
                            if (!ok && context.mounted) showMessage(context, 'WhatsApp tidak bisa dibuka');
                          },
                        ),
                        PillButton(
                          label: 'Salin',
                          icon: Icons.content_copy_rounded,
                          kind: PillKind.onAnchor,
                          onPressed: () async {
                            final name = rows.first['name'] as String? ?? 'tim';
                            await Clipboard.setData(ClipboardData(text: inviteMessage(what: 'tim $name', codeOrToken: code)));
                            if (context.mounted) showMessage(context, 'Undangan disalin');
                          },
                        ),
                        if (myRole == 'ketua')
                          PillButton(
                            label: 'Ganti kode',
                            icon: Icons.refresh_rounded,
                            kind: PillKind.onAnchor,
                            onPressed: () async {
                              final ok = await confirmDialog(
                                context,
                                title: 'Ganti kode tim?',
                                message: 'Kode lama langsung tidak berlaku. Anggota yang sudah bergabung tidak terpengaruh.',
                                confirm: 'Ganti kode',
                                danger: false,
                              );
                              if (ok && context.mounted) {
                                await runAction(context, () => teamRepo.regenerateJoinCode(teamId), success: 'Kode baru dibuat');
                              }
                            },
                          ),
                      ]),
                    ]),
                  );
                },
              ),
              const SizedBox(height: 8),
              Live<Rows>(
                stream: () => teamRepo.watchMembers(teamId),
                builder: (context, members) {
                  final activeMembers = members.where((m) => m['status'] == 'aktif').toList();
                  final former = members.where((m) => m['status'] != 'aktif').toList();
                  _manageable = myRole == 'ketua' ? activeMembers.where((m) => m['user_id'] != currentUserId).toList() : const [];
                  _selection.sync({for (final m in _manageable) m['user_id'] as String: m});
                  Widget row(Map<String, dynamic> m) {
                    final me = m['user_id'] == currentUserId;
                    final canManage = myRole == 'ketua' && m['status'] == 'aktif' && !me;
                    return BulkItem<Rec>(
                      controller: _selection,
                      id: m['user_id'] as String,
                      item: m,
                      enabled: canManage,
                      row: true,
                      radius: 16,
                      child: Pressable(
                      onTap: () => showMemberCard(context, userId: m['user_id'] as String, teamId: teamId),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(children: [
                          Avatar(m['display_name'] as String?, userId: m['user_id'] as String?, size: 44),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              m['display_name'] as String? ?? 'Pengguna',
                              style: context.tt.titleMedium,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (me) ...[const Tag('Kamu', tone: Tone.blue), const SizedBox(width: 6)],
                          if (m['role'] == 'ketua') const Tag('Ketua', tone: Tone.lime, icon: Icons.star_rounded, strong: true),
                          if (canManage)
                            CircleIconButton(
                              icon: Icons.more_horiz_rounded,
                              tooltip: 'Kelola anggota',
                              size: 40,
                              onPressed: () => _memberActions(context, m),
                            ),
                        ]),
                      ),
                    ),
                    );
                  }

                  return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    SectionTitle('Aktif', count: activeMembers.length),
                    FlatCard(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      child: Column(children: [for (final m in activeMembers) row(m)]),
                    ),
                    if (former.isNotEmpty) ...[
                      SectionTitle('Sudah keluar', count: former.length),
                      Opacity(
                        opacity: 0.6,
                        child: FlatCard(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          child: Column(children: [for (final m in former) row(m)]),
                        ),
                      ),
                    ],
                  ]);
                },
              ),
              const SizedBox(height: 28),
              PillButton(
                label: 'Keluar dari tim',
                icon: Icons.logout_rounded,
                kind: PillKind.danger,
                expand: true,
                onPressed: () => _leave(context),
              ),
              if (myRole == 'ketua') ...[
                const SizedBox(height: 10),
                PillButton(
                  label: 'Bubarkan tim',
                  icon: Icons.delete_forever_rounded,
                  kind: PillKind.soft,
                  expand: true,
                  onPressed: () async {
                    final rows = await teamRepo.watchTeam(teamId).first;
                    if (rows.isEmpty || !context.mounted) return;
                    final done = await disbandTeamFlow(context, teamId: teamId, name: rows.first['name'] as String? ?? '');
                    if (done && context.mounted) Navigator.of(context).popUntil((r) => r.isFirst);
                  },
                ),
              ],
            ],
          ),
        ),
        ),
      ),
    );
  }
}

/// Beban kerja anggota: tugas aktif, lewat tenggat, dan tenggat minggu ini.
/// Membantu ketua membagi tugas dengan adil.
class _Workload extends StatelessWidget {
  const _Workload({required this.teamId});

  final String teamId;

  @override
  Widget build(BuildContext context) {
    return Live<List<Workload>>(
      stream: () => peopleRepo.watchWorkload(teamId),
      builder: (context, rows) {
        if (rows.length < 2 && (rows.isEmpty || rows.first.open == 0)) return const SizedBox.shrink();
        final hc = context.hc;
        final most = rows.map((r) => r.open).fold<int>(0, (a, b) => a > b ? a : b);
        final idle = rows.where((r) => r.open == 0).map((r) => r.name ?? 'Anggota').toList();
        final uneven = most >= 3 && idle.isNotEmpty;
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const SectionTitle('Beban kerja'),
          FlatCard(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              for (final r in rows)
                Pressable(
                  onTap: () => showMemberCard(context, userId: r.userId, teamId: teamId),
                  semanticLabel: '${r.name ?? 'Anggota'}, ${r.open} tugas aktif',
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(children: [
                      Avatar(r.name, userId: r.userId, size: 32),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Row(children: [
                            Expanded(
                              child: Text(r.userId == currentUserId ? 'Kamu' : (r.name ?? 'Anggota'),
                                  maxLines: 1, overflow: TextOverflow.ellipsis, style: context.tt.titleSmall),
                            ),
                            Text('${r.open} aktif', style: context.tt.labelMedium?.copyWith(color: hc.ink2)),
                          ]),
                          const SizedBox(height: 5),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(99),
                            child: Stack(children: [
                              Container(height: 8, color: hc.muted),
                              FractionallySizedBox(
                                alignment: Alignment.centerLeft,
                                widthFactor: most == 0 ? 0 : r.open / most,
                                child: Container(
                                  height: 8,
                                  color: r.overdue > 0 ? hc.tone(Tone.coral).strong : hc.tone(Tone.blue).strong,
                                ),
                              ),
                            ]),
                          ),
                          if (r.overdue > 0 || r.thisWeek > 0 || r.done > 0) ...[
                            const SizedBox(height: 4),
                            Text(
                              [
                                if (r.overdue > 0) '${r.overdue} lewat tenggat',
                                if (r.thisWeek > 0) '${r.thisWeek} tenggat minggu ini',
                                if (r.done > 0) '${r.done} selesai',
                              ].join(' · '),
                              style: context.tt.bodySmall?.copyWith(color: r.overdue > 0 ? hc.tone(Tone.coral).ink : hc.ink3),
                            ),
                          ],
                        ]),
                      ),
                    ]),
                  ),
                ),
              if (uneven) ...[
                const SizedBox(height: 6),
                Text(
                  'Belum rata: ${idle.take(2).join(', ')}${idle.length > 2 ? ' dan lainnya' : ''} belum pegang tugas aktif.',
                  style: context.tt.bodySmall?.copyWith(color: hc.ink2),
                ),
              ],
            ]),
          ),
        ]);
      },
    );
  }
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
                      ? 'Jadwal resmi proyek dan rencana tim dalam satu kalender. Ketuk untuk membuka lombanya.'
                      : 'Jadwal resmi proyek dan rencana tim dalam satu kalender. Ketuk untuk mengatur tanggal.',
                  style: context.tt.bodyMedium?.copyWith(color: hc.ink3),
                ),
              ),
              PillRow(children: [
                _LayerChip(
                  label: 'Timeline proyek',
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
      const SheetOption('open', 'Buka proyek', Icons.open_in_new_rounded, tone: Tone.blue),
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
        _Legend(color: hc.tone(Tone.blue).strong, label: 'Tahap proyek'),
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

### `lib/ui/today_screen.dart`
```dart
import 'dart:convert';

import 'package:flutter/material.dart';

import '../data/backend.dart';
import '../data/repositories.dart';
import '../domain/labels.dart';
import '../domain/schedule.dart';
import '../domain/stages.dart';
import '../update/update_check.dart';
import 'activity_screen.dart';
import 'flows.dart';
import 'kit.dart';
import 'lomba_files.dart';
import 'mascot.dart';
import 'parts.dart';
import 'search_screen.dart';
import 'timeline_screen.dart';
import 'task_sheet.dart';
import 'theme.dart';
import 'visuals.dart';
import 'widgets.dart';

/// Beranda "Hari ini": satu kalimat ringkasan dulu (yang paling penting di
/// posisi pertama, Serial Position Effect), lalu tugasku, deadline, dan card
/// yang di-pin. Setiap bagian dibatasi supaya mudah dipindai (Miller's Law).
class TodayScreen extends StatefulWidget {
  const TodayScreen({
    super.key,
    required this.update,
    required this.onUpdate,
    required this.onDismissUpdate,
    required this.onProfile,
  });

  final AvailableUpdate? update;
  final ValueChanged<AvailableUpdate> onUpdate;
  final VoidCallback onDismissUpdate;
  final VoidCallback onProfile;

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  static const _taskLimit = 5;
  bool _allTasks = false;

  Future<void> _toggle(Map<String, dynamic> task, bool done, int openCount) async {
    final id = task['id'] as String;
    final ok = await runAction(context, () => taskRepo.setDone(id, done));
    if (!ok || !mounted || !done) return;
    if (openCount == 1) {
      // Tugas terakhir beres: momen puncak dirayakan (Peak-End Rule).
      await showCelebration(context,
          title: 'Tugasmu habis', message: 'Semua tugas yang dibagi ke kamu sudah selesai.', who: Cast.heksa);
    } else {
      showMessage(context, 'Tugas selesai', actionLabel: 'Batal', onAction: () => taskRepo.setDone(id, false));
    }
  }

  @override
  Widget build(BuildContext context) {
    final update = widget.update;
    return SafeArea(
      bottom: false,
      child: AppearScope(
        child: Live<String?>(
          stream: todayRepo.watchMyName,
          builder: (context, name) => Live<Rows>(
            stream: teamRepo.watchMyTeams,
            builder: (context, teams) => Live<int>(
              stream: todayRepo.watchActiveCount,
              builder: (context, activeCount) => Live<Rows>(
            stream: todayRepo.watchMyOpenTasks,
            builder: (context, tasks) => Live<Rows>(
              stream: todayRepo.watchUpcomingStages,
              builder: (context, stages) {
                final shown = _allTasks ? tasks : tasks.take(_taskLimit).toList();
                final top = <Widget>[
                  Appear(index: 0, child: const _Header()),
                  if (update != null) ...[
                    const SizedBox(height: 16),
                    _UpdateCard(
                      update: update,
                      onUpdate: () => widget.onUpdate(update),
                      onDismiss: widget.onDismissUpdate,
                    ),
                  ],
                  const _RejectedCard(),
                  const SizedBox(height: 16),
                ];
                // Belum punya tim: satu sambutan saja, tanpa bagian kosong.
                if (teams.isEmpty) {
                  return ListView(
                    padding: const EdgeInsets.fromLTRB(hPage, 8, hPage, hNavClearance),
                    children: [...top, const _ReviewQueue(), const Appear(index: 1, child: _Welcome())],
                  );
                }
                return ListView(
                  padding: const EdgeInsets.fromLTRB(hPage, 8, hPage, hNavClearance),
                  children: [
                    ...top,
                    Appear(index: 1, child: _Hero(name: name, tasks: tasks, stages: stages, activeCount: activeCount)),
                    // Belum ada lomba berjalan: satu ajakan, bukan tiga bagian kosong.
                    if (activeCount == 0) ...[
                      const SizedBox(height: 12),
                      const Appear(index: 2, child: _StartLomba()),
                    ],
                    if (tasks.isNotEmpty) ...[
                      Appear(
                        index: 2,
                        child: SectionTitle(
                          'Tugasku',
                          count: tasks.length,
                          action: tasks.length > _taskLimit ? (_allTasks ? 'Ringkas' : 'Semua') : null,
                          onAction: () => setState(() => _allTasks = !_allTasks),
                        ),
                      ),
                      const SwipeTip(),
                      Appear(
                        index: 3,
                        child: FlatCard(
                          padding: const EdgeInsets.fromLTRB(6, 6, 14, 6),
                          child: Column(children: [
                            for (var i = 0; i < shown.length; i++) ...[
                              if (i > 0) Divider(height: 1, indent: 52, color: context.hc.line),
                              _myTaskRow(shown[i], tasks.length),
                            ],
                          ]),
                        ),
                      ),
                      if (!_allTasks && tasks.length > _taskLimit)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            '+${tasks.length - _taskLimit} tugas lain',
                            textAlign: TextAlign.center,
                            style: context.tt.bodySmall?.copyWith(color: context.hc.ink3),
                          ),
                        ),
                    ],
                    const _ReviewQueue(),
                    // Tahap aktif tiap lomba: fokus tahap langsung terlihat.
                    const _StageNow(),
                    const _Unassigned(),
                    // Bagian tanpa isi disembunyikan.
                    if (stages.isNotEmpty) ...[
                      Appear(index: 4, child: const SectionTitle('Deadline terdekat')),
                      Appear(index: 5, child: _Deadlines(stages: stages)),
                    ],
                    const Appear(index: 6, child: _Pinned()),
                    const _Activity(),
                  ],
                );
              },
            ),
          ),
            ),
          ),
        ),
      ),
    );
  }


  Widget _myTaskRow(Map<String, dynamic> t, int openCount) {
    final needs = asInt(t['requires_attachment']) == 1;
    final attach = () => attachFlow(
          context,
          cardId: t['card_id'] as String,
          teamId: t['team_id'] as String,
          taskId: t['id'] as String,
          title: t['title'] as String? ?? '',
        );
    return SwipeTask(
      id: t['id'] as String,
      onRight: needs ? attach : () => _toggle(t, true, openCount),
      rightLabel: needs ? 'Lampirkan' : 'Selesai',
      rightIcon: needs ? Icons.attach_file_rounded : Icons.check_rounded,
      onLeft: () => postponeTaskFlow(context, t),
      leftLabel: postponeLabel(parseTime(t['due_at'])),
      child: TaskRow(
      title: t['title'] as String? ?? '',
      done: false,
      needsAttachment: needs,
      onToggle: (v) => _toggle(t, v, openCount),
      onAttach: attach,
      onTap: () => openCard(context, t['card_id'] as String),
      meta: [
        Text(
          t['card_title'] as String? ?? '',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.tt.bodySmall?.copyWith(color: context.hc.ink3),
        ),
        if (parseTime(t['due_at']) != null) dueTag(parseTime(t['due_at'])),
      ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final now = DateTime.now();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Expanded(child: Text('Hari ini', style: context.tt.displayLarge)),
        CircleIconButton(
          icon: Icons.search_rounded,
          tooltip: 'Cari',
          size: 44,
          onPressed: () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const SearchScreen())),
        ),
        const SizedBox(width: 6),
        // Lonceng menggantikan ikon jadwal; jadwal dibuka dari judul "Tahap
        // sekarang" dan dari panel tombol +.
        const ActivityBell(),
        const SizedBox(width: 12),
        const ProfileButton(),
      ]),
      const SizedBox(height: 6),
      Row(children: [
        Dot(hc.tone(Tone.coral).strong),
        const SizedBox(width: 8),
        Expanded(child: Text(longDate(now), style: context.tt.titleSmall?.copyWith(color: hc.ink2))),
        const SyncChip(),
      ]),
    ]);
  }
}

/// Kartu jangkar gelap: satu kalimat yang merangkum hari ini (Chunking +
/// Selective Attention). Bagian penting ditulis terang, sisanya redup.
class _Hero extends StatelessWidget {
  const _Hero({required this.name, required this.tasks, required this.stages, required this.activeCount});

  final String? name;
  final Rows tasks;
  final Rows stages;

  /// Jumlah lomba yang masih berjalan.
  final int activeCount;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final now = DateTime.now();
    final open = tasks.length;
    final overdue = tasks.where((t) {
      final due = parseTime(t['due_at']);
      return due != null && due.isBefore(now);
    }).length;
    final next = stages.isEmpty ? null : stages.first;
    final nextDue = next == null ? null : parseTime(next['due_at']);

    final coral = hc.tone(Tone.coral).strong;
    TextSpan plain(String s) => TextSpan(text: s);
    TextSpan hi(String s, [Color? color]) =>
        TextSpan(text: s, style: TextStyle(color: color ?? hc.onAnchor, fontWeight: FontWeight.w800));

    // Fakta paling mendesak dulu: jumlah tugas dan yang lewat tenggat, lalu
    // tahap terdekat di baris sendiri. Tanpa sapaan supaya cepat dibaca.
    final spans = <InlineSpan>[];
    if (open == 0 && next == null) {
      if (activeCount == 0) {
        spans.addAll([hi('Belum ada proyek berjalan.'), plain(' Tambah proyek lewat tombol +.')]);
      } else {
        spans.addAll([hi('Belum ada tugas untukmu.'), plain(' Tugas yang dibagi ke kamu muncul di sini.')]);
      }
    } else {
      if (open > 0) {
        spans.addAll([hi('$open tugas', Brand.lime), plain(' untukmu')]);
        if (overdue > 0) spans.addAll([plain(', '), hi('$overdue lewat tenggat', coral)]);
        spans.add(plain('.'));
      } else {
        spans.add(plain('Tugasmu sudah beres.'));
      }
      if (next != null && nextDue != null) {
        spans.addAll([
          plain('\n'),
          hi(next['title'] as String? ?? 'Tahap berikutnya'),
          plain(' · ${next['card_title'] as String? ?? 'lomba'}, '),
          hi(relativeDays(nextDue), nextDue.isBefore(now) ? coral : null),
          plain('.'),
        ]);
      }
    }

    final Pose pose;
    if (open == 0 && next == null) {
      pose = Pose.tidur;
    } else {
      pose = poseFor(overdue: overdue, due: nextDue, done: 0, total: open == 0 ? 0 : open);
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(hRadius),
      child: Container(
        color: hc.anchor,
        child: Stack(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 22, 22, 26),
            child: Padding(
              padding: const EdgeInsets.only(right: 84),
              child: Text.rich(
                TextSpan(children: spans),
                style: context.tt.headlineSmall?.copyWith(color: hc.onAnchorMuted, height: 1.35),
              ),
            ),
          ),
          Positioned(
            right: -14,
            bottom: -22,
            child: Mascot(pose == Pose.normal ? Pose.halo : pose, who: Cast.heksa, size: 112, onDark: true),
          ),
        ]),
      ),
    );
  }
}

class _Deadlines extends StatelessWidget {
  const _Deadlines({required this.stages});

  final Rows stages;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    if (stages.isEmpty) return const SizedBox.shrink();
    final scale = (MediaQuery.textScalerOf(context).scale(16) / 16).clamp(1.0, 1.6).toDouble();
    final items = stages.take(8).toList();
    return SizedBox(
      height: 168 * scale,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final s = items[i];
          final due = parseTime(s['due_at'])!;
          final tone = dueTone(due);
          final bg = tone == Tone.neutral ? hc.card : hc.tone(tone).strong;
          final (big, small) = countdownParts(due);
          return SizedBox(
            width: 176,
            child: FlatCard(
              color: bg,
              padding: const EdgeInsets.all(16),
              onTap: () => openCard(context, s['card_id'] as String),
              semanticLabel: '${s['title']}, ${relativeDays(due)}',
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(big, style: context.tt.displayMedium?.copyWith(color: onColor(bg), height: 1)),
                if (small.isNotEmpty) Text(small, style: context.tt.labelMedium?.copyWith(color: onColor(bg).withValues(alpha: 0.7))),
                const Spacer(),
                Text(s['title'] as String? ?? '', maxLines: 2, overflow: TextOverflow.ellipsis, style: context.tt.titleSmall?.copyWith(color: onColor(bg))),
                Text(
                  s['card_title'] as String? ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.tt.bodySmall?.copyWith(color: onColor(bg).withValues(alpha: 0.7)),
                ),
              ]),
            ),
          );
        },
      ),
    );
  }
}

/// Lomba yang sedang berjalan, digeser ke samping: beranda tidak kosong
/// walau belum ada tugas yang ditugaskan ke kamu.
/// Kartu "Tahap sekarang": satu baris per lomba berjalan berisi tahap aktif,
/// goal-nya, sisa hari, dan progres tugas tahap itu. Menggantikan carousel
/// lomba yang tinggi supaya Tugasku tetap di atas.
class _StageNow extends StatelessWidget {
  const _StageNow();

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Live<Rows>(
      stream: todayRepo.watchStageNow,
      builder: (context, rows) {
        final byCard = <String, List<Map<String, dynamic>>>{};
        for (final r in rows) {
          byCard.putIfAbsent(r['card_id'] as String, () => []).add(r);
        }
        final items = <CurrentStage>[];
        for (final stages in byCard.values) {
          final pick = pickCurrentStage(stages, manualId: stages.first['current_stage_id'] as String?);
          if (pick.stage != null) items.add(pick);
        }
        if (items.isEmpty) return const SizedBox.shrink();
        DateTime keyOf(CurrentStage c) => parseTime(c.stage!['due_at']) ?? DateTime(9999);
        items.sort((a, b) => keyOf(a).compareTo(keyOf(b)));
        final shown = items.take(4).toList();
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SectionTitle(
            'Tahap sekarang',
            count: items.length,
            action: 'Jadwal',
            onAction: () => openTimeline(context, title: 'Jadwalku'),
          ),
          FlatCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Column(children: [
              for (var i = 0; i < shown.length; i++) ...[
                if (i > 0) Divider(height: 1, color: hc.line),
                _stageRow(context, shown[i]),
              ],
            ]),
          ),
        ]);
      },
    );
  }

  Widget _stageRow(BuildContext context, CurrentStage pick) {
    final hc = context.hc;
    final s = pick.stage!;
    final kind = kindVisual(s['kind'] as String?);
    final done = asInt(s['done']);
    final total = asInt(s['total']);
    final goal = (s['goal'] as String? ?? '').trim();
    final due = parseTime(s['due_at']);
    return Pressable(
      onTap: () => openCard(context, s['card_id'] as String),
      semanticLabel: '${s['card_title'] ?? 'Lomba'}, tahap ${s['title'] ?? ''}',
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          IconTile(kind.icon, tone: kind.tone, size: 40),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(s['card_title'] as String? ?? 'Proyek',
                  maxLines: 1, overflow: TextOverflow.ellipsis, style: context.tt.titleSmall),
              const SizedBox(height: 2),
              Text(
                pick.waiting ? '${s['title'] ?? 'Tahap'} · menunggu hasil' : '${s['title'] ?? 'Tahap'}${total > 0 ? ' · $done/$total tugas' : ''}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.tt.bodySmall?.copyWith(color: hc.ink2),
              ),
              if (goal.isNotEmpty)
                Text('Goal: $goal', maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: context.tt.bodySmall?.copyWith(color: hc.ink3)),
              if (total > 0) ...[
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: done / total,
                    minHeight: 5,
                    backgroundColor: hc.muted,
                    color: hc.tone(kind.tone).strong,
                  ),
                ),
              ],
            ]),
          ),
          const SizedBox(width: 8),
          if (!pick.waiting && due != null) dueTag(due),
        ]),
      ),
    );
  }
}

/// Tugas yang belum punya penanggung jawab: ajakan membagi tugas.
class _Unassigned extends StatelessWidget {
  const _Unassigned();

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Live<String?>(
      stream: () => accountRepo.watchSetting(_dismissKey),
      builder: (context, dismissedRaw) => Live<Rows>(
      stream: activityRepo.watchUnassigned,
      builder: (context, all) {
        // Ditutup per lomba; muncul lagi kalau jumlah tugas tanpa PJ bertambah.
        final dismissed = _decodeDismissed(dismissedRaw);
        final rows = all.where((r) => asInt(r['n']) > (dismissed[r['id']] ?? 0)).toList();
        if (rows.isEmpty) return const SizedBox.shrink();
        final total = rows.fold<int>(0, (s, r) => s + asInt(r['n']));
        return Padding(
          padding: const EdgeInsets.only(top: 12),
          child: FlatCard(
            color: hc.tone(Tone.coral).soft,
            padding: const EdgeInsets.all(14),
            onTap: () async {
              final cardId = rows.length == 1
                  ? rows.first['id'] as String
                  : await showOptionsSheet<String>(
                      context,
                      title: 'Bagi tugas di proyek mana?',
                      options: [
                        for (final r in rows)
                          SheetOption(r['id'] as String, r['title'] as String? ?? 'Proyek', Icons.emoji_events_rounded,
                              subtitle: '${asInt(r['n'])} tugas belum ada PJ', tone: Tone.coral),
                      ],
                    );
              if (cardId != null && context.mounted) await openCard(context, cardId);
            },
            child: Row(children: [
              const IconTile(Icons.person_search_rounded, tone: Tone.coral, size: 40, strong: true),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  '$total tugas belum ada penanggung jawab${rows.length > 1 ? ' di ${rows.length} lomba' : ''}. Bagi sekarang?',
                  style: context.tt.titleSmall?.copyWith(color: hc.tone(Tone.coral).ink),
                ),
              ),
              IconButton(
                tooltip: 'Tutup',
                icon: Icon(Icons.close_rounded, color: hc.tone(Tone.coral).ink),
                onPressed: () {
                  final next = {...dismissed, for (final r in rows) r['id'] as String: asInt(r['n'])};
                  accountRepo.setSetting(_dismissKey, jsonEncode(next));
                },
              ),
            ]),
          ),
        );
      },
      ),
    );
  }

  static const _dismissKey = 'tutup_tanpa_pj';

  static Map<String, int> _decodeDismissed(String? raw) {
    if (raw == null) return const {};
    try {
      final m = jsonDecode(raw);
      if (m is Map) return {for (final e in m.entries) '${e.key}': e.value is int ? e.value as int : 0};
    } catch (_) {}
    return const {};
  }
}

/// Apa yang baru di tim: catatan, tugas selesai, dan berkas dari beberapa hari terakhir.
class _Activity extends StatelessWidget {
  const _Activity();

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Live<Rows>(
      stream: activityRepo.watchRecent,
      builder: (context, rows) {
        if (rows.isEmpty) return const SizedBox.shrink();
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SectionTitle(
            'Aktivitas terbaru',
            action: 'Semua',
            onAction: () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const ActivityScreen())),
          ),
          FlatCard(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            child: Column(children: [
              for (var i = 0; i < rows.length; i++) ...[
                if (i > 0) Divider(height: 1, indent: 58, color: hc.line),
                InkWell(
                  onTap: () => openCard(context, rows[i]['card_id'] as String),
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Avatar(rows[i]['who'] as String?, userId: rows[i]['who_id'] as String?, size: 36),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(_activityLine(rows[i]), maxLines: 2, overflow: TextOverflow.ellipsis, style: context.tt.bodyMedium),
                          Text(
                            '${rows[i]['card_title'] ?? ''} · ${relativeTime(parseTime(rows[i]['at']))}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.tt.bodySmall?.copyWith(color: hc.ink3),
                          ),
                        ]),
                      ),
                    ]),
                  ),
                ),
              ],
            ]),
          ),
        ]);
      },
    );
  }
}

String _activityLine(Map<String, dynamic> r) {
  final who = r['who_id'] == currentUserId ? 'Kamu' : (r['who'] as String? ?? 'Seseorang');
  final text = (r['text'] as String? ?? '').replaceAll('\n', ' ');
  return switch (r['type']) {
    'catatan' => switch (r['sub']) {
        'keputusan' => '$who memutuskan: $text',
        'masukan' => '$who memberi masukan: $text',
        _ => '$who menulis: $text',
      },
    'selesai' => '$who menyelesaikan "$text"',
    'berkas' => '$who menambah berkas "$text"',
    _ => text,
  };
}

/// "3 jam lalu", "kemarin", atau tanggal.
String relativeTime(DateTime? t) {
  if (t == null) return '';
  final diff = DateTime.now().difference(t);
  if (diff.inMinutes < 1) return 'baru saja';
  if (diff.inMinutes < 60) return '${diff.inMinutes} menit lalu';
  if (diff.inHours < 24) return '${diff.inHours} jam lalu';
  if (diff.inDays == 1) return 'kemarin';
  return '${diff.inDays} hari lalu';
}

/// Untuk pembimbing: tugas yang minta direview dan belum diberi masukan.
class _ReviewQueue extends StatelessWidget {
  const _ReviewQueue();

  @override
  Widget build(BuildContext context) {
    return Live<Rows>(
      stream: todayRepo.watchReviewQueue,
      builder: (context, rows) {
        if (rows.isEmpty) return const SizedBox.shrink();
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SectionTitle('Minta review', count: rows.length),
          FlatCard(
            padding: EdgeInsets.zero,
            child: Column(children: [
              for (var i = 0; i < rows.length; i++) ...[
                if (i > 0) Divider(height: 1, indent: 66, color: context.hc.line),
                Pressable(
                  onTap: () => openCard(context, rows[i]['card_id'] as String),
                  semanticLabel: 'Review ${rows[i]['title']}',
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
                    child: Row(children: [
                      const IconTile(Icons.rate_review_rounded, tone: Tone.lavender, size: 40),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(rows[i]['title'] as String? ?? 'Tugas', style: context.tt.titleSmall),
                          Text(
                            '${rows[i]['card_title'] ?? 'Lomba'} · diminta ${rows[i]['requester_name'] ?? 'anggota'}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.tt.bodySmall?.copyWith(color: context.hc.ink3),
                          ),
                        ]),
                      ),
                      Icon(Icons.chevron_right_rounded, color: context.hc.ink3),
                    ]),
                  ),
                ),
              ],
            ]),
          ),
        ]);
      },
    );
  }
}

class _Pinned extends StatelessWidget {
  const _Pinned();

  @override
  Widget build(BuildContext context) {
    return Live<Rows>(
      stream: todayRepo.watchPinnedCards,
      builder: (context, cards) {
        // Kosong = tidak ditampilkan sama sekali; pin dikenalkan lewat ikonnya
        // di halaman lomba.
        if (cards.isEmpty) return const SizedBox.shrink();
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SectionTitle('Di-pin', count: cards.length),
          TwoColumnGrid(children: [
            for (final c in cards) _PinnedFolder(card: c),
          ]),
        ]);
      },
    );
  }
}

/// Sambutan saat belum punya tim: satu ajakan dengan dua jalan.
class _Welcome extends StatelessWidget {
  const _Welcome();

  @override
  Widget build(BuildContext context) {
    return FlatCard(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Center(
          child: MascotGroup([(Cast.heksa, Pose.normal), (Cast.semi, Pose.halo), (Cast.koko, Pose.normal)], size: 130),
        ),
        const SizedBox(height: 16),
        Text('Mulai dari tim', textAlign: TextAlign.center, style: context.tt.titleLarge),
        const SizedBox(height: 6),
        Text(
          'Buat tim lalu bagikan kodenya, atau masukkan kode dari ketuamu. Proyek, tugas, dan deadline tim muncul di sini.',
          textAlign: TextAlign.center,
          style: context.tt.bodyLarge?.copyWith(color: context.hc.ink3),
        ),
        const SizedBox(height: 18),
        PillButton(
          label: 'Buat tim',
          icon: Icons.group_add_rounded,
          kind: PillKind.accent,
          large: true,
          expand: true,
          onPressed: () => createTeamFlow(context),
        ),
        const SizedBox(height: 10),
        PillButton(
          label: 'Gabung dengan kode',
          icon: Icons.key_rounded,
          kind: PillKind.soft,
          expand: true,
          onPressed: () => joinFlow(context),
        ),
      ]),
    );
  }
}

/// Sudah punya tim tapi belum ada lomba berjalan: satu tombol.
class _StartLomba extends StatelessWidget {
  const _StartLomba();

  @override
  Widget build(BuildContext context) {
    return FlatCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
      child: Row(children: [
        const IconTile(Icons.emoji_events_rounded, tone: Tone.lime, size: 40),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            'Tahap, tugas, dan persyaratannya dibuat otomatis dari jenis lomba.',
            style: context.tt.bodyMedium?.copyWith(color: context.hc.ink2),
          ),
        ),
        const SizedBox(width: 10),
        PillButton(label: 'Tambah proyek', kind: PillKind.accent, onPressed: () => startNewCard(context)),
      ]),
    );
  }
}

class _PinnedFolder extends StatelessWidget {
  const _PinnedFolder({required this.card});

  final Map<String, dynamic> card;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final kind = kindVisual(card['kind'] as String?);
    final bg = hc.tone(kind.tone).strong;
    final fg = onColor(bg);
    final done = asInt(card['task_done']);
    final total = asInt(card['task_total']);
    final nextDue = parseTime(card['next_due']);
    return FolderCard(
      color: bg,
      onTap: () => openCard(context, card['id'] as String),
      semanticLabel: 'Buka ${card['title']}',
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(color: fg.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(12)),
          child: Icon(kind.icon, size: 20, color: fg),
        ),
        const SizedBox(height: 12),
        Text(card['title'] as String? ?? '', maxLines: 2, overflow: TextOverflow.ellipsis, style: context.tt.titleMedium?.copyWith(color: fg)),
        const SizedBox(height: 2),
        Text(
          card['next_stage'] == null
              ? (cardStatusLabels[card['status']] ?? '')
              : '${card['next_stage']}${nextDue == null ? '' : ' · ${relativeDays(nextDue)}'}',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: context.tt.bodySmall?.copyWith(color: fg.withValues(alpha: 0.75)),
        ),
        const Spacer(),
        const SizedBox(height: 12),
        ProgressSegments(done: done, total: total, fill: fg, track: fg.withValues(alpha: 0.18), height: 6),
      ]),
    );
  }
}

class _UpdateCard extends StatelessWidget {
  const _UpdateCard({required this.update, required this.onUpdate, required this.onDismiss});

  final AvailableUpdate update;
  final VoidCallback onUpdate;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return FlatCard(
      color: Brand.blue,
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const IconTile(Icons.system_update_rounded, tone: Tone.lime, size: 40, strong: true),
          const SizedBox(width: 12),
          Expanded(
            child: Text('Versi baru siap dipasang (${update.tag})', style: context.tt.titleSmall?.copyWith(color: Brand.white)),
          ),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          PillButton(label: 'Unduh', icon: Icons.download_rounded, kind: PillKind.accent, onPressed: onUpdate),
          const SizedBox(width: 8),
          PillButton(label: 'Nanti', kind: PillKind.onAnchor, onPressed: onDismiss),
        ]),
      ]),
    );
  }
}

/// Perubahan yang ditolak server (mis. dikeluarkan dari tim saat offline).
class _RejectedCard extends StatelessWidget {
  const _RejectedCard();

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Live<Rows>(
      stream: rejectedRepo.watch,
      builder: (context, rows) {
        if (rows.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.only(top: 16),
          child: FlatCard(
            color: hc.tone(Tone.coral).soft,
            padding: const EdgeInsets.fromLTRB(10, 12, 16, 14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                const Mascot(Pose.panik, who: Cast.koko, size: 60),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${rows.length} perubahan ditolak server dan tidak tersimpan.',
                    style: context.tt.titleSmall?.copyWith(color: hc.tone(Tone.coral).ink),
                  ),
                ),
              ]),
              const SizedBox(height: 10),
              Row(children: [
                PillButton(label: 'Lihat', kind: PillKind.soft, onPressed: () => _showDetails(context, rows)),
                const SizedBox(width: 8),
                PillButton(label: 'Mengerti', onPressed: rejectedRepo.clear),
              ]),
            ]),
          ),
        );
      },
    );
  }

  void _showDetails(BuildContext context, Rows rows) {
    showHihuSheet<void>(
      context,
      builder: (sheetContext) => SheetBody(
        title: 'Perubahan yang ditolak',
        message: 'Biasanya karena aksesmu berubah saat HP offline, atau lombanya sudah diarsipkan orang lain.',
        children: [
          for (final r in rows)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: FlatCard(
                padding: const EdgeInsets.all(14),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('${r['message'] ?? 'Ditolak'}', style: sheetContext.tt.bodyMedium),
                  const SizedBox(height: 4),
                  Text(
                    '${r['table_name']} · ${r['operation']}',
                    style: sheetContext.tt.bodySmall?.copyWith(color: sheetContext.hc.ink3),
                  ),
                ]),
              ),
            ),
        ],
      ),
    );
  }
}
```

### `lib/ui/todo_ai.dart`
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/repositories.dart';
import '../domain/labels.dart';
import '../domain/stages.dart';
import '../domain/todo_ai.dart';
import 'kit.dart';
import 'mascot.dart';
import 'theme.dart';
import 'widgets.dart';

Future<void> openTodoAi(BuildContext context, String cardId) =>
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => TodoAiScreen(cardId: cardId)));

/// Susun to-do dengan AI: pilih fokus, salin prompt yang sudah berisi data
/// lomba, tempel jawaban AI, lalu pilih tugas yang mau ditambahkan.
class TodoAiScreen extends StatefulWidget {
  const TodoAiScreen({super.key, required this.cardId});

  final String cardId;

  @override
  State<TodoAiScreen> createState() => _TodoAiScreenState();
}

class _TodoAiScreenState extends State<TodoAiScreen> with WidgetsBindingObserver {
  TodoFocus _focus = TodoFocus.tahap;
  final _extra = TextEditingController();
  final _answer = TextEditingController();
  List<AiTask>? _tasks;
  final _picked = <int>{};
  String? _error;
  String? _prompt;
  bool _busy = false;

  // Data lomba untuk prompt dan pencocokan.
  Map<String, dynamic>? _card;
  Rows _stages = const [];
  Rows _categories = const [];
  Rows _members = const [];
  Rows _existing = const [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _extra.dispose();
    _answer.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final card = await cardRepo.watchCard(widget.cardId).first;
    if (card == null) return;
    final teamId = card['team_id'] as String;
    final stages = await taskRepo.watchStages(widget.cardId).first;
    final categories = await taskRepo.watchCategories(widget.cardId).first;
    final members = await taskRepo.watchAssignable(widget.cardId, teamId).first;
    final tasks = await taskRepo.watchTasks(widget.cardId).first;
    if (!mounted) return;
    setState(() {
      _card = card;
      _stages = stages;
      _categories = categories;
      _members = members;
      _existing = tasks;
    });
  }

  String? get _activeStageId => pickCurrentStage(_stages, manualId: _card?['current_stage_id'] as String?).id;

  String _buildPrompt() => buildTodoPrompt(
        focus: _focus,
        card: _card ?? const {},
        stages: orderStages(_stages),
        activeStageId: _activeStageId,
        categories: [for (final c in _categories) c['name'] as String? ?? ''],
        members: [for (final m in _members) m['display_name'] as String? ?? ''],
        existingTasks: [for (final t in _existing) t['title'] as String? ?? ''],
        extra: _extra.text,
      );

  Future<void> _copyPrompt() async {
    final prompt = _buildPrompt();
    _prompt = prompt;
    await Clipboard.setData(ClipboardData(text: prompt));
    if (mounted) showMessage(context, 'Prompt disalin. Tempel di app AI, lalu salin jawabannya.');
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || _answer.text.trim().isNotEmpty || _tasks != null) return;
    Clipboard.getData(Clipboard.kTextPlain).then((data) {
      final text = data?.text ?? '';
      if (!mounted || text == _prompt || !text.contains('{') || !text.contains('tugas')) return;
      _answer.text = text;
      _read();
      if (_tasks != null) showMessage(context, 'Jawaban AI dari clipboard sudah dibaca.');
    });
  }

  Future<void> _paste() async {
    final text = (await Clipboard.getData(Clipboard.kTextPlain))?.text;
    if (text == null || text.isEmpty) {
      if (mounted) showMessage(context, 'Clipboard kosong');
      return;
    }
    _answer.text = text;
    _read();
  }

  void _read() {
    setState(() {
      try {
        _tasks = parseTodoJson(_answer.text);
        _picked
          ..clear()
          ..addAll(List.generate(_tasks!.length, (i) => i));
        _error = null;
      } on FormatException catch (e) {
        _tasks = null;
        _error = e.message;
      }
    });
  }

  Future<void> _add() async {
    final tasks = _tasks;
    final card = _card;
    if (tasks == null || card == null || _picked.isEmpty) return;
    final teamId = card['team_id'] as String;
    final stageByName = {for (final s in _stages) (s['title'] as String? ?? '').toLowerCase(): s['id'] as String};
    final categoryByName = {for (final c in _categories) (c['name'] as String? ?? '').toLowerCase(): c['id'] as String};
    final memberByName = {for (final m in _members) (m['display_name'] as String? ?? '').toLowerCase(): m['user_id'] as String};
    final active = _activeStageId;
    setState(() => _busy = true);
    final ok = await runAction(context, () async {
      for (final i in _picked.toList()..sort()) {
        final t = tasks[i];
        await taskRepo.addTask(
          cardId: widget.cardId,
          teamId: teamId,
          title: t.title,
          stageId: matchName(t.stage, stageByName) ?? active,
          categoryId: matchName(t.category, categoryByName),
          assigneeId: matchName(t.assignee, memberByName),
          startsAt: t.start,
          dueAt: t.due,
          description: t.note,
        );
      }
    }, success: '${_picked.length} tugas ditambahkan');
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) Navigator.pop(context);
  }

  Future<void> _open(String url) async {
    final ok = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    if (!ok && mounted) showMessage(context, 'Tidak bisa membuka $url');
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final tasks = _tasks;
    Widget step(int n, String title, String text, List<Widget> actions) => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            CircleAvatar(radius: 14, backgroundColor: hc.ink, child: Text('$n', style: TextStyle(color: hc.paper, fontSize: 13))),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: context.tt.titleSmall),
                const SizedBox(height: 2),
                Text(text, style: context.tt.bodySmall?.copyWith(color: hc.ink2)),
                const SizedBox(height: 8),
                Wrap(spacing: 8, runSpacing: 8, children: actions),
              ]),
            ),
          ]),
        );
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(hPage, 4, hPage, 40),
          children: [
            Row(children: [
              CircleIconButton(icon: Icons.arrow_back_rounded, tooltip: 'Kembali', onPressed: () => Navigator.maybePop(context)),
            ]),
            const SizedBox(height: 12),
            Text('Susun to-do dengan AI', style: context.tt.displayLarge),
            const SizedBox(height: 4),
            Text(
              _card == null ? 'Memuat data proyek…' : 'Untuk ${_card!['title'] ?? 'lomba ini'}. Gratis, pakai akun AI-mu sendiri.',
              style: context.tt.bodyMedium?.copyWith(color: hc.ink3),
            ),
            const SizedBox(height: 16),
            Text('Fokus', style: context.tt.titleSmall),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final f in TodoFocus.values)
                ChoicePill(label: todoFocusLabels[f]!, selected: _focus == f, onTap: () => setState(() => _focus = f)),
            ]),
            const SizedBox(height: 12),
            TextField(
              controller: _extra,
              maxLines: 2,
              textCapitalization: TextCapitalization.sentences,
              decoration: fieldDecoration(context, label: 'Konteks tambahan (opsional)', hint: 'Mis. Andi sibuk UTS minggu depan'),
            ),
            const SizedBox(height: 18),
            step(1, 'Salin prompt', 'Sudah berisi tahapan, goal, kriteria, anggota, dan tugas yang ada.', [
              PillButton(
                label: 'Salin prompt',
                icon: Icons.content_copy_rounded,
                kind: PillKind.accent,
                onPressed: _card == null ? null : _copyPrompt,
              ),
            ]),
            step(2, 'Kirim ke AI', 'Tempel prompt di salah satu app ini, lalu salin seluruh jawabannya.', [
              PillButton(label: 'ChatGPT', icon: Icons.open_in_new_rounded, kind: PillKind.soft, onPressed: () => _open('https://chatgpt.com')),
              PillButton(label: 'Gemini', icon: Icons.open_in_new_rounded, kind: PillKind.soft, onPressed: () => _open('https://gemini.google.com/app')),
              PillButton(label: 'Claude', icon: Icons.open_in_new_rounded, kind: PillKind.soft, onPressed: () => _open('https://claude.ai')),
            ]),
            step(3, 'Tempel jawaban', 'Saat kembali ke app, jawaban di clipboard dibaca otomatis.', [
              PillButton(label: 'Tempel dari clipboard', icon: Icons.content_paste_rounded, kind: PillKind.accent, onPressed: _paste),
            ]),
            TextField(
              controller: _answer,
              minLines: 3,
              maxLines: 6,
              decoration: fieldDecoration(context, hint: 'Atau tempel jawaban AI di sini'),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 10),
            PillButton(
              label: 'Baca jawaban',
              icon: Icons.auto_awesome_rounded,
              expand: true,
              onPressed: _answer.text.trim().isEmpty ? null : _read,
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              EmptyState(compact: true, pose: Pose.panik, who: Cast.koko, title: 'Belum terbaca', message: _error!),
            ],
            if (tasks != null) ...[
              SectionTitle('Pratinjau', count: tasks.length, action: _picked.length == tasks.length ? 'Kosongkan' : 'Pilih semua',
                  onAction: () => setState(() {
                        if (_picked.length == tasks.length) {
                          _picked.clear();
                        } else {
                          _picked.addAll(List.generate(tasks.length, (i) => i));
                        }
                      })),
              FlatCard(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Column(children: [
                  for (var i = 0; i < tasks.length; i++)
                    CheckboxListTile(
                      value: _picked.contains(i),
                      onChanged: (v) => setState(() => v == true ? _picked.add(i) : _picked.remove(i)),
                      title: Text(tasks[i].title, style: context.tt.titleSmall),
                      subtitle: Text(
                        [
                          if (tasks[i].stage != null) tasks[i].stage!,
                          if (tasks[i].assignee != null) 'PJ ${tasks[i].assignee}',
                          if (tasks[i].due != null) 'tenggat ${formatDate(tasks[i].due)}',
                          if (tasks[i].note.isNotEmpty) tasks[i].note,
                        ].join(' · '),
                        style: context.tt.bodySmall?.copyWith(color: hc.ink3),
                      ),
                    ),
                ]),
              ),
              const SizedBox(height: 14),
              PillButton(
                label: 'Tambahkan ${_picked.length} tugas',
                icon: Icons.playlist_add_rounded,
                kind: PillKind.primary,
                large: true,
                expand: true,
                busy: _busy,
                onPressed: _picked.isEmpty || _busy ? null : _add,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
```

### `lib/ui/tutorial.dart`
```dart
import 'package:flutter/material.dart';

import '../data/repositories.dart';
import 'kit.dart';
import 'mascot.dart';
import 'theme.dart';

const settingGestureTutorial = 'tutorial_gestur';

const _cards = <(IconData, String, String, Cast, Pose)>[
  (
    Icons.swipe_rounded,
    'Geser tugas',
    'Geser ke kanan untuk selesai, ke kiri untuk menunda ke besok. Bisa dibatalkan.',
    Cast.semi,
    Pose.halo,
  ),
  (
    Icons.checklist_rounded,
    'Pilih banyak sekaligus',
    'Tahan lama proyek, tugas, berkas, atau catatan untuk memilih beberapa, lalu jalankan aksinya sekaligus. '
        'Bisa juga lewat tombol centang di kanan atas.',
    Cast.koko,
    Pose.mikir,
  ),
  (
    Icons.add_circle_rounded,
    'Tombol +',
    'Tugas baru, unggah berkas, catatan, to-do dengan AI, proyek baru, dan tim ada di satu panel.',
    Cast.heksa,
    Pose.senang,
  ),
];

/// Tiga kartu singkat tentang gestur, sekali saja setelah pertama masuk.
/// Bisa dibuka lagi dari Profil & pengaturan.
Future<void> showGestureTutorialOnce(BuildContext context) async {
  final seen = await accountRepo.getSetting(settingGestureTutorial);
  if (seen != null || !context.mounted) return;
  await showGestureTutorial(context);
}

Future<void> showGestureTutorial(BuildContext context) async {
  await showHihuSheet<void>(context, builder: (_) => const _Tutorial());
  await accountRepo.setSetting(settingGestureTutorial, 'selesai');
}

class _Tutorial extends StatefulWidget {
  const _Tutorial();

  @override
  State<_Tutorial> createState() => _TutorialState();
}

class _TutorialState extends State<_Tutorial> {
  final _pages = PageController();
  int _index = 0;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final last = _index == _cards.length - 1;
    return SheetBody(
      title: 'Tiga hal yang mempercepat',
      children: [
        SizedBox(
          height: 250,
          child: PageView(
            controller: _pages,
            onPageChanged: (i) => setState(() => _index = i),
            children: [
              for (final (icon, title, text, who, pose) in _cards)
                Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Mascot(pose, who: who, size: 110),
                  const SizedBox(height: 12),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(icon, color: hc.tone(Tone.blue).strong),
                    const SizedBox(width: 8),
                    Text(title, style: context.tt.titleMedium),
                  ]),
                  const SizedBox(height: 8),
                  Text(text, textAlign: TextAlign.center, style: context.tt.bodyMedium?.copyWith(color: hc.ink2)),
                ]),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          for (var i = 0; i < _cards.length; i++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: i == _index ? 18 : 7,
              height: 7,
              decoration: BoxDecoration(
                color: i == _index ? hc.ink : hc.line,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
        ]),
      ],
      actions: [
        PillButton(
          label: last ? 'Mengerti' : 'Lanjut',
          large: true,
          expand: true,
          onPressed: () {
            if (last) {
              Navigator.pop(context);
            } else {
              _pages.nextPage(duration: const Duration(milliseconds: 260), curve: Curves.easeOutCubic);
            }
          },
        ),
      ],
    );
  }
}
```

### `supabase/migrations/20261230000002_kelas_tugas.sql`
```sql
create table public.class_tasks (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classes (id) on delete cascade,
  title text not null check (length(trim(title)) between 1 and 120),
  due date,
  created_at timestamptz not null default now()
);
create function public.is_class_owner(c uuid) returns boolean
language sql stable security definer set search_path = '' as $$
  select exists (select 1 from public.classes k where k.id = c and k.owner = auth.uid())
$$;
alter table public.class_tasks enable row level security;
create policy baca on public.class_tasks for select to authenticated using (public.is_class_member(class_id));
create policy komting on public.class_tasks for all to authenticated
  using (public.is_class_owner(class_id)) with check (public.is_class_owner(class_id));
revoke all on public.class_tasks from anon, authenticated;
grant select, insert, delete on public.class_tasks to authenticated;

drop policy keluar on public.class_members;
-- Anggota keluar sendiri, komting mengeluarkan orang lain. Komting tidak bisa keluar.
create policy keluar on public.class_members for delete to authenticated
  using ((user_id = auth.uid()) <> public.is_class_owner(class_id));
create policy hapus on public.classes for delete to authenticated using (owner = auth.uid());
grant delete on public.classes to authenticated;

create function public.transfer_class(p_class uuid, p_user uuid) returns void
language plpgsql security definer set search_path = '' as $$
begin
  if not public.is_class_owner(p_class) or not exists
     (select 1 from public.class_members where class_id = p_class and user_id = p_user) then
    raise exception 'Tidak bisa mengganti komting';
  end if;
  update public.classes set owner = p_user where id = p_class;
end $$;
revoke execute on function public.transfer_class(uuid, uuid) from public, anon;
grant execute on function public.transfer_class(uuid, uuid) to authenticated;
```

### `supabase/tests/03_kelas_test.sql`
```sql
do $$ begin
  assert not has_table_privilege('anon', 'public.classes', 'select'), 'anon tidak boleh baca kelas';
  assert not has_table_privilege('authenticated', 'public.class_members', 'update'), 'kelompok hanya lewat RPC';
  assert not has_function_privilege('anon', 'public.join_class(text,text)', 'execute'), 'anon tidak boleh gabung';
end $$;

-- Alur fungsional: buat, gabung, acak, tugas, ganti komting, keluar, hapus.
begin;
insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-0000000000a1', 'k@x.id'), ('00000000-0000-0000-0000-0000000000a2', 'a@x.id');
set local role authenticated;
do $$
declare c uuid; kode text; n int;
  k uuid := '00000000-0000-0000-0000-0000000000a1';
  a uuid := '00000000-0000-0000-0000-0000000000a2';
begin
  perform set_config('request.jwt.claim.sub', k::text, true);
  c := public.create_class('TI A', 'Komting');
  select code into kode from public.classes where id = c;
  insert into public.class_tasks (class_id, title) values (c, 'Laporan');

  perform set_config('request.jwt.claim.sub', a::text, true);
  perform public.join_class(lower(kode), 'Ani');
  assert (select count(*) from public.class_tasks) = 1, 'anggota harus lihat tugas';
  begin
    insert into public.class_tasks (class_id, title) values (c, 'x');
    assert false, 'anggota tidak boleh menambah tugas';
  exception when insufficient_privilege then null;
  end;

  perform set_config('request.jwt.claim.sub', k::text, true);
  perform public.shuffle_class(c, 2);
  assert (select count(distinct group_no) from public.class_members where class_id = c) = 2, 'acak';
  delete from public.class_members where class_id = c and user_id = k;
  get diagnostics n = row_count;
  assert n = 0, 'komting tidak boleh keluar';
  perform public.transfer_class(c, a);
  delete from public.class_members where class_id = c and user_id = k;
  get diagnostics n = row_count;
  assert n = 1, 'mantan komting boleh keluar';

  perform set_config('request.jwt.claim.sub', a::text, true);
  delete from public.classes where id = c;
  get diagnostics n = row_count;
  assert n = 1, 'komting boleh hapus';
end $$;
rollback;
```

### `test/report_test.dart`
```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hihu_lomba/domain/report.dart';

void main() {
  test('RAB disimpan dan dihitung', () {
    final rows = [
      const BudgetRow(item: 'Biaya pendaftaran', qty: 1, unit: 'tim', price: 150000),
      const BudgetRow(item: 'Tiket kereta', qty: 3, unit: 'orang', price: 275000),
    ];
    final back = decodeBudget(encodeBudget(rows));
    expect(back.length, 2);
    expect(back[1].subtotal, 825000);
    expect(budgetTotal(back), 975000);
    expect(decodeBudget('rusak'), isEmpty);
    expect(decodeBudget('[{"item":"Cetak","jumlah":"2","harga":"Rp15.000"}]').first.price, 15000);
    expect(encodeBudget(const []), isNull);
  });

  test('format rupiah', () {
    expect(formatRupiah(0), 'Rp0');
    expect(formatRupiah(950), 'Rp950');
    expect(formatRupiah(1250000), 'Rp1.250.000');
    expect(formatRupiah(-5000), '-Rp5.000');
  });

  test('isian laporan', () {
    const meta = ReportMeta(tingkat: 'nasional', kampus: 'Universitas X', nim: {'u1': '2210001', 'u2': ' '});
    final back = ReportMeta.decode(meta.encode());
    expect(back.tingkat, 'nasional');
    expect(back.kampus, 'Universitas X');
    expect(back.nim, {'u1': '2210001'});
    expect(ReportMeta.decode('{"tingkat":"galaksi"}').tingkat, isNull);
    expect(const ReportMeta().encode(), isNull);
  });

  test('teks proposal', () {
    final text = proposalBackground(lomba: 'LKTI X', jenis: 'Karya tulis', penyelenggara: 'BEM Y', tingkat: 'Nasional', tim: 'Hihu');
    expect(text, contains('LKTI X merupakan kompetisi karya tulis tingkat nasional yang diselenggarakan oleh BEM Y.'));
    expect(proposalGoals(lomba: 'LKTI X', target: 'Juara 1').first, 'Mencapai target tim: Juara 1.');
  });

  test('penanda tangan dan layout ikut tersimpan', () {
    const meta = ReportMeta(
      layout: PdfLayout.formal,
      signers: [Signer(jabatan: 'Ketua Tim'), Signer(jabatan: 'Wakil Dekan', nama: 'Dr. A', nomor: '1980', kelompok: 'mengetahui')],
    );
    final back = ReportMeta.decode(meta.encode());
    expect(back.layout, PdfLayout.formal);
    expect(back.signers.length, 2);
    expect(back.signers.last.nama, 'Dr. A');
    expect(back.signers.last.kelompok, 'mengetahui');
    expect(back.copyWith(clearTingkat: true).signers.length, 2);
    expect(ReportMeta.decode('{"layout":"aneh"}').layout, PdfLayout.modern);
  });

  test('urutan penanda tangan: proyek, bawaan tim, lalu sederhana', () {
    const own = [Signer(jabatan: 'Kepala Sekolah', kelompok: 'menyetujui')];
    const team = [Signer(jabatan: 'Ketua Tim'), Signer(jabatan: 'Pembina OSIS', kelompok: 'mengetahui')];
    expect(resolveSigners(own: own, teamDefault: team, kepada: ''), own);
    expect(resolveSigners(own: const [], teamDefault: team, kepada: ''), team);
    final simple = resolveSigners(own: const [], teamDefault: const [], kepada: 'Wakil Rektor III');
    expect(simple.map((s) => s.jabatan), ['Ketua Tim', 'Dosen Pembimbing', 'Wakil Rektor III']);
    expect(decodeSigners('[{"jabatan": ""}, {"jabatan": "Ketua", "kelompok": "x"}]').single.kelompok, 'pengusul');
    expect(decodeSigners('rusak'), isEmpty);
    expect(encodeSigners(const []), isNull);
  });
}
```

### `test/widget_test.dart`
```dart
// File ini sengaja ada supaya `flutter create .` tidak membuat tes contoh
// bawaan (yang merujuk ke MyApp dan akan gagal di proyek ini).
import 'package:flutter_test/flutter_test.dart';
import 'package:hihu_lomba/domain/templates.dart';

void main() {
  test('setiap jenis proyek punya kategori Administrasi untuk persyaratan', () {
    for (final kind in cardKindLabels.keys) {
      expect(categoriesFor(kind), contains(adminCategory), reason: kind);
    }
  });

  test('setiap tugas template masuk ke kategori yang ada di template-nya', () {
    for (final entry in cardTemplates.entries) {
      for (final task in entry.value.tasks) {
        expect(entry.value.categories, contains(task.category), reason: '${entry.key}: ${task.title}');
      }
      expect(entry.value.stages, isNotEmpty, reason: entry.key);
    }
  });

  test('jenis proyek tak dikenal memakai template "lainnya"', () {
    expect(categoriesFor('tidak_ada'), cardTemplates['lainnya']!.categories);
  });
}
```
