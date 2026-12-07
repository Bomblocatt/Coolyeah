DROP DATABASE IF EXISTS minimarket;
CREATE DATABASE minimarket;
USE minimarket;
-- 1. DDL : CREATE TABLE (3NF)
CREATE TABLE pusat (
    no_pusat      CHAR(4)      NOT NULL,
    nama_pusat    VARCHAR(50)  NOT NULL,
    npwp          CHAR(16)     NOT NULL,
    alamat_pusat  VARCHAR(100) NOT NULL,
    email_pusat   VARCHAR(100),
    no_telp_pusat VARCHAR(15),
    PRIMARY KEY (no_pusat)
);

CREATE TABLE cabang (
    no_cabang      CHAR(4)      NOT NULL,
    nama_cabang    VARCHAR(50)  NOT NULL,
    no_telp_cabang VARCHAR(15),
    alamat_cabang  VARCHAR(100) NOT NULL,
    no_pusat       CHAR(4)      NOT NULL,
    PRIMARY KEY (no_cabang),
    CONSTRAINT fk_cabang_pusat FOREIGN KEY (no_pusat)
        REFERENCES pusat (no_pusat) ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE kasir (
    no_kasir   CHAR(4)     NOT NULL,
    nama_kasir VARCHAR(50) NOT NULL,
    PRIMARY KEY (no_kasir)
);

CREATE TABLE member (
    no_member   VARCHAR(15) NOT NULL,
    nama_member VARCHAR(50) NOT NULL,
    total_poin  INT         NOT NULL DEFAULT 0,
    PRIMARY KEY (no_member),
    CONSTRAINT ck_member_poin CHECK (total_poin >= 0)
);

CREATE TABLE barang (
    no_barang    CHAR(5)     NOT NULL,
    nama_barang  VARCHAR(60) NOT NULL,
    harga_barang INT         NOT NULL,
    PRIMARY KEY (no_barang),
    CONSTRAINT ck_barang_harga CHECK (harga_barang > 0)
);

CREATE TABLE transaksi_pembelian (
    no_transaksi  VARCHAR(20) NOT NULL,
    tgl_waktu     DATETIME    NOT NULL,
    nominal_tunai INT         NOT NULL,          
    voucher       INT         NOT NULL DEFAULT 0,
    ppn           INT         NOT NULL,          
    poin          INT         NOT NULL DEFAULT 0,
    no_cabang     CHAR(4)     NOT NULL,
    no_member     VARCHAR(15) NULL,              
    no_kasir      CHAR(4)     NOT NULL,
    PRIMARY KEY (no_transaksi),
    CONSTRAINT ck_trx_nilai CHECK (nominal_tunai >= 0 AND voucher >= 0 AND ppn >= 0 AND poin >= 0),
    CONSTRAINT fk_trx_cabang FOREIGN KEY (no_cabang)
        REFERENCES cabang (no_cabang) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_trx_member FOREIGN KEY (no_member)
        REFERENCES member (no_member) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_trx_kasir FOREIGN KEY (no_kasir)
        REFERENCES kasir (no_kasir) ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE barang_transaksi (
    no_transaksi VARCHAR(20) NOT NULL,
    no_barang    CHAR(5)     NOT NULL,
    quantity     INT         NOT NULL,
    diskon       INT         NOT NULL DEFAULT 0,   
    PRIMARY KEY (no_transaksi, no_barang),
    CONSTRAINT ck_bt_nilai CHECK (quantity > 0 AND diskon >= 0),
    CONSTRAINT fk_bt_transaksi FOREIGN KEY (no_transaksi)
        REFERENCES transaksi_pembelian (no_transaksi) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_bt_barang FOREIGN KEY (no_barang)
        REFERENCES barang (no_barang) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- 2. DML : DATA UJI (dari Tabel_barang.docx)
INSERT INTO pusat VALUES
('P001', 'Blater', '9283647296358570', 'JL. Blater', 'blaterhihuu@gmail.com', '88192837465');

INSERT INTO cabang VALUES
('C001', 'Purwokerto',  '89675865342', 'JL. Purwokerto',  'P001'),
('C002', 'Purbalingga', '81324355768', 'JL. Purbalingga', 'P001'),
('C003', 'Ciamis',      '86486534675', 'JL. Ciamis',      'P001');

INSERT INTO kasir VALUES
('K001', 'Aisyah'),
('K002', 'Khadijah'),
('K003', 'Abdullah');

INSERT INTO member VALUES
('81122334455', 'Eni',   8),
('86677889900', 'Raply', 28),
('85544332211', 'Kel',   28),
('83355117799', 'Adhli', 28),
('82244668800', 'rose',  14);

INSERT INTO barang VALUES
('BRG01', 'ALFA JAKET CELN',   18400),
('BRG02', 'HD LB FF ULTM50',   29500),
('BRG03', 'DA AC PLS DY6S',    19000),
('BRG04', 'YOU C ORG 500ML',    9000),
('BRG05', 'MORRIS RMNCE110',   41500),
('BRG06', 'YOU C ORG 140ML',    8200),
('BRG07', 'ALFA AIR 1.5L',      6200),
('BRG08', 'GLICO VC 100ML',     6000),
('BRG09', 'WLS FP STRYOG4S',   10600),
('BRG10', 'WLS FXM CHO73ML',    9100);

INSERT INTO transaksi_pembelian
(no_transaksi, tgl_waktu, nominal_tunai, voucher, ppn, poin, no_cabang, no_member, no_kasir) VALUES
('1911-205-28115Z7Z', '2026-11-28 12:16:55', 18400, 0, 1823,  0, 'C001', '81122334455', 'K001'),
('1527-333-1311Y3W7', '2026-11-13 18:30:38', 25000, 0, 2923,  4, 'C002', '81122334455', 'K002'),
('1527-223-03117H5X', '2026-11-03 15:49:51', 16900, 0, 1873, 14, 'C002', '86677889900', 'K003'),
('1527-222-28094VM9', '2026-09-28 14:03:56',  9000, 0,  892, 14, 'C002', '85544332211', 'K001'),
('1527-223-18102M24', '2026-10-18 17:16:21', 41900, 0, 4945,  4, 'C002', '83355117799', 'K003'),
('1527-333-27102H76', '2026-10-27 11:29:54',  4500, 0,  446, 14, 'C003', '82244668800', 'K002'),
('1527-222-2009T5Y2', '2026-09-20 15:08:16', 46500, 0, 4608,  0, 'C003', '81122334455', 'K001'),
('1527-222-20097M28', '2026-09-20 15:20:45', 10000, 0,  813, 14, 'C001', '86677889900', 'K002'),
('1255-259-1809M3Y5', '2026-09-18 13:21:11', 15000, 0,  991, 14, 'C002', '85544332211', 'K003'),
('1527-223-23118CZ7', '2026-11-23 10:52:31', 10000, 0,  902, 28, 'C003', '83355117799', 'K001');

INSERT INTO barang_transaksi (no_transaksi, no_barang, quantity, diskon) VALUES
('1911-205-28115Z7Z', 'BRG01', 1,    0),
('1527-333-1311Y3W7', 'BRG02', 1, 4500),
('1527-223-03117H5X', 'BRG03', 1, 2100),
('1527-222-28094VM9', 'BRG04', 1,    0),
('1527-223-18102M24', 'BRG05', 1, 8000),
('1527-333-27102H76', 'BRG07', 1, 1700),
('1527-222-2009T5Y2', 'BRG08', 1,  300),
('1527-222-20097M28', 'BRG06', 1,    0),
('1255-259-1809M3Y5', 'BRG09', 1,  600),
('1527-223-23118CZ7', 'BRG10', 1,    0);

SELECT * FROM barang;
SELECT * FROM member;
SELECT * FROM kasir;
SELECT * FROM pusat;
SELECT * FROM cabang;
SELECT * FROM transaksi_pembelian;
SELECT * FROM barang_transaksi;

-- 3. KUERI ANALITIK
-- 3.1 Omzet per cabang (INNER JOIN + GROUP BY + HAVING)
WITH total_trx AS (
    SELECT bt.no_transaksi,
           SUM(b.harga_barang * bt.quantity - bt.diskon) AS total_belanja
    FROM barang_transaksi bt
    INNER JOIN barang b ON b.no_barang = bt.no_barang
    GROUP BY bt.no_transaksi
)
SELECT c.no_cabang, c.nama_cabang,
       COUNT(*)                 AS jumlah_transaksi,
       SUM(tt.total_belanja)    AS omzet,
       ROUND(AVG(tt.total_belanja)) AS rata_rata_per_struk
FROM transaksi_pembelian t
INNER JOIN cabang c    ON c.no_cabang    = t.no_cabang
INNER JOIN total_trx tt ON tt.no_transaksi = t.no_transaksi
GROUP BY c.no_cabang, c.nama_cabang
HAVING SUM(tt.total_belanja) > 20000
ORDER BY omzet DESC;

-- 3.2 Barang terlaris dan total diskon (JOIN 3 tabel + GROUP BY)
SELECT b.no_barang, b.nama_barang,
       SUM(bt.quantity) AS total_terjual,
       SUM(b.harga_barang * bt.quantity) AS penjualan_kotor,
       SUM(bt.diskon) AS total_diskon,
       SUM(b.harga_barang * bt.quantity - bt.diskon) AS pendapatan_bersih
FROM barang b
INNER JOIN barang_transaksi bt   ON bt.no_barang = b.no_barang
INNER JOIN transaksi_pembelian t ON t.no_transaksi = bt.no_transaksi
GROUP BY b.no_barang, b.nama_barang
ORDER BY pendapatan_bersih DESC
LIMIT 5;

-- 3.3 Kinerja kasir (LEFT JOIN: kasir tanpa transaksi tetap tampil)
SELECT k.no_kasir, k.nama_kasir,
       COUNT(t.no_transaksi) AS jumlah_transaksi,
       COUNT(DISTINCT t.no_cabang) AS cabang_dilayani,
       COALESCE(SUM(t.poin), 0) AS total_poin_diberikan
FROM kasir k
LEFT JOIN transaksi_pembelian t ON t.no_kasir = k.no_kasir
GROUP BY k.no_kasir, k.nama_kasir
ORDER BY jumlah_transaksi DESC;

-- 3.4a Subquery skalar: barang dengan harga di atas rata-rata
SELECT no_barang, nama_barang, harga_barang
FROM barang
WHERE harga_barang > (SELECT AVG(harga_barang) FROM barang)
ORDER BY harga_barang DESC;

-- 3.4b Subquery IN + HAVING: member yang berbelanja di 2 cabang atau lebih
SELECT m.no_member, m.nama_member
FROM member m
WHERE m.no_member IN (
    SELECT no_member
    FROM transaksi_pembelian
    GROUP BY no_member
    HAVING COUNT(DISTINCT no_cabang) >= 2
);

-- 3.5 CTE: audit pembayaran (hitung total belanja, kembalian, dan cek PPN)
WITH rincian AS (
    SELECT bt.no_transaksi,
           SUM(b.harga_barang * bt.quantity - bt.diskon) AS total_belanja
    FROM barang_transaksi bt
    INNER JOIN barang b ON b.no_barang = bt.no_barang
    GROUP BY bt.no_transaksi
)
SELECT t.no_transaksi, t.tgl_waktu, r.total_belanja,
       t.voucher, t.nominal_tunai,
       t.nominal_tunai + t.voucher - r.total_belanja AS kembalian,
       t.ppn                                          AS ppn_struk,
       ROUND(r.total_belanja * 11 / 111)              AS ppn_dari_total_belanja,
       CASE WHEN t.nominal_tunai + t.voucher >= r.total_belanja
            THEN 'LUNAS' ELSE 'KURANG BAYAR' END      AS status_bayar
FROM transaksi_pembelian t
INNER JOIN rincian r ON r.no_transaksi = t.no_transaksi
ORDER BY t.tgl_waktu;

-- 3.6 CTE: audit poin member (total_poin vs jumlah poin transaksi)
WITH poin_trx AS (
    SELECT no_member, SUM(poin) AS poin_transaksi
    FROM transaksi_pembelian
    WHERE no_member IS NOT NULL
    GROUP BY no_member
)
SELECT m.no_member, m.nama_member, m.total_poin,
       COALESCE(p.poin_transaksi, 0)               AS poin_dari_transaksi,
       m.total_poin - COALESCE(p.poin_transaksi, 0) AS selisih,
       CASE WHEN m.total_poin = COALESCE(p.poin_transaksi, 0)
            THEN 'SESUAI' ELSE 'PERIKSA' END        AS status_audit
FROM member m
LEFT JOIN poin_trx p ON p.no_member = m.no_member
ORDER BY m.nama_member;

-- 3.7 CTE: tren omzet bulanan + kenaikan dibanding bulan sebelumnya
WITH total_trx AS (
    SELECT bt.no_transaksi,
           SUM(b.harga_barang * bt.quantity - bt.diskon) AS total_belanja
    FROM barang_transaksi bt
    INNER JOIN barang b ON b.no_barang = bt.no_barang
    GROUP BY bt.no_transaksi
),
bulanan AS (
    SELECT DATE_FORMAT(t.tgl_waktu, '%Y-%m') AS bulan,
           COUNT(*)                           AS jumlah_transaksi,
           SUM(tt.total_belanja)              AS omzet
    FROM transaksi_pembelian t
    INNER JOIN total_trx tt ON tt.no_transaksi = t.no_transaksi
    GROUP BY DATE_FORMAT(t.tgl_waktu, '%Y-%m')
)
SELECT bulan, jumlah_transaksi, omzet,
       omzet - LAG(omzet) OVER (ORDER BY bulan) AS selisih_dari_bulan_lalu
FROM bulanan
ORDER BY bulan;

-- 3.8 Peringkat member berdasarkan total belanja 
WITH total_trx AS (
    SELECT bt.no_transaksi,
           SUM(b.harga_barang * bt.quantity - bt.diskon) AS total_belanja
    FROM barang_transaksi bt
    INNER JOIN barang b ON b.no_barang = bt.no_barang
    GROUP BY bt.no_transaksi
)
SELECT m.nama_member,
       COUNT(*)                AS jumlah_transaksi,
       SUM(tt.total_belanja)   AS total_belanja,
       RANK() OVER (ORDER BY SUM(tt.total_belanja) DESC) AS peringkat
FROM member m
INNER JOIN transaksi_pembelian t ON t.no_member = m.no_member
INNER JOIN total_trx tt ON tt.no_transaksi = t.no_transaksi
GROUP BY m.no_member, m.nama_member
ORDER BY peringkat;

-- 4. VIEW 
CREATE OR REPLACE VIEW v_struk_transaksi AS
SELECT t.no_transaksi, t.tgl_waktu, c.nama_cabang, k.nama_kasir,
       COALESCE(m.nama_member, 'Non-member')           AS pelanggan,
       COUNT(bt.no_barang)                             AS jenis_barang,
       SUM(bt.quantity)                                AS total_item,
       SUM(b.harga_barang * bt.quantity)               AS subtotal,
       SUM(bt.diskon)                                  AS total_diskon,
       SUM(b.harga_barang * bt.quantity - bt.diskon)   AS total_belanja,
       t.voucher, t.ppn, t.nominal_tunai,
       t.nominal_tunai + t.voucher
         - SUM(b.harga_barang * bt.quantity - bt.diskon) AS kembalian
FROM transaksi_pembelian t
INNER JOIN cabang c ON c.no_cabang = t.no_cabang
INNER JOIN kasir  k ON k.no_kasir  = t.no_kasir
LEFT  JOIN member m ON m.no_member = t.no_member
INNER JOIN barang_transaksi bt ON bt.no_transaksi = t.no_transaksi
INNER JOIN barang b ON b.no_barang = bt.no_barang
GROUP BY t.no_transaksi, t.tgl_waktu, c.nama_cabang, k.nama_kasir,
         m.nama_member, t.voucher, t.ppn, t.nominal_tunai;

CREATE OR REPLACE VIEW v_penjualan_barang AS
SELECT b.no_barang, b.nama_barang, b.harga_barang,
       COALESCE(SUM(bt.quantity), 0) AS total_terjual,
       COALESCE(SUM(bt.diskon), 0)   AS total_diskon,
       COALESCE(SUM(b.harga_barang * bt.quantity - bt.diskon), 0) AS pendapatan_bersih
FROM barang b
LEFT JOIN barang_transaksi bt ON bt.no_barang = b.no_barang
GROUP BY b.no_barang, b.nama_barang, b.harga_barang;

CREATE OR REPLACE VIEW v_omzet_cabang AS
SELECT c.no_cabang, c.nama_cabang,
       COUNT(DISTINCT t.no_transaksi) AS jumlah_transaksi,
       COALESCE(SUM(b.harga_barang * bt.quantity - bt.diskon), 0) AS omzet
FROM cabang c
LEFT JOIN transaksi_pembelian t ON t.no_cabang = c.no_cabang
LEFT JOIN barang_transaksi bt   ON bt.no_transaksi = t.no_transaksi
LEFT JOIN barang b              ON b.no_barang = bt.no_barang
GROUP BY c.no_cabang, c.nama_cabang;

SELECT * FROM v_struk_transaksi ORDER BY tgl_waktu;
SELECT * FROM v_penjualan_barang ORDER BY pendapatan_bersih DESC;
SELECT * FROM v_omzet_cabang;

-- 5. INDEX + BUKTI EXPLAIN (SEBELUM vs SESUDAH)
-- 5.1 Data sintetis 50.000 baris 

SET SESSION max_recursive_iterations = 50000;
INSERT INTO transaksi_pembelian
(no_transaksi, tgl_waktu, nominal_tunai, voucher, ppn, poin, no_cabang, no_member, no_kasir)
WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 50000
)
SELECT CONCAT('TX', LPAD(n, 6, '0')),
       TIMESTAMP('2026-01-01 08:00:00')
         + INTERVAL MOD(n * 37, 330) DAY
         + INTERVAL MOD(n * 7919, 43200) SECOND,
       5000 + MOD(n * 7919, 95000),
       0,
       ROUND((5000 + MOD(n * 7919, 95000)) * 11 / 111),
       0,
       CONCAT('C00', MOD(n, 3) + 1),
       NULL,
       CONCAT('K00', MOD(n * 7, 3) + 1)
FROM seq;

SELECT COUNT(*) AS total_baris FROM transaksi_pembelian;

-- 5.2 EXPLAIN SEBELUM INDEX 
EXPLAIN
SELECT no_transaksi, nominal_tunai
FROM transaksi_pembelian
WHERE tgl_waktu >= '2026-10-01 00:00:00' AND tgl_waktu < '2026-10-02 00:00:00';

EXPLAIN
SELECT no_transaksi, tgl_waktu, nominal_tunai
FROM transaksi_pembelian
WHERE no_cabang = 'C002'
  AND tgl_waktu >= '2026-10-01 00:00:00' AND tgl_waktu < '2026-10-08 00:00:00';

-- 5.3 INDEX pada kolom pencarian utama
CREATE INDEX idx_trx_tgl        ON transaksi_pembelian (tgl_waktu);
CREATE INDEX idx_trx_cabang_tgl ON transaksi_pembelian (no_cabang, tgl_waktu);
CREATE INDEX idx_barang_nama    ON barang (nama_barang);
CREATE INDEX idx_member_nama    ON member (nama_member);

-- 5.4 EXPLAIN SESUDAH INDEX 
EXPLAIN
SELECT no_transaksi, nominal_tunai
FROM transaksi_pembelian
WHERE tgl_waktu >= '2026-10-01 00:00:00' AND tgl_waktu < '2026-10-02 00:00:00';

EXPLAIN
SELECT no_transaksi, tgl_waktu, nominal_tunai
FROM transaksi_pembelian
WHERE no_cabang = 'C002'
  AND tgl_waktu >= '2026-10-01 00:00:00' AND tgl_waktu < '2026-10-08 00:00:00';

EXPLAIN
SELECT no_transaksi, tgl_waktu, nominal_tunai
FROM transaksi_pembelian
WHERE no_cabang = 'C002'
  AND tgl_waktu >= '2026-10-01 00:00:00' AND tgl_waktu < '2026-10-08 00:00:00';

EXPLAIN
SELECT no_transaksi, nominal_tunai
FROM transaksi_pembelian
WHERE tgl_waktu >= '2026-10-01 00:00:00' AND tgl_waktu < '2026-10-02 00:00:00';

-- 5.5 Anti-pattern: fungsi pada kolom berindeks membuat indeks tidak terpakai
EXPLAIN
SELECT no_transaksi FROM transaksi_pembelian
WHERE DATE(tgl_waktu) = '2026-10-01';           

SHOW INDEX FROM transaksi_pembelian;

-- 5.6 Bersihkan data sintetis 
DELETE FROM transaksi_pembelian WHERE no_transaksi LIKE 'TX%';
SELECT COUNT(*) AS baris_setelah_bersih FROM transaksi_pembelian;   

-- 6. DCL : HAK AKSES BERBASIS PERAN (RBAC, least privilege)
DROP USER IF EXISTS 'kasir_aisyah'@'localhost', 'manajer_pusat'@'localhost', 'admin_blater'@'localhost';
DROP ROLE IF EXISTS 'r_kasir', 'r_manajer', 'r_admin_db';
CREATE ROLE 'r_kasir', 'r_manajer', 'r_admin_db';

-- Peran kasir: input penjualan 
GRANT SELECT ON minimarket.barang  TO 'r_kasir';
GRANT SELECT ON minimarket.member  TO 'r_kasir';
GRANT SELECT, INSERT ON minimarket.transaksi_pembelian TO 'r_kasir';
GRANT SELECT, INSERT ON minimarket.barang_transaksi    TO 'r_kasir';
GRANT UPDATE (total_poin) ON minimarket.member         TO 'r_kasir';

-- Peran manajer: hanya membaca laporan
GRANT SELECT ON minimarket.v_struk_transaksi  TO 'r_manajer';
GRANT SELECT ON minimarket.v_penjualan_barang TO 'r_manajer';
GRANT SELECT ON minimarket.v_omzet_cabang     TO 'r_manajer';

-- Peran admin basis data proyek
GRANT ALL PRIVILEGES ON minimarket.* TO 'r_admin_db';

CREATE USER 'kasir_aisyah'@'localhost'  IDENTIFIED BY 'Kasir#2026!';
CREATE USER 'manajer_pusat'@'localhost' IDENTIFIED BY 'Manajer#2026!';
CREATE USER 'admin_blater'@'localhost'  IDENTIFIED BY 'Admin#2026!';

GRANT 'r_kasir'    TO 'kasir_aisyah'@'localhost';
GRANT 'r_manajer'  TO 'manajer_pusat'@'localhost';
GRANT 'r_admin_db' TO 'admin_blater'@'localhost';


SET DEFAULT ROLE 'r_kasir' TO 'kasir_aisyah'@'localhost';
SET DEFAULT ROLE 'r_manajer' TO 'manajer_pusat'@'localhost';
SET DEFAULT ROLE 'r_admin_db' TO 'admin_blater'@'localhost';


-- REVOKE: kasir tidak punya hak hapus
GRANT DELETE ON minimarket.barang_transaksi TO 'kasir_aisyah'@'localhost';
REVOKE DELETE ON minimarket.barang_transaksi FROM 'kasir_aisyah'@'localhost';

SHOW GRANTS FOR 'kasir_aisyah'@'localhost';
SHOW GRANTS FOR 'manajer_pusat'@'localhost';
SHOW GRANTS FOR r_kasir;
SHOW GRANTS FOR r_manajer;

-- Uji demo (login sebagai kasir_aisyah):

-- 7. TRANSAKSI ACID

-- 7.1 Skenario SUKSES: Eni membeli 2 x ALFA AIR 1.5L (2 x 6.200 = 12.400)
--     Atomicity: INSERT header, INSERT rincian, dan UPDATE poin sukses bersama.
START TRANSACTION;
INSERT INTO transaksi_pembelian
(no_transaksi, tgl_waktu, nominal_tunai, voucher, ppn, poin, no_cabang, no_member, no_kasir)
VALUES ('TRX-DEMO-001', '2026-11-29 10:00:00', 15000, 0, 1229, 14, 'C002', '81122334455', 'K002');
INSERT INTO barang_transaksi (no_transaksi, no_barang, quantity, diskon)
VALUES ('TRX-DEMO-001', 'BRG07', 2, 0);
UPDATE member SET total_poin = total_poin + 14 WHERE no_member = '81122334455';
COMMIT;

-- Keamnan RBAC yang Anda rancang. 
-- Kasir (kasir_aisyah) memang dibatasi dan tidak diberi izin SELECT ke tabel/view laporan manajer (v_struk_transaksi), 
-- karena laporan tersebut khusus untuk peran manajer (r_manajer).
SELECT * FROM v_struk_transaksi WHERE no_transaksi = 'TRX-DEMO-001';  

SELECT no_member, total_poin FROM member WHERE no_member = '81122334455'; 

-- 7.2 Skenario GAGAL: barang BRG99 tidak ada -> FK menolak -> ROLLBACK
--     Jalankan baris demi baris saat demo
START TRANSACTION;
INSERT INTO transaksi_pembelian
(no_transaksi, tgl_waktu, nominal_tunai, voucher, ppn, poin, no_cabang, no_member, no_kasir)
VALUES ('TRX-DEMO-002', '2026-11-29 11:00:00', 10000, 0, 990, 4, 'C001', '82244668800', 'K001');
INSERT INTO barang_transaksi (no_transaksi, no_barang, quantity, diskon)
VALUES ('TRX-DEMO-002', 'BRG99', 1, 0);   
ROLLBACK;

SELECT COUNT(*) AS demo002_tersimpan
FROM transaksi_pembelian WHERE no_transaksi = 'TRX-DEMO-002';   