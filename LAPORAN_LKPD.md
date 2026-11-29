# LAPORAN HASIL PRAKTIKUM & PENGUJIAN APLIKASI
## Pembuatan Web Profil Perusahaan "PT TechNova Solusindo"
**Mata Pelajaran:** Pemrograman Web & Perangkat Bergerak / Front-End Web Development  
**Guru Pengampu:** Pak Faruk  
**Teknologi:** React JS (Vite), JavaScript (ES6+), JSX, Modern CSS Flexbox  

---

### A. Identitas Proyek & Pengembang
- **Nama Siswa / Pengembang :** _____________________________
- **Kelas / Jurusan :** PPLG / RPL
- **Nama Perusahaan Web :** PT TechNova Solusindo
- **Framework & Build Tool :** React 18 + Vite
- **Alamat Server Lokal :** `http://localhost:5173/`

---

### B. Struktur Berkas Proyek

```text
company-profile/
├── public/
├── src/
│   ├── assets/
│   ├── components/
│   │   ├── Navbar.jsx          # Komponen navigasi utama (sticky & smooth scroll)
│   │   ├── Hero.jsx            # Komponen landing utama & tombol CTA
│   │   ├── ServiceCard.jsx     # Komponen anak kartu layanan berbasis Props & Hover
│   │   ├── ServicesSection.jsx # Komponen induk layanan (.map rendering & Popup Modal)
│   │   ├── ContactForm.jsx     # Komponen formulir interaktif (useState & validasi)
│   │   └── Footer.jsx          # Komponen footer informasi hak cipta
│   ├── App.jsx                 # Komponen utama yang merangkai seluruh bagian
│   ├── index.css               # Reset margin, scroll behavior, dan tipografi
│   └── main.jsx                # Entry point React DOM
├── index.html                  # Berkas HTML utama
├── package.json                # Dependensi dan skrip proyek
└── vite.config.js              # Konfigurasi Vite
```

---

### C. Rekapitulasi Form Pengujian Aplikasi

#### 1. LKPD 1 — Setup Project & Komponen Dasar (Component-Driven Development)
| No | Komponen / Fitur | Indikator Pengujian | Hasil Expected | Status | Catatan Pengujian |
|:--:|---|---|---|:---:|---|
| 1 | **Setup Project** | Menjalankan `npm run dev` | Server berjalan di port lokal tanpa error | **PASS** | Vite v5 berjalan lancar pada `http://localhost:5173/` tanpa kendala dependensi. |
| 2 | **Rendering Navbar** | Panggilan `<Navbar/>` pada `App.jsx` | Tampil judul "TechNova" dan menu navigasi | **PASS** | Navbar berhasil dirender dengan logo "TechNova" dan menu Beranda, Layanan, Kontak. |
| 3 | **Rendering Hero** | Panggilan `<Hero/>` pada `App.jsx` | Tampil Judul Utama, deskripsi, dan tombol CTA | **PASS** | Judul "Solusi Digital Terdepan untuk Bisnis Anda", deskripsi transformasi, dan CTA terender rapi. |

#### 2. LKPD 2 — Props & Dynamic List Rendering (.map())
| No | Komponen / Fitur | Indikator Pengujian | Hasil Expected | Status | Catatan Pengujian |
|:--:|---|---|---|:---:|---|
| 1 | **Menerima Props** | Pengiriman data ke `<ServiceCard/>` | Komponen berhasil menerima `title`, `description`, `icon` | **PASS** | Komponen anak menerima props melalui destructuring objek `{ title, description, icon }`. |
| 2 | **Iterasi Data (.map)** | Render array `dataLayanan` | Menampilkan 3 kartu layanan tanpa peringatan *key prop missing* di console | **PASS** | Array berisi 3 data layanan berhasil dirender menggunakan `.map()` dengan atribut unik `key={item.id}`. |
| 3 | **Tampilan Responsif Dasar** | Flexbox/Grid pada pembungkus kartu | Kartu tersusun sejajar dan rapi | **PASS** | Menggunakan CSS Flexbox (`display: flex`, `justifyContent: center`, `gap: 2rem`, `flexWrap: wrap`) yang rapi di desktop dan fleksibel di layar kecil. |

#### 3. LKPD 3 — State & Form Handling (useState)
| No | Skenario Pengujian | Langkah Pengujian | Hasil Expected | Status | Catatan Pengujian |
|:--:|---|---|---|:---:|---|
| 1 | **Controlled Input** | Ketik teks pada field Nama, Email, Pesan | State `formData` terupdate secara real-time | **PASS** | Input bersifat *controlled component* dengan atribut `value` dan event handler `onChange` yang menyinkronkan state secara instan. |
| 2 | **Validasi Kosong** | Klik tombol "Kirim Pesan" saat salah satu/semua field kosong | Muncul alert peringatan | **PASS** | Logika `if (formData.nama && formData.email && formData.pesan)` berjalan baik dan memunculkan pop-up `alert('Mohon isi semua kolom!')`. |
| 3 | **Submit Berhasil** | Isi seluruh field lalu klik "Kirim Pesan" | Tampilan form berganti menjadi pesan sukses berspesifikasi nama & email | **PASS** | State `submitted` bernilai `true`, form berganti menjadi kartu ucapan sukses dengan menampilkan nama pengirim dan konfirmasi email. |

---

### D. Fitur Tambahan & Nilai Lebih (*Value Added Features*)
Proyek ini telah ditambahkan beberapa fitur interaktivitas tingkat lanjut:
1. **Interactive Hover Animation**: Kartu layanan terangkat secara halus (*elevation translateY(-6px)*), border bercahaya biru, dan ikon membesar saat diarahkan mouse.
2. **Modal Pop-up Detail Layanan**: Setiap kartu layanan dapat diklik / dipencet untuk membuka jendela pop-up yang menjelaskan detail layanan beserta daftar fitur unggulannya.
3. **Auto-Fill & Smooth Scroll Consultation**: Di dalam modal pop-up terdapat tombol *"Konsultasikan Layanan Ini"* yang secara otomatis menutup modal, melakukan scroll halus ke formulir kontak, dan mengisi kolom pesan konsultasi sesuai layanan yang dipilih.
4. **Tombol Kirim Pesan Lain (Reset Form)**: Pengguna dapat mengulang pengiriman pesan tanpa perlu me-refresh halaman browser.
5. **Navigasi Terpadu (Smooth Scroll)**: Klik menu Beranda, Layanan, atau Kontak di Navbar akan langsung mengarahkan pengguna ke bagian terkait dengan transisi halus.

---

### E. Kesimpulan Praktikum
Projek web profil perusahaan **PT TechNova Solusindo** telah berhasil mengimplementasikan seluruh konsep fundamental React JS:
- **Component-Driven Development** (Pemecahan UI menjadi bagian-bagian modular).
- **Komunikasi Data Antar-Komponen melalui Props** (Parent ke Child).
- **Pengelolaan State & Reaktivitas Form menggunakan Hook `useState`**.
- **User Experience (UX) yang interaktif, responsif, dan bebas error**.

