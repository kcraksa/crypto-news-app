-- MySQL dump 10.13  Distrib 8.0.42, for Linux (x86_64)
--
-- Host: localhost    Database: crypto_fire_news
-- ------------------------------------------------------
-- Server version	8.0.42-0ubuntu0.24.04.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (15,'0001_01_01_000000_create_users_table',1),(16,'0001_01_01_000001_create_cache_table',1),(17,'0001_01_01_000002_create_jobs_table',1),(18,'2026_01_04_233818_create_news_table',1),(19,'2026_01_04_233945_add_username_to_users_table',1),(20,'2026_01_04_234111_create_personal_access_tokens_table',1),(21,'2026_01_05_170521_create_saved_news_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `news` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `summary` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `author` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `views` int NOT NULL DEFAULT '0',
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (1,'Eric Trump Borong 416 BTC, Total Kepemilikan Tembus 4.783 BTC','Eric Trump, melalui perusahaan investasi aset digitalnya American Bitcoin Corp, resmi mengumumkan akumulasi 416 Bitcoin tambahan senilai sekitar 38 juta dolar AS. Eric Trump selaku Chief Strategy Officer mengonfirmasi aksi korporasi ini sebagai langkah strategis untuk terus mengakumulasi aset digital tersebut sebagai cadangan kas utama mereka.\n\nDengan akumulasi terbaru ini, total kepemilikan American Bitcoin kini genap menjadi 4.783 BTC. Pembelian agresif ini dilakukan dengan harga rata-rata perolehan sekitar 91.300 dolar AS per Bitcoin, menegaskan keyakinan manajemen terhadap potensi kenaikan harga aset kripto terbesar di dunia tersebut di masa depan.','Eric Trump mengumumkan akumulasi 416 Bitcoin tambahan untuk American Bitcoin Corp, meningkatkan total kepemilikan menjadi 4.783 BTC.','/assets/man-holding-coin-big.png','news','Crypto Fire News',1,'2025-12-10 12:55:00','2026-01-06 19:11:02','2026-01-07 01:13:28'),(2,'NEXPACE Siapkan Dana US$50 Juta untuk Perluas Ekosistem Web3','NEXPACE, yang terafiliasi dengan raksasa game global Nexon sekaligus pengembang di balik proyek IP Web3 MapleStory Universe, resmi mengumumkan peluncuran Ecosystem Fund dengan rencana investasi hingga US$50 juta.\n\nLangkah strategis ini dirancang untuk mempercepat pertumbuhan jangka panjang serta memperluas fundamental ekosistem NEXPACE secara keseluruhan. NEXPACE berencana mengalokasikan dana tersebut tidak hanya untuk pengembangan game, tetapi juga ke sektor-sektor penunjang yang krusial. Fokus investasi mencakup infrastruktur keuangan, kecerdasan buatan (AI), aset RWA, dan kreator ekonomi digital.\n\nCEO NEXPACE, Sunyoung Hwang, menegaskan bahwa inisiasi ini bertujuan membangun platform Web3 yang terbuka dan berkelanjutan. Di dalamnya, keuangan digital dan inovasi kreator akan menjadi fondasi ekonomi yang digerakkan sepenuhnya oleh pemain atau pengguna. Untuk mendukung visi tersebut, NEXPACE telah menandatangani perjanjian kerja sama dengan jajaran mitra strategis termasuk Altos Ventures, Chainlink Labs, GSR, dan Hashed Ventures.\n\nSentimen pasar merespons sangat positif terhadap langkah ekspansi ini. Harga token utilitas ekosistem mereka, NXPC, dilaporkan naik hingga 15%. Kenaikan ini mencerminkan optimisme investor terhadap komitmen NEXPACE dalam mewujudkan visi Infinite IP Playground.','NEXPACE mengumumkan Ecosystem Fund senilai US$50 juta untuk ekspansi ekosistem Web3 dan pengembangan berbagai sektor.','/assets/nexus-coin-big.png','altcoins','Crypto Fire News',0,'2025-11-23 16:22:00','2026-01-06 19:11:02','2026-01-06 19:11:02'),(3,'Prediksi Elon Musk: Kerja Jadi Opsional, Uang Tak Lagi Relevan','Elon Musk kembali melontarkan pernyataan berani mengenai dampak jangka panjang kecerdasan buatan (Artificial Intelligence/AI) dan robotika terhadap peradaban umat manusia.\n\nBerbicara dalam panel U.S.-Saudi Investment Forum pada Rabu (19/11), Musk memprediksi bahwa tren teknologi saat ini kelak akan membuat pekerjaan manusia menjadi sekedar \"opsional\".\n\n\"Prediksi saya adalah pekerjaan akan menjadi opsional,\" ujarnya. Ia menganalogikan pekerjaan di masa depan layaknya hobi, olahraga, atau bermain video game. Seseorang mungkin tetap memilih untuk bekerja karena menyukainya seperti orang yang menanam sayuran sendiri di halaman rumah meski bisa membelinya di toko, namun bukan lagi dilakukan karena tuntutan kebutuhan hidup.\n\nLebih jauh, Musk menilai bahwa konsep mata uang (currency) bisa jadi tidak lagi relevan. Dengan asumsi adanya peningkatan berkelanjutan pada AI dan robotika, ia meyakini teknologi ini mampu menghapuskan kemiskinan dan menjamin kesejahteraan semua orang, meskipun batasan fisik dasar seperti energi dan materi akan tetap ada.\n\nDalam visinya, robot humanoid seperti proyek Optimus (Tesla Bot) yang sedang dikembangkan perusahaannya akan menjadi kunci perubahan tersebut. Musk optimis bahwa robot humanoid kelak menjadi produk industri terbesar sepanjang sejarah, melampaui pasar ponsel pintar, karena permintaannya yang bersifat universal.','Elon Musk memprediksi bahwa pekerjaan akan menjadi opsional dan uang tidak akan lagi relevan di masa depan dengan adanya AI dan robotika.','/assets/elon-musk-big.png','ai','Crypto Fire News',0,'2025-11-23 16:22:00','2026-01-06 19:11:02','2026-01-06 19:11:02'),(4,'Hingga Oktober 2025, Penerimaan Pajak Kripto RI Tembus Rp1,76 Triliun','Pemerintah Indonesia melalui Direktorat Jenderal Pajak (DJP) melaporkan bahwa penerimaan pajak dari sektor kripto mencapai Rp1,76 triliun hingga 31 Oktober 2025. Angka ini menunjukkan bahwa kripto tidak lagi berada di pinggiran ekonomi, tetapi sudah menjadi bagian penting dari penerimaan negara.\n\nSejak mulai dipungut pajak kripto pada 2022, kontribusi fiskal dari aset digital terus meningkat. Penerimaan pajak masing-masing tahun: Rp246,45 miliar pada 2022, Rp220,83 miliar pada 2023, kemudian melonjak ke Rp620,4 miliar pada 2024, dan kini mencapai Rp1,76 triliun di 2025. Dana ini berasal dari berbagai jenis pajak: PPh Pasal 22 senilai Rp889,52 miliar dan PPN dalam negeri Rp873,76 miliar.\n\nKenaikan signifikan ini terjadi di tengah perubahan regulasi baru lewat PMK 50/2025 yang mencabut PPN atas transaksi kripto dan menggantinya dengan tarif PPh final 0,21%. Kebijakan ini mulai berlaku sejak 1 Agustus 2025.\n\nPemerintah memandang sektor ekonomi digital, termasuk kripto, sebagai salah satu motor utama penerimaan negeri. Hal ini tercermin dari total penerimaan pajak sektor ekonomi digital yang mencapai Rp43,75 triliun hingga Oktober 2025.','Penerimaan pajak kripto Indonesia mencapai Rp1,76 triliun hingga Oktober 2025, menunjukkan pertumbuhan signifikan di sektor ekonomi digital.','/assets/djp-big.png','news','Crypto Fire News',0,'2025-12-27 07:00:00','2026-01-06 19:11:02','2026-01-06 19:11:02'),(5,'Awalnya Profit 100 Juta Dolar AS, Whale \"ANTI CZ\" Rungkad Sisa 30 Juta Dolar AS','Seorang trader whale dengan julukan \"Anti-CZ\" harus menelan pil pahit. Di tengah market crash yang terjadi pada Kamis (21/11), portofolio miliknya dilaporkan \"rungkad\" alias mengalami kerugian masif yang menggerus sebagian besar akumulasi keuntungannya.\n\nBerdasarkan data on-chain terbaru dari platform analitik Hyperdash, total profit yang dikumpulkan oleh whale ini kini anjlok drastis ke angka 30,4 juta dolar AS. Padahal, hanya sepuluh hari sebelumnya, ia sempat mencatatkan rekor profit mendekati angka 100 juta dolar AS.\n\nArtinya, sekitar 70 juta dolar AS atau lebih dari 1,1 triliun rupiah keuntungannya lenyap dalam waktu singkat. Sosok whale ini sebelumnya melegenda di komunitas Hyperliquid. Ia mendapatkan julukan \"Anti-CZ\" karena keberaniannya melakukan aksi short token ASTER tepat setelah pendiri Binance, Changpeng Zhao (CZ), mengumumkan pembelian token tersebut.','Whale trader \"Anti-CZ\" mengalami kerugian masif dengan profit menyusut dari 100 juta menjadi 30,4 juta dolar AS setelah market crash.','/assets/dolphin-big.png','altcoins','Crypto Fire News',1,'2025-11-22 06:39:00','2026-01-06 19:11:02','2026-01-06 19:27:41'),(6,'Konten Internet dari AI Kini Lebih Banyak Dibanding Buatan Manusia','Sebuah laporan terbaru dari Axios mengungkapkan bahwa jumlah konten internet yang dihasilkan oleh kecerdasan buatan (AI) kini telah melampaui konten yang dibuat oleh manusia. Temuan ini menandai perubahan besar dalam ekosistem digital global, di mana volume teks, gambar, dan video yang diproduksi oleh sistem AI berkembang jauh lebih cepat dibandingkan produksi organik dari pengguna internet.\n\nLaporan tersebut menyebutkan bahwa lonjakan konten berbasis AI dipicu oleh meningkatnya penggunaan model generatif oleh perusahaan teknologi, media, bisnis kecil, dan individu. Mulai dari artikel otomatis, chatbot, hingga gambar dan video sintetis, produksi konten AI meningkat secara eksponensial, terutama setelah banyak platform mengintegrasikan fitur generatif langsung dalam layanan mereka.\n\nFenomena ini juga diperkuat oleh data sebelumnya dari World Economic Forum dan perusahaan analitik digital, yang memperkirakan bahwa lebih dari 60 persen lalu lintas internet pada 2025 dipengaruhi oleh sistem AI, termasuk bot, algoritma optimasi, dan model bahasa besar. Dalam beberapa sektor, seperti pemasaran digital dan media sosial, konten berbasis AI dilaporkan sudah menjadi standar operasional.\n\nMeskipun efisiensi dan skalabilitas AI dinilai membawa manfaat besar, laporan Axios juga menyoroti kekhawatiran meningkatnya \"banjir konten\" yang dapat memengaruhi kualitas informasi, validitas sumber, serta memicu tantangan baru dalam moderasi dan etika digital. Para pakar menilai bahwa peran manusia dalam kurasi dan verifikasi informasi akan semakin penting di tengah dominasi konten sintetis.','Laporan terbaru menunjukkan konten buatan AI kini lebih banyak dari konten manusia di internet, dengan implikasi pada kualitas dan etika digital.','/assets/internet-big.png','ai','Crypto Fire News',0,'2025-11-23 16:22:00','2026-01-06 19:11:02','2026-01-06 19:11:02'),(7,'Saat Whale Akumulasi 934.240 ETH Dalam Tiga Minggu, Ritel Justru Jual 1.041 ETH','Pergerakan ini mendorong harga Ethereum (ETH) naik sekitar 8,5%, kembali menyentuh level $3.400. Lonjakan harga tersebut dianggap sebagai sinyal kuat bahwa permintaan institusional dan pemain besar terus meningkat meski pasar kripto berada dalam fase volatil.\n\nSantiment mencatat bahwa wallet dengan kepemilikan besar (whale dan shark) memiliki pengaruh signifikan terhadap tren harga, terutama ketika akumulasi dilakukan secara serempak. Sebaliknya, aksi jual dari investor ritel terlihat tidak cukup besar untuk menahan momentum kenaikan.\n\nAnalis menilai pola ini menunjukkan kepercayaan jangka panjang terhadap Ethereum, di tengah peningkatan aktivitas staking, perkembangan Layer-2, dan persiapan ekosistem menuju upgrade berikutnya. Jika tren akumulasi berlanjut, tekanan beli diprediksi dapat mendorong harga ETH menuju level resistensi berikutnya.','Whale mengakumulasi 934.240 ETH dalam tiga minggu sementara ritel menjual 1.041 ETH, mendorong harga ETH naik 8,5% ke level $3.400.','/assets/whale-coin-big.png','news','Crypto Fire News',0,'2025-12-10 06:00:00','2026-01-06 19:11:02','2026-01-06 19:11:02'),(8,'Solana Dominasi 56% dari 57 Juta Token yang Diciptakan di Seluruh Blockchain','Lebih dari 57 juta token telah diciptakan secara kolektif di empat blockchain utama—Ethereum, Base, BSC (Binance Smart Chain), dan Solana—dengan Solana memimpin dominasi sebesar 56%, menurut data dari Galaxy Research.\n\nEthereum, meskipun sebagai pelopor, menunjukkan pertumbuhan lebih lambat dengan kontribusi sekitar 10 juta token, sementara Base dan BSC masing-masing berkontribusi signifikan namun tetap tertinggal di belakang Solana.\n\nMenurut sumber dari Data Dune dan Galaxy Research per 12 September 2025, lonjakan ini menandakan pergeseran preferensi pengembang ke blockchain yang lebih efisien, dengan Solana menjadi pusat inovasi token dalam DeFi, NFT, dan aplikasi terdesentralisasi lainnya.','Solana mendominasi dengan 56% dari 57 juta token yang diciptakan di empat blockchain utama, menunjukkan preferensi pengembang yang kuat.','/assets/leaderboard-big.png','altcoins','Crypto Fire News',0,'2025-10-09 03:25:00','2026-01-06 19:11:02','2026-01-06 19:11:02'),(9,'Sistem Pajak Coretax Siap Diintegrasikan dengan AI','Menteri Keuangan Purbaya Yudhi Sadewa memastikan bahwa sistem pajak nasional Coretax akan segera diintegrasikan dengan teknologi kecerdasan buatan (AI). Langkah ini merupakan tindak lanjut dari agenda digitalisasi pengawasan pemerintah, yang sebelumnya juga diterapkan pada Direktorat Jenderal Bea dan Cukai. Integrasi ini diharapkan dapat menyelesaikan berbagai kendala dalam sistem pelaporan pajak serta meningkatkan efektivitas pengawasan terhadap wajib pajak.\n\nDalam Peraturan Menteri Keuangan Nomor 70 Tahun 2025, pemerintah menegaskan bahwa pengawasan kepatuhan pajak dan kepabeanan akan diarahkan melalui penggunaan Big Data, Advanced Analytics, dan AI secara menyeluruh. Penerapan teknologi ini diharapkan dapat mempercepat layanan berbasis risiko serta mendukung sistem pengawasan yang lebih akurat melalui konsep Intelligence-Led Compliance.\n\nSebelumnya, Purbaya mengungkapkan bahwa pihaknya sempat menguji keamanan sistem dan infrastruktur Coretax dengan melibatkan hacker Indonesia. Uji penetrasi tersebut dilakukan untuk memastikan seluruh celah keamanan dapat teridentifikasi, setelah ditemukan bahwa pengujian sebelumnya tidak dilakukan secara maksimal.\n\nSelain Coretax, Purbaya juga menegaskan bahwa Direktorat Jenderal Bea dan Cukai akan memanfaatkan AI untuk memonitor penerimaan negara secara real time. Teknologi ini disiapkan untuk menutup celah praktik curang seperti under invoicing, yaitu upaya importir mencatatkan nilai barang lebih rendah dari harga sebenarnya untuk mengurangi bea masuk dan pajak. Pemerintah berharap integrasi AI dapat menciptakan sistem perpajakan dan kepabeanan yang lebih transparan, efisien, dan tahan manipulasi.','Sistem pajak Coretax Indonesia akan diintegrasikan dengan AI untuk meningkatkan efisiensi dan transparansi pengawasan pajak dan kepabeanan.','/assets/coretax-big.png','ai','Crypto Fire News',0,'2025-11-09 12:36:00','2026-01-06 19:11:02','2026-01-06 19:11:02'),(10,'Anak Menkeu Purbaya Sebut Revisi UU P2SK Bisa Bikin Industri Kripto RI Mati Suri','Putera dari Menteri Keuangan RI Purbaya Yudhi Sadewa, Yudho Sadewa menyatakan kekhawatirannya mengenai revisi Undang-Undang P2SK yang terbaru. Menurut Yudho, jika revisi Undang-Undang P2SK disahkan dalam bentuk sekarang, bukan perlindungan yang datang melainkan kemungkinan besar kehancuran seluruh ekosistem kripto lokal.\n\nMenurut draf revisi, aset kripto bakal masuk ke dalam regulasi sektor keuangan nasional. Artinya, seluruh aktivitas mulai dari transaksi lewat wallet digital sampai trading bakal diawasi secara ketat lewat struktur baru bernama Lembaga Jasa Keuangan Aset Kripto (LJK Aset Kripto) di bawah pengawasan regulator keuangan formal.\n\nYudho memperingatkan bahwa jika semua kripto harus lewat bursa resmi, kelangsungan banyak exchange lokal dan platform Web3 terancam. Menurutnya, model bisnis mereka terancam hilang, termasuk peluang arbitrase, fleksibilitas pasar, bahkan lapangan kerja bagi ribuan orang.\n\nSelain Yudho, para pendukung kripto di Indonesia kini juga meminta agar revisi UU P2SK ditinjau ulang dengan regulasi yang tetap ketat tapi memberi ruang bagi inovasi, persaingan sehat, dan keberlangsungan ekosistem lokal.\n\nSebab, bagi banyak orang di komunitas crypto, kripto bukan cuma soal harga atau spekulasi. Ini soal kebebasan finansial, akses ekonomi digital, dan masa depan teknologi finansial di Indonesia.','Anak Menkeu Purbaya menyatakan kekhawatiran bahwa revisi UU P2SK dapat menghancurkan ekosistem kripto lokal Indonesia.','/assets/man-with-glasses-big.png','news','Crypto Fire News',0,'2025-12-10 05:50:00','2026-01-06 19:11:02','2026-01-06 19:11:02'),(11,'Lewati XRP, Koin BNB Raih Posisi Ketiga Dalam Kapitalisasi Pasar Kripto','Binance Coin (BNB) telah melampaui XRP untuk menduduki peringkat ketiga dalam daftar kapitalisasi pasar kripto global, sebuah pencapaian signifikan di tengah volatilitas pasar. Data dari CoinMarketCap menunjukkan bahwa BNB kini memiliki kapitalisasi pasar sebesar $178,37 miliar dengan harga $1.281,55 per koin, mencatat kenaikan 5,34% dalam 24 jam terakhir.\n\nPosisi ini menggeser XRP, yang memiliki kapitalisasi pasar $178,27 miliar dan harga $2,97 per koin, dengan penurunan kecil sebesar 0,43% dalam periode yang sama. Peringkat teratas tetap didominasi oleh Bitcoin (BTC) dengan kapitalisasi $2,47 triliun dan harga $124.384,33 (naik 0,22%), diikuti oleh Ethereum (ETH) dengan $566,17 miliar dan harga $4.690,60 (naik 2,70%).\n\nLonjakan BNB ini mencerminkan aktivitas luar biasa di ekosistem BNB Chain, yang baru-baru ini mencatat 58 juta alamat aktif bulanan dan memimpin semua blockchain dalam biaya 24 jam, menurut tren yang melaporkan rekor tertinggi di atas $1.290 pada 7 Oktober 2025.\n\nPendiri Binance, Changpeng Zhao, menyoroti ekspansi ekosistem dan pembakaran token sebagai pendorong utama, dengan analis memproyeksikan potensi kenaikan hingga $2.000. Sementara itu, XRP tampaknya kehilangan momentum, sebagian karena sentimen negatif dari pemegangnya. Pencapaian ini menegaskan dominasi BNB sebagai salah satu aset kripto terkuat, menarik perhatian investor global di tengah dinamika pasar yang kompetitif.','BNB melampaui XRP untuk meraih posisi ketiga dalam kapitalisasi pasar kripto global dengan harga mencapai $1.281,55 per koin.','/assets/man-with-glasses2-big.png','altcoins','Crypto Fire News',0,'2025-10-07 03:25:00','2026-01-06 19:11:02','2026-01-06 19:11:02'),(12,'Nvidia Siapkan $2 Miliar Untuk Beli Saham xAI Milik Elon Musk','Nvidia, raksasa teknologi yang dikenal dengan GPU-nya, berencana mengambil saham ekuitas hingga $2 miliar di xAI, perusahaan kecerdasan buatan (AI) milik Elon Musk, menurut laporan Bloomberg. Investasi ini menjadi bagian dari putaran pendanaan $20 miliar xAI, yang mencakup kombinasi ekuitas $7,5 miliar dan utang hingga $12,5 miliar melalui instrumen investasi khusus untuk pembelian prosesor Nvidia.\n\nKemitraan ini menyoroti komitmen bersama untuk mempercepat pengembangan AI generatif, dengan xAI memanfaatkan teknologi GPU Nvidia untuk mendukung proyek-proyek ambisius seperti superkomputer Colossus 2. Nvidia, yang telah mengumpulkan cadangan kas $9 miliar berkat permintaan tinggi untuk unit pemrosesannya sejak debut ChatGPT dua tahun lalu, melihat investasi ini sebagai langkah strategis untuk mengunci permintaan jangka panjang dari perusahaan AI seperti xAI, yang dilaporkan membakar $1 miliar per bulan.\n\nMeskipun Nvidia menolak berkomentar resmi dan xAI belum merespons permintaan klarifikasi, langkah ini dianggap sebagai tonggak dalam ekosistem AI global, memperkuat posisi kedua perusahaan di tengah persaingan teknologi yang ketat.','Nvidia menyiapkan investasi $2 miliar untuk membeli saham xAI milik Elon Musk sebagai bagian dari putaran pendanaan $20 miliar.','/assets/elon-musk2-big.png','ai','Crypto Fire News',0,'2025-10-08 02:51:00','2026-01-06 19:11:02','2026-01-06 19:11:02');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
INSERT INTO `personal_access_tokens` VALUES (1,'App\\Models\\User',2,'auth_token','c0452f9047088771f348aa9d6639d0ebf4aaff36623bd3ccd987e353f3be41b8','[\"*\"]','2026-01-07 01:13:35',NULL,'2026-01-07 01:13:14','2026-01-07 01:13:35');
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `saved_news`
--

DROP TABLE IF EXISTS `saved_news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `saved_news` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `news_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `saved_news_user_id_news_id_unique` (`user_id`,`news_id`),
  KEY `saved_news_news_id_foreign` (`news_id`),
  CONSTRAINT `saved_news_news_id_foreign` FOREIGN KEY (`news_id`) REFERENCES `news` (`id`) ON DELETE CASCADE,
  CONSTRAINT `saved_news_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `saved_news`
--

LOCK TABLES `saved_news` WRITE;
/*!40000 ALTER TABLE `saved_news` DISABLE KEYS */;
INSERT INTO `saved_news` VALUES (1,2,1,'2026-01-07 01:13:30','2026-01-07 01:13:30');
/*!40000 ALTER TABLE `saved_news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('ktS3VQ1e97Y2jbDuNpREU6rGaqyzK8jFjyjTtP3J',NULL,'127.0.0.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0ozMElDMlhleW5mNVBIbHZOaTRNcnN5d3AzOEZjeDF5TkFUOHFkSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1767752732);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_username_unique` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Test User','testuser','test@example.com','2026-01-06 19:11:02','$2y$12$UIpljj8Sj56aueResqdljOo3HLYbZj7lMu.T.TEqBZYCO2SG94B/W','ZjxqPGXiwj','2026-01-06 19:11:02','2026-01-06 19:11:02'),(2,'usertest','usertest','user@example.com',NULL,'$2y$12$YWVuCdN6RI.qDABkyxVVZesQaB979HE4Bb4bgNqxfJnDBSLInzb7O',NULL,'2026-01-07 01:13:14','2026-01-07 01:13:14');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'crypto_fire_news'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-07 20:48:41
