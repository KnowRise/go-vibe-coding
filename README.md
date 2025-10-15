# 📚 Aplikasi CRUD Buku (Go + React)

Aplikasi full-stack untuk manajemen buku dengan **Go API Backend** dan **React Frontend**.

## ✨ Fitur
- ✅ Tambah buku baru
- ✅ Lihat daftar semua buku
- ✅ Edit informasi buku
- ✅ Hapus buku
- ✅ Database SQLite
- ✅ UI responsif dengan Tailwind CSS

## 🚀 Cara Menjalankan Aplikasi

### Opsi 1: Menjalankan dengan Setup Script (Recommended)

```bash
# Build dan integrasi otomatis
./setup.sh

# Jalankan aplikasi
cd go-api
./book-app
```

### Opsi 2: Manual

#### 1. Build Frontend
```bash
cd react-fe
npm install
npm run build
```

#### 2. Copy ke Go Static Folder
```bash
cd ../go-api
rm -rf static
mkdir static
cp -r ../react-fe/dist/* static/
```

#### 3. Build & Run Go App
```bash
go build -o book-app
./book-app
```

### Akses Aplikasi
Buka browser dan akses: **http://localhost:8080**

## 📁 Struktur Proyek

```
go-vibe-coding/
├── go-api/
│   ├── main.go          # Server utama, database, routing
│   ├── book.go          # Handler CRUD operations
│   ├── data/            # Database SQLite
│   └── static/          # Frontend build (auto-generated)
├── react-fe/
│   ├── src/
│   │   ├── App.jsx           # Komponen utama
│   │   ├── components/
│   │   │   ├── BookList.jsx  # Tampilan daftar buku
│   │   │   └── BookForm.jsx  # Form tambah/edit buku
│   │   └── index.css         # Tailwind CSS
│   └── dist/                 # Build output (auto-generated)
└── setup.sh             # Script build otomatis
```

## 🛠 Teknologi yang Digunakan

### Backend
- **Go** (Native `net/http`)
- **SQLite3** (`github.com/mattn/go-sqlite3`)

### Frontend
- **React** (Vite)
- **Tailwind CSS**

## 📋 API Endpoints

| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| GET    | `/api/books` | Ambil semua buku |
| POST   | `/api/books` | Tambah buku baru |
| GET    | `/api/books/{id}` | Ambil buku berdasarkan ID |
| PUT    | `/api/books/{id}` | Update buku |
| DELETE | `/api/books/{id}` | Hapus buku |

## 📝 Model Data Buku

```json
{
  "id": 1,
  "title": "Clean Code",
  "author": "Robert C. Martin",
  "publication_year": 2008,
  "isbn": "978-0132350884"
}
```

## ⚙️ Requirements
- **Go** 1.21+
- **Node.js** 18+
- **npm** atau **yarn**

## 🎯 Development

Untuk development mode dengan hot-reload:

```bash
# Terminal 1: Run Backend
cd go-api
go run .

# Terminal 2: Run Frontend
cd react-fe
npm run dev
```

> **Note**: Untuk development mode, frontend akan berjalan di port 5173 dan backend di port 8080.
