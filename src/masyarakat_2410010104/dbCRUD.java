package masyarakat_2410010104;

import java.sql.*;

public class dbCRUD {

    private static final String URL = "jdbc:mysql://localhost:3306/masyarakat_2410010104";
    private static final String USER = "root";
    private static final String PASS = "";

    public Connection getKoneksi() throws SQLException {
        try {
            Class.forName("com.mysql.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("Driver MySQL tidak ditemukan");
        }
        return DriverManager.getConnection(URL, USER, PASS);
    }

    // Cek duplikasi primary key (dinamis, untuk semua tabel)
    public boolean duplicateKey(String tabel, String kolomKey, String nilai) {
        String sql = "SELECT 1 FROM " + tabel + " WHERE " + kolomKey + " = ?";
        try (Connection c = getKoneksi();
                PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, nilai);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return true; // anggap duplikat bila error, agar tidak lanjut simpan
        }
    }

    // Simpan dinamis dengan PreparedStatement
    public boolean simpanPrepared(String tabel, String[] kolom, Object[] nilai) {
        StringBuilder k = new StringBuilder();
        StringBuilder q = new StringBuilder();
        for (int i = 0; i < kolom.length; i++) {
            k.append(kolom[i]);
            q.append("?");
            if (i < kolom.length - 1) {
                k.append(",");
                q.append(",");
            }
        }
        String sql = "INSERT INTO " + tabel + " (" + k + ") VALUES (" + q + ")";
        try (Connection c = getKoneksi();
                PreparedStatement ps = c.prepareStatement(sql)) {
            for (int i = 0; i < nilai.length; i++) {
                ps.setObject(i + 1, nilai[i]);
            }
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Simpan dinamis dengan Statement
    public boolean simpanStatement(String tabel, String[] kolom, String[] nilai) {
        StringBuilder k = new StringBuilder();
        StringBuilder v = new StringBuilder();
        for (int i = 0; i < kolom.length; i++) {
            k.append(kolom[i]);
            v.append("'").append(nilai[i].replace("'", "''")).append("'");
            if (i < kolom.length - 1) {
                k.append(",");
                v.append(",");
            }
        }
        String sql = "INSERT INTO " + tabel + " (" + k + ") VALUES (" + v + ")";
        try (Connection c = getKoneksi();
                Statement st = c.createStatement()) {
            return st.executeUpdate(sql) > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
