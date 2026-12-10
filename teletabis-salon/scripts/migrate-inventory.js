require('dotenv').config();
const mysql=require('mysql2/promise');

const pool=mysql.createPool({
  host:process.env.DB_HOST||'127.0.0.1',
  port:Number(process.env.DB_PORT||3306),
  user:process.env.DB_USER||'root',
  password:process.env.DB_PASSWORD||'',
  database:process.env.DB_NAME||'teletabis_salon',
  waitForConnections:true,
  connectionLimit:2,
  queueLimit:0
});

const tables=[
  `CREATE TABLE IF NOT EXISTS inventory (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    nama_barang VARCHAR(160) NOT NULL,
    kategori VARCHAR(40) NOT NULL,
    jenis ENUM('habis_pakai','alat') NOT NULL,
    satuan VARCHAR(30) NOT NULL,
    stok DECIMAL(10,2) UNSIGNED NOT NULL DEFAULT 0,
    stok_minimum DECIMAL(10,2) UNSIGNED NOT NULL DEFAULT 0,
    deleted_at DATETIME NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_inventory_nama_barang (nama_barang),
    KEY idx_inventory_kategori (kategori,deleted_at),
    KEY idx_inventory_stok (stok,stok_minimum),
    CONSTRAINT chk_inventory_kategori CHECK (kategori IN ('Rambut','Kuku','Mata & Alis','Wajah & Badan','Makeup')),
    CONSTRAINT chk_inventory_stok_minimum CHECK (stok_minimum >= 0)
  ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci`,
  `CREATE TABLE IF NOT EXISTS service_materials (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    service_id BIGINT UNSIGNED NOT NULL,
    inventory_id BIGINT UNSIGNED NOT NULL,
    jumlah_pakai DECIMAL(10,2) UNSIGNED NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uq_service_material (service_id,inventory_id),
    KEY idx_service_material_inventory (inventory_id),
    CONSTRAINT fk_service_material_service FOREIGN KEY (service_id) REFERENCES services(id) ON DELETE CASCADE,
    CONSTRAINT fk_service_material_inventory FOREIGN KEY (inventory_id) REFERENCES inventory(id) ON DELETE RESTRICT,
    CONSTRAINT chk_service_material_quantity CHECK (jumlah_pakai > 0)
  ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci`,
  `CREATE TABLE IF NOT EXISTS inventory_logs (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    inventory_id BIGINT UNSIGNED NULL,
    booking_id BIGINT UNSIGNED NULL,
    tipe ENUM('masuk','keluar','koreksi') NOT NULL,
    jumlah DECIMAL(10,2) NOT NULL,
    stok_sebelum DECIMAL(10,2) UNSIGNED NOT NULL,
    stok_sesudah DECIMAL(10,2) UNSIGNED NOT NULL,
    nama_barang VARCHAR(160) NOT NULL,
    keterangan VARCHAR(200) NOT NULL DEFAULT '',
    created_by BIGINT UNSIGNED NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    KEY idx_inventory_logs_inventory (inventory_id,id),
    KEY idx_inventory_logs_booking (booking_id,id),
    CONSTRAINT fk_inventory_logs_inventory FOREIGN KEY (inventory_id) REFERENCES inventory(id) ON DELETE SET NULL,
    CONSTRAINT fk_inventory_logs_booking FOREIGN KEY (booking_id) REFERENCES bookings(id) ON DELETE SET NULL,
    CONSTRAINT fk_inventory_logs_user FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL
  ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci`,
  `CREATE TABLE IF NOT EXISTS booking_inventory_usage (
    booking_id BIGINT UNSIGNED NOT NULL,
    inventory_id BIGINT UNSIGNED NOT NULL,
    nama_barang VARCHAR(160) NOT NULL,
    jumlah_pakai DECIMAL(10,2) UNSIGNED NOT NULL,
    PRIMARY KEY (booking_id,inventory_id),
    CONSTRAINT fk_booking_inventory_usage_booking FOREIGN KEY (booking_id) REFERENCES bookings(id) ON DELETE CASCADE,
    CONSTRAINT fk_booking_inventory_usage_inventory FOREIGN KEY (inventory_id) REFERENCES inventory(id) ON DELETE RESTRICT
  ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci`,
  `CREATE TABLE IF NOT EXISTS service_optional_materials (
    service_id BIGINT UNSIGNED NOT NULL,
    inventory_id BIGINT UNSIGNED NOT NULL,
    jumlah_pakai DECIMAL(10,2) UNSIGNED NOT NULL,
    additional_price INT UNSIGNED NOT NULL,
    PRIMARY KEY (service_id,inventory_id),
    KEY idx_optional_material_inventory (inventory_id),
    CONSTRAINT fk_optional_material_service FOREIGN KEY (service_id) REFERENCES services(id) ON DELETE CASCADE,
    CONSTRAINT fk_optional_material_inventory FOREIGN KEY (inventory_id) REFERENCES inventory(id) ON DELETE RESTRICT,
    CONSTRAINT chk_optional_material_quantity CHECK (jumlah_pakai > 0),
    CONSTRAINT chk_optional_material_price CHECK (additional_price > 0)
  ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci`,
  `CREATE TABLE IF NOT EXISTS booking_optional_materials (
    booking_id BIGINT UNSIGNED NOT NULL,
    inventory_id BIGINT UNSIGNED NOT NULL,
    nama_barang VARCHAR(160) NOT NULL,
    jumlah_pakai DECIMAL(10,2) UNSIGNED NOT NULL,
    additional_price INT UNSIGNED NOT NULL,
    PRIMARY KEY (booking_id,inventory_id),
    CONSTRAINT fk_booking_optional_material_booking FOREIGN KEY (booking_id) REFERENCES bookings(id) ON DELETE CASCADE,
    CONSTRAINT fk_booking_optional_material_inventory FOREIGN KEY (inventory_id) REFERENCES inventory(id) ON DELETE RESTRICT
  ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci`
];

