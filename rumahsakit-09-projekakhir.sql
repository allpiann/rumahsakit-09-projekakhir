CREATE DATABASE rumah_sakit;
USE rumah_sakit;

CREATE TABLE pasien (
    id_pasien INT AUTO_INCREMENT PRIMARY KEY,
    nama_pasien VARCHAR(100),
    jenis_kelamin ENUM('L','P'),
    tanggal_lahir DATE,
    alamat TEXT,
    no_hp VARCHAR(15)
);

INSERT INTO pasien (nama_pasien, jenis_kelamin, tanggal_lahir, alamat, no_hp) VALUES
('Andi Saputra','L','2000-01-10','Surabaya','0811111111'),
('Budi Santoso','L','1999-02-11','Malang','0811111112'),
('Citra Dewi','P','2001-03-12','Sidoarjo','0811111113'),
('Dina Ayu','P','2002-04-13','Gresik','0811111114'),
('Eko Prasetyo','L','2000-05-14','Lamongan','0811111115'),
('Fajar Hidayat','L','1998-06-15','Mojokerto','0811111116'),
('Gina Lestari','P','2001-07-16','Kediri','0811111117'),
('Hani Putri','P','1999-08-17','Blitar','0811111118'),
('Indra Wijaya','L','2000-09-18','Jombang','0811111119'),
('Joko Susilo','L','1997-10-19','Pasuruan','0811111120');

CREATE TABLE dokter (
    id_dokter INT AUTO_INCREMENT PRIMARY KEY,
    nama_dokter VARCHAR(100),
    spesialis VARCHAR(100),
    no_hp VARCHAR(15)
);

INSERT INTO dokter (nama_dokter, spesialis, no_hp) VALUES
('Dr. Ahmad','Penyakit Dalam','0821111111'),
('Dr. Beni','Anak','0821111112'),
('Dr. Clara','Mata','0821111113'),
('Dr. Dinda','Kulit','0821111114'),
('Dr. Erik','Bedah','0821111115'),
('Dr. Farah','Saraf','0821111116'),
('Dr. Guntur','THT','0821111117'),
('Dr. Hana','Jantung','0821111118'),
('Dr. Intan','Paru','0821111119'),
('Dr. Jefri','Gigi','0821111120');

CREATE TABLE ruangan (
    id_ruangan INT AUTO_INCREMENT PRIMARY KEY,
    nama_ruangan VARCHAR(100),
    lantai INT,
    kapasitas INT
);

INSERT INTO ruangan (nama_ruangan, lantai, kapasitas) VALUES
('Mawar',1,10),
('Melati',1,8),
('Anggrek',2,12),
('Tulip',2,10),
('Flamboyan',3,15),
('Kenanga',3,7),
('Dahlia',4,9),
('Bougenville',4,6),
('Kamboja',5,11),
('Teratai',5,8);

CREATE TABLE obat (
    id_obat INT AUTO_INCREMENT PRIMARY KEY,
    nama_obat VARCHAR(100),
    stok INT,
    harga INT
);

INSERT INTO obat (nama_obat, stok, harga) VALUES
('Paracetamol',100,5000),
('Amoxicillin',80,10000),
('Vitamin C',150,3000),
('Antasida',90,7000),
('Ibuprofen',120,6000),
('CTM',110,4000),
('Omeprazole',70,12000),
('Cefadroxil',60,15000),
('Betadine',50,20000),
('Salep Kulit',40,25000);

CREATE TABLE perawat (
    id_perawat INT AUTO_INCREMENT PRIMARY KEY,
    nama_perawat VARCHAR(100),
    jenis_kelamin ENUM('L','P'),
    no_hp VARCHAR(15)
);

INSERT INTO perawat (nama_perawat, jenis_kelamin, no_hp) VALUES
('Rina','P','0831111111'),
('Santi','P','0831111112'),
('Doni','L','0831111113'),
('Rudi','L','0831111114'),
('Nina','P','0831111115'),
('Feri','L','0831111116'),
('Ayu','P','0831111117'),
('Bagus','L','0831111118'),
('Lina','P','0831111119'),
('Tono','L','0831111120');

CREATE TABLE pendaftaran (
    id_pendaftaran INT AUTO_INCREMENT PRIMARY KEY,
    id_pasien INT,
    id_dokter INT,
    tanggal_daftar DATE,
    keluhan TEXT,

    FOREIGN KEY (id_pasien) REFERENCES pasien(id_pasien),
    FOREIGN KEY (id_dokter) REFERENCES dokter(id_dokter)
);

INSERT INTO pendaftaran (id_pasien, id_dokter, tanggal_daftar, keluhan) VALUES
(1,1,'2026-05-01','Demam'),
(2,2,'2026-05-01','Batuk'),
(3,3,'2026-05-02','Mata merah'),
(4,4,'2026-05-02','Gatal kulit'),
(5,5,'2026-05-03','Usus buntu'),
(6,6,'2026-05-03','Sakit kepala'),
(7,7,'2026-05-04','Radang tenggorokan'),
(8,8,'2026-05-04','Nyeri dada'),
(9,9,'2026-05-05','Sesak napas'),
(10,10,'2026-05-05','Sakit gigi');

CREATE TABLE rawat_inap (
    id_rawat INT AUTO_INCREMENT PRIMARY KEY,
    id_pasien INT,
    id_ruangan INT,
    id_perawat INT,
    tanggal_masuk DATE,
    tanggal_keluar DATE,

    FOREIGN KEY (id_pasien) REFERENCES pasien(id_pasien),
    FOREIGN KEY (id_ruangan) REFERENCES ruangan(id_ruangan),
    FOREIGN KEY (id_perawat) REFERENCES perawat(id_perawat)
);

INSERT INTO rawat_inap 
(id_pasien, id_ruangan, id_perawat, tanggal_masuk, tanggal_keluar) VALUES
(1,1,1,'2026-05-01','2026-05-03'),
(2,2,2,'2026-05-01','2026-05-04'),
(3,3,3,'2026-05-02','2026-05-05'),
(4,4,4,'2026-05-02','2026-05-06'),
(5,5,5,'2026-05-03','2026-05-07'),
(6,6,6,'2026-05-03','2026-05-08'),
(7,7,7,'2026-05-04','2026-05-09'),
(8,8,8,'2026-05-04','2026-05-10'),
(9,9,9,'2026-05-05','2026-05-11'),
(10,10,10,'2026-05-05','2026-05-12');