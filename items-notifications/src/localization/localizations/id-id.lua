localizations['id-id'] = {
    general = {
        translation = {
            authors = {
                { name = 'AI Deepseek', source = 'ai' },
            },
            reviewed = false,
        },
        nameNative = 'Bahasa Indonesia',
        nameEnglish = 'Indonesian',
    },
    addon = {
        name = 'Notifikasi Item',
        author = 'Penulis',
        thanks = 'Terima kasih',
    },
    settings = {
        defaultValue = {
            title = 'Bawaan',
            enabled = 'Aktif',
            disabled = 'Nonaktif',
        },
        general = {
            title = 'Umum',
            language = 'Bahasa',
            reset = {
                title = 'Atur ulang pengaturan',
                confirm = 'Konfirmasi pengaturan ulang',
                tooltip = 'Kembalikan semua pengaturan ke bawaan,\ntermasuk bahasa dan posisi jendela',
            },
            translationInfo = {
                authors = 'Penerjemah',
                reviewed = 'Ditinjau oleh penutur asli',
                yes = 'Ya',
                no = 'Tidak',
                native = 'Penutur asli',
            },
        },
        notificationWindow = {
            title = 'Pengaturan jendela notifikasi',
            tooltip = 'Jendela notifikasi dapat digeser dengan mouse\nPosisinya tersimpan otomatis',
            showBackground = 'Tampilkan latar belakang',
            locked = {
                title = 'Kunci jendela',
                tooltip = 'Jendela tidak dapat digeser dan tidak menghalangi klik di game',
            },
            size = {
                title = 'Ukuran notifikasi',
                tooltip = 'Tinggi baris, ukuran ikon, dan ukuran font',
                presets = {
                    xsmall = 'Sangat kecil',
                    small = 'Kecil',
                    medium = 'Sedang',
                    large = 'Besar',
                    xlarge = 'Sangat besar',
                },
                details = {
                    fontSize = 'Ukuran font',
                    iconSize = 'Ukuran ikon',
                    rowHeight = 'Tinggi baris',
                },
            },
            width = {
                title = 'Lebar jendela',
                tooltip = 'Lebar jendela notifikasi dalam piksel',
            },
            maxRows = {
                title = 'Maksimal notifikasi',
                tooltip = 'Berapa banyak notifikasi yang terlihat sekaligus\nSisanya menunggu dalam antrean, masa hidupnya belum berjalan',
            },
            fadeIn = {
                title = 'Waktu muncul notifikasi (ms)',
                tooltip = 'Durasi munculnya notifikasi secara perlahan\n0 - tanpa animasi',
            },
            fadeOut = {
                title = 'Waktu hilang notifikasi (ms)',
                tooltip = 'Durasi hilangnya notifikasi secara perlahan\n0 - tanpa animasi',
            },
            preview = {
                title = 'Tampilkan contoh',
                tooltip = 'Tampilkan notifikasi uji di jendela notifikasi',
                sampleItem = 'Contoh item',
                clear = 'Hapus notifikasi uji',
            },
        },
        notifications = {
            title = 'Pengaturan notifikasi',
            lifetime = {
                title = 'Masa hidup notifikasi (ms)',
                tooltip = 'Berapa lama notifikasi bertahan di layar\nPenghitung hanya berjalan selama notifikasi terlihat',
            },
            format = {
                title = 'Format notifikasi',
                tooltipAvailableFormats = 'Format yang tersedia',
                tooltipGenerateFormat = 'Buat format\nTotal kombinasi',
            },
            merge = {
                title = 'Gabung',
                tooltip = 'Notifikasi item yang sama digabung menjadi satu\n@combo — jumlah pengulangan',
            },
            mergeResetLifetime = {
                title = 'Atur ulang masa hidup saat digabung',
                tooltip = 'Saat diulang, notifikasi kembali memiliki masa hidup penuh\nContoh: dari 5 detik sudah lewat 2 — kembali menjadi 5',
            },
            soundOnAdd = {
                title = 'Suara saat notifikasi baru',
                tooltip = 'Suara saat notifikasi muncul atau digabung',
            },
            soundOnRemove = {
                title = 'Suara saat notifikasi hilang',
                tooltip = 'Suara saat masa hidup notifikasi berakhir',
            },
        },
    },
    formats = {
        sign = 'Tanda (+/-)',
        count = 'Jumlah item',
        countAll = 'Total jumlah item',
        name = 'Nama item',
        action = 'Aksi (misalnya: Ditambahkan, Dihapus, dll.)',
        id = 'ID item',
        combo = 'Jumlah pengulangan (hanya berfungsi jika pengaturan "Gabung" aktif) (misalnya: Anda menerima item yang sama dua kali, @combo akan bernilai 2)',
    },
    actions = {
        ['ADD'] = 'Ditambahkan',
        ['CONSUMED'] = 'Digunakan',
        ['EXPIRED'] = 'Kedaluwarsa',
        ['DESTROYED'] = 'Dihapus',
        ['CONVERTED'] = 'Diurai',
    },
}