async function main(){
  let connection;
  try{
    connection=await pool.getConnection();
    const[bookings]=await connection.execute(
      "SELECT COUNT(*) AS count FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bookings' AND COLUMN_NAME='stok_dipotong'"
    );
    if(!Number(bookings[0].count)){
      await connection.query('ALTER TABLE bookings ADD COLUMN stok_dipotong TINYINT(1) NOT NULL DEFAULT 0 AFTER status')
    }
    const[statusColumns]=await connection.execute(
      "SELECT COLUMN_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bookings' AND COLUMN_NAME='status'"
    );
    if(!String(statusColumns[0]?.COLUMN_TYPE||'').includes("'ditolak'")){
      await connection.query("ALTER TABLE bookings MODIFY COLUMN status ENUM('menunggu','dikonfirmasi','selesai','batal','ditolak') NOT NULL DEFAULT 'menunggu'")
    }
    const[reasonColumns]=await connection.execute(
      "SELECT COUNT(*) AS count FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='bookings' AND COLUMN_NAME='rejection_reason'"
    );
    if(!Number(reasonColumns[0].count)){
      await connection.query('ALTER TABLE bookings ADD COLUMN rejection_reason VARCHAR(500) NULL AFTER stok_dipotong')
    }
    const [roleColumns]=await connection.execute(
      "SELECT COLUMN_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='users' AND COLUMN_NAME='role'"
    );
    const roleType=String(roleColumns[0]?.COLUMN_TYPE||'');
    if(!roleType.includes("'admin_operasional'")||!roleType.includes("'admin_keamanan'")||roleType.includes("'admin'")){
      await connection.query("ALTER TABLE users MODIFY COLUMN role ENUM('customer','kasir','admin','admin_operasional','admin_keamanan') NOT NULL DEFAULT 'customer'");
      await connection.query("UPDATE users SET role='admin_operasional' WHERE role='admin'");
      await connection.query("ALTER TABLE users MODIFY COLUMN role ENUM('customer','kasir','admin_operasional','admin_keamanan') NOT NULL DEFAULT 'customer'")
    }
    for(const sql of tables)await connection.query(sql);
    await connection.query("ALTER TABLE inventory_logs MODIFY COLUMN tipe ENUM('masuk','keluar','koreksi','dibuat') NOT NULL");
    await connection.execute(
      "INSERT INTO users(name,email,phone_enc,pass_hash,role,pw_changed) SELECT 'Admin Keamanan','keamanan@teletabis.id',NULL,'$2a$10$qSN8Zxrlb7gnjQRaQdtDhe5RNV.Gl7uhET4g04fWbAW7n8uuiaDAy','admin_keamanan',? WHERE NOT EXISTS (SELECT 1 FROM users WHERE role='admin_keamanan')",
      [Date.now()]
    );
    await connection.execute(
      "INSERT INTO pw_history(user_id,hash) SELECT id,pass_hash FROM users WHERE email=? AND role='admin_keamanan' AND NOT EXISTS (SELECT 1 FROM pw_history WHERE user_id=users.id)",
      ['keamanan@teletabis.id']
    );
    console.log('Migrasi stok, bahan opsional, role admin, dan snapshot booking berhasil diterapkan.');
  }finally{
    if(connection)connection.release();
    await pool.end()
  }
}

main().catch(error=>{
  console.error('Migrasi stok gagal:',error.message);
  process.exitCode=1
});
