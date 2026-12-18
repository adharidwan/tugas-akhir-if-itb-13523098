= Analisis Masalah dan Gambaran Solusi

Bab ini menjelaskan permasalahan pengujian keamanan kode hasil LLM dan gambaran solusi yang diusulkan. Pembahasan difokuskan pada kebutuhan pemeriksaan, pembagian peran, dan dasar pengambilan keputusan.

== Analisis Masalah

Sebagaimana dibahas pada Bab II, kode hasil LLM dapat menjalankan fungsi yang diminta sekaligus mengandung kelemahan keamanan. Keberhasilan menghasilkan keluaran yang benar karena itu belum cukup menjadi dasar penerimaan kode. Pemeriksaan perlu menghubungkan perilaku program dengan kebutuhan fungsional dan keamanan yang telah ditetapkan. Spesifikasi serta kebijakan keamanan menjadi acuan untuk menentukan apa yang diperiksa dan bagaimana hasilnya dinilai #cite(<black2021verification>).

Pemeriksaan statis atau SAST membantu menemukan pola kode yang diduga rentan. Namun, peringatan alat masih memerlukan penelaahan terhadap konteks program. LLM dapat membantu penelaahan tersebut, tetapi penyaringan yang mengurangi peringatan salah juga dapat menyisihkan temuan benar, sebagaimana ditunjukkan QASecClaw #cite(<bab2-05>). Pengujian dinamis melengkapinya dengan mengamati perilaku kode pada masukan tertentu. Kebutuhan yang timbul adalah menggabungkan hasil pemeriksaan tanpa menyamakan peringatan, penilaian reviewer, dan bukti pelaksanaan.

Pembagian tugas kepada beberapa agen menambahkan persoalan pada pengambilan keputusan. Kesepakatan reviewer dapat keliru, sedangkan hasil pengujian dapat tidak lengkap atau tidak sesuai dengan versi kode yang dinilai. Refute-or-Promote memperlihatkan kesepakatan agen yang dibantah pengujian, sementara Beyond QASecClaw menekankan kesesuaian bukti dengan program dan sifat yang diperiksa #cite(<bab2-01>) #cite(<almamun2026beyond>). Kondisi ini dapat menyebabkan kode diterima ketika pemeriksaan wajib belum selesai atau ketika bukti yang digunakan berasal dari versi kode sebelumnya.

Fokus penelitian ini adalah menguji kode hasil LLM terhadap kebutuhan keamanan yang telah ditetapkan dan menentukan apakah bukti pemeriksaan cukup untuk menerima kode. Masukannya mencakup kode, kebutuhan fungsional, dan kebutuhan keamanan. Prompt awal dapat disertakan sebagai konteks. Penyusunan kebutuhan aplikasi dan pemodelan ancaman berada sebelum tahap pemeriksaan. Jika kode diperbaiki, versi baru diperiksa kembali terhadap kebutuhan fungsional dan keamanan yang sama.

== Gambaran Solusi

Solusi yang diusulkan adalah multi-agent security gate dengan Evidence-Based Arbiter. Gate menghubungkan pemeriksaan statis, penelaahan temuan, pengujian, dan perbaikan dalam satu alur. _Triage Agent_ dan _Tester Agent_ menggunakan persona _Tester_, sedangkan _Repair Agent_ menggunakan persona _Developer_. Arbiter menerapkan aturan keputusan berdasarkan bukti pemeriksaan.

Semgrep dan Bandit memindai kode asli. _Triage Agent_ menelaah temuan bersama konteks kode, sementara _Tester Agent_ mengusulkan variasi masukan untuk pengujian. Usulan tersebut menggunakan template pengujian yang telah divalidasi, dengan hasil yang diharapkan berasal dari kebutuhan. _Test Runner_ menjalankan pengujian dalam lingkungan terisolasi, kemudian validator memeriksa kelengkapan dan kesesuaian hasilnya. Orkestrator mengatur urutan pekerjaan dan pencatatan hasil setiap komponen.

Bukti pemeriksaan dihubungkan dengan identitas kode, kebutuhan, konfigurasi, serta pengujian yang digunakan. Hubungan ini diperlukan agar hasil versi lama tidak dipakai untuk menerima kode yang telah berubah. Penilaian agen menjadi masukan bagi arbiter dan tidak dapat sendirian membatalkan temuan yang masih menghalangi penerimaan. Pemeriksaan wajib yang belum selesai tetap dicatat sebagai belum teruji.

Arbiter memberikan keputusan _pass_ jika seluruh pemeriksaan wajib selesai, kebutuhan fungsional dan keamanan terpenuhi dalam cakupan pengujian, dan tidak ada temuan yang menghalangi penerimaan. Keputusan _revise_ diberikan jika bukti menunjukkan masalah yang dapat diperbaiki dan kesempatan perbaikan masih tersedia. _Repair Agent_ memperbaiki kode, lalu seluruh pemeriksaan wajib diulang pada versi baru. Keputusan _block_ menahan kode untuk tinjauan manusia jika bukti wajib tetap tidak memadai atau bertentangan setelah pemeriksaan ulang, atau jika batas perbaikan tercapai dan masalah masih tersisa.

Rancangan awal dibatasi pada fungsi atau berkas pendek Python dan lima kategori CWE pada Bab I. Sanitizer menyiapkan salinan kode untuk _Triage Agent_ dengan mengurangi komentar, sementara pemindaian dan eksekusi tetap menggunakan kode asli. Keluaran gate berupa kode akhir, keputusan, dan laporan bukti yang dapat ditelusuri. Penerimaan tersebut menyatakan kelulusan dalam cakupan pemeriksaan yang ditetapkan, bukan jaminan bebas dari seluruh kelemahan.
