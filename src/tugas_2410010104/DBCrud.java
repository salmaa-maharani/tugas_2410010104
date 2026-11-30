package tugas_2410010104;

import java.sql.Connection;
import java.sql.Driver;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.sql.Statement;
import javax.swing.JOptionPane;

/**
 * Class koneksi + CRUD untuk 9 tabel (jurnal Jango Desa).
 * Tabel: data_admin, data_profil, data_penduduk, data_produk,
 *        data_jenis_potensi, data_potensi, data_users,
 *        data_komentar_potensi, data_komentar_produk
 */
public class DBCrud {

    // ===== Field global (pertemuan 1) =====
    private String jdbcURL  = "jdbc:mysql://localhost:3306/tugas_2410010104";
    private String username = "root";
    private String password = "";

    // ===== Konstruktor tanpa parameter =====
    public DBCrud() {
    }

    // ===== Overloading konstruktor dengan parameter =====
    public DBCrud(String url, String user, String pass) {
        this.jdbcURL  = url;
        this.username = user;
        this.password = pass;
    }

    // ===== Method koneksi (pertemuan 2) =====
    public Connection getKoneksi() throws SQLException {
        // Register driver MySQL Connector/J 8 (versi lama: com.mysql.jdbc.Driver)
        Driver mysqlDriver = new com.mysql.jdbc.Driver();
        DriverManager.registerDriver(mysqlDriver);
        return DriverManager.getConnection(this.jdbcURL, this.username, this.password);
    }

    // ===== Cek Primary Key ganda (pertemuan 3) =====
    public boolean duplicateKey(String tabel, String primaryKey, String value) {
        boolean hasil = false;
        try {
            Connection con = getKoneksi();
            Statement sts = con.createStatement();
            ResultSet rs = sts.executeQuery("SELECT * FROM " + tabel
                    + " WHERE " + primaryKey + " = '" + value + "'");
            hasil = rs.next();   // true kalau data ditemukan
            rs.close();
            sts.close();
            con.close();
        } catch (SQLException e) {
            System.out.println("Error duplicateKey: " + e.getMessage());
        }
        return hasil;
    }

    // =====================================================
    //  A. CONTOH VERSI STATEMENT (executeUpdate / executeQuery)
    // =====================================================
    public void simpanAdminStatement(String id, String nama, String user, String pass) {
        if (duplicateKey("data_admin", "id_admin", id)) {
            System.out.println("Kode admin sudah terdaftar");
            return;
        }
        try {
            Connection con = getKoneksi();
            Statement stmt = con.createStatement();
            String sql = "INSERT INTO data_admin (id_admin, nama_lengkap, username, password) "
                    + "VALUES ('" + id + "', '" + nama + "', '" + user + "', '" + pass + "')";
            int i = stmt.executeUpdate(sql);
            System.out.println("Data admin berhasil disimpan, jumlah: " + i);
            stmt.close();
            con.close();
        } catch (SQLException e) {
            System.out.println("Error simpanAdminStatement: " + e.getMessage());
        }
    }

    // =====================================================
    //  B. CONTOH PREPAREDSTATEMENT LENGKAP (setString / setInt)
    // =====================================================
    public void simpanProdukPrepared(String id, String nama, String deskripsi, String foto,
                                     int harga, String telp, String idAdmin) {
        if (duplicateKey("data_produk", "id_produk", id)) {
            JOptionPane.showMessageDialog(null, "Kode produk sudah terdaftar");
        } else {
            String sql = "INSERT INTO data_produk (id_produk, nama_produk, deskripsi_produk, "
                    + "foto_produk, harga_produk, telp, tgl_create, id_admin) "
                    + "VALUES (?, ?, ?, ?, ?, ?, CURDATE(), ?)";
            try {
                PreparedStatement simpan = getKoneksi().prepareStatement(sql);
                simpan.setString(1, id);
                simpan.setString(2, nama);
                simpan.setString(3, deskripsi);
                simpan.setString(4, foto);
                simpan.setInt(5, harga);      // kolom integer -> setInt
                simpan.setString(6, telp);
                simpan.setString(7, idAdmin);
                simpan.executeUpdate();
                JOptionPane.showMessageDialog(null, "Data berhasil disimpan");
                simpan.close();
                getKoneksi().close();
            } catch (Exception e) {
                System.out.println(e.toString());
            }
        }
    }

    // =====================================================
    //  C. HELPER PREPAREDSTATEMENT (dipakai semua tabel)
    //     setObject otomatis memilih setString / setInt
    // =====================================================
    private int eksekusi(String sql, Object... param) {
        // try-with-resources = auto-close koneksi & statement
        try (Connection con = getKoneksi();
             PreparedStatement ps = con.prepareStatement(sql)) {
            for (int i = 0; i < param.length; i++) {
                ps.setObject(i + 1, param[i]);
            }
            return ps.executeUpdate();
        } catch (SQLException e) {
            System.out.println("Error: " + e.getMessage());
            JOptionPane.showMessageDialog(null, "Gagal: " + e.getMessage());
            return 0;
        }
    }

