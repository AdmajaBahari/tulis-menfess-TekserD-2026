-- Buat database jika belum ada
CREATE DATABASE IF NOT EXISTS tekser_menfess;
USE tekser_menfess;

-- Hapus tabel lama jika ada (fresh start)
DROP TABLE IF EXISTS menfess;

-- Buat tabel menfess
CREATE TABLE IF NOT EXISTS menfess (
    id INT AUTO_INCREMENT PRIMARY KEY,
    sender VARCHAR(50) NOT NULL,
    content TEXT NOT NULL,
    color VARCHAR(20) DEFAULT 'bg-white',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    likes INT DEFAULT 0,
    dislikes INT DEFAULT 0
);

-- Dummy Data (Biar pas pertama run ga kosong melompong)
INSERT INTO menfess (sender, content, color) VALUES
('Admin Ganteng', 'Selamat datang di Tekser Menfess! Silakan tumpahkan isi hati kalian di sini. Keep it fun and respectful ya!', 'bg-blue-100'),
('Maba Tersesat', 'Kak, gedung C sebelah mana ya? Kok aku muter-muter nemunya kantin doang...', 'bg-yellow-100'),
('Pejuang Skripsi', 'Info dosen pembimbing yang fast respon dong...', 'bg-red-100');
