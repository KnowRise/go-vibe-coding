#!/bin/bash

echo "--- 1. Mempersiapkan Frontend React ---"
cd react-fe
npm install
npm run build

echo "--- 2. Integrasi React ke Go Backend ---"
BUILD_DIR="./dist"

cd ../go-api

rm -rf static
mkdir static

cp -r ../react-fe/$BUILD_DIR/* static/

echo "--- 3. Membangun Binary Go ---"
go build -o book-app

echo "--- Selesai! ---"
echo "Aplikasi siap dijalankan. Eksekusi: ./go-api/book-app"