    private void simpan(String tabel, String pk, String id, String sql, Object... param) {
        if (duplicateKey(tabel, pk, id)) {
            JOptionPane.showMessageDialog(null, "Kode " + id + " sudah terdaftar di " + tabel);
        } else if (eksekusi(sql, param) > 0) {
            JOptionPane.showMessageDialog(null, "Data berhasil disimpan");
        }
    }

    private void ubah(String sql, Object... param) {
        if (eksekusi(sql, param) > 0) {
            JOptionPane.showMessageDialog(null, "Data berhasil diubah");
        } else {
            JOptionPane.showMessageDialog(null, "Data tidak ditemukan");
        }
    }

    private void hapus(String tabel, String pk, String id) {
        if (eksekusi("DELETE FROM " + tabel + " WHERE " + pk + " = ?", id) > 0) {
            JOptionPane.showMessageDialog(null, "Data berhasil dihapus");
        } else {
            JOptionPane.showMessageDialog(null, "Data tidak ditemukan");
        }
    }

    // =====================================================
    //  D. TAMPIL DATA (executeQuery + ResultSet) - semua tabel
    // =====================================================
    public void tampil(String tabel) {
        try {
            Connection con = getKoneksi();
            Statement stmt = con.createStatement();
            ResultSet hasil = stmt.executeQuery("SELECT * FROM " + tabel);
            ResultSetMetaData meta = hasil.getMetaData();
            int kolom = meta.getColumnCount();
            System.out.println("=== " + tabel + " ===");
            while (hasil.next()) {
                StringBuilder baris = new StringBuilder();
                for (int i = 1; i <= kolom; i++) {
                    baris.append(hasil.getString(i));
                    if (i < kolom) baris.append(" | ");
                }
                System.out.println(baris);
            }
            hasil.close();
            stmt.close();
            con.close();
        } catch (SQLException e) {
            System.out.println("Error tampil " + tabel + ": " + e.getMessage());
        }
    }

    // =====================================================
    //  E. CRUD 9 TABEL
    // =====================================================

    // ---------- 1. data_admin ----------
    public void simpanAdmin(String id, String nama, String user, String pass) {
        simpan("data_admin", "id_admin", id,
            "INSERT INTO data_admin (id_admin, nama_lengkap, username, password) VALUES (?, ?, ?, ?)",
            id, nama, user, pass);
    }
    public void ubahAdmin(String id, String nama, String user, String pass) {
        ubah("UPDATE data_admin SET nama_lengkap = ?, username = ?, password = ? WHERE id_admin = ?",
            nama, user, pass, id);
    }
    public void hapusAdmin(String id) {
        hapus("data_admin", "id_admin", id);
    }

    // ---------- 2. data_profil ----------
    public void simpanProfil(String id, String idAdmin, String judul, String deskripsi, int status) {
        simpan("data_profil", "id_profil", id,
            "INSERT INTO data_profil (id_profil, id_admin, judul, deskripsi, date_created, status) "
            + "VALUES (?, ?, ?, ?, CURDATE(), ?)",
            id, idAdmin, judul, deskripsi, status);
    }
    public void ubahProfil(String id, String judul, String deskripsi, int status) {
        ubah("UPDATE data_profil SET judul = ?, deskripsi = ?, status = ? WHERE id_profil = ?",
            judul, deskripsi, status, id);
    }
    public void hapusProfil(String id) {
        hapus("data_profil", "id_profil", id);
    }

