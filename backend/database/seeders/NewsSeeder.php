<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class NewsSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        \App\Models\News::create([
            'title' => 'Eric Trump Borong 416 BTC, Total Kepemilikan Tembus 4.783 BTC',
            'content' => 'Eric Trump, melalui perusahaan investasi aset digitalnya American Bitcoin Corp, resmi mengumumkan akumulasi 416 Bitcoin tambahan senilai sekitar 38 juta dolar AS. Eric Trump selaku Chief Strategy Officer mengonfirmasi aksi korporasi ini sebagai langkah strategis untuk terus mengakumulasi aset digital tersebut sebagai cadangan kas utama mereka.

Dengan akumulasi terbaru ini, total kepemilikan American Bitcoin kini genap menjadi 4.783 BTC. Pembelian agresif ini dilakukan dengan harga rata-rata perolehan sekitar 91.300 dolar AS per Bitcoin, menegaskan keyakinan manajemen terhadap potensi kenaikan harga aset kripto terbesar di dunia tersebut di masa depan.',
            'summary' => 'Eric Trump mengumumkan akumulasi 416 Bitcoin tambahan untuk American Bitcoin Corp, meningkatkan total kepemilikan menjadi 4.783 BTC.',
            'category' => 'news',
            'author' => 'Crypto Fire News',
            'image' => '/assets/man-holding-coin-big',
            'views' => 0,
            'published_at' => '2025-12-10 19:55:00',
        ]);

        \App\Models\News::create([
            'title' => 'NEXPACE Siapkan Dana US$50 Juta untuk Perluas Ekosistem Web3',
            'content' => 'NEXPACE, yang terafiliasi dengan raksasa game global Nexon sekaligus pengembang di balik proyek IP Web3 MapleStory Universe, resmi mengumumkan peluncuran Ecosystem Fund dengan rencana investasi hingga US$50 juta.

Langkah strategis ini dirancang untuk mempercepat pertumbuhan jangka panjang serta memperluas fundamental ekosistem NEXPACE secara keseluruhan. NEXPACE berencana mengalokasikan dana tersebut tidak hanya untuk pengembangan game, tetapi juga ke sektor-sektor penunjang yang krusial. Fokus investasi mencakup infrastruktur keuangan, kecerdasan buatan (AI), aset RWA, dan kreator ekonomi digital.

CEO NEXPACE, Sunyoung Hwang, menegaskan bahwa inisiasi ini bertujuan membangun platform Web3 yang terbuka dan berkelanjutan. Di dalamnya, keuangan digital dan inovasi kreator akan menjadi fondasi ekonomi yang digerakkan sepenuhnya oleh pemain atau pengguna. Untuk mendukung visi tersebut, NEXPACE telah menandatangani perjanjian kerja sama dengan jajaran mitra strategis termasuk Altos Ventures, Chainlink Labs, GSR, dan Hashed Ventures.

Sentimen pasar merespons sangat positif terhadap langkah ekspansi ini. Harga token utilitas ekosistem mereka, NXPC, dilaporkan naik hingga 15%. Kenaikan ini mencerminkan optimisme investor terhadap komitmen NEXPACE dalam mewujudkan visi Infinite IP Playground.',
            'summary' => 'NEXPACE mengumumkan Ecosystem Fund senilai US$50 juta untuk ekspansi ekosistem Web3 dan pengembangan berbagai sektor.',
            'category' => 'altcoins',
            'author' => 'Crypto Fire News',
            'image' => '/assets/nexus-coin-big',
            'views' => 0,
            'published_at' => '2025-11-23 23:22:00',
        ]);

        \App\Models\News::create([
            'title' => 'Prediksi Elon Musk: Kerja Jadi Opsional, Uang Tak Lagi Relevan',
            'content' => 'Elon Musk kembali melontarkan pernyataan berani mengenai dampak jangka panjang kecerdasan buatan (Artificial Intelligence/AI) dan robotika terhadap peradaban umat manusia.

Berbicara dalam panel U.S.-Saudi Investment Forum pada Rabu (19/11), Musk memprediksi bahwa tren teknologi saat ini kelak akan membuat pekerjaan manusia menjadi sekedar "opsional".

"Prediksi saya adalah pekerjaan akan menjadi opsional," ujarnya. Ia menganalogikan pekerjaan di masa depan layaknya hobi, olahraga, atau bermain video game. Seseorang mungkin tetap memilih untuk bekerja karena menyukainya seperti orang yang menanam sayuran sendiri di halaman rumah meski bisa membelinya di toko, namun bukan lagi dilakukan karena tuntutan kebutuhan hidup.

Lebih jauh, Musk menilai bahwa konsep mata uang (currency) bisa jadi tidak lagi relevan. Dengan asumsi adanya peningkatan berkelanjutan pada AI dan robotika, ia meyakini teknologi ini mampu menghapuskan kemiskinan dan menjamin kesejahteraan semua orang, meskipun batasan fisik dasar seperti energi dan materi akan tetap ada.

Dalam visinya, robot humanoid seperti proyek Optimus (Tesla Bot) yang sedang dikembangkan perusahaannya akan menjadi kunci perubahan tersebut. Musk optimis bahwa robot humanoid kelak menjadi produk industri terbesar sepanjang sejarah, melampaui pasar ponsel pintar, karena permintaannya yang bersifat universal.',
            'summary' => 'Elon Musk memprediksi bahwa pekerjaan akan menjadi opsional dan uang tidak akan lagi relevan di masa depan dengan adanya AI dan robotika.',
            'category' => 'ai',
            'author' => 'Crypto Fire News',
            'image' => '/assets/elon-musk-big',
            'views' => 0,
            'published_at' => '2025-11-23 23:22:00',
        ]);

        \App\Models\News::create([
            'title' => 'Hingga Oktober 2025, Penerimaan Pajak Kripto RI Tembus Rp1,76 Triliun',
            'content' => 'Pemerintah Indonesia melalui Direktorat Jenderal Pajak (DJP) melaporkan bahwa penerimaan pajak dari sektor kripto mencapai Rp1,76 triliun hingga 31 Oktober 2025. Angka ini menunjukkan bahwa kripto tidak lagi berada di pinggiran ekonomi, tetapi sudah menjadi bagian penting dari penerimaan negara.

Sejak mulai dipungut pajak kripto pada 2022, kontribusi fiskal dari aset digital terus meningkat. Penerimaan pajak masing-masing tahun: Rp246,45 miliar pada 2022, Rp220,83 miliar pada 2023, kemudian melonjak ke Rp620,4 miliar pada 2024, dan kini mencapai Rp1,76 triliun di 2025. Dana ini berasal dari berbagai jenis pajak: PPh Pasal 22 senilai Rp889,52 miliar dan PPN dalam negeri Rp873,76 miliar.

Kenaikan signifikan ini terjadi di tengah perubahan regulasi baru lewat PMK 50/2025 yang mencabut PPN atas transaksi kripto dan menggantinya dengan tarif PPh final 0,21%. Kebijakan ini mulai berlaku sejak 1 Agustus 2025.

Pemerintah memandang sektor ekonomi digital, termasuk kripto, sebagai salah satu motor utama penerimaan negeri. Hal ini tercermin dari total penerimaan pajak sektor ekonomi digital yang mencapai Rp43,75 triliun hingga Oktober 2025.',
            'summary' => 'Penerimaan pajak kripto Indonesia mencapai Rp1,76 triliun hingga Oktober 2025, menunjukkan pertumbuhan signifikan di sektor ekonomi digital.',
            'category' => 'news',
            'author' => 'Crypto Fire News',
            'image' => '/assets/djp-big',
            'views' => 0,
            'published_at' => '2025-12-27 14:00:00',
        ]);

        \App\Models\News::create([
            'title' => 'Awalnya Profit 100 Juta Dolar AS, Whale "ANTI CZ" Rungkad Sisa 30 Juta Dolar AS',
            'content' => 'Seorang trader whale dengan julukan "Anti-CZ" harus menelan pil pahit. Di tengah market crash yang terjadi pada Kamis (21/11), portofolio miliknya dilaporkan "rungkad" alias mengalami kerugian masif yang menggerus sebagian besar akumulasi keuntungannya.

Berdasarkan data on-chain terbaru dari platform analitik Hyperdash, total profit yang dikumpulkan oleh whale ini kini anjlok drastis ke angka 30,4 juta dolar AS. Padahal, hanya sepuluh hari sebelumnya, ia sempat mencatatkan rekor profit mendekati angka 100 juta dolar AS.

Artinya, sekitar 70 juta dolar AS atau lebih dari 1,1 triliun rupiah keuntungannya lenyap dalam waktu singkat. Sosok whale ini sebelumnya melegenda di komunitas Hyperliquid. Ia mendapatkan julukan "Anti-CZ" karena keberaniannya melakukan aksi short token ASTER tepat setelah pendiri Binance, Changpeng Zhao (CZ), mengumumkan pembelian token tersebut.',
            'summary' => 'Whale trader "Anti-CZ" mengalami kerugian masif dengan profit menyusut dari 100 juta menjadi 30,4 juta dolar AS setelah market crash.',
            'category' => 'altcoins',
            'author' => 'Crypto Fire News',
            'image' => '/assets/dolphin-big',
            'views' => 0,
            'published_at' => '2025-11-22 13:39:00',
        ]);

        \App\Models\News::create([
            'title' => 'Konten Internet dari AI Kini Lebih Banyak Dibanding Buatan Manusia',
            'content' => 'Sebuah laporan terbaru dari Axios mengungkapkan bahwa jumlah konten internet yang dihasilkan oleh kecerdasan buatan (AI) kini telah melampaui konten yang dibuat oleh manusia. Temuan ini menandai perubahan besar dalam ekosistem digital global, di mana volume teks, gambar, dan video yang diproduksi oleh sistem AI berkembang jauh lebih cepat dibandingkan produksi organik dari pengguna internet.

Laporan tersebut menyebutkan bahwa lonjakan konten berbasis AI dipicu oleh meningkatnya penggunaan model generatif oleh perusahaan teknologi, media, bisnis kecil, dan individu. Mulai dari artikel otomatis, chatbot, hingga gambar dan video sintetis, produksi konten AI meningkat secara eksponensial, terutama setelah banyak platform mengintegrasikan fitur generatif langsung dalam layanan mereka.

Fenomena ini juga diperkuat oleh data sebelumnya dari World Economic Forum dan perusahaan analitik digital, yang memperkirakan bahwa lebih dari 60 persen lalu lintas internet pada 2025 dipengaruhi oleh sistem AI, termasuk bot, algoritma optimasi, dan model bahasa besar. Dalam beberapa sektor, seperti pemasaran digital dan media sosial, konten berbasis AI dilaporkan sudah menjadi standar operasional.

Meskipun efisiensi dan skalabilitas AI dinilai membawa manfaat besar, laporan Axios juga menyoroti kekhawatiran meningkatnya "banjir konten" yang dapat memengaruhi kualitas informasi, validitas sumber, serta memicu tantangan baru dalam moderasi dan etika digital. Para pakar menilai bahwa peran manusia dalam kurasi dan verifikasi informasi akan semakin penting di tengah dominasi konten sintetis.',
            'summary' => 'Laporan terbaru menunjukkan konten buatan AI kini lebih banyak dari konten manusia di internet, dengan implikasi pada kualitas dan etika digital.',
            'category' => 'ai',
            'author' => 'Crypto Fire News',
            'image' => '/assets/internet-big',
            'views' => 0,
            'published_at' => '2025-11-23 23:22:00',
        ]);

        \App\Models\News::create([
            'title' => 'Saat Whale Akumulasi 934.240 ETH Dalam Tiga Minggu, Ritel Justru Jual 1.041 ETH',
            'content' => 'Pergerakan ini mendorong harga Ethereum (ETH) naik sekitar 8,5%, kembali menyentuh level $3.400. Lonjakan harga tersebut dianggap sebagai sinyal kuat bahwa permintaan institusional dan pemain besar terus meningkat meski pasar kripto berada dalam fase volatil.

Santiment mencatat bahwa wallet dengan kepemilikan besar (whale dan shark) memiliki pengaruh signifikan terhadap tren harga, terutama ketika akumulasi dilakukan secara serempak. Sebaliknya, aksi jual dari investor ritel terlihat tidak cukup besar untuk menahan momentum kenaikan.

Analis menilai pola ini menunjukkan kepercayaan jangka panjang terhadap Ethereum, di tengah peningkatan aktivitas staking, perkembangan Layer-2, dan persiapan ekosistem menuju upgrade berikutnya. Jika tren akumulasi berlanjut, tekanan beli diprediksi dapat mendorong harga ETH menuju level resistensi berikutnya.',
            'summary' => 'Whale mengakumulasi 934.240 ETH dalam tiga minggu sementara ritel menjual 1.041 ETH, mendorong harga ETH naik 8,5% ke level $3.400.',
            'category' => 'news',
            'author' => 'Crypto Fire News',
            'image' => '/assets/whale-coin-big',
            'views' => 0,
            'published_at' => '2025-12-10 13:00:00',
        ]);

        \App\Models\News::create([
            'title' => 'Solana Dominasi 56% dari 57 Juta Token yang Diciptakan di Seluruh Blockchain',
            'content' => 'Lebih dari 57 juta token telah diciptakan secara kolektif di empat blockchain utama—Ethereum, Base, BSC (Binance Smart Chain), dan Solana—dengan Solana memimpin dominasi sebesar 56%, menurut data dari Galaxy Research.

Ethereum, meskipun sebagai pelopor, menunjukkan pertumbuhan lebih lambat dengan kontribusi sekitar 10 juta token, sementara Base dan BSC masing-masing berkontribusi signifikan namun tetap tertinggal di belakang Solana.

Menurut sumber dari Data Dune dan Galaxy Research per 12 September 2025, lonjakan ini menandakan pergeseran preferensi pengembang ke blockchain yang lebih efisien, dengan Solana menjadi pusat inovasi token dalam DeFi, NFT, dan aplikasi terdesentralisasi lainnya.',
            'summary' => 'Solana mendominasi dengan 56% dari 57 juta token yang diciptakan di empat blockchain utama, menunjukkan preferensi pengembang yang kuat.',
            'category' => 'altcoins',
            'author' => 'Crypto Fire News',
            'image' => '/assets/leaderboard-big',
            'views' => 0,
            'published_at' => '2025-10-09 10:25:00',
        ]);

        \App\Models\News::create([
            'title' => 'Sistem Pajak Coretax Siap Diintegrasikan dengan AI',
            'content' => 'Menteri Keuangan Purbaya Yudhi Sadewa memastikan bahwa sistem pajak nasional Coretax akan segera diintegrasikan dengan teknologi kecerdasan buatan (AI). Langkah ini merupakan tindak lanjut dari agenda digitalisasi pengawasan pemerintah, yang sebelumnya juga diterapkan pada Direktorat Jenderal Bea dan Cukai. Integrasi ini diharapkan dapat menyelesaikan berbagai kendala dalam sistem pelaporan pajak serta meningkatkan efektivitas pengawasan terhadap wajib pajak.

Dalam Peraturan Menteri Keuangan Nomor 70 Tahun 2025, pemerintah menegaskan bahwa pengawasan kepatuhan pajak dan kepabeanan akan diarahkan melalui penggunaan Big Data, Advanced Analytics, dan AI secara menyeluruh. Penerapan teknologi ini diharapkan dapat mempercepat layanan berbasis risiko serta mendukung sistem pengawasan yang lebih akurat melalui konsep Intelligence-Led Compliance.

Sebelumnya, Purbaya mengungkapkan bahwa pihaknya sempat menguji keamanan sistem dan infrastruktur Coretax dengan melibatkan hacker Indonesia. Uji penetrasi tersebut dilakukan untuk memastikan seluruh celah keamanan dapat teridentifikasi, setelah ditemukan bahwa pengujian sebelumnya tidak dilakukan secara maksimal.

Selain Coretax, Purbaya juga menegaskan bahwa Direktorat Jenderal Bea dan Cukai akan memanfaatkan AI untuk memonitor penerimaan negara secara real time. Teknologi ini disiapkan untuk menutup celah praktik curang seperti under invoicing, yaitu upaya importir mencatatkan nilai barang lebih rendah dari harga sebenarnya untuk mengurangi bea masuk dan pajak. Pemerintah berharap integrasi AI dapat menciptakan sistem perpajakan dan kepabeanan yang lebih transparan, efisien, dan tahan manipulasi.',
            'summary' => 'Sistem pajak Coretax Indonesia akan diintegrasikan dengan AI untuk meningkatkan efisiensi dan transparansi pengawasan pajak dan kepabeanan.',
            'category' => 'ai',
            'author' => 'Crypto Fire News',
            'image' => '/assets/coretax-big',
            'views' => 0,
            'published_at' => '2025-11-09 19:36:00',
        ]);

        \App\Models\News::create([
            'title' => 'Anak Menkeu Purbaya Sebut Revisi UU P2SK Bisa Bikin Industri Kripto RI Mati Suri',
            'content' => 'Putera dari Menteri Keuangan RI Purbaya Yudhi Sadewa, Yudho Sadewa menyatakan kekhawatirannya mengenai revisi Undang-Undang P2SK yang terbaru. Menurut Yudho, jika revisi Undang-Undang P2SK disahkan dalam bentuk sekarang, bukan perlindungan yang datang melainkan kemungkinan besar kehancuran seluruh ekosistem kripto lokal.

Menurut draf revisi, aset kripto bakal masuk ke dalam regulasi sektor keuangan nasional. Artinya, seluruh aktivitas mulai dari transaksi lewat wallet digital sampai trading bakal diawasi secara ketat lewat struktur baru bernama Lembaga Jasa Keuangan Aset Kripto (LJK Aset Kripto) di bawah pengawasan regulator keuangan formal.

Yudho memperingatkan bahwa jika semua kripto harus lewat bursa resmi, kelangsungan banyak exchange lokal dan platform Web3 terancam. Menurutnya, model bisnis mereka terancam hilang, termasuk peluang arbitrase, fleksibilitas pasar, bahkan lapangan kerja bagi ribuan orang.

Selain Yudho, para pendukung kripto di Indonesia kini juga meminta agar revisi UU P2SK ditinjau ulang dengan regulasi yang tetap ketat tapi memberi ruang bagi inovasi, persaingan sehat, dan keberlangsungan ekosistem lokal.

Sebab, bagi banyak orang di komunitas crypto, kripto bukan cuma soal harga atau spekulasi. Ini soal kebebasan finansial, akses ekonomi digital, dan masa depan teknologi finansial di Indonesia.',
            'summary' => 'Anak Menkeu Purbaya menyatakan kekhawatiran bahwa revisi UU P2SK dapat menghancurkan ekosistem kripto lokal Indonesia.',
            'category' => 'news',
            'author' => 'Crypto Fire News',
            'image' => '/assets/man-with-glasses-big',
            'views' => 0,
            'published_at' => '2025-12-10 12:50:00',
        ]);

        \App\Models\News::create([
            'title' => 'Lewati XRP, Koin BNB Raih Posisi Ketiga Dalam Kapitalisasi Pasar Kripto',
            'content' => 'Binance Coin (BNB) telah melampaui XRP untuk menduduki peringkat ketiga dalam daftar kapitalisasi pasar kripto global, sebuah pencapaian signifikan di tengah volatilitas pasar. Data dari CoinMarketCap menunjukkan bahwa BNB kini memiliki kapitalisasi pasar sebesar $178,37 miliar dengan harga $1.281,55 per koin, mencatat kenaikan 5,34% dalam 24 jam terakhir.

Posisi ini menggeser XRP, yang memiliki kapitalisasi pasar $178,27 miliar dan harga $2,97 per koin, dengan penurunan kecil sebesar 0,43% dalam periode yang sama. Peringkat teratas tetap didominasi oleh Bitcoin (BTC) dengan kapitalisasi $2,47 triliun dan harga $124.384,33 (naik 0,22%), diikuti oleh Ethereum (ETH) dengan $566,17 miliar dan harga $4.690,60 (naik 2,70%).

Lonjakan BNB ini mencerminkan aktivitas luar biasa di ekosistem BNB Chain, yang baru-baru ini mencatat 58 juta alamat aktif bulanan dan memimpin semua blockchain dalam biaya 24 jam, menurut tren yang melaporkan rekor tertinggi di atas $1.290 pada 7 Oktober 2025.

Pendiri Binance, Changpeng Zhao, menyoroti ekspansi ekosistem dan pembakaran token sebagai pendorong utama, dengan analis memproyeksikan potensi kenaikan hingga $2.000. Sementara itu, XRP tampaknya kehilangan momentum, sebagian karena sentimen negatif dari pemegangnya. Pencapaian ini menegaskan dominasi BNB sebagai salah satu aset kripto terkuat, menarik perhatian investor global di tengah dinamika pasar yang kompetitif.',
            'summary' => 'BNB melampaui XRP untuk meraih posisi ketiga dalam kapitalisasi pasar kripto global dengan harga mencapai $1.281,55 per koin.',
            'category' => 'altcoins',
            'author' => 'Crypto Fire News',
            'image' => '/assets/man-with-glasses2-big',
            'views' => 0,
            'published_at' => '2025-10-07 10:25:00',
        ]);

        \App\Models\News::create([
            'title' => 'Nvidia Siapkan $2 Miliar Untuk Beli Saham xAI Milik Elon Musk',
            'content' => 'Nvidia, raksasa teknologi yang dikenal dengan GPU-nya, berencana mengambil saham ekuitas hingga $2 miliar di xAI, perusahaan kecerdasan buatan (AI) milik Elon Musk, menurut laporan Bloomberg. Investasi ini menjadi bagian dari putaran pendanaan $20 miliar xAI, yang mencakup kombinasi ekuitas $7,5 miliar dan utang hingga $12,5 miliar melalui instrumen investasi khusus untuk pembelian prosesor Nvidia.

Kemitraan ini menyoroti komitmen bersama untuk mempercepat pengembangan AI generatif, dengan xAI memanfaatkan teknologi GPU Nvidia untuk mendukung proyek-proyek ambisius seperti superkomputer Colossus 2. Nvidia, yang telah mengumpulkan cadangan kas $9 miliar berkat permintaan tinggi untuk unit pemrosesannya sejak debut ChatGPT dua tahun lalu, melihat investasi ini sebagai langkah strategis untuk mengunci permintaan jangka panjang dari perusahaan AI seperti xAI, yang dilaporkan membakar $1 miliar per bulan.

Meskipun Nvidia menolak berkomentar resmi dan xAI belum merespons permintaan klarifikasi, langkah ini dianggap sebagai tonggak dalam ekosistem AI global, memperkuat posisi kedua perusahaan di tengah persaingan teknologi yang ketat.',
            'summary' => 'Nvidia menyiapkan investasi $2 miliar untuk membeli saham xAI milik Elon Musk sebagai bagian dari putaran pendanaan $20 miliar.',
            'category' => 'ai',
            'author' => 'Crypto Fire News',
            'image' => '/assets/elon-musk2-big',
            'views' => 0,
            'published_at' => '2025-10-08 09:51:00',
        ]);
    }
}
