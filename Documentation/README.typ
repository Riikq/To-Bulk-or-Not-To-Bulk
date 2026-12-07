#set page(
  paper: "a4",
  margin: (x: 2.2cm, y: 2.2cm),
  numbering: "1",
)

#set text(
  size: 10.5pt,
  lang: "id",
)

#set par(justify: true, leading: 0.65em)

#show heading.where(level: 1): it => {
  v(0.8em)
  text(size: 14pt, weight: "bold", fill: rgb("#0f172a"), it)
  v(0.15em)
  line(length: 100%, stroke: 0.6pt + rgb("#e2e8f0"))
  v(0.25em)
}

#show heading.where(level: 2): it => {
  v(0.55em)
  text(size: 11.5pt, weight: "bold", fill: rgb("#1e3a8a"), it)
  v(0.15em)
}

#show raw.where(block: true): block.with(
  fill: rgb("#f1f5f9"),
  inset: 10pt,
  radius: 5pt,
  width: 100%,
  stroke: 0.6pt + rgb("#cbd5e1"),
)

#show raw.where(block: false): box.with(
  fill: rgb("#f1f5f9"),
  inset: (x: 4pt, y: 0pt),
  outset: (y: 3pt),
  radius: 3pt,
)

#show figure: set block(breakable: false)
#show figure.caption: it => {
  set text(size: 9pt, style: "italic", fill: rgb("#475569"))
  it
}

#let screenshot(path, caption-text) = {
  v(0.3em)
  figure(
    box(
      stroke: 0.6pt + rgb("#cbd5e1"),
      radius: 4pt,
      clip: true,
      image(path, width: 92%),
    ),
    caption: caption-text,
  )
  v(0.3em)
}

#let callout(title, body, bg: rgb("#eff6ff"), border: rgb("#3b82f6")) = {
  block(
    width: 100%,
    inset: 11pt,
    radius: 5pt,
    fill: bg,
    stroke: (left: 3pt + border),
  )[
    #text(weight: "bold", fill: rgb("#1e3a8a"))[#title] \
    #v(0.2em)
    #body
  ]
}

// --- Judul Dokumen ---
#align(center)[
  #text(size: 20pt, weight: "bold", fill: rgb("#0f172a"))[Neraca Kalori (To Bulk or Not To Bulk)]
]

#v(0.4em)

Aplikasi kalkulator kebutuhan kalori dan makronutrien harian untuk membantu program *bulking* (menaikkan berat badan) maupun *cutting* (menurunkan berat badan). Dilengkapi dengan perhitungan BMI, BMR, TDEE, rekomendasi aktivitas, serta proyeksi perkiraan perjalanan berat badan.

#screenshot("img/1.png", [Tampilan Utama Aplikasi Neraca Kalori])

= Panduan Penggunaan Pribadi

== 1. Mengisi Data Tubuh & Target (Sidebar Kiri)

Buka panel bilah sisi (_sidebar_) di sebelah kiri layar untuk memasukkan profil Anda:

#screenshot("img/2.png", [Pengisian Data di Sidebar])