    // ---------- 3. data_penduduk ----------
    public void simpanPenduduk(String id, String idAdmin, String alamat, String nama, String noKk,
                               String nik, String jk, String tmptLhr, String tglLhr, String agama,
                               String pendidikan, String pekerjaan) {
        simpan("data_penduduk", "id_penduduk", id,
            "INSERT INTO data_penduduk (id_penduduk, id_admin, alamat, nama_lengkap, no_kk, nik, "
            + "jns_kelamin, tmpt_lhr, tgl_lhr, agama, pendidikan_dlm_kk, pekerjaan, date_created) "
            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, CURDATE())",
            id, idAdmin, alamat, nama, noKk, nik, jk, tmptLhr, tglLhr, agama, pendidikan, pekerjaan);
    }
    public void ubahPenduduk(String id, String alamat, String nama, String noKk, String nik,
                             String jk, String tmptLhr, String tglLhr, String agama,
                             String pendidikan, String pekerjaan) {
        ubah("UPDATE data_penduduk SET alamat = ?, nama_lengkap = ?, no_kk = ?, nik = ?, "
            + "jns_kelamin = ?, tmpt_lhr = ?, tgl_lhr = ?, agama = ?, pendidikan_dlm_kk = ?, "
            + "pekerjaan = ? WHERE id_penduduk = ?",
            alamat, nama, noKk, nik, jk, tmptLhr, tglLhr, agama, pendidikan, pekerjaan, id);
    }
    public void hapusPenduduk(String id) {
        hapus("data_penduduk", "id_penduduk", id);
    }

    // ---------- 4. data_produk ----------
    public void simpanProduk(String id, String nama, String deskripsi, String foto, int harga,
                             String telp, String idAdmin) {
        simpan("data_produk", "id_produk", id,
            "INSERT INTO data_produk (id_produk, nama_produk, deskripsi_produk, foto_produk, "
            + "harga_produk, telp, tgl_create, id_admin) VALUES (?, ?, ?, ?, ?, ?, CURDATE(), ?)",
            id, nama, deskripsi, foto, harga, telp, idAdmin);
    }
    public void ubahProduk(String id, String nama, String deskripsi, String foto, int harga, String telp) {
        ubah("UPDATE data_produk SET nama_produk = ?, deskripsi_produk = ?, foto_produk = ?, "
            + "harga_produk = ?, telp = ? WHERE id_produk = ?",
            nama, deskripsi, foto, harga, telp, id);
    }
    public void hapusProduk(String id) {
        hapus("data_produk", "id_produk", id);
    }

    // ---------- 5. data_jenis_potensi ----------
    public void simpanJenisPotensi(String id, String jenis) {
        simpan("data_jenis_potensi", "id_jenis_potensi", id,
            "INSERT INTO data_jenis_potensi (id_jenis_potensi, jenis_potensi) VALUES (?, ?)",
            id, jenis);
    }
    public void ubahJenisPotensi(String id, String jenis) {
        ubah("UPDATE data_jenis_potensi SET jenis_potensi = ? WHERE id_jenis_potensi = ?", jenis, id);
    }
    public void hapusJenisPotensi(String id) {
        hapus("data_jenis_potensi", "id_jenis_potensi", id);
    }

    // ---------- 6. data_potensi ----------
    public void simpanPotensi(String id, String nama, String deskripsi, String foto,
                              String idJenis, String idAdmin) {
        simpan("data_potensi", "id_potensi", id,
            "INSERT INTO data_potensi (id_potensi, nama_potensi, deskripsi_potensi, foto_potensi, "
            + "id_jenis_potensi, tgl_create, id_admin) VALUES (?, ?, ?, ?, ?, CURDATE(), ?)",
            id, nama, deskripsi, foto, idJenis, idAdmin);
    }
    public void ubahPotensi(String id, String nama, String deskripsi, String foto, String idJenis) {
        ubah("UPDATE data_potensi SET nama_potensi = ?, deskripsi_potensi = ?, foto_potensi = ?, "
            + "id_jenis_potensi = ? WHERE id_potensi = ?",
            nama, deskripsi, foto, idJenis, id);
    }
    public void hapusPotensi(String id) {
        hapus("data_potensi", "id_potensi", id);
    }

    // ---------- 7. data_users ----------
    public void simpanUser(String id, String nama, String email) {
        simpan("data_users", "id_user", id,
            "INSERT INTO data_users (id_user, nama_lengkap, email, dateCreated) VALUES (?, ?, ?, CURDATE())",
            id, nama, email);
    }
    public void ubahUser(String id, String nama, String email) {
        ubah("UPDATE data_users SET nama_lengkap = ?, email = ? WHERE id_user = ?", nama, email, id);
    }
    public void hapusUser(String id) {
        hapus("data_users", "id_user", id);
    }

    // ---------- 8. data_komentar_potensi ----------
    public void simpanKomentarPotensi(String id, String idUser, String idPotensi, String komentar) {
        simpan("data_komentar_potensi", "id_komen_pot", id,
            "INSERT INTO data_komentar_potensi (id_komen_pot, id_user, id_potensi, komentar, dateCreated) "
            + "VALUES (?, ?, ?, ?, CURDATE())",
            id, idUser, idPotensi, komentar);
    }
    public void ubahKomentarPotensi(String id, String komentar) {
        ubah("UPDATE data_komentar_potensi SET komentar = ? WHERE id_komen_pot = ?", komentar, id);
    }
    public void hapusKomentarPotensi(String id) {
        hapus("data_komentar_potensi", "id_komen_pot", id);
    }

    // ---------- 9. data_komentar_produk ----------
    public void simpanKomentarProduk(String id, String idUser, String idProduk, String komentar) {
        simpan("data_komentar_produk", "id_komen_pro", id,
            "INSERT INTO data_komentar_produk (id_komen_pro, id_user, id_produk, komentar, dateCreated) "
            + "VALUES (?, ?, ?, ?, CURDATE())",
            id, idUser, idProduk, komentar);
    }
    public void ubahKomentarProduk(String id, String komentar) {
        ubah("UPDATE data_komentar_produk SET komentar = ? WHERE id_komen_pro = ?", komentar, id);
    }
    public void hapusKomentarProduk(String id) {
        hapus("data_komentar_produk", "id_komen_pro", id);
    }
}
