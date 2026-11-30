-- =====================================================
-- Database : tugas_2410010104
-- Sumber   : Gambar 4.6 Relasi Antar Tabel (9 tabel)
--            Jurnal "Rancang Bangun Aplikasi Jango (Kunjungan) Desa"
--            JINTEKS Vol.1 No.1, Agustus 2019
-- Catatan  : semua ID memakai VARCHAR(10) (A01, P01, ...) agar method
--            duplicateKey() bisa dipakai. NIK/No KK memakai VARCHAR(16)
--            karena INT tidak muat 16 digit.
-- =====================================================
CREATE DATABASE IF NOT EXISTS tugas_2410010104;
USE tugas_2410010104;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS data_komentar_produk, data_komentar_potensi, data_users,
    data_potensi, data_jenis_potensi, data_produk, data_profil,
    data_penduduk, data_admin;
SET FOREIGN_KEY_CHECKS = 1;

-- 1. Admin
CREATE TABLE data_admin (
    id_admin     VARCHAR(10) NOT NULL,
    nama_lengkap VARCHAR(50) NOT NULL,
    username     VARCHAR(50) NOT NULL,
    password     VARCHAR(30) NOT NULL,
    PRIMARY KEY (id_admin)
) ENGINE=InnoDB;

-- 2. Profil desa
CREATE TABLE data_profil (
    id_profil    VARCHAR(10) NOT NULL,
    id_admin     VARCHAR(10) NOT NULL,
    judul        TEXT,
    deskripsi    TEXT,
    date_created DATE,
    status       INT(11) DEFAULT 1,
    PRIMARY KEY (id_profil),
    CONSTRAINT fk_profil_admin FOREIGN KEY (id_admin) REFERENCES data_admin (id_admin)
) ENGINE=InnoDB;

-- 3. Penduduk
CREATE TABLE data_penduduk (
    id_penduduk      VARCHAR(10) NOT NULL,
    id_admin         VARCHAR(10) NOT NULL,
    alamat           TEXT,
    nama_lengkap     VARCHAR(50) NOT NULL,
    no_kk            VARCHAR(16),
    nik              VARCHAR(16),
    jns_kelamin      VARCHAR(10),
    tmpt_lhr         TEXT,
    tgl_lhr          DATE,
    agama            VARCHAR(20),
    pendidikan_dlm_kk VARCHAR(30),
    pekerjaan        VARCHAR(30),
    date_created     DATE,
    PRIMARY KEY (id_penduduk),
    CONSTRAINT fk_penduduk_admin FOREIGN KEY (id_admin) REFERENCES data_admin (id_admin)
) ENGINE=InnoDB;

-- 4. Produk UKM
CREATE TABLE data_produk (
    id_produk        VARCHAR(10) NOT NULL,
    nama_produk      VARCHAR(50) NOT NULL,
    deskripsi_produk TEXT,
    foto_produk      TEXT,
    harga_produk     INT(11) NOT NULL,
    telp             VARCHAR(20),
    tgl_create       DATE,
    id_admin         VARCHAR(10) NOT NULL,
    PRIMARY KEY (id_produk),
    CONSTRAINT fk_produk_admin FOREIGN KEY (id_admin) REFERENCES data_admin (id_admin)
) ENGINE=InnoDB;

-- 5. Jenis potensi (SDA, wisata, budaya, adat istiadat)
CREATE TABLE data_jenis_potensi (
    id_jenis_potensi VARCHAR(10) NOT NULL,
    jenis_potensi    VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_jenis_potensi)
) ENGINE=InnoDB;

-- 6. Potensi desa
CREATE TABLE data_potensi (
    id_potensi        VARCHAR(10) NOT NULL,
    nama_potensi      VARCHAR(50) NOT NULL,
    deskripsi_potensi TEXT,
    foto_potensi      TEXT,
    id_jenis_potensi  VARCHAR(10) NOT NULL,
    tgl_create        DATE,
    id_admin          VARCHAR(10) NOT NULL,
    PRIMARY KEY (id_potensi),
    CONSTRAINT fk_potensi_jenis FOREIGN KEY (id_jenis_potensi) REFERENCES data_jenis_potensi (id_jenis_potensi),
    CONSTRAINT fk_potensi_admin FOREIGN KEY (id_admin) REFERENCES data_admin (id_admin)
) ENGINE=InnoDB;

-- 7. Users (pengunjung yang berkomentar)
CREATE TABLE data_users (
    id_user      VARCHAR(10) NOT NULL,
    nama_lengkap VARCHAR(50) NOT NULL,
    email        VARCHAR(30),
    dateCreated  DATE,
    PRIMARY KEY (id_user)
) ENGINE=InnoDB;

-- 8. Komentar potensi
CREATE TABLE data_komentar_potensi (
    id_komen_pot VARCHAR(10) NOT NULL,
    id_user      VARCHAR(10) NOT NULL,
    id_potensi   VARCHAR(10) NOT NULL,
    komentar     TEXT,
    dateCreated  DATE,
    PRIMARY KEY (id_komen_pot),
    CONSTRAINT fk_kompot_user FOREIGN KEY (id_user) REFERENCES data_users (id_user),
    CONSTRAINT fk_kompot_potensi FOREIGN KEY (id_potensi) REFERENCES data_potensi (id_potensi)
) ENGINE=InnoDB;

-- 9. Komentar produk
CREATE TABLE data_komentar_produk (
    id_komen_pro VARCHAR(10) NOT NULL,
    id_user      VARCHAR(10) NOT NULL,
    id_produk    VARCHAR(10) NOT NULL,
    komentar     TEXT,
    dateCreated  DATE,
    PRIMARY KEY (id_komen_pro),
    CONSTRAINT fk_komprod_user FOREIGN KEY (id_user) REFERENCES data_users (id_user),
    CONSTRAINT fk_komprod_produk FOREIGN KEY (id_produk) REFERENCES data_produk (id_produk)
) ENGINE=InnoDB;

-- ===== Data awal (opsional) =====
INSERT INTO data_admin VALUES ('A01', 'Kiki Rizky', 'kiki', '12345');
INSERT INTO data_jenis_potensi VALUES ('J01','Sumber Daya Alam'),('J02','Wisata'),('J03','Budaya'),('J04','Adat Istiadat');
INSERT INTO data_users VALUES ('U01','Pengunjung Satu','user1@mail.com',CURDATE());