+ *Data Tubuh:*
  - Pilih sistem satuan yang diinginkan: *Metrik* (#strong[`kg`], #strong[`cm`]) atau *Imperial* (#strong[`lbs`], #strong[`in`]).
  - Masukkan *Berat badan*, *Tinggi badan*, *Usia*, dan *Jenis kelamin*.
  - _(Tips)_ Klik tombol *"Isi dengan data contoh"* di bagian paling atas jika Anda ingin mencoba simulasi cepat terlebih dahulu.

+ *Tingkat Aktivitas:*
  - Pilih frekuensi olahraga mingguan Anda (mulai dari _Sedenter_ hingga _Sangat aktif_). Deskripsi singkat akan muncul di bawah pilihan untuk membantu menyesuaikan dengan rutinitas Anda.

+ *Target Program:*
  - *Tujuan:* Pilih *Naik berat (bulking)* untuk surplus kalori atau *Turun berat (cutting)* untuk defisit kalori.
  - *Target waktu (hari):* Tentukan durasi program Anda (antara `7` hingga `1.095` hari).
  - *Target BMI:* Masukkan angka Indeks Massa Tubuh yang ingin dicapai sebagai acuan berat ideal Anda.
  - *Besar surplus/defisit:* Pilih persentase dari TDEE (`10%` direkomendasikan untuk hasil stabil, `15%` agresif, `20%` sangat agresif), atau pilih *Kustom* untuk menentukan jumlah kalori harian secara manual.

== 2. Membaca Hasil & Metrik Utama

Setelah data di _sidebar_ diubah, halaman utama akan langsung memperbarui hasil perhitungan secara otomatis:

#screenshot("img/3.png", [Ringkasan Metrik Utama])

- *Target Kalori Harian:* Jumlah kalori yang perlu Anda konsumsi setiap hari untuk mencapai tujuan.
- *BMI & Target BMI:* Menunjukkan kategori berat badan Anda saat ini serta estimasi berat badan (`kg`/`lbs`) pada angka Target BMI yang Anda inginkan.
- *BMR (_Basal Metabolic Rate_):* Kalori yang dibakar tubuh saat beristirahat total.
- *TDEE (_Total Daily Energy Expenditure_):* Total pembakaran kalori harian Anda setelah dikalikan tingkat aktivitas.
- *Perkiraan Berat Akhir & EWC:* Estimasi berat badan di akhir durasi target, serta _Eventual Weight Change_ (perubahan berat jika pola makan dijalankan konsisten selama 3 tahun).

== 3. Mengatur Makronutrien & Aktivitas Harian

Gulir ke bagian tengah halaman untuk melihat panduan nutrisi dan saran latihan harian Anda:

#screenshot("img/4.png", [Saran Makronutrien dan Rekomendasi Aktivitas])

- *Saran Makronutrien per Hari:* Rincian target *Protein*, *Lemak*, dan *Karbohidrat* dalam satuan gram beserta diagram lingkaran (_pie chart_) persentase kalorinya. Gunakan angka ini sebagai acuan saat mencatat makanan harian Anda.
- *Rekomendasi Jenis Aktivitas:* Saran latihan fisik yang disesuaikan dengan level aktivitas pilihan Anda.
- *Komposisi Kalori:* Grafik batang perbandingan antara kebutuhan dasar tubuh (BMR), energi aktivitas, dan besar surplus/defisit kalori harian Anda.

== 4. Memantau Proyeksi Perjalanan Berat Badan

Di bagian bawah halaman, Anda dapat memantau grafik garis dan tabel rincian perkembangan berat badan dari hari ke-0 hingga hari target:

#screenshot("img/5.png", [Grafik dan Tabel Proyeksi Berat Badan])

- Gunakan tabel di sebelah kanan grafik untuk mencatat target berat badan mingguan atau bulanan sebagai bahan evaluasi progres pribadi Anda.

= Catatan Penting

- Perhitungan proyeksi menggunakan model linear dari EWC 3 tahun. Pada praktiknya, laju kenaikan atau penurunan berat badan dapat melambat seiring adaptasi metabolisme tubuh.
- Lakukan penimbangan berat badan secara berkala (misalnya seminggu sekali di pagi hari sebelum makan) dan sesuaikan kembali input berat badan Anda di aplikasi setiap beberapa minggu untuk hasil yang lebih akurat.

= For Developers

== Prasyarat Sistem

Sebelum menjalankan aplikasi di perangkat pribadi Anda, pastikan sudah terpasang:

- *Python 3.13* atau versi lebih baru.
- *uv* (manajer paket Python) — opsional jika Anda lebih memilih menggunakan `pip` standar.

== Cara Instalasi & Menjalankan Aplikasi

+ *Unduh atau masuk ke folder proyek:*

  ```bash
  git clone <url-repositori-anda>
  cd To-Bulk-or-Not-To-Bulk

```typst
+ *Pasang dependensi yang dibutuhkan:*

  _Menggunakan `uv` (direkomendasikan):_

  ```bash
  uv sync

```

*Atau menggunakan `pip` standar:*

```bash
python -m venv .venv
source .venv/bin/activate  # Untuk Windows gunakan: .venv\Scripts\activate
pip install -r requirements.txt

```

*Jalankan aplikasi:*
Aplikasi ini dapat berjalan langsung secara mandiri melalui Streamlit (perhitungan otomatis dilakukan secara lokal apabila server API tidak dijalankan terpisah):
```bash
uv run streamlit run streamlit_app.py

```


*(Jika menggunakan `pip`/venv biasa, jalankan: `streamlit run streamlit_app.py`)*
#callout(
"Catatan (Opsional)",
[
Jika Anda juga ingin menjalankan backend FastAPI secara terpisah, buka terminal kedua dan jalankan:
`bash uv run uvicorn to_bulk_or_not_to_bulk.api:app --port 8000 `
],
)
*Buka di browser:*
Akses alamat lokal yang muncul di terminal, biasanya #strong[`http://localhost:8501`].

