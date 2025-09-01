# Migrasi WSL Distro ke Drive D

## Struktur Folder
```
D:\WSL\
 ├── Ubuntu-24.04\
 │    ├── ubuntu24.tar
 │    ├── ext4.vhdx
 │    └── Temp\
 └── Ubuntu-22.04\
      ├── ubuntu22.tar
      ├── ext4.vhdx
      └── Temp\
```

## Langkah Otomatis
1. Jalankan `Migrate-WSL.ps1` dengan **PowerShell (Administrator)**.
2. Skrip akan:
   - Mengekspor distro `Ubuntu-24.04` dan `Ubuntu-22.04`
   - Menghapus distro lama dari C:
   - Mengimpor ulang ke `D:\WSL\`
   - Membuat folder `Temp` di masing-masing distro
3. Setelah selesai, kedua distro sudah ada di drive D.

## Set Default User
Setelah import, distro default login sebagai root.  
Untuk ubah ke user normal:

### Cari UID User
Masuk ke WSL sebagai root:
```bash
cat /etc/passwd | grep <username>
```
Contoh output:
```
cxzer0:x:1000:1000:cxzer0,,,:/home/cxzer0:/bin/bash
```
→ UID user = `1000`.

### Edit Registry
1. Buka `regedit`
2. Pergi ke:
   ```
   HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Lxss
   ```
3. Cari subkey dengan `DistributionName` = `Ubuntu-22.04` atau `Ubuntu-24.04`
4. Tambah/ubah `DefaultUid` menjadi `1000` (decimal)

### Restart WSL
Sekarang login default sebagai user normal.

## Custom Temp Folder
Tambahkan di `~/.bashrc` dalam masing-masing distro:
```bash
export TMPDIR="/mnt/d/WSL/Ubuntu-24.04/Temp"
export TEMP="$TMPDIR"
export TMP="$TMPDIR"
```
Ulangi untuk `Ubuntu-22.04` dengan path sesuai.
