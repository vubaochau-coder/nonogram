// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Pixel Nonogram';

  @override
  String get commonCancel => 'Batal';

  @override
  String get commonRetry => 'Coba lagi';

  @override
  String get commonSave => 'Simpan';

  @override
  String nonogramDashboardContinueLevel(int level) {
    return 'Level $level';
  }

  @override
  String get nonogramDashboardProgressSectionTitle => 'Progres Kamu';

  @override
  String get nonogramDashboardStatCompleted => 'Selesai';

  @override
  String get nonogramGuideIntro =>
      'Nonogram adalah teka-teki logika dengan aturan sederhana dan solusi yang menantang. Tujuannya adalah memunculkan gambar tersembunyi dengan mengisi kotak berdasarkan angka di tepi kisi.';

  @override
  String get nonogramGuideMethodDivisionDesc =>
      'Jika menyambung dua potongan terisi akan membentuk blok yang lebih besar dari angka terbesar, kotak di antaranya pasti kosong. Tandai dengan X untuk memisahkannya.';

  @override
  String get nonogramGuideMethodDivisionTitle => '5. Pemisahan';

  @override
  String get nonogramGuideMethodDoublePositioningDesc =>
      'Kadang sebuah kotak terisi hanya bisa milik satu atau dua angka. Coba tiap kemungkinan: kotak yang tetap kosong di semua kemungkinan diberi X.';

  @override
  String get nonogramGuideMethodDoublePositioningTitle => '6. Posisi ganda';

  @override
  String get nonogramGuideMethodInaccessibilityDesc =>
      'Kotak yang tidak bisa dijangkau blok mana pun pasti kosong. Coba tiap blok di posisi terjauhnya di sekitar kotak terisi; semua yang di luar jangkauan diberi X.';

  @override
  String get nonogramGuideMethodInaccessibilityTitle => '3. Tak terjangkau';

  @override
  String get nonogramGuideMethodNotFitDesc =>
      'Celah di antara tanda X (atau antara X dan tepi) yang lebih pendek dari semua angka yang mungkin masuk ke sana tidak bisa memuat blok: tandai dengan X.';

  @override
  String get nonogramGuideMethodNotFitTitle => '4. Tidak muat';

  @override
  String get nonogramGuideMethodSuperpositionMultiDesc =>
      'Dengan beberapa angka, dorong seluruh kelompok ke kiri (sisakan satu kotak kosong di antara blok), lalu ke kanan. Jika blok yang sama menutupi sebuah kotak di kedua posisi, kotak itu terisi. Cara cepat: jumlahkan angka dan celahnya; sisanya adalah seberapa jauh setiap blok bisa bergeser.';

  @override
  String get nonogramGuideMethodSuperpositionMultiTitle =>
      'Penumpukan (beberapa petunjuk)';

  @override
  String get nonogramGuideMethodSuperpositionSimpleDesc =>
      'Jika sebuah angka lebih dari setengah garisnya, sebagian selalu terisi. Bayangkan bloknya didorong mentok ke kiri, lalu mentok ke kanan: kotak yang tertutup di kedua posisi pasti terisi. Contoh: 7 dalam 10 kotak selalu mengisi 4 kotak tengah.';

  @override
  String get nonogramGuideMethodSuperpositionSimpleTitle =>
      'Penumpukan (satu petunjuk)';

  @override
  String get nonogramGuideMethodWallPushingDesc =>
      'Kotak terisi di dekat tepi membatasi posisi bloknya. Blok tidak bisa melewati tepi, jadi harus memanjang menjauhinya. Contoh: 5 dengan kotak ke-4 terisi: meski didorong ke tepi kiri, blok tetap menutupi kotak ke-5.';

  @override
  String get nonogramGuideMethodWallPushingTitle => '2. Mendorong dari dinding';

  @override
  String get nonogramGuideRuleDesc =>
      'Setiap angka mewakili satu blok kotak terisi yang bersambung di baris atau kolom itu. Jika ada beberapa angka, masing-masing mewakili blok terpisah, dan setiap blok harus dipisahkan dari blok berikutnya oleh minimal satu kotak kosong. Contohnya, 3 1 berarti blok 3 kotak terisi, lalu minimal 1 kotak kosong, lalu blok 1 kotak terisi.';

  @override
  String get nonogramGuideRuleTitle => 'Aturan inti: arti angka-angka';

  @override
  String get nonogramGuideTitle => 'Teknik menyelesaikan Nonogram';

  @override
  String nonogramHistoryCompletedOn(String date) {
    return 'Selesai pada $date';
  }

  @override
  String get nonogramHistoryDetailNotFound => 'Detail level tidak ditemukan.';

  @override
  String get nonogramHistoryEmpty => 'Belum ada level yang selesai.';

  @override
  String nonogramHistoryLevel(int n) {
    return 'Level $n';
  }

  @override
  String get nonogramHistoryTitle => 'Hasil';

  @override
  String get nonogramPlayActionNextLevelFixed => 'Level Berikutnya';

  @override
  String get nonogramPlayActionShowClues => 'Tampilkan petunjuk';

  @override
  String nonogramPlayCompletionMessage(int level) {
    return 'Selamat! Kamu telah menyelesaikan Level $level.';
  }

  @override
  String get nonogramPlayCompletionTitle => 'Teka-teki Selesai!';

  @override
  String nonogramPlayDurationFormat(int minutes, int seconds) {
    return '$minutes mnt $seconds dtk';
  }

  @override
  String nonogramPlayHintLabel(int count) {
    return 'Bantuan ($count)';
  }

  @override
  String get nonogramPlayNoNextLevelToast => 'Belum ada level berikutnya.';

  @override
  String get nonogramPlayPageTitle => 'Nonogram';

  @override
  String get nonogramSettingsTitle => 'Pengaturan';

  @override
  String get nonogramDashboardContinueNext => 'Tantangan berikutnya';

  @override
  String get nonogramDashboardPlay => 'Main';

  @override
  String get nonogramDashboardResumeAction => 'Lanjutkan';

  @override
  String get nonogramDashboardInProgressBadge => 'Sedang dimainkan';

  @override
  String nonogramDashboardDifficulty(String value) {
    return 'Kesulitan $value';
  }

  @override
  String nonogramDashboardSolvedOfTotal(int completed, int total) {
    return '$completed dari $total teka-teki selesai';
  }

  @override
  String get nonogramDashboardStatFastest => 'Tercepat';

  @override
  String get nonogramDashboardStatTotalTime => 'Total waktu';

  @override
  String get nonogramDashboardRecentTitle => 'Baru diselesaikan';

  @override
  String get nonogramDashboardSeeAll => 'Lihat semua';

  @override
  String get nonogramDashboardRecentEmpty =>
      'Selesaikan teka-teki pertamamu untuk memulai koleksi gambarmu.';

  @override
  String get nonogramDashboardAllDoneTitle => 'Semua teka-teki selesai!';

  @override
  String nonogramDashboardAllDoneDesc(int total) {
    return 'Kamu telah menyelesaikan semua $total teka-teki. Teka-teki baru hadir di pembaruan berikutnya.';
  }

  @override
  String nonogramDurationHoursMinutes(int hours, int minutes) {
    return '$hours j $minutes mnt';
  }

  @override
  String nonogramHistoryBestTime(String time) {
    return 'Terbaik $time';
  }

  @override
  String get nonogramPlayActionDashboard => 'Beranda';

  @override
  String get appThemeTitle => 'Tampilan';

  @override
  String get appThemeLight => 'Terang';

  @override
  String get appThemeDark => 'Gelap';

  @override
  String get nonogramPlayModeFill => 'Mode isi';

  @override
  String get nonogramPlayModeMark => 'Mode tanda X';

  @override
  String get nonogramSettingsRestart => 'Ulangi level ini';

  @override
  String get nonogramSettingsRestartConfirmTitle => 'Ulangi level ini?';

  @override
  String get nonogramSettingsRestartConfirmMessage =>
      'Semua kotak yang sudah kamu isi atau tandai akan dihapus. Kotak berbintang (dibuka dengan bantuan atau tongkat ajaib) tetap disimpan.';

  @override
  String get commonClose => 'Tutup';

  @override
  String get nonogramSettingsRestartConfirm => 'Ulangi';

  @override
  String get nonogramTutorialTitle => 'Panduan pemula';

  @override
  String get nonogramTutorialSkip => 'Lewati';

  @override
  String get nonogramTutorialWelcomeTitle =>
      'Selamat datang di Pixel Nonogram!';

  @override
  String get nonogramTutorialWelcome =>
      'Ayo pelajari aturan dasarnya dengan teka-teki kecil 5×5.';

  @override
  String get nonogramTutorialInfoFree => 'Gratis: semua level terbuka.';

  @override
  String get nonogramTutorialInfoAds =>
      'Kamu bisa menonton iklan (opsional) untuk petunjuk dan tongkat sihir tambahan. Kadang ada iklan di antara level.';

  @override
  String get nonogramTutorialInfoPremium =>
      'Pembelian sekali bayar mematikan iklan di antara level dan menambah petunjuk serta tongkat sihir harian setiap kali absen.';

  @override
  String get nonogramTutorialStart => 'Mulai';

  @override
  String get nonogramTutorialSwitchToFill =>
      'Teka-teki diselesaikan dengan mengisi kotak. Ketuk tombol di bawah untuk beralih ke mode isi.';

  @override
  String get nonogramTutorialClueIsCount =>
      'Angka menunjukkan berapa kotak di baris itu yang terisi. Baris ini punya 5, jadi isi semuanya!';

  @override
  String get nonogramTutorialDragNote =>
      'Tips: kamu bisa menggeser jari di sepanjang baris untuk mengisinya sekaligus.';

  @override
  String get nonogramTutorialEdgeCell =>
      'Kotak terakhir sudah terisi. Blok 4 harus mencakupnya, jadi hanya ada satu cara menempatkannya: isi 3 kotak di sebelah kirinya.';

  @override
  String get nonogramTutorialMultipleClues =>
      'Lebih dari satu angka berarti lebih dari satu blok, dengan minimal satu kotak kosong di antaranya. 2 2 hanya muat di 5 kotak ini dengan satu cara.';

  @override
  String get nonogramTutorialClueOrder =>
      'Urutan juga penting: 3 1 berarti blok 3 ada lebih dulu, lalu blok 1.';

  @override
  String get nonogramTutorialColumns =>
      'Kolom juga punya angka, dibaca dari atas ke bawah. Beralihlah ke mode X untuk menandai kotak yang harus tetap kosong.';

  @override
  String get nonogramTutorialMarkEmpty =>
      'Kolom bertanda ✓ sudah lengkap. Tandai kotak kosong yang tersisa di kolom itu dengan X.';

  @override
  String get nonogramTutorialOneCellLeft =>
      'Angka 1 di baris terakhir sekarang hanya punya satu tempat tersisa. Kembali ke mode isi.';

  @override
  String get nonogramTutorialFinish =>
      'Isi kotak terakhir untuk menyelesaikan teka-teki!';

  @override
  String get nonogramTutorialDoneTitle => 'Bagus sekali!';

  @override
  String get nonogramTutorialDone =>
      'Kamu siap! Di teka-teki besar, geser dengan dua jari (atau dari ruang kosong di luar kisi) untuk memindahkan papan; aplikasi akan mengingatkanmu di teka-teki besar pertamamu.';

  @override
  String get nonogramTutorialShowTechniques => 'Lihat teknik penyelesaian';

  @override
  String get nonogramTutorialPlay => 'Mulai bermain';

  @override
  String get nonogramGuideTutorialCardTitle => 'Belajar sambil bermain';

  @override
  String get nonogramGuideTutorialCardDesc =>
      'Pelajari aturan, kontrol, dan teknik penyelesaian utama langkah demi langkah sambil bermain.';

  @override
  String get nonogramGuideRoutineTitle => 'Mulai dari mana';

  @override
  String get nonogramGuideRoutineTip1 =>
      'Mulai dari angka besar. Jika sebuah angka lebih dari setengah garisnya, sebagian sudah pasti terisi (lihat teknik 1 di bawah).';

  @override
  String get nonogramGuideRoutineTip2 =>
      'Selesaikan baris yang mudah dulu: 0 berarti seluruh baris kosong, dan jika jumlah angka ditambah satu celah di antaranya sama dengan panjang baris, hanya ada satu susunan.';

  @override
  String get nonogramGuideRoutineTip3 =>
      'Tandai kotak yang pasti kosong dengan X. Tanda X sama bergunanya dengan kotak terisi.';

  @override
  String get nonogramGuideRoutineTip4 =>
      'Bolak-balik antara baris dan kolom. Setiap kotak yang terpecahkan adalah petunjuk baru bagi garis yang memotongnya.';

  @override
  String get nonogramGuideRoutineTip5 =>
      'Jangan menebak. Saat buntu, cari garis dengan kotak belum diketahui paling sedikit, atau gunakan petunjuk.';

  @override
  String nonogramGuideExample(int number) {
    return 'Contoh $number';
  }

  @override
  String get nonogramGuideExampleSingle => 'Contoh';

  @override
  String get nonogramGuideLegendTitle => 'Cara membaca gambar';

  @override
  String get nonogramGuideLegendFilled => 'Kotak terisi';

  @override
  String get nonogramGuideLegendTrial => 'Mencoba posisi blok';

  @override
  String get nonogramGuideLegendCross => 'Kotak kosong (X)';

  @override
  String get nonogramGuideLegendResult => 'Yang bisa disimpulkan';

  @override
  String get nonogramGuideMethodLineDoneTitle => 'Garis yang sudah lengkap';

  @override
  String get nonogramGuideMethodLineDoneDesc =>
      'Jika semua blok dalam satu garis sudah di tempatnya, semua kotak lainnya kosong: tandai dengan X. Garis dengan angka 0 kosong sejak awal.';

  @override
  String get nonogramPlayInfoHide => 'Sembunyikan info level';

  @override
  String get nonogramPlayWandLabel => 'Tongkat ajaib';

  @override
  String get nonogramPlayUndo => 'Urungkan';

  @override
  String get nonogramPlayDragTip =>
      'Geser jari melewati kotak untuk mengisi beberapa sekaligus.';

  @override
  String get nonogramPlayWandSelectPrompt =>
      'Ketuk petunjuk baris atau kolom yang ingin dibuka';

  @override
  String get nonogramPlayWandRowSolved =>
      'Baris ini sudah benar. Pilih baris atau kolom lain.';

  @override
  String get nonogramPlayWandColSolved =>
      'Kolom ini sudah benar. Pilih baris atau kolom lain.';

  @override
  String get nonogramSettingsControlsGuide => 'Panduan kontrol';

  @override
  String get nonogramCoachSkip => 'Lewati';

  @override
  String get nonogramCoachNext => 'Berikutnya';

  @override
  String get nonogramCoachDone => 'Mengerti';

  @override
  String nonogramCoachStep(int current, int total) {
    return '$current/$total';
  }

  @override
  String get nonogramCoachHintTitle => 'Bantuan';

  @override
  String get nonogramCoachHintBody =>
      'Mengisikan 5 kotak yang benar untukmu (kotak yang seharusnya terisi tapi belum), dipilih acak di seluruh papan. Kotak ini diberi bintang: tidak bisa diubah dan tetap disimpan meskipun kamu mengulang. Kamu punya 3 per teka-teki.';

  @override
  String get nonogramCoachWandTitle => 'Tongkat ajaib';

  @override
  String get nonogramCoachWandBody =>
      'Ketuk tongkat, lalu ketuk petunjuk baris atau kolom mana saja: jawaban untuk seluruh garis itu dibuka dan ditandai bintang, tetap disimpan meskipun kamu mengulang. Kamu punya 1 per teka-teki.';

  @override
  String get nonogramCoachModeTitle => 'Isi atau X';

  @override
  String get nonogramCoachModeBody =>
      'Pilih apa yang dilakukan ketukan: mengisi kotak, atau menandainya dengan X untuk mengingat bahwa kotak itu kosong. Ketuk tombol untuk beralih.';

  @override
  String get nonogramCoachDragTitle => 'Geser untuk mengisi banyak kotak';

  @override
  String get nonogramCoachDragBody =>
      'Letakkan jari di sebuah kotak lalu geser melewati kotak lain: setiap kotak yang dilewati langsung terisi (atau ditandai X di mode X). Mulai dari kotak yang sudah terisi untuk mengosongkan kotak yang dilewati.';

  @override
  String get nonogramCoachLongPressTitle => 'Tekan lama untuk kebalikannya';

  @override
  String get nonogramCoachLongPressBody =>
      'Tekan lama sebuah kotak untuk melakukan kebalikan dari mode saat ini: X saat mengisi, mengisi saat menandai. Getaran singkat berarti sudah selesai dan kamu bisa melepas jari.';

  @override
  String get nonogramCoachRotateTitle => 'Mode lanskap';

  @override
  String get nonogramCoachRotateBody =>
      'Ketuk untuk memutar papan ke samping, cocok untuk teka-teki lebar; tombol pindah ke sisi. Ketuk lagi untuk kembali ke potret.';

  @override
  String get nonogramCoachScrollTitle => 'Menjelajah teka-teki besar';

  @override
  String get nonogramCoachScrollBody =>
      'Teka-teki besar tidak muat di layar: geser dengan dua jari, atau geser dari ruang kosong di luar kisi untuk memindahkan papan. Geser di atas petunjuk untuk melihat angka yang tersembunyi (\"+N\" di sudut menunjukkan jumlahnya).';

  @override
  String get nonogramTutorialRulesDoneTitle => 'Kamu sudah tahu aturannya!';

  @override
  String get nonogramTutorialRulesDone =>
      'Sekarang, ayo latih kontrol dan alat bantu di teka-teki lain: geser untuk mengisi cepat, tekan lama untuk menandai, bantuan, dan tongkat ajaib.';

  @override
  String get nonogramTutorialContinue => 'Lanjutkan';

  @override
  String get nonogramTutorialLater => 'Nanti saja, langsung main';

  @override
  String get nonogramTutorialDragRow =>
      'Tips: geser jarimu melintasi kotak untuk mengisinya sekaligus. Baris paling atas punya 5, jadi geser di sepanjang baris!';

  @override
  String get nonogramTutorialLongPressMark =>
      '1 1 1 pas mengisi 5 kotak ini, jadi kotak ke-2 dan ke-4 harus kosong. Tidak perlu ganti mode: tekan lama masing-masing untuk menandainya dengan X. Getaran singkat berarti sudah selesai.';

  @override
  String get nonogramTutorialUseHint =>
      'Buntu? Ketuk tombol Bantuan dan aplikasi akan mengisi 5 kotak yang benar secara acak. Kamu punya 3 per teka-teki.';

  @override
  String get nonogramTutorialActivateWand =>
      'Bantuan telah mengisi 5 kotak bertanda bintang: kotak itu terkunci dan tetap disimpan meskipun kamu mengulang. Untuk membuka seluruh baris atau kolom pilihanmu, gunakan tongkat ajaib: ketuk tombol tongkat.';

  @override
  String get nonogramTutorialPickWandLine =>
      'Sekarang ketuk petunjuk baris paling bawah untuk membuka baris itu. Kamu punya 1 tongkat per teka-teki.';

  @override
  String get nonogramTutorialFinishTools =>
      'Isi kotak yang tersisa untuk menyelesaikan. Geser ke bawah di sepanjang kolom agar lebih cepat.';

  @override
  String get nonogramTutorialToolsDoneTitle => 'Kontrol sudah dikuasai!';

  @override
  String get nonogramTutorialToolsDone =>
      'Teka-teki sungguhan lebih besar, dan sebagian besar baris tidak bisa langsung diselesaikan sekilas. Berikutnya, pelajari teknik penyelesaian pada teka-teki 8×8.';

  @override
  String get nonogramTutorialOverlapSingle =>
      'Cari angka besar lebih dulu. Blok 6 punya 3 cara masuk ke 8 kotak ini, dan tiap cara berkedip bergantian. Kotak yang menyala di semua cara pasti terisi: isi 4 kotak di bingkai kuning.';

  @override
  String get nonogramTutorialOverlapMulti =>
      'Sama dengan beberapa angka: 3 3 butuh minimal 7 kotak (3 + celah + 3), jadi hanya ada 3 cara. Isi kotak yang menyala di ketiganya.';

  @override
  String get nonogramTutorialFullRow =>
      '8 dalam 8 kotak: seluruh baris terisi. Seret di sepanjang baris.';

  @override
  String get nonogramTutorialZeroRow =>
      '0 berarti baris itu sama sekali tidak punya kotak terisi. Beralih ke mode X.';

  @override
  String get nonogramTutorialMarkZeroRow =>
      'Tandai seluruh baris paling bawah dengan X. Tanda X itu penting: ia menunjukkan pada kolom di mana blok tidak bisa berada.';

  @override
  String get nonogramTutorialOutOfReach =>
      'Sekarang kolomnya. Kolom 2 adalah satu blok 3 yang harus menutupi 2 kotak terisinya, jadi hanya ada 2 cara. Kotak yang tak pernah menyala tidak terjangkau: tandai dengan X, begitu juga di kolom 7.';

  @override
  String get nonogramTutorialBackToFill =>
      'Lihat kolom 3: kolom itu butuh 7. Beralih kembali ke mode isi.';

  @override
  String get nonogramTutorialExactSpace =>
      'Tanda X di bawah menyisakan tepat 7 kotak untuk angka 7, jadi isi semuanya. Kolom 6 juga sama.';

  @override
  String get nonogramTutorialFinishTechniques =>
      'Begitulah caranya: selesaikan yang bisa di baris, lalu di kolom, dan ulangi. Selesaikan jamurnya sendiri!';

  @override
  String get nonogramPlayHintNothingToFill =>
      'Semua kotak yang seharusnya terisi sudah terisi. Periksa apakah ada kotak yang terisi berlebih.';

  @override
  String get settingsSound => 'Suara';

  @override
  String get settingsLicenses => 'Lisensi';

  @override
  String get meMoreGames => 'Game lain dari chauvb.dev';

  @override
  String get licensesTitle => 'Lisensi';

  @override
  String get licensesLevelArtHeading => 'Teka-teki';

  @override
  String get licensesLevelArtIntro =>
      'Teka-teki berasal dari sumber-sumber ini. Kumpulan ikon diperkecil, diubah menjadi hitam putih, dan disunting agar setiap teka-teki bisa diselesaikan; koleksi nonogram digunakan apa adanya.';

  @override
  String get licensesFontHeading => 'Font';

  @override
  String get licensesSoftwareButton => 'Lisensi perangkat lunak sumber terbuka';

  @override
  String licensesBy(String author) {
    return 'Oleh $author';
  }

  @override
  String licensesLevelCount(int count) {
    return '$count teka-teki';
  }

  @override
  String get adRewardNotReady =>
      'Iklan belum siap. Coba lagi dalam beberapa menit.';

  @override
  String get settingsAdPrivacy => 'Privasi iklan';

  @override
  String get ratingTitle => 'Suka Pixel Nonogram?';

  @override
  String get ratingMessage => 'Ketuk bintang untuk menilai game ini.';

  @override
  String get ratingLater => 'Nanti';

  @override
  String get ratingSubmit => 'Kirim';

  @override
  String get ratingThanks =>
      'Terima kasih atas masukanmu! Kami akan terus membuat game ini lebih baik.';

  @override
  String ratingStarLabel(int count) {
    return '$count bintang';
  }

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsLanguageSystem => 'Bahasa perangkat';

  @override
  String get premiumTitle => 'Main tanpa iklan';

  @override
  String get premiumBenefitNoAds => 'Tidak ada lagi iklan di antara level';

  @override
  String get premiumBenefitDaily =>
      '2 petunjuk dan 1 tongkat ajaib setiap hari kamu absen';

  @override
  String premiumBuy(String price) {
    return 'Beli · $price';
  }

  @override
  String get premiumOneTime => 'Pembayaran sekali melalui Google Play';

  @override
  String get premiumActiveTitle => 'Paket bebas iklan aktif';

  @override
  String get premiumActiveDaily =>
      'Absen setiap hari untuk mendapat 2 petunjuk dan 1 tongkat ajaib untuk hari itu.';

  @override
  String get premiumPurchased =>
      'Terima kasih! Iklan di antara level sudah dimatikan.';

  @override
  String get premiumPending =>
      'Pembayaranmu masih tertunda. Paket akan aktif begitu pembayaran selesai.';

  @override
  String get premiumFailed => 'Pembelian gagal. Silakan coba lagi.';

  @override
  String get checkInTitle => 'Absen harian';

  @override
  String get checkInAction => 'Absen';

  @override
  String get checkInCheckedIn => 'Berhasil absen!';

  @override
  String checkInReceived(String rewards) {
    return 'Kamu mendapat $rewards.';
  }

  @override
  String rewardHints(int count) {
    return '$count petunjuk';
  }

  @override
  String rewardWands(int count) {
    return '$count tongkat ajaib';
  }

  @override
  String rewardTodayOnly(String reward) {
    return '$reward (hanya hari ini)';
  }

  @override
  String get navHome => 'Beranda';

  @override
  String get navMe => 'Saya';

  @override
  String get meHelp => 'Bantuan';

  @override
  String get meMore => 'Lainnya';

  @override
  String get checkInTodayButton => 'Absen hari ini';

  @override
  String get checkInGiftToday => 'Hari ini ada hadiah!';

  @override
  String get checkInGiftCollect => 'Ambil';

  @override
  String get checkInGiftDouble => 'Ambil x2';

  @override
  String checkInStreakTitle(int count) {
    return 'Beruntun $count hari';
  }

  @override
  String checkInStreakDays(int count) {
    return '$count hari';
  }

  @override
  String checkInStreakMakeUp(int missed, String days) {
    return 'Ganti $missed hari yang terlewat agar beruntunmu jadi $days';
  }

  @override
  String get checkInStreakKeepGoing =>
      'Absen setiap hari agar beruntunmu terjaga';

  @override
  String get checkInStreakAllDone =>
      'Kamu sudah dapat semua hadiah beruntun bulan ini!';

  @override
  String checkInStreakDaysLeft(int count) {
    return '$count hari lagi untuk hadiah';
  }

  @override
  String get checkInLegendChecked => 'Sudah absen';

  @override
  String get checkInLegendMissed => 'Terlewat';

  @override
  String get checkInLegendFuture => 'Mendatang';

  @override
  String checkInGiftStreak(int count) {
    return 'Hadiah beruntun $count hari';
  }

  @override
  String checkInMakeUpTitle(String date) {
    return 'Ganti tanggal $date?';
  }

  @override
  String get checkInMakeUpBody =>
      'Tonton iklan singkat untuk mengganti hari ini. Beruntunmu akan tersambung lagi.';

  @override
  String get checkInMakeUpWatch => 'Tonton iklan';

  @override
  String checkInMadeUp(String date) {
    return 'Tanggal $date sudah diganti';
  }

  @override
  String dashboardDailyReminder(String rewards, String time) {
    return 'Kamu masih punya $rewards yang akan berakhir dalam $time. Gunakan sekarang agar tidak terbuang.';
  }

  @override
  String get premiumViewBenefits => 'Lihat manfaat';

  @override
  String get premiumBenefitsTitle => 'Manfaat paket';

  @override
  String get premiumBenefitsTagline =>
      'Beli sekali untuk menghilangkan iklan di antara level dan dapatkan hadiah bantuan setiap hari, selamanya di akunmu.';

  @override
  String get premiumBenefitsOneTime => 'sekali bayar';

  @override
  String get premiumWhatYouGet => 'Yang kamu dapatkan';

  @override
  String get premiumPerkNoAdsTitle => 'Tanpa iklan di antara level';

  @override
  String get premiumPerkNoAdsBody =>
      'Tidak ada lagi iklan layar penuh di antara puzzle. Lanjut dari satu level ke level berikutnya tanpa jeda.';

  @override
  String get premiumPerkDailyTitle => 'Hadiah absen harian';

  @override
  String get premiumPerkDailyBody =>
      'Setiap absen memberimu 2 petunjuk tambahan dan 1 tongkat ajaib untuk hari itu, di luar hadiah tonggak biasa.';

  @override
  String get premiumItemsTitle => 'Fungsi alat bantu';

  @override
  String get powerUpHintName => 'Petunjuk';

  @override
  String get powerUpHintTagline => 'Membuka satu sel benar yang kamu pilih';

  @override
  String get powerUpHintDesc =>
      'Ketuk bola lampu, lalu pilih bagian yang kamu ragukan. Aplikasi mengisi satu sel yang benar (terisi atau ditandai kosong) agar kamu bisa lanjut.';

  @override
  String get powerUpWandName => 'Tongkat ajaib';

  @override
  String get powerUpWandTagline => 'Menyelesaikan satu baris atau kolom penuh';

  @override
  String get powerUpWandDesc =>
      'Ketuk tongkat untuk mengaktifkan mode pilih, lalu ketuk angka petunjuk pada sebuah baris atau kolom. Aplikasi membuka seluruh baris atau kolom itu. Lebih kuat daripada petunjuk satu sel.';

  @override
  String get powerUpStatesTitle => 'Ikon menunjukkan jenis penggunaan';

  @override
  String get powerUpStatesLead =>
      'Angka di sudut adalah total sisa penggunaanmu. Penggunaan berbatas waktu membuat ikon menjadi emas dengan jam kecil:';

  @override
  String get powerUpTimeLimited => 'Berbatas waktu';

  @override
  String get powerUpTimeLimitedDesc =>
      'Ikon emas dengan jam. Dari hadiah absen harian paket. Kedaluwarsa di akhir hari.';

  @override
  String get powerUpPermanent => 'Permanen';

  @override
  String get powerUpPermanentDesc =>
      'Ikon biasa dengan lencana biru. Penggunaan tonggak dan awal. Tidak pernah kedaluwarsa.';

  @override
  String get powerUpSpendOrderTitle => 'Penggunaan mana yang dipakai dulu?';

  @override
  String get powerUpSpendOrderHeading =>
      'Penggunaan berbatas waktu dipakai lebih dulu';

  @override
  String get powerUpSpendOrderBody =>
      'Penggunaan harian kedaluwarsa di akhir hari, jadi petunjuk atau tongkat memakai penggunaan harianmu dulu dan baru memakai yang permanen setelah yang harian habis. Tidak ada yang terbuang.';

  @override
  String get powerUpSpendDaily => 'Penggunaan harian';

  @override
  String get powerUpSpendPermanent => 'Penggunaan permanen';

  @override
  String get premiumBenefitsFootnote =>
      'Penggunaan harian tidak dibawa ke hari berikutnya. Hadiah tonggak adalah penggunaan permanen dan terkumpul seperti biasa.';

  @override
  String dashboardDailyReminderBoth(String hints, String wands) {
    return '$hints dan $wands';
  }

  @override
  String get playClockPause => 'Jeda pengatur waktu';

  @override
  String get playClockResume => 'Lanjutkan';

  @override
  String get playClockPausedTitle => 'Dijeda';

  @override
  String get playClockPausedBody =>
      'Papan disembunyikan selama pengatur waktu dijeda. Pengatur waktu juga berhenti sendiri saat kamu keluar dari teka-teki atau menutup aplikasi.';

  @override
  String get settingsShowClock => 'Tampilkan pengatur waktu';

  @override
  String nonogramFinaleTitle(int total) {
    return 'Kamu menyelesaikan semua $total teka-teki!';
  }

  @override
  String get nonogramFinaleSubtitle =>
      'Semua gambar yang tersedia sudah selesai.';

  @override
  String nonogramFinaleCollectionCaption(int total) {
    return 'Koleksimu: $total gambar';
  }

  @override
  String nonogramFinaleTotalTime(String time) {
    return 'Total $time';
  }

  @override
  String nonogramFinaleBestTime(String time) {
    return 'Tercepat $time';
  }

  @override
  String get nonogramFinaleComingSoonTitle => 'Teka-teki baru sedang disiapkan';

  @override
  String get nonogramFinaleComingSoonDesc =>
      'Teka-teki baru akan hadir di pembaruan aplikasi berikutnya. Perbarui aplikasi saat versi baru tersedia untuk lanjut bermain.';

  @override
  String get nonogramFinaleViewCollection => 'Lihat koleksi';

  @override
  String get createTitle => 'Buat';

  @override
  String get createSubtitle => 'Rancang level dan bagikan ke teman';

  @override
  String get createNewLevel => 'Level baru';

  @override
  String get createScanQr => 'Pindai QR';

  @override
  String createTabMine(int count) {
    return 'Milikku ($count)';
  }

  @override
  String createTabReceived(int count) {
    return 'Diterima ($count)';
  }

  @override
  String get createStatusDraft => 'Draf';

  @override
  String get createStatusChecked => 'Sudah dicek';

  @override
  String get createStatusNew => 'Baru';

  @override
  String get createStatusPlaying => 'Sedang dimainkan';

  @override
  String get createStatusSolved => 'Selesai';

  @override
  String get createNoRewardsNote =>
      'Level buatan tidak memberi hadiah dan tidak dihitung dalam progres level.';

  @override
  String get createEmptyMine =>
      'Belum ada level. Ketuk Level baru untuk menggambar.';

  @override
  String get createEmptyReceived =>
      'Belum ada apa-apa. Pindai kode QR teman untuk memainkan levelnya.';

  @override
  String createDeleteTitle(String title) {
    return 'Hapus \"$title\"?';
  }

  @override
  String get createDeleteBody =>
      'Level akan dihapus dari ponsel ini dan tidak bisa dipulihkan.';

  @override
  String get createDeleteAction => 'Hapus';

  @override
  String get createShareAction => 'Bagikan';

  @override
  String get createEditorNewTitle => 'Level baru';

  @override
  String get createShrinkHint =>
      'Level akan menyesuaikan ukuran gambarmu saat disimpan.';

  @override
  String get createHideHint => 'Sembunyikan tips';

  @override
  String get createDraftSaved => 'Draf tersimpan';

  @override
  String get createSaveDraft => 'Simpan draf';

  @override
  String get createToolPen => 'Gambar';

  @override
  String get createClearAll => 'Hapus semua';

  @override
  String get createToolMove => 'Geser';

  @override
  String get createUndo => 'Urungkan';

  @override
  String get createRedo => 'Ulangi';

  @override
  String get createCheckAction => 'Cek';

  @override
  String get createGuideAction => 'Panduan';

  @override
  String get createGuidePenTitle => 'Gambar';

  @override
  String get createGuidePenBody =>
      'Ketuk atau seret untuk mengisi kotak. Mulai seret dari kotak yang terisi untuk menghapus kotak yang dilewati.';

  @override
  String get createGuideMoveTitle => 'Geser';

  @override
  String get createGuideMoveBody =>
      'Pilih ikon tangan, lalu seret dengan satu jari untuk menggeser kanvas. Dua jari selalu bisa menggeser; cubit untuk zoom.';

  @override
  String get createGuideEditTitle => 'Hapus dan urungkan';

  @override
  String get createGuideEditBody =>
      'Penghapus menghapus seluruh gambar sekaligus. Urungkan mengembalikan goresan satu per satu, bahkan setelah hapus semua; Ulangi untuk maju lagi.';

  @override
  String get createGuideNameTitle => 'Nama level';

  @override
  String get createGuideNameBody =>
      'Ketuk nama untuk mengisi atau mengganti nama level dan namamu.';

  @override
  String get createGuideCheckTitle => 'Cek';

  @override
  String get createGuideCheckBody =>
      'Menyelesaikan level dengan logika baris dan kolom. Kotak yang harus ditebak temanmu diberi garis kuning: sematkan beberapa atau ubah gambarnya.';

  @override
  String get createGuideSaveTitle => 'Simpan dan bagikan';

  @override
  String get createGuideSaveBody =>
      'Simpan draf untuk lanjut menggambar nanti. Bagikan akan mengecek, menyimpan, lalu membuat kode QR untuk dipindai teman. Level menyesuaikan gambarmu saat disimpan.';

  @override
  String get createCheckPassed =>
      'Bisa diselesaikan dengan logika. Siap dibagikan!';

  @override
  String get createGuessCheckTitle => 'Di sini teman harus menebak';

  @override
  String get createPinCells => 'Sematkan kotak';

  @override
  String get createChecking => 'Mengecek level';

  @override
  String get createCheckingDetail =>
      'Menyelesaikan dengan logika baris dan kolom';

  @override
  String get createEmptyCanvas => 'Gambar sesuatu dulu.';

  @override
  String createIssueTooSmall(int min) {
    return 'Gambar harus selebar dan setinggi minimal $min kotak.';
  }

  @override
  String createIssueTooLarge(int max) {
    return 'Gambar maksimal $max × $max kotak.';
  }

  @override
  String createGuessCount(int count) {
    return '$count kotak harus ditebak';
  }

  @override
  String get createGuessTitle => 'Belum bisa dibagikan: teman harus menebak';

  @override
  String createGuessBody(int count) {
    return 'Kotak bergaris kuning tidak bisa disimpulkan dari petunjuk baris dan kolom. Sematkan $count kotak untuk pemain lalu lanjut berbagi, atau ubah gambar di bagian itu.';
  }

  @override
  String get createGuessLegend => 'Harus ditebak';

  @override
  String get createPinLegend => 'Akan disematkan';

  @override
  String get createPinAndContinue => 'Sematkan dan lanjut';

  @override
  String get createEditPicture => 'Ubah gambar';

  @override
  String createPinLimit(int max) {
    return 'Maksimal $max kotak tersemat untuk level ini.';
  }

  @override
  String get createCannotPin =>
      'Bahkan dengan kotak tersemat, gambar ini tetap perlu ditebak. Coba buat lebih sederhana.';

  @override
  String get createLeaveTitle => 'Keluar tanpa menyimpan?';

  @override
  String get createLeaveBody => 'Perubahan yang belum disimpan akan hilang.';

  @override
  String get createLeaveAction => 'Keluar';

  @override
  String get createNameTitle => 'Beri nama level';

  @override
  String get createNameDescription =>
      'Teman melihat nama ini saat memindai kode QR.';

  @override
  String get createNameLevel => 'Nama level';

  @override
  String get createNameLevelHint => 'mis. Kucingku';

  @override
  String get createNameRequired => 'Wajib';

  @override
  String get createNameMissing => 'Isi nama untuk menyimpan';

  @override
  String get createNameAuthor => 'Namamu';

  @override
  String get createNameAuthorHint => 'Opsional';

  @override
  String get createNameAuthorNote => 'Diingat untuk lain kali';

  @override
  String get createShareTitle => 'Bagikan level';

  @override
  String get createShareSaved => 'Sudah dicek dan disimpan ke levelmu';

  @override
  String createBy(String name) {
    return 'oleh $name';
  }

  @override
  String get createShareHowTo =>
      'Teman membuka Pixel Nonogram › Buat › Pindai QR untuk bermain. Mereka bisa memindai layar ini atau gambar yang disimpan.';

  @override
  String get createSaveQrImage => 'Simpan gambar QR';

  @override
  String get createQrSaved => 'Gambar QR tersimpan di galeri';

  @override
  String get createQrSaveFailed =>
      'Gagal menyimpan gambar. Periksa akses foto di Pengaturan.';

  @override
  String get createDone => 'Selesai';

  @override
  String get createScanTitle => 'Pindai QR level';

  @override
  String get createScanHint =>
      'Arahkan kamera ke kode QR level. Kode di layar ponsel lain juga bisa.';

  @override
  String get createPickImage => 'Pilih gambar QR dari galeri';

  @override
  String get createFlash => 'Lampu kilat';

  @override
  String get createScanNoCode => 'Tidak ada kode QR di gambar ini.';

  @override
  String get createScanNotLevel => 'Kode QR ini bukan level Pixel Nonogram.';

  @override
  String get createScanUpdate =>
      'Level ini butuh versi aplikasi yang lebih baru.';

  @override
  String get createScanBroken =>
      'Kode ini rusak. Minta temanmu membagikannya lagi.';

  @override
  String get createScanInvalid =>
      'Level ini melanggar aturan dan tidak bisa dimainkan.';

  @override
  String get createScanOwn => 'Itu salah satu levelmu sendiri.';

  @override
  String get createScanNoCamera =>
      'Kamera tidak tersedia. Izinkan akses kamera di Pengaturan, atau pilih gambar QR dari galeri.';

  @override
  String createReceivedFrom(String name) {
    return '$name mengirimimu sebuah level';
  }

  @override
  String get createReceivedAnon => 'Kamu menerima sebuah level';

  @override
  String get createAlreadyReceived => 'Kamu sudah punya level ini.';

  @override
  String get createPlayNow => 'Main sekarang';

  @override
  String get createLater => 'Nanti (tersimpan di Diterima)';

  @override
  String get createLevelGeneric => 'Level buatan';

  @override
  String createLevelBy(String name) {
    return 'Buatan $name';
  }

  @override
  String get createSolvedMessage =>
      'Hebat! Kamu menyelesaikan level buatan ini.';

  @override
  String get createBackToHub => 'Kembali ke Buat';
}
