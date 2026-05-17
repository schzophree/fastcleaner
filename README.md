# 🧹 FastCleaner Windows

Script Batch (.bat) sederhana, ringan, dan *open-source* untuk membersihkan cache, file temporary, dan sampah sistem di Windows secara otomatis. Script ini membantu melegakan ruang penyimpanan (Storage) dan menjaga performa Windows kamu tetap optimal.

## ✨ Fitur

Script ini akan membersihkan 6 area utama pada sistem Windows:
1. **User Temp** (`%temp%`) - Menghapus file sementara dari aplikasi yang digunakan user.
2. **System Temp** (`Windows\Temp`) - Menghapus file sementara bawaan sistem Windows.
3. **Prefetch** - Membersihkan sisa *cache* program lama untuk menyegarkan memori.
4. **Windows Update Cache** (`SoftwareDistribution\Download`) - Menghapus file sisa *download* Windows Update yang sering memakan banyak memori.
5. **Recycle Bin** - Mengosongkan tempat sampah secara otomatis.
6. **DNS Cache** (`ipconfig /flushdns`) - Menyegarkan koneksi internet/jaringan.

![Screenshot](screenshot.png)

> ⭐ **Fitur Tambahan:** Script ini dilengkapi dengan **Auto-Admin Privilege Escalation**. Jika pengguna hanya melakukan *double-click*, script akan otomatis meminta izin Administrator agar pembersihan folder sistem dapat berjalan tanpa pesan *Access Denied*.

## 🚀 Cara Penggunaan

1. Download file `FastCleaner.bat` dari repositori ini.
2. **Double-click** file `FastCleaner.bat`.
3. Akan muncul pop-up *User Account Control (UAC)* Windows, klik **Yes** untuk memberikan izin Administrator.
4. Jendela CMD berwarna hijau akan terbuka dan proses pembersihan akan berjalan otomatis.
5. Selesai! Ruang penyimpanan kamu sekarang lebih lega.

## ⚠️ Disclaimer

Script ini memodifikasi dan menghapus file *temporary* di dalam folder sistem Windows. Walaupun file yang dihapus pada dasarnya aman untuk dibersihkan, **gunakan script ini dengan risiko ditanggung sendiri (Do it at your own risk)**. Penulis tidak bertanggung jawab atas hilangnya data penting atau kerusakan sistem.

## 📄 Lisensi

Proyek ini menggunakan [MIT License](LICENSE) - Bebas untuk digunakan, dimodifikasi, dan didistribusikan ulang.
