# Neraca Kalori (To Bulk or Not To Bulk)

Aplikasi kalkulator kebutuhan kalori dan makronutrien harian untuk membantu program **bulking** (menaikkan berat badan) maupun **cutting** (menurunkan berat badan). Dilengkapi dengan perhitungan BMI, BMR, TDEE, rekomendasi aktivitas, serta proyeksi perkiraan perjalanan berat badan.

![Tampilan Utama Aplikasi Neraca Kalori](./img/1.png)

## Panduan Penggunaan Pribadi

### 1. Mengisi Data Tubuh & Target (Sidebar Kiri)

Buka panel bilah sisi (_sidebar_) di sebelah kiri layar untuk memasukkan profil Anda:

![Pengisian Data di Sidebar](./img/2.png)

1. **Data Tubuh:**
   - Pilih sistem satuan yang diinginkan: **Metrik (`kg`, `cm`)** atau **Imperial (`lbs`, `in`)**.
   - Masukkan **Berat badan**, **Tinggi badan**, **Usia**, dan **Jenis kelamin**.
   - _(Tips)_ Klik tombol **"Isi dengan data contoh"** di bagian paling atas jika Anda ingin mencoba simulasi cepat terlebih dahulu.
2. **Tingkat Aktivitas:**
   - Pilih frekuensi olahraga mingguan Anda (mulai dari _Sedenter_ hingga _Sangat aktif_). Deskripsi singkat akan muncul di bawah pilihan untuk membantu menyesuaikan dengan rutinitas Anda.
3. **Target Program:**
   - **Tujuan:** Pilih **Naik berat (bulking)** untuk surplus kalori atau **Turun berat (cutting)** untuk defisit kalori.
   - **Target waktu (hari):** Tentukan durasi program Anda (antara `7` hingga `1.095` hari).
   - **Target BMI:** Masukkan angka Indeks Massa Tubuh yang ingin dicapai sebagai acuan berat ideal Anda.
   - **Besar surplus/defisit:** Pilih persentase dari TDEE (`10%` direkomendasikan untuk hasil stabil, `15%` agresif, `20%` sangat agresif), atau pilih **Kustom** untuk menentukan jumlah kalori harian secara manual.

---

### 2. Membaca Hasil & Metrik Utama

Setelah data di _sidebar_ diubah, halaman utama akan langsung memperbarui hasil perhitungan secara otomatis:

![Ringkasan Metrik Utama](./img/3.png)

- **Target Kalori Harian:** Jumlah kalori yang perlu Anda konsumsi setiap hari untuk mencapai tujuan.
- **BMI & Target BMI:** Menunjukkan kategori berat badan Anda saat ini serta estimasi berat badan (`kg`/`lbs`) pada angka Target BMI yang Anda inginkan.
- **BMR (_Basal Metabolic Rate_):** Kalori yang dibakar tubuh saat beristirahat total.
- **TDEE (_Total Daily Energy Expenditure_):** Total pembakaran kalori harian Anda setelah dikalikan tingkat aktivitas.
- **Perkiraan Berat Akhir & EWC:** Estimasi berat badan di akhir durasi target, serta _Eventual Weight Change_ (perubahan berat jika pola makan dijalankan konsisten selama 3 tahun).

---

### 3. Mengatur Makronutrien & Aktivitas Harian

Gulir ke bagian tengah halaman untuk melihat panduan nutrisi dan saran latihan harian Anda:

![Saran Makronutrien dan Rekomendasi Aktivitas](./img/4.png)

- **Saran Makronutrien per Hari:** Rincian target **Protein**, **Lemak**, dan **Karbohidrat** dalam satuan gram beserta diagram lingkaran (_pie chart_) persentase kalorinya. Gunakan angka ini sebagai acuan saat mencatat makanan harian Anda.
- **Rekomendasi Jenis Aktivitas:** Saran latihan fisik yang disesuaikan dengan level aktivitas pilihan Anda.
- **Komposisi Kalori:** Grafik batang perbandingan antara kebutuhan dasar tubuh (BMR), energi aktivitas, dan besar surplus/defisit kalori harian Anda.

---

### 4. Memantau Proyeksi Perjalanan Berat Badan

Di bagian bawah halaman, Anda dapat memantau grafik garis dan tabel rincian perkembangan berat badan dari hari ke-0 hingga hari target:

![Grafik dan Tabel Proyeksi Berat Badan](./img/5.png)

- Gunakan tabel di sebelah kanan grafik untuk mencatat target berat badan mingguan atau bulanan sebagai bahan evaluasi progres pribadi Anda.

---

## Catatan Penting

- Perhitungan proyeksi menggunakan model linear dari EWC 3 tahun. Pada praktiknya, laju kenaikan atau penurunan berat badan dapat melambat seiring adaptasi metabolisme tubuh.
- Lakukan penimbangan berat badan secara berkala (misalnya seminggu sekali di pagi hari sebelum makan) dan sesuaikan kembali input berat badan Anda di aplikasi setiap beberapa minggu untuk hasil yang lebih akurat.

## For Developers

---

## Prasyarat Sistem

Sebelum menjalankan aplikasi di perangkat pribadi Anda, pastikan sudah terpasang:

- **Python 3.13** atau versi lebih baru.
- **uv** (manajer paket Python) — opsional jika Anda lebih memilih menggunakan `pip` standar.

---

## Cara Instalasi & Menjalankan Aplikasi

1. **Unduh atau masuk ke folder proyek:**

   ```bash
   git clone <url-repositori-anda>
   cd To-Bulk-or-Not-To-Bulk
   ```

2. **Pasang dependensi yang dibutuhkan:**

   _Menggunakan `uv` (direkomendasikan):_

   ```bash
   uv sync
   ```

   _Atau menggunakan `pip` standar:_

   ```bash
   python -m venv .venv
   source .venv/bin/activate  # Untuk Windows gunakan: .venv\Scripts\activate
   pip install -r requirements.txt
   ```

3. **Jalankan aplikasi:**
   Aplikasi ini dapat berjalan langsung secara mandiri melalui Streamlit (perhitungan otomatis dilakukan secara lokal apabila server API tidak dijalankan terpisah):

   ```bash
   uv run streamlit run streamlit_app.py
   ```

   _(Jika menggunakan `pip`/venv biasa, jalankan: `streamlit run streamlit_app.py`)_

   > **Catatan (Opsional):** Jika Anda juga ingin menjalankan backend FastAPI secara terpisah, buka terminal kedua dan jalankan:
   >
   > ```bash
   > uv run uvicorn to_bulk_or_not_to_bulk.api:app --port 8000
   > ```

4. **Buka di browser:**
   Akses alamat lokal yang muncul di terminal, biasanya **`http://localhost:8501`**.

---

