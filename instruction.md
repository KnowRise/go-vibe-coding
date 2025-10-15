# 📚 Proyek Vibe Coding: CRUD Buku (Go API + React FE)

---

## 1. 🎯 Tujuan Utama & Struktur Proyek

### **Tujuan**
Membangun aplikasi **CRUD Buku full-stack** yang terintegrasi penuh.  
Hasil akhirnya berupa **satu binary Go (`book-app`)** yang menjalankan **API** dan melayani **frontend React** yang sudah di-build.

### **Struktur Proyek**

---

## 2. 🧩 Spesifikasi Model Data

Semua operasi **CRUD (Create, Read, Update, Delete)** didasarkan pada model data **Buku** berikut:

| **Bidang (Field)**   | **Tipe Data Go** | **Tipe Data SQLite**     | **Keterangan**                     |
|----------------------|------------------|---------------------------|------------------------------------|
| `ID`                 | `int`            | `INTEGER PRIMARY KEY`     | ID unik, auto-increment            |
| `Title`              | `string`         | `TEXT NOT NULL`           | Judul buku                         |
| `Author`             | `string`         | `TEXT NOT NULL`           | Nama pengarang                     |
| `PublicationYear`    | `int`            | `INTEGER`                 | Tahun terbit (misalnya 2024)       |
| `ISBN`               | `string`         | `TEXT UNIQUE NOT NULL`    | Nomor unik ISBN                    |

---

## 3. ⚙️ Instruksi Backend (Go Native API)

### 📁 File: `go-api/main.go`

#### **Database Setup**
- Gunakan library: `github.com/mattn/go-sqlite3`
- Saat inisialisasi:
  - Buka koneksi ke `./data/book.db`
  - Jika tabel `books` belum ada → buat tabel baru

#### **CORS Middleware**
- Izinkan semua origin (`*`)
- Izinkan metode: `GET, POST, PUT, DELETE, OPTIONS`

#### **Router**
- Gunakan **`net/http`** (disarankan untuk native)
- Boleh pakai `gorilla/mux` jika butuh fleksibilitas lebih

#### **Static File Serving**
- Semua request diawali `/api/` → diarahkan ke handler API
- Request lain (termasuk `/` dan route React seperti `/edit/1`) → dilayani dari `./static/`
- Jika file tidak ditemukan → fallback ke `./static/index.html` agar routing SPA React tetap berfungsi

#### **Listen**
- Jalankan server di port **8080**

---

### 📁 File: `go-api/book.go`

Implementasikan fungsi-fungsi CRUD yang berinteraksi langsung dengan SQLite:

| **Metode HTTP** | **Endpoint**        | **Fungsi**                       |
|-----------------|--------------------|----------------------------------|
| `GET`           | `/api/books`       | Mengambil semua buku             |
| `POST`          | `/api/books`       | Menambah buku baru (JSON body)   |
| `GET`           | `/api/books/{id}`  | Mengambil buku berdasarkan ID    |
| `PUT`           | `/api/books/{id}`  | Memperbarui buku (JSON body)     |
| `DELETE`        | `/api/books/{id}`  | Menghapus buku                   |

---

## 4. 💻 Instruksi Frontend (React FE)

### 📁 Folder: `react-fe/`

#### **Setup**
- Gunakan template React minimal (Vite atau CRA)
- Pastikan sudah siap untuk build statis

#### **Aesthetics (Tampilan)**
- Gunakan **Tailwind CSS** (disarankan) atau CSS inline
- Desain responsif, clean, dan berfungsi di perangkat mobile

#### **Komponen Inti**
- `App.jsx` → Router utama (gunakan state atau conditional rendering)
- `BookList` → Menampilkan daftar buku (tabel atau kartu)
  - Tombol **Edit** dan **Delete** wajib ada
- `BookForm` → Form tambah/edit buku dengan **controlled inputs**

#### **Konektivitas API**
Semua request mengarah ke:


---

## 2. 🧩 Spesifikasi Model Data

Semua operasi **CRUD (Create, Read, Update, Delete)** didasarkan pada model data **Buku** berikut:

| **Bidang (Field)**   | **Tipe Data Go** | **Tipe Data SQLite**     | **Keterangan**                     |
|----------------------|------------------|---------------------------|------------------------------------|
| `ID`                 | `int`            | `INTEGER PRIMARY KEY`     | ID unik, auto-increment            |
| `Title`              | `string`         | `TEXT NOT NULL`           | Judul buku                         |
| `Author`             | `string`         | `TEXT NOT NULL`           | Nama pengarang                     |
| `PublicationYear`    | `int`            | `INTEGER`                 | Tahun terbit (misalnya 2024)       |
| `ISBN`               | `string`         | `TEXT UNIQUE NOT NULL`    | Nomor unik ISBN                    |

---

## 3. ⚙️ Instruksi Backend (Go Native API)

### 📁 File: `go-api/main.go`

#### **Database Setup**
- Gunakan library: `github.com/mattn/go-sqlite3`
- Saat inisialisasi:
  - Buka koneksi ke `./data/book.db`
  - Jika tabel `books` belum ada → buat tabel baru

#### **CORS Middleware**
- Izinkan semua origin (`*`)
- Izinkan metode: `GET, POST, PUT, DELETE, OPTIONS`

#### **Router**
- Gunakan **`net/http`** (disarankan untuk native)
- Boleh pakai `gorilla/mux` jika butuh fleksibilitas lebih

#### **Static File Serving**
- Semua request diawali `/api/` → diarahkan ke handler API
- Request lain (termasuk `/` dan route React seperti `/edit/1`) → dilayani dari `./static/`
- Jika file tidak ditemukan → fallback ke `./static/index.html` agar routing SPA React tetap berfungsi

#### **Listen**
- Jalankan server di port **8080**

---

### 📁 File: `go-api/book.go`

Implementasikan fungsi-fungsi CRUD yang berinteraksi langsung dengan SQLite:

| **Metode HTTP** | **Endpoint**        | **Fungsi**                       |
|-----------------|--------------------|----------------------------------|
| `GET`           | `/api/books`       | Mengambil semua buku             |
| `POST`          | `/api/books`       | Menambah buku baru (JSON body)   |
| `GET`           | `/api/books/{id}`  | Mengambil buku berdasarkan ID    |
| `PUT`           | `/api/books/{id}`  | Memperbarui buku (JSON body)     |
| `DELETE`        | `/api/books/{id}`  | Menghapus buku                   |

---

## 4. 💻 Instruksi Frontend (React FE)

### 📁 Folder: `react-fe/`

#### **Setup**
- Gunakan template React minimal (Vite atau CRA)
- Pastikan sudah siap untuk build statis

#### **Aesthetics (Tampilan)**
- Gunakan **Tailwind CSS** (disarankan) atau CSS inline
- Desain responsif, clean, dan berfungsi di perangkat mobile

#### **Komponen Inti**
- `App.jsx` → Router utama (gunakan state atau conditional rendering)
- `BookList` → Menampilkan daftar buku (tabel atau kartu)
  - Tombol **Edit** dan **Delete** wajib ada
- `BookForm` → Form tambah/edit buku dengan **controlled inputs**

#### **Konektivitas API**
Semua request mengarah ke:

http://localhost:8080/api/


Contoh:
```js
fetch('/api/books')


5. 🔧 Skrip Build & Integrasi Otomatis (setup.sh)

#!/bin/bash

echo "--- 1. Mempersiapkan Frontend React ---"
cd react-fe
npm install
npm run build # Asumsikan menghasilkan folder 'dist' atau 'build'

echo "--- 2. Integrasi React ke Go Backend ---"
BUILD_DIR="./dist" # Ganti 'dist' jika React menghasilkan folder lain

# Navigasi ke folder Go API
cd ../go-api

# Hapus folder statis lama dan buat yang baru
rm -rf static
mkdir static

# Salin hasil build React ke folder static Go
cp -r ../react-fe/$BUILD_DIR/* static/

echo "--- 3. Membangun Binary Go ---"
go build -o book-app

echo "--- Selesai! ---"
echo "Aplikasi siap dijalankan. Eksekusi: ./book-app"
