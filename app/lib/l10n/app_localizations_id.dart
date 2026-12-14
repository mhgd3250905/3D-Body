// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get premiumPreviewBadge => 'FLARE PRO';

  @override
  String get premiumPreviewSubscribe => 'Buka Flare Pro';

  @override
  String get premiumPreviewFooter =>
      'Buka semua akses ke latihan, riwayat, dan rencana kustom.';

  @override
  String get premiumPreviewBenefitStreak => 'Hari berturut-turut';

  @override
  String get premiumPreviewBenefitMilestones => 'Pencapaian';

  @override
  String get premiumPreviewBenefitDuration => 'Durasi latihan';

  @override
  String get premiumPreviewBenefitActions => 'Pilih gerakan';

  @override
  String get premiumPreviewBenefitSets => 'Set fleksibel';

  @override
  String get premiumPreviewBenefitSaves => 'Simpan tanpa batas';

  @override
  String get premiumPreviewBenefitVoice => 'Timer suara';

  @override
  String get premiumPreviewBenefitDemos => 'Demo gerakan';

  @override
  String get premiumPreviewBenefitLogging => 'Catatan otomatis';

  @override
  String get premiumPreviewRecordsTitle => 'Catat setiap latihan';

  @override
  String get premiumPreviewRecordsHighlight => 'setiap';

  @override
  String get premiumPreviewRecordsDescription =>
      'Durasi, hari latihan berturut-turut, dan pencapaian disimpan otomatis agar progres mudah dilihat.';

  @override
  String get premiumPreviewPlanEditorTitle => 'Buat rencana latihan sendiri';

  @override
  String get premiumPreviewPlanEditorHighlight => 'sendiri';

  @override
  String get premiumPreviewPlanEditorDescription =>
      'Pilih gerakan, atur jumlah set, lalu simpan rencana latihanmu sendiri.';

  @override
  String get premiumPreviewTrainingTitle => 'Ikuti latihan, setiap set berarti';

  @override
  String get premiumPreviewTrainingHighlight => 'setiap set';

  @override
  String get premiumPreviewTrainingDescription =>
      'Ikuti panduan waktu lewat suara dan demonstrasi gerakan. Latihan otomatis dicatat saat selesai.';

  @override
  String premiumConditionalTrial(int days) {
    return 'Uji coba gratis $days hari jika memenuhi syarat';
  }

  @override
  String premiumSubscribeAt(String price) {
    return 'Berlangganan seharga $price';
  }

  @override
  String premiumTrialOffer(int days) {
    return 'Uji coba gratis $days hari';
  }

  @override
  String premiumPlanSummary(int count) {
    return '$count rencana untuk setiap fase Flare';
  }

  @override
  String get premiumAngleCount => 'Sudut utama';

  @override
  String get premiumMuscleCount => 'Kelompok otot';

  @override
  String get premiumLevelCount => 'Tingkat kesulitan';

  @override
  String get premiumVoiceTitle => 'Panduan suara dan demo 3D';

  @override
  String get premiumVoiceDescription =>
      'Petunjuk repetisi, pergantian sisi, dan istirahat';

  @override
  String get premiumCustomDescription =>
      'Buat rencana dari latihan andalan Anda';

  @override
  String get premiumPerYear => '/tahun';

  @override
  String get premiumPerMonth => '/bulan';

  @override
  String premiumStoreOffline(String store) {
    return 'Tidak dapat terhubung ke $store. Harga di toko berlaku.';
  }

  @override
  String premiumStoreRetryFailed(String store) {
    return 'Masih tidak dapat terhubung ke $store. Coba lagi nanti.';
  }

  @override
  String premiumTrialRenewal(String price, String store) {
    return 'Setelah uji coba, langganan diperpanjang dengan biaya $price. Batalkan kapan saja di $store.';
  }

  @override
  String premiumPaidRenewal(String price, String store) {
    return 'Langganan diperpanjang dengan biaya $price. Batalkan kapan saja di $store.';
  }

  @override
  String premiumStoreRenewal(String store) {
    return 'Langganan diperpanjang otomatis. Batalkan di $store.';
  }

  @override
  String get premiumTitle => 'Buka Flare Premium';

  @override
  String get premiumSubtitle => 'Buat latihan sesuai keinginanmu';

  @override
  String get premiumAiCoach => 'Mulai rencana latihan apa pun kapan saja';

  @override
  String get premiumAiPlans =>
      'Tiga tingkat rencana menurut sudut dan kelompok otot';

  @override
  String get premiumCustomWorkouts => 'Latihan kustom tanpa batas';

  @override
  String get premiumMonthly => 'Bulanan';

  @override
  String get premiumYearly => 'Tahunan';

  @override
  String premiumMonthlyEstimate(String price) {
    return 'Sekitar $price/bulan';
  }

  @override
  String premiumSavings(int percent) {
    return 'Hemat $percent%';
  }

  @override
  String premiumTrial(int days) {
    return 'Mulai uji coba gratis $days hari';
  }

  @override
  String get premiumSubscribe => 'Berlangganan';

  @override
  String get premiumDisclosure =>
      'Langganan diperpanjang otomatis. Batalkan kapan saja di Google Play. Jika dibatalkan sebelum uji coba berakhir, kamu tidak akan dikenai biaya.';

  @override
  String get premiumRestore => 'Pulihkan pembelian';

  @override
  String get premiumTerms => 'Ketentuan layanan';

  @override
  String get premiumPrivacy => 'Kebijakan privasi';

  @override
  String get premiumStatus => 'Flare Premium';

  @override
  String get premiumActive => 'Keanggotaan aktif';

  @override
  String get premiumInactive => 'Tidak ada keanggotaan aktif';

  @override
  String get premiumManage => 'Kelola langganan';

  @override
  String get premiumUnavailable => 'Toko tidak tersedia. Coba lagi.';

  @override
  String get premiumInviteEntry => 'Masukkan kode undangan';

  @override
  String get premiumInviteRedeem => 'Tukarkan';

  @override
  String premiumInviteActive(String date) {
    return 'Uji coba lewat undangan · Berakhir pada $date';
  }

  @override
  String get premiumInviteFree =>
      'Akses gratis berakhir secara otomatis dan tidak diperpanjang.';

  @override
  String get premiumInviteInvalid => 'Kode undangan ini tidak dapat digunakan.';

  @override
  String get premiumInviteAlreadyUsed =>
      'Kamu sudah menukarkan kode undangan ini.';

  @override
  String get premiumInvitePending =>
      'Undanganmu sedang diproses. Coba lagi dengan kode yang sama sebentar lagi.';

  @override
  String get premiumInviteRateLimited =>
      'Terlalu banyak percobaan. Coba lagi nanti.';

  @override
  String get premiumInviteUnavailable =>
      'Penukaran kode undangan sedang tidak tersedia. Coba lagi nanti.';

  @override
  String get premiumRestoreEmpty => 'Tidak ditemukan langganan aktif.';

  @override
  String premiumQuota(int limit) {
    return 'Kamu sudah memakai semua $limit permintaan AI hari ini. Kembali besok.';
  }

  @override
  String get premiumRateLimit =>
      'Terlalu banyak permintaan. Coba lagi sebentar lagi.';

  @override
  String get premiumAiDisclaimer =>
      'Saran AI hanya untuk referensi dan bukan nasihat medis.';

  @override
  String get actorBodyLabel => 'Karakter Thomas';

  @override
  String get actorBodyOriginal => 'Pelatih kartun';

  @override
  String get actorBodyTraining => 'Manekin latihan';

  @override
  String get actorBodyShadow => 'Bayangan';

  @override
  String get actorBodyChrome => 'Sayap Perak';

  @override
  String get actorBodyStreet => 'Street';

  @override
  String get actorBodyRobot => 'Mecha';

  @override
  String get actorBodyCyber => 'Perak Siber';

  @override
  String get appName => 'Flare Thomas';

  @override
  String get flareStraightLegs => 'Flare (kedua kaki lurus)';

  @override
  String get tagline => 'Pahami gerakan. Latih setiap tahap.';

  @override
  String get watch => 'Gerakan';

  @override
  String get library => 'Latihan';

  @override
  String get path => 'Jalur';

  @override
  String get progress => 'Catatan';

  @override
  String get settings => 'Pengaturan';

  @override
  String get motionBrand => 'Flare · Asisten Thomas';

  @override
  String get more => 'Lainnya';

  @override
  String get timeline => 'Linimasa gerakan';

  @override
  String get phaseLabel => 'Tahap gerakan';

  @override
  String get viewLabel => 'Tampilan';

  @override
  String get switchToMuscles => 'Lihat model otot berdiri';

  @override
  String get switchToMotion => 'Lihat Thomas bergerak';

  @override
  String get fullLoop => 'Siklus penuh · 8 tahap';

  @override
  String get practiceLoop => 'Ulangi tahap ini';

  @override
  String get restoreLoop => 'Pulihkan siklus penuh';

  @override
  String get play => 'Putar';

  @override
  String get pause => 'Jeda';

  @override
  String get resume => 'Lanjutkan';

  @override
  String get resetView => 'Atur ulang tampilan';

  @override
  String get front => 'Depan';

  @override
  String get back => 'Belakang';

  @override
  String get goBack => 'Kembali';

  @override
  String get side => 'Samping';

  @override
  String get homeGoToTraining => 'Ke latihan';

  @override
  String get loadingScene => 'Menyiapkan gerakan 3D…';

  @override
  String get sceneFailed =>
      'Tampilan 3D sedang tidak tersedia. Buka kembali halaman gerakan.';

  @override
  String get retry => 'Coba lagi';

  @override
  String get muscles => 'Otot pada tahap ini';

  @override
  String get primary => 'Peran utama';

  @override
  String get secondary => 'Peran pendukung';

  @override
  String get teachingNote =>
      'Area berwarna menunjukkan lokasi untuk pembelajaran. Warna ini tidak menunjukkan aktivitas EMG, kekuatan otot, atau batas otot yang tepat.';

  @override
  String get deepNote => 'Arsir menunjukkan lokasi otot dalam.';

  @override
  String get deepMotionNote => 'Sorotan menunjukkan lokasi otot dalam.';

  @override
  String get bothSides => 'Kedua sisi';

  @override
  String get leftSide => 'Sisi kiri';

  @override
  String get rightSide => 'Sisi kanan';

  @override
  String get whyHere => 'Peran pada tahap ini';

  @override
  String get relatedDrills => 'Latihan terarah';

  @override
  String get sourceNote => 'Catatan model dan lokasi pembelajaran';

  @override
  String get returnToMotion => 'Kembali ke bingkai yang sama';

  @override
  String get addToday => 'Tambahkan ke latihan hari ini';

  @override
  String get addedToday => 'Ditambahkan ke latihan hari ini';

  @override
  String get tierA => 'A Berat badan';

  @override
  String get tierB => 'B Alat di rumah';

  @override
  String get tierC => 'C Gym';

  @override
  String get all => 'Semua';

  @override
  String get supportSection => 'Tumpuan bahu dan lengan';

  @override
  String get coreSection => 'Koordinasi otot inti';

  @override
  String get legsSection => 'Ayunan pinggul dan kaki';

  @override
  String get searchDrills => 'Cari latihan atau otot';

  @override
  String get libraryCount => '51 latihan · 17 kelompok otot';

  @override
  String get noResults => 'Tidak ada latihan yang cocok. Coba kata kunci lain.';

  @override
  String get illustration => 'Contoh gerakan';

  @override
  String get dose => 'Set dan waktu';

  @override
  String get equipment => 'Peralatan';

  @override
  String get cues => 'Panduan gerakan';

  @override
  String get mistake => 'Kesalahan umum';

  @override
  String get drillWhy => 'Alasan latihan ini';

  @override
  String get safety => 'Keamanan';

  @override
  String get startTimer => 'Mulai latihan';

  @override
  String get today => 'Latihan hari ini';

  @override
  String get todayEmpty =>
      'Tambahkan latihan dari detail otot atau pustaka untuk menyusun sesi hari ini';

  @override
  String get remove => 'Hapus dari latihan hari ini';

  @override
  String get clearMuscleFilter => 'Hapus filter otot';

  @override
  String get countdown => 'Bersiap';

  @override
  String get work => 'Sedang berlatih';

  @override
  String get rest => 'Istirahat antarset';

  @override
  String get switchSide => 'Ganti sisi';

  @override
  String get finished => 'Latihan selesai';

  @override
  String get abandoned => 'Sesi berakhir';

  @override
  String get paused => 'Dijeda';

  @override
  String get start => 'Mulai';

  @override
  String get completeSet => 'Selesaikan set';

  @override
  String get skipRest => 'Akhiri istirahat';

  @override
  String get addRest => '+15 detik istirahat';

  @override
  String get saved => 'Tersimpan di perangkat ini';

  @override
  String get saving => 'Menyimpan…';

  @override
  String get saveFailed =>
      'Penyimpanan belum selesai. Sesi ini masih tersedia; coba lagi.';

  @override
  String get storageReadFailed =>
      'Catatan lokal sedang tidak tersedia. Data asli tetap tersimpan.';

  @override
  String get done => 'Selesai';

  @override
  String get manualMode =>
      'Ikuti petunjuk latihan, lalu tandai setiap set selesai secara manual';

  @override
  String get backgroundPause =>
      'Latihan dijeda saat aplikasi berjalan di latar belakang. Ketuk Lanjutkan saat kembali.';

  @override
  String setsLabel(int current, int total) {
    return 'Set $current dari $total';
  }

  @override
  String countLabel(int count) {
    return '$count repetisi';
  }

  @override
  String secondsLabel(int seconds) {
    return '$seconds dtk';
  }

  @override
  String stageLabel(int stage) {
    return 'Tahap $stage';
  }

  @override
  String get courseDraft =>
      'Draf jalur belajar · 18 pelajaran. Pelajaran dan ambang penilaian mandiri masih perlu ditinjau pelatih; menyelesaikannya tidak otomatis berarti Anda telah menguasai gerakan.';

  @override
  String get locked =>
      'Terbuka setelah pelajaran dan penilaian mandiri tahap sebelumnya selesai';

  @override
  String get current => 'Tahap saat ini';

  @override
  String get passed => 'Selesai';

  @override
  String get lessons => 'Pelajaran';

  @override
  String get gate => 'Penilaian mandiri tahap';

  @override
  String get selfReport => 'Dilaporkan sendiri; bukan penilaian AI';

  @override
  String get confirmGate => 'Saya menyelesaikannya tanpa rasa sakit';

  @override
  String get markLesson => 'Tandai pelajaran sudah dilatih';

  @override
  String get lessonCompleted => 'Latihan dicatat';

  @override
  String get watchPhases => 'Lihat gerakan terkait';

  @override
  String get suggestedDrills => 'Latihan untuk pelajaran ini';

  @override
  String get assessment => 'Penilaian mandiri awal';

  @override
  String get assessmentNote =>
      'Pilih berdasarkan kemampuan nyata Anda yang terakhir. Ini hanya untuk menentukan titik awal. Jika pergelangan tangan terasa tidak nyaman, mulai dari tahap 1. Ini bukan penilaian kemampuan atau medis.';

  @override
  String get wristTest => 'Ekstensi pergelangan tangan';

  @override
  String get compressionTest => 'Angkat kaki lurus';

  @override
  String get supportTest => 'L-sit';

  @override
  String get dipsTest => 'Dip terkontrol';

  @override
  String get hipTest => 'Buka pinggul dalam posisi straddle';

  @override
  String get dipsGrade1 => '0–3 repetisi · Pemula';

  @override
  String get dipsGrade2 => '4–7 repetisi · Dasar';

  @override
  String get dipsGrade3 => '8–12 repetisi · Baik';

  @override
  String get dipsGrade4 => '13 atau lebih · Sangat baik';

  @override
  String get grade1 => 'Belum selesai / terasa tidak nyaman';

  @override
  String get grade2 => 'Dapat melakukan latihan dasar';

  @override
  String get grade3 => 'Stabil, tetapi masih perlu berlatih';

  @override
  String get grade4 => 'Terasa mudah; siap melanjutkan';

  @override
  String get gradeShort1 => 'Belum';

  @override
  String get gradeShort2 => 'Bisa';

  @override
  String get gradeShort3 => 'Stabil';

  @override
  String get gradeShort4 => 'Mudah';

  @override
  String get dipsShort1 => '0–3';

  @override
  String get dipsShort2 => '4–7';

  @override
  String get dipsShort3 => '8–12';

  @override
  String get dipsShort4 => '13+';

  @override
  String get saveAssessment => 'Simpan titik awal penilaian mandiri';

  @override
  String get skipAssessment => 'Mulai dari dasar';

  @override
  String get assessmentSaved => 'Penilaian mandiri tersimpan di perangkat ini';

  @override
  String get welcomeTitle =>
      'Pecah satu putaran penuh menjadi langkah-langkah yang jelas';

  @override
  String get welcomeBody =>
      'Putar model 3D nyata, jeda untuk memilih otot, lalu buka latihan yang sesuai. Gerakan, ilustrasi, dan catatan tersimpan di perangkat ini dan dapat digunakan offline.';

  @override
  String get welcomeStep1 => 'Amati · Gerak lambat dan delapan tahap';

  @override
  String get welcomeStep2 => 'Pahami · Peran otot pada setiap posisi';

  @override
  String get welcomeStep3 => 'Berlatih · Set, timer, dan catatan lokal';

  @override
  String get safetyBody =>
      'Lakukan pemanasan pada pergelangan tangan dan bahu terlebih dahulu. Berlatihlah sesuai kemampuan dan berhenti jika merasa sakit atau pusing. Untuk putaran penuh pertama, pilih tempat yang sesuai dan minta seseorang berpengalaman menemani. Konten ini mengajarkan gerakan, bukan memberikan diagnosis.';

  @override
  String get ackSafety => 'Saya memahami panduan keamanan';

  @override
  String get enterApp => 'Buka gerakan 3D';

  @override
  String get history => 'Catatan';

  @override
  String get historyEmpty =>
      'Selesaikan sesi latihan bertimer agar catatannya muncul di sini';

  @override
  String get sessionCount => 'Sesi latihan';

  @override
  String get activeMinutes => 'Menit latihan';

  @override
  String get lessonCount => 'Pelajaran yang dilatih';

  @override
  String get incomplete => 'Belum selesai';

  @override
  String get painFlag => 'Rasa tidak nyaman dicatat';

  @override
  String get aboutTitle => 'Tentang Flare';

  @override
  String get aboutBody =>
      'Versi pengembangan lokal 1.0.0. Tonton Thomas flare, pelajari peran otot pada setiap tahap, pilih latihan yang sesuai, dan catat latihan Anda. Gerakan, media, dan catatan latihan dapat digunakan offline.';

  @override
  String get privacyTitle => 'Data lokal dan privasi';

  @override
  String get privacyBody =>
      'Pengaturan, rencana Anda, penilaian mandiri, dan catatan latihan hanya disimpan di perangkat ini. Model dan media disertakan dalam aplikasi; tidak ada data yang diunggah ke server. Data pratinjau browser tersimpan di browser tersebut. Ekspor cadangan sebelum memindahkan data atau memasang ulang aplikasi.';

  @override
  String get creditsTitle => 'Sumber model dan media';

  @override
  String get creditsBody =>
      'Snow Rig © Blender Foundation · CC BY 4.0; pakaian, material, dan animasi telah diubah. Human Base Meshes · Blender Studio dan kontributor komunitas · CC0. Three.js · MIT. Area berwarna pada manekin adalah panel pembelajaran dan bukan pengganti mesh anatomi BodyParts3D yang tidak tersedia. Gambar latihan dan merek diberikan oleh pengguna; lisensinya masih perlu diperiksa sebelum dirilis.';

  @override
  String get speedLabel => 'Kecepatan bawaan';

  @override
  String get qualityLabel => 'Kualitas gambar';

  @override
  String get balanced => 'Seimbang';

  @override
  String get battery => 'Hemat baterai';

  @override
  String get high => 'Tinggi';

  @override
  String get exportBackup => 'Salin cadangan lokal';

  @override
  String get backupCopied =>
      'Cadangan telah disalin. Simpan ke berkas pilihan Anda.';

  @override
  String get contentDraftNote =>
      'Latihan merupakan saran pembelajaran. Ilustrasi tidak menggantikan petunjuk tiap latihan.';

  @override
  String get close => 'Tutup';

  @override
  String pausedAt(String time) {
    return 'Dijeda pada $time dtk';
  }

  @override
  String phaseHeading(String source, String name) {
    return '$source · $name';
  }

  @override
  String get primaryShort => 'Utama';

  @override
  String get secondaryShort => 'Pendukung';

  @override
  String get together => 'Bekerja bersama';

  @override
  String get assistMuscles => 'Otot pendukung';

  @override
  String get sceneNone => 'Tanpa alat';

  @override
  String get sceneHome => 'Di rumah';

  @override
  String get sceneGym => 'Gym';

  @override
  String get sceneNoneHint => 'Berat badan saja, di mana saja';

  @override
  String get sceneHomeHint => 'Resistance band, dumbel, dan alat rumah lainnya';

  @override
  String get sceneGymHint => 'Mesin dan beban bebas';

  @override
  String get chooseScene => 'Pilih suasana latihan';

  @override
  String trainGroup(String name) {
    return 'Latih $name';
  }

  @override
  String moreCount(int count) {
    return '+$count';
  }

  @override
  String get deepMotionHint => 'Otot dalam · warna menunjukkan lokasinya';

  @override
  String get deepMusclesHint => 'Otot dalam · arsiran menunjukkan lokasinya';

  @override
  String get noDrillForTier =>
      'Tidak ada latihan untuk otot ini pada tingkat peralatan ini';

  @override
  String get brandEyebrow => 'FLARE';

  @override
  String get welcomeHeadline => 'Thomas flare';

  @override
  String get welcomeLine =>
      'Ikuti gerakannya dan lihat otot yang bekerja pada setiap momen.';

  @override
  String get startApp => 'Mulai';

  @override
  String get welcomeFootPrefix =>
      'Dengan melanjutkan, Anda mengonfirmasi telah membaca';

  @override
  String get safetySheetEyebrow => 'Sebelum berlatih';

  @override
  String get safetySheetTitle => 'Tiga hal penting';

  @override
  String get safetyRule1 =>
      'Lakukan pemanasan pergelangan tangan terlebih dahulu';

  @override
  String get safetyRule1Note =>
      'Gerakkan pergelangan tangan dan tulang belikat sebelum berlatih.';

  @override
  String get safetyRule2 =>
      'Berhenti jika terasa nyeri tajam, mati rasa, atau pusing';

  @override
  String get safetyRule2Note =>
      'Otot terasa bekerja itu wajar; rasa sakit tidak';

  @override
  String get safetyRule3 => 'Ini adalah materi pembelajaran gerakan';

  @override
  String get safetyRule3Note =>
      'Materi ini tidak menggantikan pelatih, dokter, atau rehabilitasi. Minta seseorang menemani saat mencoba putaran penuh pertama.';

  @override
  String get gotIt => 'Mengerti';

  @override
  String get startWithAssessment => 'Mulai dengan penilaian mandiri';

  @override
  String get libraryHint => 'Cari latihan berdasarkan kelompok otot';

  @override
  String moreProgressHint(int count) {
    return '$count hari minggu ini';
  }

  @override
  String get playbackSpeed => 'Kecepatan pemutaran';

  @override
  String phaseMoment(String source) {
    return '$source · otot utama pada momen ini';
  }

  @override
  String othersInvolved(String names) {
    return 'Otot lain yang terlibat · $names';
  }

  @override
  String groupCount(int count) {
    return 'dan $count kelompok';
  }

  @override
  String get allSections => 'Semua bagian';

  @override
  String get search => 'Cari';

  @override
  String get closeSearch => 'Tutup pencarian';

  @override
  String get clearSearch => 'Hapus pencarian';

  @override
  String get spec => 'Dosis';

  @override
  String get moreCuesAndSafety =>
      'Panduan tambahan, kesalahan umum, dan keamanan';

  @override
  String get addTodayShort => 'Tambah hari ini';

  @override
  String get secondsUnit => 'dtk';

  @override
  String get painStopShort => 'Berhenti jika terasa tidak nyaman';

  @override
  String get pathTitle => 'Jalur belajar';

  @override
  String continueLesson(String title) {
    return 'Lanjut · $title';
  }

  @override
  String get allDone => 'Semua selesai';

  @override
  String get confirmStageGates => 'Perlu dikonfirmasi · syarat tahap';

  @override
  String get stageGates => 'Penilaian mandiri tahap · dilaporkan sendiri';

  @override
  String get weekDays => 'Hari latihan minggu ini';

  @override
  String get streak => 'Hari berturut-turut';

  @override
  String get recent => 'Terbaru';

  @override
  String get weekdayLabels => 'Sen,Sel,Rab,Kam,Jum,Sab,Min';

  @override
  String get todayLabel => 'Hari ini';

  @override
  String get completed => 'Selesai';

  @override
  String get playbackGroup => 'Pemutaran';

  @override
  String get otherGroup => 'Lainnya';

  @override
  String get aboutFlare => 'Tentang Flare';

  @override
  String get aboutHint => 'Versi, sumber dan lisensi, data lokal';

  @override
  String get safetyHint => 'Tiga hal sebelum berlatih';

  @override
  String get teachingTitle => 'Catatan pembelajaran';

  @override
  String get licenses => 'Lisensi sumber terbuka';

  @override
  String minutesShort(int count) {
    return '$count mnt';
  }

  @override
  String get lessonPhases => 'Tahap gerakan terkait';

  @override
  String phasesShort(String list) {
    return 'Tahap $list';
  }

  @override
  String get appearanceGroup => 'Tampilan';

  @override
  String get appearanceLabel => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeDark => 'Gelap';

  @override
  String get themeLight => 'Terang';

  @override
  String get sceneLoading => 'Memuat gerakan 3D';

  @override
  String get endSessionTitle => 'Akhiri sesi ini?';

  @override
  String get endSessionBody =>
      'Bagian yang selesai akan disimpan sebagai catatan yang belum tuntas.';

  @override
  String get endSessionConfirm => 'Akhiri dan simpan';

  @override
  String get keepTraining => 'Lanjut berlatih';

  @override
  String get removedFromToday => 'Dihapus dari latihan hari ini';

  @override
  String get undo => 'Urungkan';

  @override
  String get addedTodayToast => 'Ditambahkan ke latihan hari ini';

  @override
  String trainedOn(String day) {
    return 'Berlatih · $day';
  }

  @override
  String notTrainedOn(String day) {
    return 'Tidak berlatih · $day';
  }

  @override
  String get drillDemo => 'Tonton contoh latihan';

  @override
  String get demoReplay => 'Putar ulang';

  @override
  String get demoSeek => 'Posisi pemutaran';

  @override
  String get demoSpeed => 'Kecepatan contoh';

  @override
  String get demoFailed => 'Video sedang tidak tersedia. Coba lagi.';

  @override
  String get demoPaused => 'Latihan dijeda; contoh juga dijeda';

  @override
  String get languageLabel => 'Bahasa';

  @override
  String get languageSystem => 'Ikuti sistem';

  @override
  String get languageTitle => 'Bahasa aplikasi';

  @override
  String get sceneAccessibleTitle => 'Gerakan 3D Thomas flare dari Flare';

  @override
  String weekDayLabel(String day) {
    return 'Hari $day';
  }

  @override
  String get syncEffort => 'Peta otot';

  @override
  String get muscleMap => 'Peta otot';

  @override
  String get phaseMapAccessibility =>
      'Peta otot tampak depan dan belakang yang disinkronkan dengan tahap gerakan';

  @override
  String viewGroup(String group) {
    return 'Lihat $group';
  }

  @override
  String get reviewFirstPhases =>
      'Tinjau sendiri tahap 09–11: apakah tumpuan belakang, perpindahan berat, dan tumpuan samping tersambung dengan lancar?';

  @override
  String get reviewFullLoop =>
      'Tinjau sendiri seluruh siklus: apakah pergantian tangan, pembukaan kaki, dan ritme tersambung dengan lancar?';

  @override
  String get wristFlexion => 'Fleksi pergelangan tangan';

  @override
  String get wristExtension => 'Ekstensi pergelangan tangan';

  @override
  String get plansByAngle => 'Menurut sudut';

  @override
  String get plansByMuscle => 'Menurut kelompok otot';

  @override
  String get anglePlanLabel => 'Rencana sudut';

  @override
  String get musclePlanLabel => 'Rencana otot';

  @override
  String get angleSupportPlanIntro =>
      'Bertumpu pada satu tangan dan buka kaki membentuk V tinggi. Kuatkan tumpuan ini.';

  @override
  String get deltoidsPlanIntro =>
      'Tahan tubuh di atas satu tangan. Otot deltoid bekerja di setiap putaran flare.';

  @override
  String get planTrainingContent => 'Isi latihan';

  @override
  String get planMuscleLinkHint => 'Ketuk otot untuk melihat rencananya';

  @override
  String get planSpecialized => 'Rencana khusus';

  @override
  String planRestSeconds(int seconds) {
    return 'Istirahat $seconds dtk';
  }

  @override
  String get planBodyweightSubstitution => 'Pengganti tanpa alat';

  @override
  String get planBodyweightScene => 'Tanpa alat';

  @override
  String get hubAngle => 'Sudut';

  @override
  String get hubMuscle => 'Otot';

  @override
  String hubMinutesFrom(int count) {
    return 'Mulai $count mnt';
  }

  @override
  String get hubThreeTiers => 'Tiga tingkat';

  @override
  String get hubPrimaryMuscles => 'Otot utama pada fase ini';

  @override
  String get hubSpecializedPlan => 'Rencana khusus';

  @override
  String get hubSupportTab => 'Tumpuan';

  @override
  String get hubCoreTab => 'Inti';

  @override
  String get hubLegsTab => 'Kaki';

  @override
  String get hubStillPlanning => 'Dalam persiapan';

  @override
  String get hubPlanComingSoon => 'Rencana khusus sedang disiapkan';

  @override
  String hubViewNamedPlan(String name) {
    return 'Lihat rencana “$name”';
  }

  @override
  String get hubPhase09Caption =>
      'Bertumpu pada kedua tangan dan angkat kaki terbuka ke depan.';

  @override
  String get hubPhase10Caption =>
      'Alihkan berat badan dari dua tangan ke satu tangan.';

  @override
  String get hubPhase11Caption =>
      'Topang seluruh tubuh menyamping dengan satu tangan. Bahu penopang bekerja paling berat.';

  @override
  String get hubPhase12Caption =>
      'Putar badan menghadap ke depan dan tukar posisi kaki seperti gunting di depan tubuh.';

  @override
  String get hubPhase13Caption =>
      'Letakkan kedua tangan di belakang dan ayunkan kaki terbuka ke belakang.';

  @override
  String get hubPhase14Caption =>
      'Ganti tangan tumpuan dan ayunkan kaki lurus ke belakang.';

  @override
  String get hubPhase15Caption =>
      'Bertumpu pada tangan satunya dan pertahankan V tinggi.';

  @override
  String get hubPhase16Caption =>
      'Putar badan menghadap lantai dan ayunkan kaki ke belakang.';

  @override
  String get planTierBeginner => 'Pemula';

  @override
  String get planTierIntermediate => 'Menengah';

  @override
  String get planTierAdvanced => 'Lanjutan';

  @override
  String get planVariantBeginner => 'Pemula';

  @override
  String get planVariantPro => 'Pro';

  @override
  String get planActiveMuscles => 'Otot yang bekerja';

  @override
  String get planExercises => 'Gerakan';

  @override
  String planDosePerSide(String dose) {
    return '$dose · tiap sisi';
  }

  @override
  String get planTierSummary => 'Pemula · Menengah · Lanjutan';

  @override
  String get plans => 'Rencana';

  @override
  String get plansHint => 'Latihan terarah dan rencana sendiri';

  @override
  String get plansLastSession => 'Sesi terakhir';

  @override
  String get plansContinue => 'Lanjutkan';

  @override
  String get plansToday => 'Hari ini';

  @override
  String get plansYesterday => 'Kemarin';

  @override
  String plansFinishedCount(int completed, int total) {
    return '$completed/$total latihan';
  }

  @override
  String get plansNewCompactHint => 'Gabungkan latihan rutin';

  @override
  String get plansNewEmptyHint =>
      'Kelompokkan latihan yang paling sering dilakukan';

  @override
  String get plansAnglesTitle => 'Sudut flare yang menantang';

  @override
  String get plansAnglesDescription =>
      'Latih kestabilan pada fase tersulit dalam satu putaran.';

  @override
  String get plansMusclesTitle => 'Kelompok otot yang perlu diperkuat';

  @override
  String get plansMusclesDescription =>
      'Bagian tubuh dengan beban terbesar saat flare.';

  @override
  String plansSeeAll(int count) {
    return 'Semua $count';
  }

  @override
  String get plansOneHandSupport => 'Tumpuan satu tangan';

  @override
  String get plansTwoHandSupport => 'Tumpuan dua tangan';

  @override
  String get plansThreeLevels => '3 tingkat';

  @override
  String get plansAiTitle => 'Rencana AI';

  @override
  String get plansAiHint => 'Pilih tempat, durasi, dan kelompok otot.';

  @override
  String get plansAiUnavailable => 'AI tidak tersedia';

  @override
  String get plansReady => 'Set siap pakai';

  @override
  String get plansMine => 'Rencanaku';

  @override
  String get planNew => 'Rencana baru';

  @override
  String get planNewHint =>
      'Gabungkan latihan yang sering kamu ulang dan mulai dengan satu ketuk';

  @override
  String planMeta(int count, int minutes) {
    return '$count latihan · sekitar $minutes mnt';
  }

  @override
  String get planStart => 'Mulai';

  @override
  String get planSaveAsMine => 'Simpan sebagai rencanaku';

  @override
  String get premiumCopyRoutine => 'Salin rencana';

  @override
  String get planSaved => 'Tersimpan di Rencanaku';

  @override
  String get planEdit => 'Edit';

  @override
  String get planDelete => 'Hapus rencana';

  @override
  String get planDeleted => 'Rencana dihapus';

  @override
  String get planNameHint => 'Nama rencana';

  @override
  String get planDefaultName => 'Sesiku';

  @override
  String get planAddDrills => 'Tambah latihan';

  @override
  String get planEmptyDrills => 'Belum ada latihan. Tambahkan beberapa';

  @override
  String get planSave => 'Simpan';

  @override
  String get planAddTo => 'Tambah ke rencana';

  @override
  String planAddedTo(String name) {
    return 'Ditambahkan ke “$name”';
  }

  @override
  String get planNewWith => 'Rencana baru dengan latihan ini';

  @override
  String get planNext => 'Berikutnya';

  @override
  String get planSkip => 'Lewati';

  @override
  String get planAllDone => 'Set selesai';

  @override
  String get pickerSearchHint => 'Cari latihan';

  @override
  String pickerResultsCount(int count) {
    return 'Total $count latihan';
  }

  @override
  String get pickerNoResults => 'Tidak ada latihan yang cocok';

  @override
  String pickerPrimaryMuscles(String muscles) {
    return 'Otot utama: $muscles';
  }

  @override
  String get pickerTitle => 'Pilih latihan';

  @override
  String pickerSelected(int count) {
    return '$count dipilih';
  }

  @override
  String get planReorderHint => 'Seret pegangan untuk mengurutkan';

  @override
  String get planRemoveDrill => 'Hapus dari rencana';

  @override
  String get presetWarmup => 'Pemanasan';

  @override
  String get presetWarmupLine =>
      'Bangunkan pergelangan dan tulang belikat sebelum setiap sesi';

  @override
  String get presetSupport => 'Topangan lengan';

  @override
  String get presetSupportLine => 'Tahan lantai, tetap stabil';

  @override
  String get presetCore => 'Kompresi inti';

  @override
  String get presetCoreLine => 'Angkat pinggul, lipat kaki ke dalam';

  @override
  String get presetLegs => 'Putaran kaki';

  @override
  String get presetLegsLine => 'Buka kaki, putar lebar';

  @override
  String get presetSide => 'Topangan samping';

  @override
  String get presetSideLine =>
      'Plank samping stabil, bahu tak turun saat berganti';

  @override
  String get presetFlare => 'Rantai flare lengkap';

  @override
  String get presetFlareLine =>
      'Semua kelompok otot utama flare dalam satu set';

  @override
  String get planUpNext => 'Selanjutnya';

  @override
  String planDrillCount(int count) {
    return '$count latihan';
  }

  @override
  String get settingsHint => 'Tampilan, pemutaran, kualitas';

  @override
  String get planRunEnded => 'Sesi berakhir';

  @override
  String get trainerSoundOn => 'Aktifkan suara dan bunyi';

  @override
  String get trainerSoundOff => 'Nonaktifkan suara dan bunyi';

  @override
  String get filterAction => 'Filter';

  @override
  String get filterReset => 'Atur ulang';

  @override
  String filterShowCount(int count) {
    return 'Tampilkan $count latihan';
  }

  @override
  String get filterScene => 'Suasana';

  @override
  String get filterSection => 'Bagian';

  @override
  String get pickerAdded => 'Ditambahkan';

  @override
  String get recordsStreakUnit => 'hari berturut-turut';

  @override
  String get recordsSessions => 'Sesi';

  @override
  String get recordsMinutes => 'Menit';

  @override
  String get recordsDays => 'Hari latihan';

  @override
  String get recordsThisWeek => 'Minggu ini';

  @override
  String get recordsHeatmap => '16 minggu terakhir';

  @override
  String get recordsMilestones => 'Pencapaian';

  @override
  String milestoneDays(int count) {
    return '$count hari berturut-turut';
  }

  @override
  String milestoneLeft(int count) {
    return '$count hari lagi';
  }

  @override
  String milestoneEarned(String date) {
    return 'Dicapai $date';
  }

  @override
  String get milestoneLocked => 'Terkunci';

  @override
  String milestoneUnlocked(int count) {
    return 'Pencapaian terbuka: $count hari berturut-turut';
  }

  @override
  String get recordsEmptyTitle => 'Belum ada sesi';

  @override
  String get recordsEmptyAction => 'Coba latihan pertama';

  @override
  String get heatLess => 'Sedikit';

  @override
  String get heatMore => 'Banyak';

  @override
  String pickerAddCount(int count) {
    return 'Tambah $count latihan';
  }

  @override
  String libraryDose(int sets, String amount) {
    return '$sets set × $amount';
  }

  @override
  String get planEquipmentNeeded => 'Siapkan:';

  @override
  String planEquipmentNameForId(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'mat': 'Matras latihan',
      'chair': 'Kursi',
      'band': 'Pita resistansi',
      'dumbbell': 'Dumbel',
      'wall': 'Dinding',
      'cable': 'Mesin kabel',
      'block': 'Balok yoga',
      'pullup_bar': 'Palang pull-up',
      'parallettes': 'Palang paralel rendah',
      'dip_bars': 'Palang dip',
      'slider': 'Cakram geser',
      'rings': 'Cincin senam',
      'landmine': 'Dudukan landmine',
      'swiss_ball': 'Bola latihan',
      'roman_chair': 'Kursi Romawi',
      'kettlebell': 'Kettlebell',
      'reverse_hyper': 'Mesin hiperekstensi terbalik',
      'ghd': 'Bangku glute dan hamstring',
      'hip_abductor_machine': 'Mesin abduksi pinggul',
      'leg_extension_machine': 'Mesin ekstensi kaki',
      'foam_roller': 'Rol busa',
      'towel': 'Handuk',
      'doorframe': 'Kusen pintu',
      'bench': 'Bangku latihan',
      'barbell': 'Barbel',
      'clamp_pad': 'Bantalan kecil',
      'door_anchor': 'Jangkar pintu',
      'ankle_strap': 'Tali pergelangan kaki',
      'countertop': 'Meja dapur yang kokoh',
      'ab_wheel': 'Roda latihan perut',
      'stable_table': 'Meja yang kokoh',
      'sofa_bed_anchor': 'Titik pengait pada sofa atau tempat tidur yang kokoh',
      'stairs': 'Tangga',
      'table': 'Meja atau meja dapur',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get warmupCooldownHeading => 'Sebelum dan sesudah latihan';

  @override
  String get preWorkoutWarmup => 'Pemanasan';

  @override
  String get warmupStretch => 'Peregangan sebelum latihan';

  @override
  String get warmupActivation => 'Aktivasi otot';

  @override
  String get noWarmupDrills => 'Belum ada gerakan pemanasan yang tersedia';

  @override
  String get postWorkoutStretch => 'Setelah latihan';

  @override
  String preWorkoutWarmupPrompt(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return 'Belum pemanasan? Coba $minutesString menit ';
  }

  @override
  String planCirclesInBothDirections(int count) {
    return '$count putaran per arah dan sisi';
  }

  @override
  String get planCircleClockwise => 'Searah jarum jam';

  @override
  String get planCircleCounterclockwise => 'Berlawanan arah jarum jam';

  @override
  String planPeakHold(int seconds) {
    return 'Tahan di atas $seconds dtk';
  }

  @override
  String get continuePostWorkoutStretch =>
      'Lanjutkan rutinitas setelah latihan';

  @override
  String get cooldownPlanCardSubtitle => '3 tingkat · Berat badan';

  @override
  String get cooldownStrengtheningHeading => 'A Penguatan terarah';

  @override
  String get cooldownStretchHeading => 'B Peregangan seluruh tubuh';

  @override
  String get skipCooldownStrengthening =>
      'Lewati penguatan dan langsung ke peregangan';

  @override
  String get cooldownStrengtheningAdvice =>
      'Lakukan 2–3 kali seminggu dengan jeda satu hari. Lewati penguatan jika hari ini sudah melatih tubuh bagian atas atau pergelangan tangan terasa nyeri.';

  @override
  String cooldownStrengtheningRounds(int rounds) {
    return '$rounds putaran';
  }

  @override
  String cooldownStrengtheningRest(int seconds, int roundSeconds) {
    return '$seconds dtk antar latihan · $roundSeconds dtk antar putaran';
  }

  @override
  String cooldownSecondsRange(int min, int max) {
    return '$min–$max dtk';
  }

  @override
  String cooldownRepsRange(int min, int max) {
    return '$min–$max repetisi';
  }

  @override
  String cooldownRepsPerPosition(int reps) {
    return '$reps repetisi per posisi';
  }

  @override
  String cooldownPnfSeconds(int seconds) {
    return '$seconds dtk PNF';
  }

  @override
  String bodyweightPlanMinutes(int minutes) {
    return '$minutes menit · Berat badan';
  }

  @override
  String get temporaryPlanDemo => 'Demo sementara';
}
