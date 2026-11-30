package tugas_2410010104;

public class Main {
    public static void main(String[] args) {
        DBCrud crud = new DBCrud();

        // 1. Tes koneksi
        try {
            crud.getKoneksi().close();
            System.out.println("Koneksi berhasil");
        } catch (Exception e) {
            System.out.println("Koneksi gagal: " + e.getMessage());
            return;
        }

        // 2. Contoh versi Statement
        crud.simpanAdminStatement("A02", "Budi Santoso", "budi", "54321");

        // 3. SIMPAN ke 9 tabel (urutan: tabel induk dulu, baru tabel anak)
        crud.simpanAdmin("A03", "Siti Aminah", "siti", "abcde");
        crud.simpanJenisPotensi("J05", "Pertanian");
        crud.simpanUser("U02", "Andi Wijaya", "andi@mail.com");
        crud.simpanProfil("PR01", "A01", "Visi & Misi", "Mewujudkan desa mandiri dan sejahtera", 1);
        crud.simpanPenduduk("PD01", "A01", "Jl. Raya Mama No. 1", "Ahmad Fauzi", "5204010101010001",
                "5204010101900001", "Laki-laki", "Sumbawa", "1990-01-01", "Islam", "SMA", "Petani");
        crud.simpanProduk("P01", "Tampi", "Anyaman tradisional", "tampi.jpg", 20000, "081234567890", "A01");
        crud.simpanProdukPrepared("P02", "Sako", "Topi khas petani", "sako.jpg", 40000, "081234567890", "A01");
        crud.simpanPotensi("PT01", "Persawahan Mama", "Hamparan sawah desa", "sawah.jpg", "J01", "A01");
        crud.simpanKomentarPotensi("KP01", "U01", "PT01", "Pemandangannya bagus sekali");
        crud.simpanKomentarProduk("KR01", "U01", "P01", "Tampinya kuat dan rapi");

        // 4. Tes kode kembar -> muncul "sudah terdaftar"
        crud.simpanProduk("P01", "Tampi", "Anyaman tradisional", "tampi.jpg", 20000, "081234567890", "A01");

        // 5. UBAH
        crud.ubahProduk("P01", "Tampi Besar", "Anyaman ukuran besar", "tampi.jpg", 25000, "081234567890");
        crud.ubahUser("U02", "Andi Wijaya S.", "andi.w@mail.com");

        // 6. TAMPIL
        crud.tampil("data_admin");
        crud.tampil("data_profil");
        crud.tampil("data_penduduk");
        crud.tampil("data_produk");
        crud.tampil("data_jenis_potensi");
        crud.tampil("data_potensi");
        crud.tampil("data_users");
        crud.tampil("data_komentar_potensi");
        crud.tampil("data_komentar_produk");

        // 7. HAPUS (hapus tabel anak dulu agar tidak kena Foreign Key). Aktifkan untuk tes:
        // crud.hapusKomentarProduk("KR01");
        // crud.hapusProduk("P02");
    }
}
