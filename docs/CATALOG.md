# Katalog batas AOT

**Bump 2026-12-28 ~11:42 WITA**: compiler terpasang `2026.12.22+6664 (0e7c74c0a9)`, naik dari `77cf3e38f6`; 57 repro: 53 identik, 4 beda (`k003`, `k006`, `k046`, `k056`), tidak berubah. Rincian di `docs/HANDOFF.md`.

**Bump 2026-12-27 ~23:57 WITA**: compiler terpasang `2026.12.22+6111 (77cf3e38f6)`, naik dari `1343592650`; 57 repro: 53 identik, 4 beda (`k003`, `k006`, `k046`, `k056`), tidak berubah. Rincian di `docs/HANDOFF.md`.

**Bump 2026-12-26 ~21:38 WITA**: compiler terpasang `2026.12.22+5124 (1343592650)`, naik dari `ec3b9fc963`; 57 repro: 53 identik, 4 beda (`k003`, `k006`, `k046`, `k056`), tidak berubah. Rincian di `docs/HANDOFF.md`.

**Bump 2026-12-23 ~18:20 WITA**: compiler terpasang `2026.12.22+1118 (ec3b9fc963)`, naik dari `cf1d36fc5f`; 57 repro: 53 identik, 4 beda (`k003`, `k006`, `k046`, `k056`). K-050 selesai. Rincian di `docs/HANDOFF.md`.

**Bump 2026-12-23 ~09:25 WITA**: compiler terpasang `2026.12.22+747 (cf1d36fc5f)`, naik dari `ad36eaca95`; 57 repro: 52 identik, 5 beda (`k003`, `k006`, `k046`, `k050`, `k056`). K-047 dan K-071 selesai; peringatan K-067 hilang. Rincian di `docs/HANDOFF.md`.

**Bump 2026-12-14**: compiler terpasang `2026.11.29+6346 (ad36eaca95)`; 57 repro: 50 identik, 7 beda (`k003`, `k006`, `k046`, `k047`, `k050`, `k056`, `k071`). K-068 dan K-070 selesai. Rincian di `docs/HANDOFF.md`.

**Bump 2026-12-12 (~20:53 WITA)** (user `git pull` master, `make deps`, `make`, `make install`; diverifikasi dari `spin clean` per paket, di baterai): compiler terpasang sekarang `2026.11.29+5734 (377c2aebd2)`, naik dari `2026.10.25+7382 (bd78fe165)` (7.068 commit upstream). `make test` **36/36** (22 + 8 + 6), 0 `(cached)`; `make test-cruby` exit 0; `make e2e` (`examples/blog`) exit 0, 106 `ok`. 55 `repro/*.rb` vs CRuby 4.0.6 `--enable-frozen-string-literal`: **47 identik, 8 beda** (`k003`, `k006`, `k015`, `k046`, `k047`, `k050`, `k056`, `k068`). `k007` kini identik. Yang dibandingkan hanya stdout dan exit code (bukan peringatan compiler): `k067` identik tetapi peringatannya masih muncul. TIDAK diukur: benchmark dan `yield-sweep`.

**Bump 2026-11-21 (~13:11 WIB)** (user `git pull` master + `make install`; diverifikasi dari `spin clean` per paket, di baterai): compiler terpasang sekarang `2026.10.25+7123 (b1354828a)`, naik dari `+6753 (1296acff9)`; membawa K-058 bentuk 3 (#12237), K-061 (#12225), K-064 (#12235) dan tindak lanjut #12333. Diverifikasi di kilau: `make test` **28/28** (16 + 8 + 4), 0 `(cached)`, exit 0, 66 dtk; `make test-cruby` exit 0; `make e2e` exit 0, 35 `ok`. 52 `repro/*.rb` vs CRuby 4.0.6: **44 identik, 8 beda**; `k058` identik penuh. Beda tersisa: `k003`, `k006`, `k007`, `k015`, `k046`, `k047` (segfault exit 139, akar masalah di entri K-047), `k050`, `k056`. TIDAK diukur: benchmark dan `yield-sweep`. Belum di master: `bbdfdd021` (nil ke parameter String).

**Bump 2026-11-20 (~15:39 WIB)** (user `git pull` master + `make install`; diverifikasi dari `spin clean` per paket, AC): compiler terpasang sekarang `2026.10.25+6753 (1296acff9)`, naik dari `+6441 (b98b368a1)`; membawa K-058 bentuk 2 (#12210, MERGED 2026-11-20 08:11Z oleh matz, termasuk `d4d8d22d1`). Diverifikasi di kilau: `make test` **28/28** (16 + 8 + 4), 0 `(cached)`, exit 0, 62 dtk; `make test-cruby` 29/29; `make e2e` (di `examples/blog`) exit 0, 35 `ok`. 52 `repro/*.rb` vs CRuby 4.0.6 `--enable-frozen-string-literal` (berkas ber-ARGV diberi satu argumen): **43 identik, 9 beda**, set yang sama dengan bump sebelumnya. `k058` kini beda HANYA di dua baris bentuk 3 (`NameError.new("n", :field)` -> `"n"` vs CRuby `"S[n]"`; `KeyError.new("k", ...)` -> `"k"` vs `"S[k]"`): baris `Errno::ENOENT.new` (bentuk 2) sekarang identik. Beda lain tak berubah: `k003`, `k006`, `k007`, `k015` (repro sendiri; `k015` gagal build karena `migration/migrator.rb` tak termuat), `k046` (build gagal), `k047` (segfault, exit 139; terbuka), `k050`, `k056` (penolakan bernama). TIDAK diukur: benchmark dan `yield-sweep`. Perbaikan lokal yang belum di master dan tak terpasang: shape 3 (`bb5ef3458`), K-061 (#12225 OPEN), K-064 (cabang `k064-reopen-systemcallerror-init`).

**Bump 2026-11-19 (~10:10 WIB)** (user `git pull` + `make install`; diverifikasi dari `spin clean`, AC): compiler terpasang sekarang `2026.10.25+6441 (b98b368a1)`, naik dari `+6092 (a2aa05227)`; membawa K-058 bentuk 1 (#12116) dan tindak lanjutnya #12122, K-059 (#12111). Diverifikasi di kilau: `make test` **28/28** (16 + 8 + 4), exit 0; `make test-cruby` 29/29; `make e2e` (di `examples/blog`) exit 0, 35 `ok`. 52 `repro/*.rb` vs CRuby 4.0.6 `--enable-frozen-string-literal`: **43 identik, 9 beda** (sebelumnya 42/10). Berubah: `k059` kini identik. Beda tersisa: `k003`, `k006`, `k007`, `k015`, `k046` (sebab sendiri/by design), `k047`, `k050` (penolakan bernama), `k056` (penolakan bernama), `k058` (hanya baris `Errno::ENOENT.new`, `NameError.new` dan `KeyError.new`, yaitu bentuk 2/3; baris runtime-raised kini identik).

**Bump 2026-11-18 (~12:10 WIB)** (user `git pull` + rebuild; diverifikasi dari `spin clean`, AC): compiler terpasang sekarang `2026.10.25+6092 (a2aa05227)`, naik dari `+5778 (8a6d3fa76)`; membawa K-054 (#12058), K-055 (#12061), K-056 (#12065) dan K-057 (#12068), semuanya MERGED 2026-11-17. Diverifikasi di kilau: `make test` **28/28** (16 + 8 + 4), 0 `(cached)`, exit 0 (±4 mnt 45 dtk); `make test-cruby` 29/29; `make e2e` (di `examples/blog`) blog dan blog_routes exit 0, 35 `ok`. 52 `repro/*.rb` dibandingkan dengan CRuby 4.0.6 `--enable-frozen-string-literal` (berkas yang membaca `ARGV` dijalankan dengan satu argumen): **42 identik, 10 beda**. Berubah oleh bump ini: `k054`, `k055`, `k057` kini identik dengan CRuby; `k056` kini penolakan bernama (`unsupported super in self.new of a Struct, Data, exception or native class`). Beda yang tersisa: `k003`, `k006`, `k007`, `k015` (repronya sendiri), `k046`, `k050` (penolakan bernama), dan terbuka `k047`, `k058`, `k059` (k059 masih error C `sp_IndexError_initialize`). Repro bertambah dari 49 ke 52 karena `k057`..`k059`. TIDAK diukur: benchmark dan `yield-sweep`.

**Bump 2026-11-17 (~10:45 WIB)** (user `git pull` + `make install COPT=-O2`): compiler terpasang sekarang `2026.10.25+5778 (8a6d3fa76)`, naik dari `+5532 (c892caf09)`; membawa PR upstream #12031-#12034 dan lainnya, tanpa PR kilau baru. Diverifikasi di kilau: `make test` **28/28** (16 + 8 + 4), 0 `(cached)`, exit 0; `make test-cruby` 29/29; `make e2e` blog (blog dan blog_routes) exit 0, 35 `ok`. 49 `repro/*.rb` dibandingkan dengan CRuby 4.0.6 `--enable-frozen-string-literal` (berkas yang membaca `ARGV` dijalankan dengan satu argumen): **39 identik, 10 beda**, daftar yang sama dengan bump `c892caf09`: `k003`, `k006`, `k007`, `k015` (repronya sendiri), `k046`, `k050` (penolakan bernama), dan terbuka `k047`, `k054`, `k055`, `k056`. Tidak ada K-xxx yang tertutup atau terbuka oleh bump ini. TIDAK diukur: benchmark dan `yield-sweep`.

**Bump 2026-11-16 (malam)** (user `git pull` + `make install`, diverifikasi 21:13-21:25 WIB): compiler terpasang sekarang
`2026.10.25+5532 (c892caf09)`, naik dari `+5429 (81bac3b7e)`; membawa K-051 (#11961, `1dd33c481` + `2d39a7b3c`) dan
K-053 (#11962, `22a374a5f`). Build pertama ini **`-O0`** (lalu dipasang ulang `-O2`, lihat tambahan di bawah): `libspinel_rt.a` masih memuat simbol lokal
`sp_str_byte_len` (bump sebelumnya, `-O2`, tidak punya), dan `config.mk` spinel `COPT=-O0 -g0`; jangan membandingkan
waktu/ukuran dengan bump `-O2` tanpa memasang ulang (`make clean && make install COPT=-O2`). Diverifikasi: `make test`
dari `spin clean` **28/28 lulus** (16 + 8 + 4), exit 0, 0 `(cached)`, 81 dtk; `make test-cruby` 29/29; `make e2e` blog
exit 0, 35 `ok`, 0 gagal. 49 `repro/*.rb` dibandingkan dengan CRuby 4.0.6 `--enable-frozen-string-literal`
(`k051` dan `k046` dengan argumen): **39 identik**, termasuk `k051` (kini `[NoMethodError, "undefined method 'tag' for
an instance of Foo"]`, tanpa `own: `) dan `k053` (keduanya tertutup), plus `k032` yang identik karena flag itu (desain).
10 sisanya: `k003`, `k006`, `k007`, `k015` (repronya sendiri), `k046` (penolakan bernama), dan terbuka: `k047`, `k050`
(penolakan bernama), `k054`, `k055`, `k056` (error C `unknown type name 'sp_NoMethodError'`). TIDAK diukur: K-045
(diukur setelahnya, lihat entri K-045) dan `yield-sweep`. Catatan: RAM bebas terbaca ~85-100 MB sebelum run, tetapi build kilau tidak terdampak.

**Tambahan 21:26-21:35 WIB, build yang sama dipasang ulang `-O2`** (user `make clean && make install COPT=-O2`): versi tetap
`+5532 (c892caf09)`; bukti `-O2`: `sp_str_byte_len` tidak lagi menjadi simbol lokal di `sp_str_cold.o` (tinggal di `sp_str.o`
dan `sp_marshal.o`), binary `spinel` 14,07 MB (build `-O0`: 14,68 MB), semua file terpasang terbaca. Diverifikasi ulang dari
`spin clean`: `make test` 28/28, 0 `(cached)`, 61 dtk; `test-cruby` 29/29; `e2e` 35 `ok`, exit 0; repro 39/49 identik dengan
daftar sisa yang sama persis seperti run `-O0`. Jadi blok di atas berlaku untuk kedua level; compiler terpasang SEKARANG `-O2`.

**Bump 2026-11-16** (install bersih oleh user `make clean && make install COPT=-O2`, diverifikasi 09:42-09:50 WIB):
compiler terpasang sekarang `2026.10.25+5429 (81bac3b7e)`, naik dari `+5285 (93d7883bd)`; runtime terbukti `-O2`
(`sp_str_byte_len` tidak tersisa sebagai simbol lokal di `sp_str_cold.o`), semua file terpasang bisa dibaca. Termasuk
#11913 dan #11954 (K-052). Diverifikasi: `make test` dari `spin clean` **28/28 lulus** (16 + 8 + 4), 0 `(cached)`, 104 dtk;
`make test-cruby` 29/29; `make e2e` blog 35/35. 45 `repro/*.rb` dibandingkan dengan CRuby
`--enable-frozen-string-literal`: 36 identik sungguhan (35 sebelumnya + `k052`), plus `k032` yang identik hanya karena
flag itu (desain, lihat K-032). Sisanya sama seperti bump sebelumnya: `k003`, `k006`, `k007`, `k015` (repronya sendiri),
`k046` (penolakan bernama), `k047`, `k050`, `k051` (terbuka). Catatan: `k051` terlihat identik bila dijalankan tanpa
argumen; repronya harus dijalankan dengan argumen, dan dengan argumen masih berbeda (prefix `own: `). TIDAK diukur: K-045
dan `yield-sweep`.

**Bump 2026-11-15** (install bersih oleh user ~23:05 WIB, diverifikasi 23:07-23:13 WIB): compiler terpasang
sekarang `2026.10.25+5285 (93d7883bd)`, naik dari `+4965 (548d2b672)`, dan untuk pertama kali sejak 2026-10-18
**dibangun `-O2`** (`make clean && make install COPT=-O2`; `config.mk` tetap `COPT=-O0 -g0` untuk build kerja).
Bukti: semua objek dan `libspinel_rt.a` dibangun ulang sesudah `make clean`, binary 13,92 MB (build `-O0` 14,54 MB).
Termasuk #11888, #11901, #11902, #11907, #11908, #11909 dan perbaikan matz untuk K-048. Diverifikasi: `make test`
kilau dari `spin clean` **28/28 lulus** (16 + 8 + 4), exit 0, 0 `(cached)`, 101 dtk; `make test-cruby` 29/29;
`make e2e` blog 35/35. Semua 45 `repro/*.rb` dijalankan ulang terhadap CRuby: 35 identik (termasuk `k048_*` dan
`k049_*`, keduanya tertutup). 10 sisanya: 4 karena repronya sendiri (`k003`, `k006`, `k007`, `k015`), `k032`
(desain), `k046` (penolakan bernama, sesuai rancangan), dan `k047`, `k050`, `k051`, `k052` (terbuka). TIDAK diukur
pada build ini: K-045 (kecepatan S3, waktu build, ukuran binary blog) dan sapuan `yield-sweep`.

**Bump 2026-11-14** (install oleh user sebelum ~19:10 WIB, diverifikasi 19:14-19:18 WIB): compiler terpasang
sekarang `2026.10.25+4965 (548d2b672)`, naik dari `+4731 (01ef5b4b2)` (termasuk #11805 untuk K-044 dan #11809
untuk K-043). Diverifikasi: `make test` kilau dari `spin clean` **28/28 lulus**, exit 0, 0 `(cached)`;
`make test-cruby` 29/29; `make e2e` blog 35/35 pada kedua binary. Semua 39 `repro/*.rb` dijalankan ulang terhadap
CRuby: 32 identik, termasuk `k043_*` dan `k044_*` yang sebelumnya berbeda (keduanya tertutup). 7 sisanya: 5 karena
repronya sendiri (`k003`, `k006`, `k007`, `k015`, `k023`), `k032` (desain), dan `k046` (terbuka, issue #11819).
`k046b` identik hanya karena dijalankan tanpa argumen (syarat benar). TIDAK diukur pada build ini: K-045 (kecepatan,
waktu build, ukuran binary), apakah compiler dipasang `-O0` atau `-O2`, dan sapuan `yield-sweep`.

**Bump 2026-11-13** (~13:50 WIB install, diverifikasi 14:06-14:18 WIB): compiler terpasang
sekarang `2026.10.25+4731 (01ef5b4b2)`, naik dari `+4639 (d1878a068)` (termasuk
#11723 untuk K-042). Diverifikasi: `make test` kilau dari `spin clean` **28/28
lulus** (16/16 framework, 8/8 tool, 4/4 examples/blog), exit 0, 0 `(cached)`;
`make test-cruby` 29/29 (termasuk `test/cruby/rack_app_test.rb`); `make e2e` blog
35/35 pada kedua binary. Semua 37 `repro/*.rb` dijalankan ulang terhadap CRuby
4.0.6: 29 identik, termasuk `k026_*` dan `k042_*` yang kemarin berbeda (K-042
tertutup). 8 sisanya: 5 berbeda karena repronya sendiri (`k003`, `k006`, `k007`,
`k015`, `k023`), `k032` (desain), dan `k043`, `k044` (terbuka). K-045 TIDAK berubah
(lihat entrinya). Sapuan `yield-sweep` tidak dijalankan ulang pada build ini.

**Bump 2026-11-12** (~22:20 WIB): compiler terpasang sekarang
`2026.10.25+4639 (d1878a068)`, naik dari `+4410 (494deaacb)` (termasuk delapan
PR `find`/`rfind` K-039, #11670 s.d. #11691, dan #11481-#11483 untuk K-040/K-041).
Diverifikasi: `make test` kilau **28/28 lulus** (16/16 framework, 8/8 tool,
4/4 examples/blog), exit 0, tanpa tes `(cached)`, tanpa regresi. Repro
`k038_*`, `k038b_*`, `k039_*` identik dengan CRuby 4.0.6.
**Tambahan ~22:30-23:00 WIB pada build yang sama:** `make e2e` blog 35/35 pada
kedua binary; sapuan `yield-sweep` 178 OK / 66 MISMATCH / 14 CC_FAIL / 0 RUBY_ERR
(triase di K-036); semua 35 `repro/*.rb` dijalankan ulang (27 identik, sisanya
dijelaskan di `docs/FINDINGS.md` §4); satu temuan baru kecil, K-042; S3 diukur
ulang (`bench/results/20261112-2236-s3-d1878a068`, `docs/FINDINGS.md` §6).

**Bump 2026-11-09**: user menjalankan `make install` (tanpa `sudo`) dari
`origin/master` `719eae492` (1277 commit di depan `477dd5cbc`, termasuk
#11016 dan #11419). Compiler terpasang sekarang
`2026.10.25+3775 (719eae492)`, naik dari `+2498 (477dd5cbc)`. Diverifikasi:
`find /usr/local/lib/spinel -type f ! -perm -004` kosong; `make test` kilau
**28/28 lulus** (16/16 framework, 8/8 tool, 4/4 examples/blog), exit 0, tanpa
tes `(cached)`, tanpa regresi. Sapuan `yield-sweep` pada build yang sama:
177 OK / 56 MISMATCH / 25 CC_FAIL / 0 RUBY_ERR, tanpa nama baru (lihat K-037:
push-family berargumen by design).

**Bump 2026-11-05** (~02:25 WIB): user menjalankan `make install` (tanpa
`sudo`, setelah `sudo chown -R` atas `/usr/local/lib/spinel`) dari
`origin/master` `477dd5cbc` (termasuk matz/spinel#10974 -- `push`/`append`/
`unshift`/`rotate!` 0-arg dan `find_index(2)` pada receiver `yield` -- plus
#10999, aturan `make gate` di README). Compiler terpasang sekarang
`2026.10.25+2498 (477dd5cbc)`, naik dari `+2306 (60ab41731)`. `make install`
berakhir `Error 1` di langkah symlink `/usr/local/bin` (direktori itu milik
root); itu kosmetik, symlink lama sudah menunjuk ke tujuan yang benar.
Diverifikasi: `make test` kilau **28/28 lulus** (16/16 framework, 8/8 tool,
4/4 examples/blog), exit 0, tanpa tes `(cached)`, tanpa regresi. Repro dengan
compiler terpasang, dibandingkan dengan CRuby: `yield.find_index(2)` (site
Array dan Hash) cocok, `yield.push`/`yield.rotate!` tanpa argumen cocok
(K-036 dan bagian K-037 yang diperbaiki), sedangkan `yield.push(2)` pada Array
literal String masih ditolak dengan diagnostik bernama (`an Array push given a
Integer ...`) -- bagian argumen K-037 belum diperbaiki.

**Bump 2026-11-04**: user menjalankan `sudo make install` di
`~/apps/me/gems/spinel` setelah `git pull` + `make all` bersih dari
`origin/master` `60ab41731` (termasuk matz/spinel#10838 -- nonliteral-Regexp
`slice!(re, n)` -- dan GC-root addendumnya `5112de68d`, plus #10932/#10933).
Compiler terpasang sekarang `2026.10.25+2306 (60ab41731)`, naik dari
`1c98820c4` (sweep 2026-10-28 di bawah). `make test` kilau diuji ulang
penuh dengan compiler terpasang baru ini: **28/28 lulus** (16/16 framework,
8/8 tool, 4/4 examples/blog), exit 0, tanpa regresi.

**Sweep 2026-10-28** (build lokal, bukan compiler terpasang): `spinel` master
`1c98820c4` (tag `2026.10.25` + beberapa commit, dibangun `plain make` di
`~/apps/me/gems/spinel`, bukan `sudo make install`). Repro suite diuji ulang penuh
(29 file, dibandingkan manual dengan CRuby 4.0.6): tidak ada regresi baru. Dua
batasan lama ternyata sudah **resolved** sejak sweep sebelumnya: K-001
(`Time.parse` sekarang didukung asli, matz/spinel#10131) dan K-002 (`YAML` sekarang
tersedia lewat paket `psych`/`yaml`, `f5410937a`). Sisa diff (K-003, K-006, K-026's
`to_set` artifact lingkungan, K-032) sesuai yang sudah terdokumentasi; K-015/K-023
tetap butuh `-I`/ditolak compile seperti desainnya. User kemudian menjalankan
`sudo make install` sendiri (kali ini tanpa meninggalkan artefak root-owned di
pohon kerja spinel, berbeda dari kejadian build gagal diam-diam sebelum sweep ini
-- lihat [[spinel-pr-workflow]] rule 8) -- compiler terpasang sekarang
`2026.10.25+917 (1c98820c4)`, commit yang sama dengan sweep di atas. `make test`
kilau diuji ulang dengan compiler terpasang baru ini: **28/28 lulus** (16/16
framework -- bertambah dari 13 sebelumnya, 8/8 tool, 4/4 examples/blog), tanpa
regresi.

Compiler: **spinel terpasang** (`/usr/local/bin/spinel`) `2026.10.25+3775 (719eae492)`
sejak 2026-11-09 (`make install`, lihat bump di atas). Riwayat versi sebelumnya:
`2026.10.25+2498 (477dd5cbc)` (2026-11-05),
`2026.10.25+2306 (60ab41731)` (2026-11-04), `2026.10.25+917 (1c98820c4)`
sejak 2026-10-28 (`sudo make install`, dari tag `2026.09.12+10567 (3e3653a55)`).
Riwayat versi sebelumnya:
sejak 2026-10-17 (`sudo make install`, 215 commit di depan `d20573c47` -- termasuk
matz/spinel#9419, K-024's dig/succ/sum followup). Repro suite (`repro/*.rb`,
dibandingkan manual dengan CRuby karena tak ada `.expected` sidecar) diuji ulang
dengan build lokal di commit yang sama sebelum install: semua diff yang muncul sudah
terdokumentasi dan sesuai harapan (K-003 by design, K-006/K-015 butuh `-I` kilau,
K-023 ditolak compile memang desainnya, K-026 sekarang MATCH untuk
`tally`/`transform_keys!`). `make test` Kilau dengan compiler terpasang ini:
**25/25 lulus** (13/13 framework, 8/8 tool, 4/4 examples/blog), tanpa regresi.
Sebelumnya `2026.09.12+10352 (d20573c47)` sejak 2026-10-17 pagi (`sudo make
install`, berisi fix K-026 cause A #9344 dan semua PR yang merge setelahnya, 1.474
commit di depan `e24b53a35`). `make test` saat itu diuji ulang bersih (`spin clean`
+ `make test`): 25/25 lulus (13/13 framework, 8/8 tool, 4/4 examples/blog), tanpa
regresi. Sebelumnya `2026.09.12+8878
(e24b53a35)` sejak 2026-10-13 ~11:31 WIB (berisi juga fix lanjutan Matz
`a58cbba58`/`45d534608` — lihat catatan K-027 di bawah, 143 commit di depannya — jadi
ongkos boxing 32 slot/~21 program yang K-027 sempat timbulkan sekarang hilang juga).
Sebelumnya `2026.09.12+8734
(35aea8ccc)` sejak 2026-10-13 ~11:30 WIB (berisi fix K-027 #8720 dan K-017 #8679, BELUM
fix lanjutan Matz). Sebelumnya master `46a9efb16` sejak 2026-10-12 ~17:30 WIB, dibangun bersih di worktree
terpisah (bukan `/usr/local/bin/spinel` terpasang saat itu, lihat uji ulang di bawah
untuk detail). Sebelumnya `f3da0151f` sejak 2026-10-07 ~16:27 WIB (sebelumnya `ae2c38c71` sejak 11:10,
`ea9feecfe` sejak 2026-09-30 14:29 WIB, `35ddccadb` sejak 06:43, `6626c0f05` sejak 2026-09-29
23:08, `1ba12fb74` sejak 13:45). Entri K-001 s.d. K-017 ditemukan dengan 2026.09.12+1379
(38dc57dd); lihat tabel status di bawah. Format entri: spec §6.3.
Repro dijalankan dengan `spinel --require-gate` (seperti `spin build`), dan CRuby
4.0.6 sebagai pembanding.

## Status di spinel terbaru (Rencana 6 Fase 0, 2026-09-29 13:29 WIB)
**Uji ulang 2026-10-07 ~11:12 WIB** dengan spinel `ae2c38c71` (terpasang lewat `sudo make install`; repro di-compile tanpa `--require-gate` karena regresi di bawah):

| K | Hasil | Status |
|---|---|---|
| K-014 | `migrator.rb` tanpa `.to_s` dikompilasi; compiler lama menolak (`unsupported equality`) | diperbaiki, workaround dicabut |
| K-018 | `spin test` dengan path absolut dan lewat PATH: run kedua `(cached)`, setelah `touch bin/spinel` dibangun ulang | diperbaiki |
| K-020 | repro `next` di blok yield: `true`, `true`, `5`, sama dengan CRuby | diperbaiki |
| K-005 | `--warn-widen` pada `sqlite/binds.rb` dan `connection_spinel.rb` masih melebar. File repro lama `db_connection_test.rb` sudah tidak ada | tidak berubah, diterima |
| K-008 | `--warn-widen` masih melebar di `Pool#with`, `query_all`, `query_first`, dan `Model#destroy` | tidak berubah, diterima |

**Regresi K-003b (lihat entri K-003 di bawah untuk detail):** ditemukan 2026-10-07, fix terkirim
sebagai **matz/spinel#7807** hari yang sama (gate ter-shard hijau penuh, CodeRabbit bersih) dan
**di-merge Matz pukul 08:45:32Z** (`b4d30a1d3`, master `f3da0151f`). Compiler kilau belum
dinaikkan ke versi yang berisi fix ini — langkah berikutnya.

Diuji dengan spinel `2026.09.12+2124 (1ba12fb74)`, yang 745 commit di depan `38dc57dd`.
Spinel baru dibuat di worktree terpisah, sedangkan instalasi `/usr/local/bin/spinel`
tetap `38dc57dd` saat tabel ini dibuat (lalu dinaikkan, lihat baris compiler di atas). Repro mandiri di-compile dengan `--require-gate` dan output-nya
dibandingkan dengan CRuby. Untuk K-014 s.d. K-017, bentuk kode lama dipasang ulang
dari riwayat pra-publik, dan tes yang dulu memicunya dijalankan dengan kedua versi.
Semua kasus "masih ada" juga gagal dengan `38dc57dd`, jadi rekonstruksinya valid.

| K | `38dc57dd` | `1ba12fb74` | Status |
|---|---|---|---|
| K-004 | link gagal (`Undefined symbols`) | link gagal | **diperbaiki upstream** (matz/spinel#6029, di-merge 2026-09-30 05:41 WIB, `eb340a6ab`) |
| K-007 | `unsupported condition (non-bool)` | sama | **diperbaiki upstream** (matz/spinel#6093, di-merge 2026-09-30 06:53 WIB, `c9b672e05`) |
| K-009 | link gagal (izin `root 0640`) | lulus dari worktree | **diperbaiki upstream** (matz/spinel#7062, di-merge 2026-10-02 09:33 WIB, `7339b7c43`); instalasi spinel lama tetap butuh `chmod` |
| K-010 | C gagal (`no member named 'cls_id'`) | sama dengan CRuby | **diperbaiki upstream** |
| K-011 | `%zz` → NUL | sama dengan CRuby (`ArgumentError`) | **diperbaiki upstream** |
| K-012 | pelebaran app 30 (`blog`) / 11 (`blog_routes`) | 30 / 11 | tidak berubah |
| K-013 | C gagal (`sp_MatchData *`) | sama | **diperbaiki upstream** (matz/spinel#6063, di-merge 2026-09-30 06:32 WIB, `35ddccadb`); workaround `match_path` dicabut |
| K-014 | `unsupported equality` / `interpolation` (http_server_test, migrator tanpa `to_s`) | penolakan sama | **diperbaiki upstream** (matz/spinel#7064, di-merge 2026-10-02 09:33 WIB, `417abb662`; perluasan operator/call #7095, di-merge 12:22 WIB, `09e78f57a`); workaround `.to_s` **dicabut 2026-10-07** setelah uji ulang (lihat blok di bawah) |
| K-015 | segfault (exit 139), CRuby 303 | segfault (exit 139) | **diperbaiki upstream** (matz/spinel#6027, di-merge 2026-09-30 03:26 WIB) |
| K-016 | `query_first` bentuk lama → tes blog `show escapes the title` FAIL | FAIL sama | **diperbaiki upstream** (matz/spinel#6008, di-merge 2026-09-30 02:21 WIB, `fe642d488`); compiler Kilau `6626c0f05` belum berisi perbaikan ini |
| K-017 | `elsif … == 0` + raise → `nil given to int` | sama | **diperbaiki upstream** (matz/spinel#5789, di-merge 2026-09-29 17:49 WIB, `dca09ca13`); diverifikasi di `6626c0f05`: repro sama dengan CRuby |

Kilau `main` dengan spinel baru: `make test` 14/14, 8/8, 4/4; `make test-cruby` 26/26;
`make e2e` 11/11 untuk kedua binary. Tidak ada regresi.

**Uji ulang 2026-09-30 ~01:10 WIB** (`repros.sh`) dengan spinel `6626c0f05` (terpasang)
dan `c5898078e` (`master` upstream saat itu): hasilnya sama di kedua compiler.
K-009, K-010, K-011, dan K-017 sama dengan CRuby. K-004 (link), K-007 (`unsupported
condition`), dan K-013 (C tidak valid) masih gagal compile. K-015 masih segfault
(`bind: String`, rc 139) dan K-016 masih mencetak `404`, bukan `200`. Batas
K-001/002/003/006 tidak berubah. K-014 tidak diuji ulang karena `old_shapes.sh`
butuh `kilau-old` (riwayat sebelum publik), yang sudah tidak ada di `phase1/`.

**Uji ulang 2026-10-02 ~06:30 WIB** dengan spinel master `cd9cc4146` ditambah fix K-024b
(`--require-gate`, semua `repro/*.rb`): K-004, K-009 (repro), K-010, K-011, K-013,
K-015 (`user_each`), K-016, K-017, K-019, K-021, K-022 dan K-024 sama dengan CRuby.
K-023 ditolak saat compile, dan itu memang perilaku #6162 (lihat entrinya). K-001
masih raise saat runtime, dengan pesan yang lebih jelas. K-002 dan K-003 tetap batasan.
`k015_endpoint_save_crash` butuh `-I` ke lib kilau, jadi tidak diuji mandiri.

**Status upstream 2026-10-02 ~13:15 WIB** (master `16cc41285`): di-merge pukul 09:33 WIB
K-009 (#7062), K-014 (#7064), K-024b (#7063) dan K-025 (#7078); pukul 12:22 WIB K-014b
(#7095) dan K-025b bagian 1 (#7096). Masih terbuka: K-025b bagian 2 (#7158). Compiler
Kilau belum dinaikkan ke versi yang berisi perbaikan-perbaikan ini.

**Uji ulang 2026-10-02 ~13:17 WIB** dengan spinel master `16cc41285` (build bersih di
worktree terpisah, `--require-gate`, semua `repro/*.rb`, pembanding CRuby 4.0.6):

| Hasil | K |
|---|---|
| sama dengan CRuby | K-004, K-009 (setelah paket di-build), K-010, K-011, K-013, K-015 (`user_each`), K-016, K-017, K-019, K-021, K-022, K-024, **K-025** |
| sama secara makna | K-007: pesan `undefined method 'save' for an instance of Gadget (NoMethodError)` sama; hanya awalan backtrace CRuby yang berbeda |
| batasan, sesuai harapan | K-001 (raise saat runtime: `undefined method 'parse' for class Time`), K-002 (`yaml` ditolak), K-003 (repro sengaja mencetak nama engine), K-006 (FFI hanya ada di spinel) |
| ditolak saat compile, memang desainnya | K-023 (#6162) |
| tidak diuji mandiri | `k015_endpoint_save_crash` (butuh `-I` ke lib kilau) |

K-014 tidak punya file repro di `repro/`. Buktinya diambil dari test spinel di master
yang sama: `raise_only_method_value`, `raise_only_method_value_overridden` (#7064) dan
`raise_only_method_more_positions` (#7095) semuanya PASS.

**Uji ulang 2026-10-12 ~17:42 WIB** dengan spinel master `46a9efb16` (build bersih di
worktree terpisah -- `rm -rf build lib/libspinel_rt.a bin/spinel`, lalu `make -j8
bin/spinel lib/libspinel_rt.a` --, `--require-gate`, semua `repro/*.rb`, pembanding
CRuby 4.0.6). Dipicu permintaan user "cek apakah ada regresi di kilau" setelah
matz/spinel#8650 (generate `respond_to?` tables + self-check Range/Symbol/Proc/
Exception) merge ke master:

| Hasil | K |
|---|---|
| sama dengan CRuby | K-004, K-009, K-010, K-011, K-013, K-015 (`user_each`), K-016, K-019, K-021, K-022, K-024, K-025, K-025c |
| sama secara makna | K-007 (pesan sama, backtrace beda) |
| batasan, sesuai harapan | K-001, K-002, K-003, K-006 |
| ditolak saat compile, memang desainnya | K-023 (#6162) |
| tidak diuji mandiri | `k015_endpoint_save_crash` |
| **REGRESI, lalu diperbaiki ulang** | **K-017** -- ditemukan 2026-10-12 ~17:50, diperbaiki dan merge sebagai matz/spinel#8679 pada hari yang sama (~21:37 WIB); lihat entrinya untuk akar masalah sesungguhnya (bukan "elsif dua argumen" seperti diagnosis awal) |
| batasan tak berubah (bukan regresi baru) | K-026 -- masih `false/false/false/false`, persis seperti terakhir didokumentasikan |

Tidak ada regresi baru di luar K-017.

## Jawaban riset

| ID | Pertanyaan | Status | Bukti |
|---|---|---|---|
| R1 | Tabel closure route tetap bertipe? | **terjawab: tidak** (2026-09-28 ~16:45 WIB) | Proc handler yang disimpan di `Endpoint` lalu dipanggil lewat `@handler.call` adalah penghalang tipe. Return `Endpoint#call` dan `Dispatcher#call` "born here" untyped, dan parameter `app_context`/`request` setiap handler "never bound", jadi seluruh kode handler berjalan boxed (K-012). Fallback spec §2.2 (`kilau gen routes`, dispatch `case` yang memanggil handler langsung) diputuskan di Rencana 4 berdasarkan benchmark S1/S2. Eksperimen Rencana 4 (2026-09-29): `kilau gen routes` (D-022) menghapus penghalang proc. Pelebaran di kode app turun 30 → 11. S1/S2 c64 17.128 vs 17.156 dan 16.339 vs 16.389 req/s (setara). S3 c16 2.367 vs 3.180 req/s dengan p99 57 → 12 ms (bench/RESULTS.md). Diukur ulang di spinel `1ba12fb74` (2026-09-29 14:00 WIB): S3 c16 2.502 vs 3.085 req/s dengan p99 57 → 13 ms (bench/results/20260929-1347-s3-1ba12fb74). `gen routes` **diadopsi** sebagai jalur utama: D-023. |
| R2 | `Hash[String, String]` params/form tetap sempit? | **terjawab: sebagian** (2026-09-28 ~17:03 WIB) | Di dalam `Kilau::Request`/`Kilau::Form`, hash tetap sempit: `Form.decode`, `#form_values`, dan `#query` tidak muncul di `--warn-widen` (examples/blog/test/posts_request_test.rb). Di kode app, nilainya boxed: `PostParams.from_form` parameter `fields` melebar, begitu juga `Request#form` param `prefix` dan return `header`. Penyebabnya bukan hash, melainkan `request` di handler yang sudah untyped (K-012), sehingga setiap pemanggilan `request.*` di-dispatch poly. Perbaikannya sama dengan R1 (dispatch tanpa proc). |
| R3 | Kolom nullable di entity tetap bertipe? | **terjawab: ya** (2026-09-28 ~16:19 WIB) | `--warn-widen` pada framework/test/model_test.rb (Widget, kolom `note` nullable lewat `text_or_nil`) dan examples/blog/test/post_model_test.rb: tidak ada peringatan untuk atribut entity, `from_row`, atau `Row#text_or_nil` yang dipanggil. Kemunculan `text_or_nil`/`float` di log Post hanya karena method itu tak pernah dipanggil di sana ("never bound"). Pelebaran yang tersisa di lapisan data berasal dari K-005, K-006, dan K-008, bukan dari nullability. |
| R4 | `buf << ...` di template tetap di jalur string buffer? | **terjawab: ya, buffernya** (2026-09-29 ~09:32 WIB) | Setiap `buf << ...` hasil `kilau gen templates` di-compile menjadi `sp_String_append_bin` ke satu `sp_String` yang bisa diubah (append in-place, satu salinan saat return); tak ada `templates.rb` di `--warn-widen` untuk tool/test/template_runtime_test.rb, dan `Templates.items_list` bertanda `(sp_StrArray *, const char *)`. Di blog, *nilai* yang masuk ke template ikut boxed bila pemanggilnya handler: parameter `posts_list`/`posts_show`/`posts_edit` = `sp_RbVal` ("never bound"), sedangkan `posts_new`/`posts__form` tetap `sp_Post *`. Penyebabnya K-012 (dan K-008 untuk `Post.all`), bukan template; fallback dispatch tanpa proc di Rencana 4 akan ikut menyempitkan template. |
| R5 | FFI menangani `SQLITE_TRANSIENT` dan salinan `column_text`? | **terjawab: ya** (2026-09-28, sebelum 16:19 WIB) | `bind_text(stmt, i, s, -1, -1)` = SQLITE_TRANSIENT lewat integer literal sebagai `:ptr`; teks yang dibaca di blok `query` selamat setelah `finalize` + `GC.start` (tes `text read in a block outlives the statement`, teks Unicode dan 10 KB); out-param `sqlite3**`/`sqlite3_stmt**` lewat wrapper C `ffi_source`. Biaya: handle/statement berjalan di jalur boxed (K-006). |
| R6 | Green thread + FFI `blocking: true` + pool tahan konkurensi? | **terjawab: ya** (2026-09-29 12:36 WIB) | Sesi benchmark `bench/results/20260929-1108` (urutan selang-seling, `SPINEL_WORKERS=8`, pool 5, WAL): di c64, `kilau` melayani S1 17.128, S2 16.339, S3 2.530, dan S4 8.815 req/s (p99 4,65 / 6,08 / 85,72 / 51,66 ms), dan `kilau-routes` 17.156 / 16.389 / 3.304 / 8.818 req/s. Di semua 24 sel Kilau (72 run terukur + 24 pemanasan): 0 status selain 200/303, 0 error selain batas waktu oha, dan 0 `busy`/`locked` di log app. S4 c64 berarti ~8.800 INSERT/dtk dari 64 koneksi lewat 5 koneksi SQLite. Sebagai pembanding, Rails (8 worker × 5 thread) menjawab satu `500` `SQLite3::BusyException` di pemanasan S4 c16 dan c64. Sebelumnya: 50 thread × insert di framework/test/db_pool_test.rb dan 200 request/32 koneksi di `make e2e`. Lihat `bench/RESULTS.md`. |
| R7 | Respons dengan beberapa header bernama sama (`Set-Cookie`)? | **terjawab: ya** (2026-11-21 ~15:35 WIB) | `Response#add_set_cookie` menyimpan baris `Set-Cookie` di array `@set_cookies` terpisah dari `@headers` (`Hash[String,String]`, satu nilai per nama) dan `to_http` mengeluarkannya berurutan sebelum `content-length`. Tes `cookie_test.rb`: `two Set-Cookie lines come out in order before content-length`, `a Set-Cookie line with CR or LF is refused`; di kawat: `make e2e` memeriksa `the session cookie is HttpOnly` pada cookie jar curl (35 `ok` per jalan, 3 jalan). `spinel --warn-widen` pada `cookie_test.rb` dan `session_guard_test.rb` (2026-11-21): tidak ada peringatan yang menyebut `cookie.rb`, `add_set_cookie`, `set_cookies` atau `Request#cookie`; satu-satunya peringatan di `response.rb` adalah parameter `status`/`body` `Response#initialize` yang sudah lama (K-012). Batas: `set_header("set-cookie", ...)` tetap bisa dipakai berdampingan; dibiarkan. |
| R8 | HMAC-SHA256 dan PBKDF2 lewat paket `openssl` Spinel: benar, dan berapa biayanya? | **terjawab: benar di kedua runtime; HMAC 2,7-2,9x lebih CEPAT dari CRuby, PBKDF2 7,6-8,4x lebih LAMBAT** (2026-11-21 ~15:53 WIB) | Benar: vektor RFC 7914 dan satu digest dengan sandi multibyte (`pässwörd日本`, 1000 iterasi, dibuat CRuby) lulus di `password_test.rb` pada Spinel dan CRuby; `session_test.rb` (27 cek) idem. HMAC-SHA256 hexdigest 64 B, 20.000 panggilan, terbaik dari 3, dua putaran berselang-seling (beban mesin 3,5-5; keadaan daya tidak tercatat di berkas yang disimpan): Spinel 1,15 / 1,39 us, CRuby 3,13 / 4,04 us (rasio per putaran 2,72x dan 2,91x). PBKDF2-HMAC-SHA256 600.000 iterasi (`bench/password_cost.rb`, terbaik dari 3, dua putaran): Spinel 643,5 / 684,5 ms, CRuby 77,0 / 87,9 ms: rasio 8,4x dan 7,8x, dihitung per putaran menurut urutan (643,5/77,0 dan 684,5/87,9; kedua runtime tidak dijalankan berselang-seling pada PBKDF2). Tugas 4 (laporan tugas, bukan berkas yang dikomit): 100k 105,8 vs 13,7 ms, 300k 332,3 vs 41,8, 600k 642,3 vs 85,0 (7,6x). Jadi PBKDF2 7,6-8,4x lebih lambat. Penyebab selisih (terkonfirmasi dengan membaca sumber `/usr/local/lib/spinel/packages/openssl/openssl/kdf.rb:45-71`): `OpenSSL::PKCS5.pbkdf2_hmac` di Spinel adalah loop Ruby, `(iterations - 1).times` memanggil `HMAC.digest` lalu meng-XOR hasilnya byte demi byte (`t[k] = t[k] ^ u.getbyte(k)`); CRuby memakai `PKCS5_PBKDF2_HMAC` native libssl. Konsekuensi: `Kilau::Password::DEFAULT_ITERATIONS` = 600.000 (~0,65 dtk CPU satu worker per login/daftar). Biaya login diukur di `bench/session_cost.sh`: lihat R11-nya di bawah (tabel biaya login) dan K-068 untuk satu divergensi HMAC (kunci `nil`). |
| R9 | Angka acak aman (`SecureRandom`) dari 8 worker thread? | **terjawab: ya** (2026-11-21 ~16:00 WIB) | Tes `eight threads draw eight distinct tokens` (`session_guard_test.rb`) lulus di Spinel dan CRuby. Di bawah beban: `bench/session_cost.sh` dengan `SPINEL_WORKERS=8` memberi 0 status selain 200 pada ribuan `GET /posts` dengan cookie sesi (c16, tiap run) dan hanya 303 pada login c8 (token CSRF dibaca dari sesi di tiap request). Batas: itu menunjukkan tidak ada crash/status salah, bukan bukti statistik keacakan; ketidakunikan antar-thread hanya diuji untuk 8 token dalam satu tes. |
| R10 | Status per-permintaan yang bertipe (`Hash[String,String]`) tanpa melebar ke poly? | **terjawab: tidak untuk isi sesi; biayanya kecil** (2026-11-21 ~15:20 WIB) | `spinel --warn-widen` (`+7123`): isi `Session` (`[]` key dan return, `[]=` key dan value, `replace`) dan return `Form.decode` melebar ke `Hash[untyped,untyped]`; `Guard#wrap/#initialize/#call` dan `Csrf.safe_verb?` melebar karena dispatcher dan `Request#request_method` sudah untyped (K-012, duck typing). Ablasi (K-069): mengganti nama `[]`/`[]=` menjadi `get`/`set` menghapus 6 dari 7 peringatan di `session.rb` dan peringatan return `Form.decode`; konstruksi bertipe di `Form.decode` (`out = {"" => ""}; out.clear`) tidak mengubah apa pun. Jadi mengganti nama keduanya menghilangkannya, sedangkan `out = {}` bukan penyebabnya; mekanismenya belum terbukti (K-069; `repro/k069_session_widen.sh`). Biaya terukur: `GET /posts` dengan cookie sesi vs tanpa, c1, sesi 4 (satu-satunya yang berkas mentahnya dikomit, `bench/results/20261121-0859-session`): 1.232,0 / 1.200,7 / 1.173,4 req/s (tanpa / valid / rusak; valid -2,5%, rusak -4,8%). Dua sesi awal (skrip versi lama, tanpa berkas mentah tersimpan) menunjukkan urutan yang sama; angkanya ada di bagian tabel. c16: dalam derau. Satu masalah lain di K-067 (non-konvergensi). |
| R11 | Pembandingan waktu-konstan dan tidak membocorkan pengguna? | **terjawab: ya, sejauh yang bisa diukur** (2026-11-21 ~16:04 WIB) | MAC sesi dan token CSRF dibandingkan dengan `OpenSSL.fixed_length_secure_compare` setelah panjang diperiksa sama (tes `a wrong token of the same length is 403`, `a token of another length is 403`, `a tampered session cookie loses the token, so the POST is 403`, `a forged payload signed with another secret is refused`). Login email tak dikenal menjalankan satu PBKDF2 terhadap `dummy_digest`; jawaban untuk email tak dikenal dan sandi salah identik (422 `email atau sandi salah`). Waktu, 7 putaran berselang-seling `curl time_total` (`bench/session_cost.sh` bagian c, putaran terakhir, beban mesin ~9): email tak dikenal 1,06-1,14 s (satu pencilan 2,68 s di putaran pertama), sandi salah 1,13-1,19 s, sandi benar 1,08-1,17 s: tak terbedakan di derau itu. Ini bukan uji statistik serangan waktu. Pendaftaran sengaja membocorkan "email sudah terdaftar". |
| R12 | Biaya kompilasi dan ukuran binary yang naik (kaitan K-045)? | **terjawab untuk ukuran: +13,7%; waktu build belum terselesaikan** (2026-11-21 ~15:45 WIB) | Garis dasar `1a91c13` (worktree sementara, dibangun dengan cara yang sama: `spin clean`, `kilau gen templates` + `gen routes`, lalu waktu `spin build blog`, compiler `+7123`, `-O2` bawaan; keadaan daya tidak dicatat): `build/bin/blog` **1.797.656 B** (dasar) vs **2.043.064 B** (sekarang): +245.408 B, +13,7%, sama persis di semua build (deterministik). Sumber: 23 berkas, +619/-19 baris Ruby di `framework/kilau`, `examples/blog/src`, `tool`; templat hasil generate 356 -> 537 baris. Waktu `spin build blog`, wall (`user` nyaris sama), SATU mesin yang dipakai bersama pekerjaan lain (load average 4,8-6,2): sekarang 19,4 / 19,2 / 20,0, 20,4 / 19,4 / 20,5 s vs dasar 14,0 / 14,2 / 14,6, 14,3 / 14,7 / 14,8 s (rasio 1,32-1,42, enam pasang berselang-seling); urutan dibalik: 20,2 vs 14,7, 15,8 vs 14,5, 12,7 vs 11,0 s (rasio 1,38, 1,09, 1,16). Urutan pertama, tidak berselang-seling: sekarang 12,2 / 12,1 / 10,2 s vs dasar 15,4 / 14,1 / 13,9 s (sekarang LEBIH cepat). Mutlak berubah 10 -> 20 s untuk kode yang sama antar menit, jadi hanya pasangan berselang-seling yang berarti dan itu pun rentang 1,09-1,42x: **belum ada angka waktu yang bisa dipercaya**; ulangi di mesin diam. Catatan: `spinel` terpasang dibangun dari checkout yang `config.mk`-nya masih `COPT=-O0 -g0` (K-045); fungsi daun `sp_str_byte_len` di `libspinel_rt.a` terpasang tanpa tumpahan stack (tampak optimal), tetapi biner `spinel` itu sendiri tidak diperiksa. |

## K-001: `Time.parse` tidak tersedia, dan gagal diam-diam saat compile
- Lapisan: model
- Pola Loco yang dicoba: timestamp sebagai TEXT ISO-8601
- Yang terjadi:
  - Compile **lolos tanpa peringatan**, walaupun memakai `--require-gate`.
  - Saat dijalankan: `undefined method 'to_i' for unknown (NoMethodError)`, exit 1.
  - CRuby mencetak `1790582400`.
- Repro: repro/k001_time_parse.rb
- Klasifikasi: batasan-terdokumentasi (spinel docs/limitations.md: tambahan parsing `require "time"`)
- Solusi yang dipakai: kolom INTEGER berisi epoch detik; dibaca dengan `Time.at`
- Biaya: timestamp di CLI `sqlite3` perlu `datetime(col, 'unixepoch')` agar terbaca
- Upstream: **diperbaiki** (matz/spinel#8029, di-merge 2026-10-08 10:13 WIB). `Time.parse`/`Time.strptime` sekarang ditolak saat compile, bukan `NoMethodError` saat runtime; penolakan dikunci ke rantai method `Time` sendiri (bukan sembarang kelas bernama `Time`). Follow-up **matz/spinel#8115** (di-merge 2026-10-08 21:50 WIB) membuat penolakan ini bisa dideferred lewat `--defer-refusals` seperti penolakan lain.
- **Uji ulang 2026-10-09** dengan spinel master `961718cc9`: `repro/k001_time_parse.rb` kini ditolak saat compile (bukan lagi lolos tanpa peringatan). **K-001: Fixed.**
- **Uji ulang 2026-10-28** dengan spinel master `1c98820c4` (sweep repro vs CRuby): `Time.parse`
  sekarang BENAR-BENAR didukung, bukan sekadar ditolak saat compile. `repro/k001_time_parse.rb`
  compile sukses dan outputnya (`1790582400`) persis sama dengan CRuby. Upstream
  **matz/spinel#10131** ("Time.parse and Time.strptime read through CRuby's time.rb") men-splice
  `time.rb` milik CRuby sendiri lewat `packages/time` saat program memanggil `Time.parse`/
  `Time.strptime` lewat nama `Time` secara langsung (lihat `docs/limitations.md` baris ~103).
  **K-001 kini fully resolved** — kolom INTEGER + `Time.at` workaround tidak lagi wajib, tapi
  tetap valid sebagai pola alternatif.

## K-002: `YAML` tidak tersedia
- Lapisan: config
- Pola Loco yang dicoba: `config/<env>.yaml` (spec §3.1)
- Yang terjadi: `spinel: cannot load such file -- yaml (require "yaml")`, exit compile 1 (dengan require gate). Tanpa gate: peringatan `'yaml' is not available in Spinel`, lalu `NameError` saat dijalankan.
- Repro: repro/k002_yaml.rb
- Klasifikasi: batasan-terdokumentasi (stdlib C-extension)
- Solusi yang dipakai: `Kilau::Config`, parser subset YAML milik framework dengan getter bertipe dan override `KILAU_*` (spec §3.1a, diimplementasikan di Rencana 2). Selama Rencana 1, `blog_schema` menerima `--db PATH`.
- Biaya: belum terukur
- Upstream: tidak perlu (tapi lihat update di bawah — sekarang tersedia juga)
- **Uji ulang 2026-10-28** dengan spinel master `1c98820c4` (sweep repro vs CRuby): `require
  "yaml"` sekarang compile sukses dan `YAML.load("port: 3000")` menghasilkan `{"port" => 3000}`,
  persis sama dengan CRuby. Upstream menambahkan paket `psych`/`yaml` (`matz/spinel@f5410937a`,
  "packages: psych and yaml, YAML loading and dumping in Ruby"). **K-002 kini resolved** — YAML
  asli tersedia; `Kilau::Config` tetap valid sebagai pola yang sudah dipakai, tidak wajib
  dimigrasikan.

## K-003: `require` di cabang `RUBY_ENGINE` yang mati tetap di-resolve
- Lapisan: db
- Pola Loco yang dicoba: backend spinel (FFI) dan CRuby (gem `sqlite3`) dipisah dengan `if RUBY_ENGINE == "spinel"`
- Yang terjadi: `spinel: cannot load such file -- sqlite3 (require "sqlite3")`, exit compile 1
- Repro: repro/k003_require_in_dead_branch.rb
- Klasifikasi: batasan-terdokumentasi (require di-resolve saat parse, sebelum cabang dibuang)
- Solusi yang dipakai: `gem "sqlite3"` lalu `Kernel.require "sqlite3"` di cabang CRuby. `Kernel.require` tidak di-resolve spinel saat parse. Tetapi `Kernel.require` adalah require inti yang melewati override RubyGems, jadi `gem` harus mengaktifkan load path gem lebih dulu. Tanpa itu, CRuby gagal dengan `cannot load such file -- sqlite3 (LoadError)`. Diverifikasi 2026-09-28 di kedua engine.
- Biaya: nol; dua baris
- Upstream: diusulkan sebagian — lihat **K-003b** di bawah untuk workaround `Kernel.require` sendiri

**K-003b — regresi pada workaround `Kernel.require` (ditemukan 2026-10-07, FIXED)**
- Yang terjadi: dengan spinel master `ae2c38c71`, workaround `Kernel.require "sqlite3"` di atas
  (dipakai persis begini oleh paket `spinel-sqlite` v0.1.0 yang dipakai kilau) sendiri mulai
  ditolak di bawah `--require-gate` (yang selalu dipakai `spin build`/`spin test`):
  `cannot load such file -- sqlite3`, walau cabangnya tidak pernah jalan. `make test` kilau
  gagal di tahap `tool`.
- Akar penyebab (dibuktikan lewat bisect): commit spinel `0c0f61fff` ("`Kernel.require "x"` is
  the bare require", 2026-09-30) membuat `Kernel.require` diresolve sebagai require polos
  secara tekstual, tapi skip cabang mati saat itu hanya menangkap bentuk `require` polos.
  Perbaikan lain (`5fbdf2411`, 2026-10-01) menutup lubang untuk `require` polos tapi tidak
  untuk `Kernel.require`, jadi tetap rusak sejak 2026-09-30.
- Repro dan analisis lengkap: spinel `DRAFT_REQUIRE_GATE_REGRESSION.md` (repo root, status
  RESOLVED).
- Upstream: **matz/spinel#7807** (dibuka 2026-10-07, langsung sebagai PR tanpa issue terpisah —
  CONTRIBUTING.md: "a pull request needs no issue"), branch fork `kernel-require-dead-branch`.
  Gate ter-shard di fork hijau penuh (run 37585630372: korpus 6.251 test, infer-test,
  scale-test, optcarrot, bench, rubyspec). **Di-merge Matz pukul 08:45:32Z** (`b4d30a1d3`,
  master `f3da0151f`).
- **Diuji ulang 2026-10-07 ~16:30 WIB** dengan compiler terpasang `f3da0151f`: `make test`
  (13/13 framework, 8/8 tool, 4/4 blog), `make test-cruby` (semua `ok`), `make e2e` di
  `examples/blog` (`blog` dan `blog_routes`, semua `ok` termasuk 200 request konkuren) —
  semuanya lolos penuh tanpa workaround, dari build bersih. **K-003b: Fixed.**

## K-004: method yang menerima blok, lewat `include` di top level, tidak di-emit
- Lapisan: testing (menimpa semua lapisan yang memakai helper modul)
- Pola yang dicoba: `module Kilau::Testing; def check(label) ... yield ... end; end`, lalu `include Kilau::Testing` di top level tes
- Yang terjadi:
  ```
  Undefined symbols for architecture arm64:
    "_sp_Helper_check", referenced from:
  ld: symbol(s) not found for architecture arm64
  ```
  - Terjadi pada modul bersarang maupun tidak, dengan `yield` maupun `&blk`.
  - Method yang sama tanpa blok bekerja.
  - `include` di dalam class bekerja.
  - Pemanggilan sebagai method modul (`def self.check`, juga lewat alias `T = Mod`) bekerja.
- Repro: repro/k004_include_block_method.rb (CRuby: `ok flat yield`)
- Klasifikasi: bug-compiler
- Solusi yang dipakai: `Kilau::Testing` memakai method modul, dan tes memanggil `T.check(...)` dengan `T = Kilau::Testing`
- Biaya: nol untuk runtime; tes sedikit lebih verbose
- Upstream: **diperbaiki** (matz/spinel#6029, di-merge 2026-09-30 05:41 WIB). Repro sama dengan CRuby di `cd9cc4146` (2026-10-02).
- **Perbaikan (Rencana 6 Fase 2, 2026-09-30):** method yang `yield` hanya ada dalam bentuk inline, jadi fungsinya tidak pernah di-emit. `emit_inline_call_x` (`src/codegen_iter.c`) mencari panggilan tanpa receiver di kelas pembungkus dan fungsi top level, tapi tidak di modul yang di-`include` di top level. Panggilan jatuh ke jalur top-level-include di `emit_call`, yang memanggil `sp_<Modul>_<method>(NULL, …)`, fungsi yang tidak ada, sehingga link gagal. Kini inliner juga mencari lewat `comp_included_method_index`; method yang memakai ivar tetap ke jalur lama (ditolak dengan diagnostik #3775). Tes `test/toplevel_include_yielding_method.rb` (yield, `&blk`, modul bersarang, dipanggil dari method top level) merah sebelum, hijau sesudah, GC stress lulus; C benchmark identik; CI penuh hijau di PR fork. Commit `471ed6171` → direvisi tiga kali atas temuan CodeRabbit menjadi `602e30b52`: (1) `comp_included_method_index` kini mencari method **instance** dulu, karena modul dengan `def self.pick` + `def pick` diam-diam menjawab singleton; (2) inliner juga mengambil method kelas (`module_function`) dengan modul sebagai self, karena `module_function` + `yield` masih gagal link; (3) pemeriksaan ivar di kedua jalur kini lewat satu helper `scope_uses_ivars` (`codegen_util.c`) yang juga menangkap target multi-assign (`@a, @b = …`) dan `&&=`, dipatok reject test `test/reject/toplevel_include_yield_ivar_target.rb`. Temuan ke-4 (ivar di blok bersarang) tidak bisa direproduksi dengan lima bentuk; dibalas. **PR https://github.com/matz/spinel/pull/6029**, **di-merge oleh matz 2026-09-30 05:41 WIB** (`eb340a6ab`). Riwayat terkait: #5117 (gejala sama lewat clone proc form saat modul di-include dua kali).
- **Workaround dicabut (2026-09-30, compiler `35ddccadb`):** `Kilau::Testing` kini `module_function`; tes bisa `include Kilau::Testing` lalu `check` tanpa receiver (tes baru `framework/test/testing_include_test.rb`), tes lama `T.check` tetap. Satu bentuk tersisa gagal: K-021.

## K-005: array binds campuran melebar ke untyped
- Lapisan: db
- Pola yang dicoba: `conn.execute(sql, [title, nil, 3, 1.5])` (D-004)
- Yang terjadi (`--warn-widen`, test/db_connection_test.rb):
  ```
  kilau/db/connection_spinel.rb:48:26: warning: parameter `binds` of `execute` widened to untyped (boxed poly slow path)
  test/db_connection_test.rb:12:90: note: passed `` is Array[untyped] -- born here: no untyped input
  kilau/db/connection_spinel.rb:101:31: warning: parameter `value` of `bind` widened to untyped (boxed poly slow path)
  kilau/db/base.rb:15:26: warning: parameter `binds` of `check_binds` widened to untyped (boxed poly slow path)
  ```
- Repro: framework/test/db_connection_test.rb (`spinel $(spin flags) --warn-widen ...`)
- Klasifikasi: pelebaran-tipe (sudah diduga: array bernilai campuran)
- Solusi yang dipakai: diterima. `bind` men-dispatch per nilai lewat `case`, sekali per parameter SQL.
- Biaya: belum terukur. Diukur di benchmark S4 (Rencana 4). Kalau signifikan, alternatifnya binder bertipe (`bind_text(i, s)`) per kolom di entity hasil generate.
- Upstream: tidak perlu
- **Uji ulang 2026-10-07 ~11:12 WIB** (spinel `ae2c38c71`): `--warn-widen` pada paket sqlite `binds.rb` masih melebar (`int`, `text`, `int_or_nil`, dst.), jadi pelebaran tetap seperti dicatat di atas. File `framework/test/db_connection_test.rb` tidak ada lagi; pelebarannya sekarang terlihat di paket sqlite. Tidak berubah, diterima.

## K-006: `:ptr` dari `ffi_func` melebar ke untyped begitu dioper atau disimpan
- Lapisan: db
- Pola yang dicoba: `Row.new(stmt)` / `Connection.new(handle)` menyimpan pointer SQLite di ivar
- Yang terjadi:
  - Setiap pointer lahir sebagai untyped. Terjadi juga di modul datar paling sederhana (`malloc` → ivar), jadi bukan akibat struktur Kilau.
  - Output `--warn-widen` untuk repro:
    ```
    ptrw.rb:6:18: warning: parameter `p` of `initialize` widened to untyped (boxed poly slow path)
    ptrw.rb:11:16: note: passed `LibC.malloc(16)` is untyped -- born here: no untyped input
    ```
- Repro: repro/k006_ffi_ptr_widens.rb
- Klasifikasi: pelebaran-tipe (perilaku FFI spinel; docs/FFI.md hanya menyebut pointer tidak boleh masuk nilai polimorfik)
- Solusi yang dipakai: diterima untuk sekarang. Semua pemanggilan `Native.*` tetap benar.
- Biaya: setiap akses kolom lewat `Row` mem-unbox pointer statement. Diukur di benchmark S3 (100 baris) di Rencana 4.
- Upstream: kandidat pertanyaan ke spinel (apakah `:ptr` dalam ivar bisa tetap bertipe); belum dilaporkan

## K-007: pemanggilan method yang tak terdefinisi di blok `unless yield` menjadi error tak jelas
- Lapisan: testing (diagnostik compiler)
- Pola yang dicoba: fase RED TDD. `T.check("...") { widget.save(db) }` sebelum `Kilau::Model` ada.
- Yang terjadi:
  - Dalam isolasi: `spinel: unresolved.rb:3: unsupported condition (non-bool): node 10 (YieldNode)` / `1 refusal, nothing written`.
  - Di framework/test/model_test.rb: C yang tidak valid, `kilau/testing/check.rb:9: error: invalid argument type 'sp_RbVal' to unary expression`, lalu `C compilation failed`.
  - CRuby melaporkan `undefined method 'save' for an instance of Gadget (NoMethodError)`.
  - Hilang begitu method-nya didefinisikan. Nilai poly biasa sebagai hasil `yield` bekerja normal.
- Repro: repro/k007_unresolved_call_in_yield_condition.rb
- Klasifikasi: bug-compiler (kualitas diagnostik; bukan perilaku runtime)
- Solusi yang dipakai: tidak perlu. Di fase RED, baca error ini sebagai "method belum ada".
- Biaya: kebingungan saat TDD
- Upstream: **matz/spinel#6093 merged** (2026-09-30 06:53 WIB)
- **Perbaikan (Rencana 6 Fase 2, 2026-09-30):** node `yield` dipakai bersama semua call site, jadi tipenya diambil dari blok call site lain. Hanya satu call site → tak bertipe → ditolak "non-bool"; di samping call site berblok bool → tipe bool, lalu blok yang melempar (`({ sp_raise_nomethod(...); })`, `sp_RbVal`) di-negasi `!` → C gagal (gejala "program besar"). Di samping blok poly sudah benar (`sp_poly_truthy`). `emit_cond` (`codegen_stmt.c`) kini, sebelum dispatch tipe, melihat blok yang di-inline di call site ini: bila tail-nya tak bertipe, `block_tail_is_unresolved` (dipindah dari `codegen_fold.c` jadi helper bersama), dan tidak ada `next v` → kondisi `((yield), 0)` (bentuk sama dengan #5096). Versi pertama lupa syarat tail tak bertipe (blok `1 + 1 == 2` ikut dianggap falsy); temuan CodeRabbit di fork menambah syarat `next`. Tes `test/yield_condition_block_calls_missing_method.rb` merah sebelum, hijau sesudah, GC stress lulus, CI fork hijau, C benchmark identik. Commit `9198a689d`, **PR https://github.com/matz/spinel/pull/6093**.
- **Ukur ulang 2026-12-12, `2026.11.29+5734 (377c2aebd2)`:** repro identik dengan CRuby (stdout dan exit code): `NoMethodError` saat run-time, bukan penolakan kompilasi. Hanya bentuk "dalam isolasi" yang diuji (bentuk di `model_test.rb` tidak).

## K-008: method yang mengembalikan hasil blok melebar ke untyped, termasuk `Post.all`
- Lapisan: db / model
- Pola yang dicoba: helper generik ala Loco (`Pool#with { |conn| ... }`, `query_all(sql, binds) { |row| from_row(row) }`) yang mengembalikan nilai dari blok pemanggil
- Yang terjadi (`--warn-widen`, examples/blog/test/post_model_test.rb):
  ```
  framework/kilau/db/pool.rb:18:7: warning: the return of `with` widened to untyped (boxed poly slow path)
  framework/kilau/db/pool.rb:38:7: warning: the return of `query_all` widened to untyped (boxed poly slow path)
  src/models/posts.rb:11:3: warning: the return of `all` widened to untyped (boxed poly slow path)
  framework/kilau/model/errors.rb:15:5: warning: the return of `[]` widened to untyped (boxed poly slow path)
  src/models/_entities/posts.rb:29:5: warning: the return of `insert_binds` widened to untyped (boxed poly slow path)
  ```
  - Satu method dipakai dengan blok yang mengembalikan tipe berbeda (Integer, String, Post), sehingga return-nya melebar dan hasil `Post.all` ikut boxed.
  - `Errors#[]` (lookup `Hash[String, String]` → `String | nil`) juga melebar. Ini relevan untuk R2.
- Repro: examples/blog/test/post_model_test.rb (`spinel $(spin flags) --warn-widen ...`)
- Klasifikasi: pelebaran-tipe
- Solusi yang dipakai: diterima di Rencana 1, karena perilakunya benar di kedua engine.
- Biaya: belum terukur. Kandidat perbaikan di Rencana 2/4 kalau benchmark S3 menunjukkan biaya: entity hasil generate menyediakan finder bertipe sendiri (`all`, `find_by_id`) yang memanggil `Connection#query` langsung, bukan lewat blok generik pool.
- Upstream: tidak perlu (sifat inferensi return per method, bukan per pemanggilan)
- **Uji ulang 2026-10-07 ~11:12 WIB** (spinel `ae2c38c71`): `--warn-widen` pada `examples/blog/test/post_model_test.rb` masih melaporkan `Pool#with`, `query_all`, `query_first` (paket sqlite) dan `Model#destroy`. Tidak berubah, diterima.

## K-009: `StringIO` gagal link karena izin file instalasi
- Lapisan: testing (lingkungan)
- Pola yang dicoba: tes parser HTTP dengan `StringIO` sebagai IO palsu
- Yang terjadi:
  ```
  ld: file cannot be open()ed, errno=13 (Permission denied) path=/usr/local/lib/spinel/packages/stringio/sp_stringio.o in '/usr/local/lib/spinel/packages/stringio/sp_stringio.o'
  clang: error: linker command failed with exit code 1 (use -v to see invocation)
  ```
  CRuby mencetak `a`.
- Repro: repro/k009_stringio_install_perms.rb
- Klasifikasi: lingkungan / instalasi. File `sp_stringio*.o` dimiliki `root:wheel` dengan mode `0640` setelah `sudo make install`.
- Solusi yang dipakai: tes memakai `FakeIO` sendiri (framework/test/support/fake_io.rb). Perbaikan permanen yang butuh izin pengguna: `sudo chmod a+r /usr/local/lib/spinel/packages/*/*.o`, atau install ulang dengan umask 022.
- Biaya: nol untuk Kilau
- Upstream: **diperbaiki**, matz/spinel#7062 di-merge 2026-10-02 09:33 WIB (`7339b7c43`). Sebelumnya masih ada di master `cd9cc4146`. Akar masalahnya terverifikasi: sccache 0.17.0 menulis object `0640` apa pun umask-nya, termasuk saat cache hit (`cc` biasa menghasilkan `0644`), lalu `make install` menyalinnya dengan `cp -r`. Fix: `chmod -R a+rX` atas `packages/` dan `builtins/` yang terpasang. Commit `4ad0e9709`, branch spinel `k009-install-readable-packages`, PR upstream **matz/spinel#7062** (dibuka 2026-10-02 ~06:45 WIB; CI fork 5.478 lolos; fork #14 ditutup). Uji: install ke PREFIX scratch, resep lama menyisakan 16 object `0640`, resep baru 0. `chmod` manual hanya perlu untuk instalasi spinel yang lebih lama dari `7339b7c43`.
- **Akar masalah (2026-09-29 13:45 WIB):**
  - `common.mk` spinel otomatis membungkus `cc` dengan **sccache** kalau sccache
    terpasang.
  - sccache menulis `.o` dengan mode `0640`, meskipun umask-nya `022`. Contohnya
    `build/regexp/*.o` dan `packages/*/*.o` di worktree.
  - `make install` menyalin `packages` dengan `cp -r`, sehingga mode itu ikut
    terbawa, dengan pemilik root.
  - Akibatnya 14 `.o` di 7 paket (json, openssl, strscan, stringio, zlib, tmpdir,
    base64) tidak bisa dibaca user biasa. `umask 022` saat install **tidak**
    menolong.
  - Perbaikan lokal: `sudo chmod a+r /usr/local/lib/spinel/packages/*/*.o`, sudah
    dijalankan pengguna. Setelahnya repro k009 ter-link dan sama dengan CRuby.
  - Kandidat upstream: installer sebaiknya memakai `install -m 0644` atau `chmod`
    setelah `cp`, atau build tanpa sccache (`NO_CCACHE=1`) untuk install.

## K-010: method yang di-override subclass exception, dipanggil setelah `rescue Base => e`, gagal compile
- Lapisan: controller
- Pola yang dicoba: `class Kilau::Error; def status = 500; end` dengan `NotFound#status = 404`, lalu `rescue Kilau::Error => e; e.status` di dispatcher
- Yang terjadi:
  - `repro/k010_exception_method_override.rb:14: error: no member named 'cls_id' in 'struct sp_Exception_s'` (exit compile 1). CRuby mencetak `404`.
  - Pada varian yang sama (probe 2026-09-28), `e.is_a?(NotFoundErr)` mengembalikan `false`, padahal CRuby `true`. Tanpa override method, `is_a?` benar.
- Repro: repro/k010_exception_method_override.rb
- Klasifikasi: bug-compiler
- Solusi yang dipakai: status disimpan sebagai ivar lewat `initialize(status, message)`, dan subclass memanggil `super(404, message)`. Tidak ada override method pada subclass exception.
- Biaya: nol
- Upstream: **diperbaiki upstream** (lulus sejak `1ba12fb74`; sama dengan CRuby di `cd9cc4146`, 2026-10-02).

## K-011: `URI.decode_www_form_component` mendekode input rusak diam-diam, termasuk menjadi byte NUL
- Lapisan: http
- Pola yang dicoba: `Kilau::Form.unescape` = `URI.decode_www_form_component` + `rescue ArgumentError` → 400 (seperti di CRuby)
- Yang terjadi (repro, spinel vs CRuby):
  ```
  "%zz" -> "\u0000"          | CRuby: ArgumentError invalid %-encoding (%zz)
  "post%5Bt%zz" -> "post[t\u0000" | CRuby: ArgumentError
  "%4" -> "%4"                | CRuby: ArgumentError
  "a%2" -> "a%2"              | CRuby: ArgumentError
  "%C3%A9" -> "é"             | sama
  ```
  Input form berisi `%zz` akan sampai ke aplikasi sebagai byte NUL tanpa error.
- Repro: repro/k011_uri_decode_malformed.rb
- Klasifikasi: bug-compiler / stdlib (perilaku berbeda dari CRuby, diam-diam; relevan keamanan)
- Solusi yang dipakai: `Kilau::Form.unescape` memvalidasi sendiri bahwa setiap `%` diikuti dua digit hex (kalau tidak, `BadRequest` 400), baru memanggil decoder stdlib. Tes `broken percent-encoding in a form/query is BadRequest` lulus di kedua engine.
- Biaya: satu pemindaian string per nilai form
- Upstream: **diperbaiki upstream** (lulus sejak `1ba12fb74`; sama dengan CRuby di `cd9cc4146`, 2026-10-02).

## K-012: proc yang disimpan lalu dipanggil lewat `.call` memutus inferensi tipe (menjawab R1)
- Lapisan: routing
- Pola Loco yang dicoba: `get { |app_context, request| list(app_context, request) }` → `Endpoint` menyimpan blok → `Dispatcher` memanggil `route.endpoint.call(app_context, request)`
- Yang terjadi (`--warn-widen`, framework/test/dispatcher_test.rb, 2026-09-28 ~16:45 WIB):
  ```
  kilau/controller/controller.rb:11:5: warning: the return of `call` widened to untyped (boxed poly slow path)
  kilau/controller/controller.rb:11:38: note: returned `@handler.call(app_context, request)` is untyped -- born here: no untyped input
  kilau/routing/dispatcher.rb:12:5: warning: the return of `call` widened to untyped (boxed poly slow path)
  test/dispatcher_test.rb:16:30: warning: parameter `request` of `list` widened to untyped (boxed poly slow path)
  note: never bound: no call site gives it a type
  ```
  Hal yang sama terjadi untuk `app_context`/`request` di `add`, `show`, `update`, dan `remove`.
- Repro: framework/test/dispatcher_test.rb (`spinel $(spin flags) --warn-widen ...`)
- Klasifikasi: pelebaran-tipe (batas inferensi: argumen dan return proc yang disimpan tidak dilacak)
- Solusi yang dipakai: diterima di Rencana 2, karena perilakunya benar di kedua engine.
- Biaya: belum terukur. Setiap request melewati dispatch boxed, dan setiap akses `request.*`/`app_context.*` di handler berjalan boxed.
- Alternatif (spec §2.2 fallback): `kilau gen routes` menghasilkan `case` yang memanggil `PostsController.list(app_context, request)` langsung, tanpa proc. Diputuskan di Rencana 4 dengan angka S1/S2.
- Upstream: kandidat pertanyaan (apakah tipe argumen/return proc yang disimpan bisa dilacak bila semua pemanggil konsisten); belum dilaporkan

## K-013: method buatan bernama sama dengan bawaan (`match`) pada receiver untyped di-resolve ke bawaan, dan C gagal compile
- Lapisan: routing
- Pola yang dicoba: `Route#match(path)` dipanggil dari `Dispatcher#call`. Di program yang tidak memakai router (misalnya framework/test/smoke_test.rb, yang tetap meng-compile seluruh framework), `route` tidak pernah bertipe.
- Yang terjadi:
  - Di test suite: `kilau/routing/dispatcher.rb:16: error: assigning to 'volatile sp_RbVal' from incompatible type 'sp_MatchData *'`. `smoke_test` dan `http_parser_test` gagal build, sedangkan `dispatcher_test` (yang memakai router) lulus.
  - Repro minimal: `k013.rb:12: error: assigning to 'sp_RbVal' from incompatible type 'sp_MatchData *'`. CRuby jalan normal.
- Repro: repro/k013_builtin_name_on_untyped_receiver.rb
- Klasifikasi: bug-compiler
- Solusi yang dipakai: `Route#match` → `Route#match_path` (sampai 2026-09-30; **dicabut** setelah matz/spinel#6063 di-merge dan compiler Kilau naik ke `35ddccadb`: nama kembali `match`, suite hijau dari build bersih, sedangkan compiler lama `6626c0f05` gagal 11/14 dengan error K-013). **Aturan umum:** hindari nama method yang sama dengan method bawaan String/Array/Hash (`match`, `size`, `each`, `call`, ...) pada kelas framework yang bisa tidak terpakai di sebagian program.
- Biaya: nol (ganti nama)
- Upstream: **diperbaiki** (matz/spinel#6063, di-merge 2026-09-30 06:32 WIB).
- **Perbaikan (Rencana 6 Fase 2, 2026-09-30):** analyzer (`an_user_defines_or_reads`) menghitung setiap kelas yang mendefinisikan `match`, sedangkan codegen (`user_defines_or_reads`) hanya kelas yang bisa dijangkau. Karena `Route` tak pernah dibuat, codegen memakai `match` bawaan (`sp_MatchData *`) ke slot yang analyzer beri tipe poly, dan C gagal. Arm `match` di `codegen_call_recv.c` kini mem-box hasil bawaan bila analyzer mengetik panggilan itu poly (`match?`/`=~` sudah aman; `size` dicek aman). Tes `test/untyped_receiver_builtin_match_beside_user_match.rb` merah sebelum, hijau sesudah, GC stress lulus, C benchmark identik. Commit `705e36969`, CI hijau + CodeRabbit bersih di PR fork #4, lalu **PR https://github.com/matz/spinel/pull/6063** (dibuka 2026-09-30 05:44 WIB; CodeRabbit upstream: tanpa temuan), **di-merge oleh matz 2026-09-30 06:32 WIB** (`35ddccadb`).

## K-014: kode mati dengan receiver untyped bisa ditolak, bergantung pada isi program lain
- Lapisan: model (terpicu dari tes HTTP server)
- Pola yang dicoba: `Migrator#rollback` / `#status_lines` membandingkan dan meng-interpolasi `m.version`. Di framework/test/http_server_test.rb, Migrator tidak dipakai sama sekali, tapi tetap ikut di-compile sebagai bagian dari framework.
- Yang terjadi:
  ```
  spinel: .../framework/kilau/model/migrator.rb:41: unsupported equality: node 3625 (CallNode `==`) recv=CallNode/ty1 argc=1 arg0ty6
  spinel: .../framework/kilau/model/migrator.rb:52: unsupported interpolation value: node 3684 (EmbeddedStatementsNode)
  spinel: 2 refusals, nothing written
  ```
  - Tes lain yang juga meng-compile Migrator tanpa memakainya (dispatcher_test, smoke_test) tidak kena.
  - Repro kecil (class + Migrator mati, dengan atau tanpa `require "socket"` / Thread) **tidak** memicunya.
  - Pemicu pastinya **belum terisolasi**. Pencarian dihentikan sesuai batas 6–8 giliran per masalah.
- Repro: belum ada yang minimal. Kondisi pemicunya adalah framework/test/http_server_test.rb di commit sebelum perbaikan (lihat git log Task 5 Rencana 2).
- **Isolasi lanjutan (Rencana 6 Fase 1, 2026-09-29 16:26 WIB, spinel `1ba12fb74`)**: penolakan yang sama masih muncul (bentuk lama: `migrator.rb` tanpa `to_s` + `http_server_test.rb`). Temuan:
  1. reduksi per file (oracle: CRuby berjalan sukses + spinel menolak dengan `unsupported equality`): wajib ada rantai **kode mati** `cli/schema_cli` → `model/migrator` → `model/migration`, plus `db/connection_spinel`. File lain tidak bisa dilepas karena dipakai tes HTTP yang hidup;
  2. rantai kode mati itu **saja** (15 file framework, badan program `puts "ok"`) ter-compile normal. Jadi penolakan juga butuh **bagian hidup** program (server HTTP, Dispatcher, Config, dan seterusnya). Itu menjelaskan kenapa repro kecil dulu tidak pernah memicunya;
  3. pesan penolakan: `recv=CallNode/ty1 argc=1 arg0ty0`. `m.version` bertipe nil, karena `Migration#version` di kelas dasar hanya `raise` dan tes ini tidak punya subclass migrasi, sedangkan argumennya tidak diketahui tipenya. Repro tulisan tangan dengan bentuk itu (kode mati saja) ter-compile normal;
  4. temuan terkait: kalau `Migrator` **dipakai** dan `version` hanya `raise`, spinel menolak `"#{m.version}"` saat compile (`unsupported interpolation value`), padahal CRuby baru gagal saat runtime.
- ddmin per baris dengan oracle ketat (CRuby harus berjalan sukses) masih berjalan (1.428 → 853 baris saat dicatat). Batas 6–8 giliran untuk K-014 sudah tercapai.
- Klasifikasi: bug-compiler (dugaan: receiver untyped di kode mati di-resolve ke tipe lain; sekeluarga dengan K-013)
- Solusi yang dipakai: `m.version.to_s` sebelum `==` dan interpolasi, sehingga operand selalu `String`. **Aturan umum:** di kode framework yang bisa mati di sebagian program, paksa tipe primitif (`to_s`, `to_i`) sebelum `==` dan interpolasi pada nilai dari receiver generik.
- Biaya: nol
- Upstream: **diperbaiki** (lihat Fix di bawah). Catatan lama: "perlu isolasi lebih dulu", sudah terisolasi 2026-10-02.
- **Workaround dicabut 2026-10-07 ~11:12 WIB** (`framework/kilau/model/migrator.rb`, baris 30, 41, 53). Dengan `spinel` `ae2c38c71` (terpasang), `migrator_test`, `http_server_test`, `schema_cli_test` dan 13 tes framework lainnya lolos sama dengan `.expected`. Compiler lama `ea9feecfe` tidak lagi dipakai, jadi tidak ada uji silang.
- **Terisolasi 2026-10-02** (spinel master `2be1b3c59`): pemicunya adalah method yang **selalu raise** (`Migration#version` di kelas dasar), bukan kode mati. Analyzer mengetiknya `TY_VOID` ("ty1" di pesan penolakan). Codegen menolak `==`/`!=` dan interpolasi atas call VOID. Repro minimal (19 baris, receiver poly lewat `@ms.map { |m| ... }`) gagal compile di master, sedangkan CRuby mencetak `raised subclass` dua kali. Penolakan bergantung pada isi program lain karena subclass yang meng-override `version` (dengan String) membuat dispatch poly bertipe String, dan tes HTTP tidak punya migrasi.
- **Fix**: `call_never_returns` (`src/codegen_util.c`), dipakai emitter interpolasi (diperlakukan seperti arm `sp_raise_*`, #4092) dan emitter `==`. VOID saja tidak cukup: `puts`/`print`/`p`/`warn` tanpa receiver juga VOID tapi mengembalikan nil (`puts(...) == nil` tetap `true`). Commit `62f363590`, branch spinel `k014-raise-only-method-value`, PR upstream **matz/spinel#7064**, **di-merge 2026-10-02 09:33 WIB** (`417abb662`). **Perluasan** ke operator, call method dan rantai (`m.version + "x"`, `< 3`, `.size`, `m.version - 1 > 2`): branch `k014b-raise-only-method-more-positions`, **matz/spinel#7095 di-merge 2026-10-02 12:22 WIB** (`09e78f57a`; fork #16 ditutup). Local assignment `x = m.version` sudah berfungsi sejak awal. Workaround `.to_s` di `migrator.rb` (baris 30, 41, 53) bisa dicabut **setelah** compiler Kilau dinaikkan ke spinel yang berisi `417abb662`.

## K-015: Integer di array binds campuran terbaca sebagai String, lalu segfault (jalur handler lewat `Endpoint#call`)
- Lapisan: db / routing
- Pola yang dicoba: blog `POST /posts` → `Endpoint#call` (proc tersimpan) → `PostsController.add` (parameter untyped, K-012) → `Post#save(db)` (dispatch poly `db.insert`) → `Pool#insert` → `Connection#execute` → `DB.check_binds(binds)` dengan `binds = [@title, @content, @created_at, @updated_at]`
- Yang terjadi:
  - Binary tes: `Segmentation fault: 11` (exit 139), di spinel saja. CRuby cocok dengan snapshot.
  - lldb (build `--debug`): crash di `sp_str_include + 36`, `lr` = `_proc_1 + 692 at base.rb:21:293` (`value.include?("\0")`), `x0 = 0x6aba38b7` = 1790589111 = epoch `created_at`.
  - Mencetak `value.class` per elemen: `bind 2: String` untuk `created_at`, padahal C `insert_binds` mem-push `sp_box_int_or_nil(self->iv_created_at)`.
  - Mengganti `binds.each` dengan loop indeks tidak mengubah apa pun.
- Reduksi (delta-debug di atas app blog):
  | Varian | Hasil |
  |---|---|
  | `Testing::Client#post` | crash |
  | `Dispatcher#call` | crash |
  | `routes[1].endpoint.call` | crash |
  | `PostsController.add(...)` langsung | lulus |
  | `save` di proc biasa dengan ctx untyped | lulus |
  | salinan rantai yang sama tanpa framework (/tmp) | lulus |
- Repro: repro/k015_endpoint_save_crash.rb (butuh app blog; cara pakai di header file). **Belum minimal**; isolasi dihentikan pada batas waktu yang disepakati pengguna.
- **Isolasi lanjutan (Rencana 6 Fase 1, 2026-09-29 14:48 WIB, spinel `1ba12fb74`)**: masih crash (exit 139) di bentuk kode lama (`d8de580` + file app dari `4f4d93b`). Syarat yang terbukti:
  1. endpoint dibuat dari **blok yang ditangkap lewat `&handler`** (`Kilau::Controller.post { |c, r| … }`). Literal `proc { … }` yang dioper ke `Endpoint.new` tidak crash, dan panggilan `PostsController.add` langsung juga tidak;
  2. di dalam blok, `Post.new` + `post.save(c)`, dengan `c` = pool (argumen proc untyped). `Testing::Client`, `Dispatcher`, `AppContext`, dan route table **tidak** dibutuhkan;
  3. **kode mati** harus ikut di-compile: `model/migration` + `model/migrator` + `migration/migrator.rb` app (Migrator tidak pernah dibuat, dan `@conn` di dalamnya untyped; ia memanggil `@conn.execute(sql, [migration.version])` dan `@conn.query(...)`) serta `http/request` (yang punya `Request#query(name)`, bernama sama dengan `Connection#query`). Tanpa salah satunya, crash hilang;
  4. lapisan lain framework (server, parser, Config, Format, Routes, Dispatcher, Testing, CLI) dan kode app lain tidak dibutuhkan.
- **Repro minimal (2026-09-29 17:44 WIB)**: **repro/k015_user_each_misreads_array_element.rb** (Ruby murni, tanpa SQLite atau Kilau, dengan trace). CRuby mencetak `bind: Integer`, `bind: NilClass`, lalu 303. Spinel `38dc57dd`/`1ba12fb74` mencetak **`bind: String`** untuk elemen Integer, lalu `String#include?` segfault (exit 139).
- **Syarat** (masing-masing dibuktikan dengan menghapusnya di versi rapi):
  1. ada kelas buatan pengguna dengan method **`each` yang `yield`** (`Errors#each`, tidak pernah dipanggil; `yield 1` sudah cukup). Kalau di-rename atau tanpa `yield`, tidak crash. Dugaan: `binds.each { … }` pada receiver untyped di-dispatch poly dan ikut mempertimbangkan `each` buatan pengguna (sekeluarga dengan K-013);
  2. method mati mengoper Array berisi String ke `execute` yang sama (`Migrator#migrate` pada `@conn` untyped), plus kelas `Migration#version` yang mengembalikan String;
  3. jalur hidup berjalan di dalam blok yang ditangkap lewat `&handler`, disimpan di ivar, dan dipanggil lewat method (`Endpoint#call`). Literal `proc`, atau `save` langsung, tidak crash.
- Tidak dibutuhkan: SQLite/FFI, `Thread::Queue`, `Pool#with`, loop bind, dan String di binds (cukup `[Integer, nil]`).
- Jalan reduksi (Rencana 6 Fase 1): per file (724 baris) → per method dengan checkpoint (496) → SQLite diganti stub Ruby murni (411) → per baris (172) → pemangkasan kumulatif dan repro bersih.
- Klasifikasi: bug-compiler/runtime (pembacaan elemen array poly salah tag), serius (crash)
- Solusi yang dipakai: binder bertipe `Kilau::DB::Binds` menggantikan array binds campuran (D-019). Tidak ada lagi `PolyArray` di jalur SQL.
- Biaya: perubahan API `execute/query/insert(sql, binds)` di Rencana 1 (binds kini `Binds`, bukan Array). Sekaligus menghapus pelebaran K-005.
- Upstream: **diperbaiki** (matz/spinel#6008)
- **Perbaikan (Rencana 6 Fase 2, 2026-09-30):** `Pool#insert` hanya dijangkau lewat receiver yang tidak diikat call site bertipe, jadi parameternya `UNKNOWN` selama fixpoint dan baru dilebarkan ke `POLY` oleh backstop "never bound" (`src/analyze.c`) sesudahnya; pengikatan parameter tidak dijalankan ulang, sehingga `Connection#execute`'s `binds` hanya diberi tipe oleh call site mati `[migration.version]` → `StrArray`. Saat jalan, `sp_poly_as_str_array` membaca tiap elemen sebagai `v.s` tanpa cek tag → Integer jadi pointer string → segfault. (`Errors#each` hanya menentukan apakah literal mati bertipe `StrArray` atau `PolyArray`.) Backstop kini dua tahap: (1) lebarkan parameter method yang bisa dijangkau panggilan (self implisit, receiver kelasnya/turunannya, atau receiver poly/belum ditentukan) lalu ikat ulang parameter sampai stabil; (2) baru lebarkan parameter method yang tak dipanggil siapa pun. Versi pertama (ikat ulang setelah melebarkan semua) gagal `infer-test` #4889 di CI fork dan diperbaiki. Tes `test/widened_param_reaches_its_callee.rb` segfault sebelum, hijau sesudah; CI penuh hijau di PR fork; C benchmark identik. Commit `592036080`, **PR https://github.com/matz/spinel/pull/6027**, **di-merge oleh matz 2026-09-30 03:26 WIB** (`5fb976da3`). CodeRabbit: satu temuan (`is_descendant` untuk kelas yang sama) tidak valid, dibalas.
- **Workaround tidak lagi wajib (2026-09-30, compiler `35ddccadb`):** repro sama dengan CRuby. `Kilau::DB::Binds` **dipertahankan** karena desain (D-019): builder bertipe menjaga bind tetap sempit, sedangkan array campuran selalu `Array[untyped]` (K-005) dan lewat jalur boxed.

## K-016: `Pool#query_first` mengembalikan `nil` saat dipanggil dari handler; penugasan dari blok bersarang hilang
- Lapisan: db
- Pola yang dicoba: `found = nil; with { |conn| conn.query(sql, binds) { |row| found = yield(row) unless taken ... } }; found`, dipanggil dari `PostsController.load_item` (parameter untyped, K-012) lewat dispatch poly
- Yang terjadi (2026-09-28 ~17:03 WIB, framework dengan `Binds`):
  - Tes blog `GET /posts/1` setelah create → 404 di spinel. CRuby 200.
  - Instrumentasi di `load_item` (program tes yang sama):
    ```
    id=1 class=Integer kind=1 int_at=1
    sql=SELECT id, title, content, created_at, updated_at FROM posts WHERE id = ? LIMIT 1
    post=nil
    ```
  - Pada konfigurasi yang sama: `query_all(...)` → `size=1`, `query_first(...)` → `nil`.
  - **Sensitif terhadap seluruh program:** menambahkan satu pemanggilan bertipe `Post.find_by_id(db, 1)` di mana pun dalam program membuat `query_first` benar lagi.
  - Repro mandiri dengan pola yang sama (/tmp, blok bersarang + `yield` + receiver untyped) lulus.
- Repro: **repro/k016_nested_block_assignment.rb** (37 baris Ruby murni, tanpa SQLite atau Kilau; 2026-09-29 14:42 WIB). CRuby mencetak 200, spinel `38dc57dd` dan `1ba12fb74` mencetak 404.
- **Syarat minimal** (masing-masing dibuktikan dengan menghapusnya; tanpa syarat itu spinel juga mencetak 200):
  1. penugasan `found = yield(row)` berada **dua tingkat blok** di dalam (`with { query { … } }`); satu tingkat benar;
  2. argumen blok luar **berasal dari koleksi** (`@idle.pop`, Array atau `Thread::Queue`); objek dari ivar benar; `begin/ensure` tidak berpengaruh;
  3. `query_first` dipanggil pada **parameter proc** (receiver untyped), dan proc itu **disimpan di ivar lalu dipanggil dari method** (`Endpoint#call`); proc yang dipanggil dari variabel lokal benar.
- Jalan reduksi (Rencana 6 Fase 1): program blog (1.661 baris setelah di-flatten) → tanpa server/CLI/migrasi/POST (1.241) → bisection per lapisan (Client, Dispatcher, dan controller tidak dibutuhkan; proc tersimpan wajib) → framework DB + `Endpoint` saja → sintetis tanpa SQLite → 37 baris.
- Temuan sampingan: di program blog, proc `{ |c, r| c.db.query_first(…) { |row| row.int(0) }.nil? ? 404 : 200 }` membuat spinel menolak `src/controllers/posts.rb:53` dengan `unsupported condition (non-bool)`. Ini sekeluarga dengan K-007/K-014, dan belum diisolasi.
- **Mekanisme (Rencana 6 Fase 2, 2026-09-30 ~01:00 WIB, dibuktikan dengan instrumentasi):** tipe nilai `yield` dihitung `yield_value_type` (`src/analyze_util.c`) dari blok di tiap call site yang di-resolve `yvt_callee_index`, yang hanya me-resolve receiver bertipe objek. Satu-satunya pemanggil `query_first` adalah parameter proc (receiver `poly`, efek K-012), jadi call site dilewati dan nilai yield tetap `UNKNOWN`. `found` lalu bertipe dari penulisan lainnya saja (`nil`), return method `nil`, dan fungsi C di-emit `void` sehingga nilai `found` dibuang. Codegen tetap mengirim panggilan ke `sp_Pool_query_first` lewat `switch (cls_id)` dan membaca nilai yield sebagai poly.
- **Koreksi syarat:** blok bersarang dua level **tidak** diperlukan. Yang menentukan: receiver poly, dan tidak ada jalur lain yang memberi tipe ke lokal itu. `conn = @idle.last` menyembunyikan bug (panggilan bertipe `conn.query` memberi `found` tipe poly lewat jalur lain); `@idle.pop` memunculkannya.
- **Perbaikan:** `yield_value_type` mencatat call site yang dilewati bila receiver-nya poly dan namanya sama dengan method instance itu; bila tidak ada call site ter-resolve yang memberi tipe, nilai yield = poly. Tes `test/yield_value_through_poly_receiver.rb` merah sebelum (`nil`/`true`/`nil`), hijau sesudah, lulus di bawah `SPINEL_GC_STRESS=1`. `make check` RC=0 (4.741 pass; 25 timeout dalam satu jendela 90 dtk, lulus saat diulang). C yang di-emit untuk 62 benchmark + optcarrot identik (optcarrot 1128 fps). Commit `76c9df044`, **PR https://github.com/matz/spinel/pull/6008** (dibuka 2026-09-30), **di-merge oleh matz 2026-09-30 02:21 WIB** (`fe642d488`). CodeRabbit memberi 2 temuan: (1) mode `g_yvt_unify_all` mengabaikan call site poly bila ada call site bertipe; tidak bisa direproduksi dengan tiga bentuk (yield biasa, akumulator `out << yield`, `blk.call`), dibalas tanpa perubahan kode; (2) alias yang dipanggil lewat receiver poly; ternyata bug terpisah yang sudah ada sebelumnya, dicatat sebagai K-019.
- Klasifikasi: bug-compiler (tipe nilai `yield` saat semua pemanggil lewat receiver poly)
- Solusi yang dipakai: `query_first` mengumpulkan ke array (`found << yield(row) if found.empty?`, lalu `found.first`), pola yang sama dengan `query_all` yang terbukti benar
- Biaya: nol
- Upstream: **diperbaiki** (matz/spinel#6008, di-merge 2026-09-30 02:21 WIB).
- **Workaround dicabut (2026-09-30, compiler `35ddccadb`):** `Pool#query_first` kembali `found = yield(row)` di blok bersarang; suite hijau termasuk tes blog `show escapes the title` yang dulu memicu K-016.

## K-017: satu `elsif <panggilan> == 0` + `raise` di `Model#save` merusak jalur insert di cabang lain
- Lapisan: model
- Pola yang dicoba (perbaikan temuan review Rencana 2 #1): `elsif db.execute(update_sql, update_binds) == 0; raise Kilau::Error::NotFound, "row #{id} no longer exists"; end`
- Yang terjadi:
  - framework/test/model_test.rb di spinel gagal pada save valid **pertama** (cabang insert, bukan update) dengan `nil given to int; use int_or_nil for a nullable column (Kilau::DB::Error)`. Timestamp yang baru diisi `touch` terbaca nil oleh `Binds#int`.
  - CRuby lulus.
  - Ditulis ulang sebagai `else; changed = db.execute(...); raise ... if changed.to_i == 0; end` → lulus di kedua engine.
- Repro: **repro/k017_elsif_argument_evaluated_early.rb** (Ruby murni, dengan trace; 2026-09-29 14:55 WIB).
- **Mekanisme, terbukti dengan trace** (spinel `38dc57dd` dan `1ba12fb74`): argumen pemanggilan di kondisi `elsif` (`db.execute("update", update_binds)`) **dievaluasi sebelum cabang `if` dijalankan**, meskipun cabang `if` yang diambil. `update_binds` → `.int(@id)` dengan `@id` masih nil → `nil given to int`. CRuby tidak pernah memanggil `update_binds` di jalur insert. Jadi yang dulu dibaca sebagai "timestamp nil" sebenarnya `@id` yang nil.
- **Syarat** (masing-masing dibuktikan dengan menghapusnya):
  1. cabang kedua berbentuk `elsif <recv>.<call>(<arg>)`. Bentuk `else; x = <recv>.<call>(<arg>); end` benar, dan tanpa cabang kedua juga benar;
  2. argumennya (`update_binds`) memanggil method yang dipakai cabang `if` (`insert_binds`). Argumen yang dibangun sendiri benar.
- Tidak dibutuhkan: superclass atau modul, `== 0`, `raise` di cabang, dan kode lain di framework. `elsif check(arg)` polos di method top level dievaluasi benar, jadi bentuk pastinya masih lebih sempit dari "setiap argumen `elsif`".
- **Perbaikan (Rencana 6 Fase 2, 2026-09-29 17:11 WIB)**: di spinel, `emit_if` (`src/codegen_stmt.c`) kini menangkap prelude predikat `elsif` dan meng-emit-nya di dalam blok `else` milik `elsif` itu, sama seperti yang sudah dilakukan emitter lengan `case`/ternary. Tes baru `test/elsif_condition_args_wait_for_their_branch.rb` (+ snapshot CRuby) gagal sebelum dan lulus sesudah perbaikan. `make check`: 4.597 pass, 0 fail, `alloc-report-test`, `infer-test`, dan `spin-e2e` hijau. Commit `05a5ebef6` di branch `elsif-condition-args-in-branch` (fork `yosefbennywidyo/spinel`). **PR upstream: https://github.com/matz/spinel/pull/5789** (dibuka 2026-09-29), **di-merge oleh matz 2026-09-29 17:49 WIB** (merge commit `dca09ca13`). CI hijau (gcc, clang, macOS, wasm32-wasi); CodeRabbit tanpa temuan (cek Docstring Coverage "inconclusive" diabaikan, repo tidak memakai docstring).
- Reduksi (Rencana 6 Fase 1): program tes (framework penuh) → reduksi per file (cukup DB + model + entity) → repro sintetis 50 baris → pemangkasan kumulatif (37) → tanpa superclass (33) + trace.
- Klasifikasi: bug-compiler (sensitivitas inferensi seluruh program; sekeluarga dengan K-015/K-016)
- **Verifikasi (2026-09-29 23:10 WIB)**: dengan spinel `6626c0f05` (berisi `dca09ca13`), `repro/k017_elsif_argument_evaluated_early.rb` keluar 0 dengan output sama persis dengan CRuby; `1ba12fb74` masih `nil given to int`. Suite Kilau hijau (14/14, 8/8, 4/4, CRuby 26/26).
- Solusi yang dipakai: dulu bentuk `else` + variabel + `to_i`. Sejak 2026-09-29 23:20 WIB `Model#save` kembali ke bentuk `elsif … == 0` (butuh spinel ≥ `dca09ca13`); suite 14/14, 8/8, 4/4, CRuby 26/26.
- Biaya: nol
- Upstream: **diperbaiki** (matz/spinel#5789) -- **REGRESI ditemukan ulang 2026-10-12
  ~17:50 WIB, lalu diperbaiki ulang dan di-merge 2026-10-12 ~21:37 WIB
  (matz/spinel#8679)**. Lihat blok di bawah untuk kronologi lengkap, termasuk
  koreksi diagnosis awal yang salah arah.

**Regresi, 2026-10-12 ~17:50 WIB** (spinel master `46a9efb16`, 73 commit di depan `9c2582011`,
jauh setelah `dca09ca13`): `repro/k017_elsif_argument_evaluated_early.rb` kembali gagal
dengan persis bug ASLI yang dijelaskan di komentar file itu sendiri (`update_binds
called` lalu `nil given to int`), bukan output CRuby. Test resmi `#5789`
(`test/elsif_condition_args_wait_for_their_branch.rb`) tetap LULUS tanpa perubahan di
spinel master yang sama, jadi fix `05a5ebef6` sendiri tidak di-revert.

**Diagnosis awal (salah arah, dikoreksi di bawah)**: dikira bentuk `elsif` DUA ARGUMEN
(`db.execute("update", update_binds)`, literal string + panggilan method) adalah
pemicunya, karena reduksi argumen tunggal (`elsif update_binds`) sempat lolos benar.
Repro minimal pertama disimpan sebagai **repro/k017b_elsif_two_arg_call_evaluated_early.rb**.

**Akar masalah sesungguhnya (ditemukan 2026-10-12 ~19:00-20:30 WIB, lewat instrumentasi
debug sementara di `nullable_int_value`/`src/analyze.c`)**: bukan soal jumlah argumen
`elsif` sama sekali -- bentuk dua-argumen itu cuma kebetulan cocok dengan bentuk repro
asli. Bug sesungguhnya: **bare self-call ke method `attr_reader`** (`id.nil?` tanpa
`self.`) tidak mewarisi fakta nullability ivar-nya dengan benar, saat ivar yang
sama di-assign nilai konkret non-nil di CABANG YANG SAMA (`self.id = db.insert(...)`).
`if self.id.nil?` (receiver eksplisit, method sama) selalu menjawab benar --
`nullable_int_value`'s cabang `CallNode` punya dua jalur: untuk receiver eksplisit,
re-derive langsung dari `ivar_nullable_int[iv]`; untuk bare self-call, hanya percaya
`scope.ret_nullable_int` milik method `id` yang di-resolve -- dan method getter
sintetis (`def id = @id`) TIDAK PERNAH ditandai `ret_nullable_int` oleh fixpoint umum
begitu ada sibling-write yang menetapkan tipe ivar jadi Integer/Float konkret.
Direduksi ke 12 baris murni (tanpa kaitan sama sekali dengan `elsif`, cukup `if
id.nil? ... self.id = 99 ... end`), lalu diverifikasi 2 repro kilau cocok CRuby.
- **Bug kedua, ditemukan sendiri lewat gate run fork sebelum sampai PR**: fix pertama
  (menyamakan jalur re-derivasi untuk bare self-call) salah memukul rata ke member
  `Struct.new`/`Data.define` juga -- heuristik `ivar_assigned_in_initialize`
  (dipakai bersyarat untuk tipe Float) menjawab `false` untuk SETIAP member struct
  (karena constructor-nya sintetis, bukan `def initialize` literal), salah
  menandai method reader Float milik struct sebagai nullable (`sp_ofloat`) padahal
  codegen struct-nya sendiri mengembalikan `sp_float` biasa -- C type mismatch,
  ketahuan dari dua test korpus spinel (`issue_2872`, `struct_block_overrides_bracket`)
  gagal compile di gate run fork pertama. Diperbaiki dengan menambah pengecualian
  `is_struct`, lalu diverifikasi ulang: 58 file test (ivar/nullable/attr_reader +
  struct/Data) cocok CRuby, gate fork hijau 18/18.
- Repro minimal final: **test/bare_self_call_reader_nil_check_sibling_write.rb**
  (ditambahkan ke suite resmi spinel sendiri, bukan `repro/` kilau, karena ini
  murni bug compiler tanpa kaitan konteks kilau).
- **Upstream: diperbaiki, di-merge** -- **matz/spinel#8679** (judul: "A bare
  attr_reader self-call's nil check answers per call, not per method"), di-merge
  oleh matz 2026-10-12 ~21:37 WIB (merge commit `e07cb990e`), diverifikasi masuk
  `master` persis sesuai PR (`git diff <parent> <merge-commit>` = 3 file, 68 baris,
  cocok diff PR). Gate fork hijau 18/18 sebelum PR dibuka (`Gate: green tree
  5aeefa3cc744 master 31ccc270711c (linux-x86_64 gcc-13.3.0) tests 7113/0`).
  CI upstream (clang) pass 27m13s, CodeRabbit tanpa temuan. **Compiler Kilau belum
  dinaikkan ke versi yang berisi fix ini** -- langkah berikutnya.

## K-018: `spin test` memakai ulang binary tes lama setelah compiler di-upgrade
- Lapisan: tooling (`spin`)
- Yang terjadi: setelah `sudo make install` spinel `6626c0f05` (2026-09-29 23:08 WIB), `make test` melaporkan 26/26 lulus, tetapi **semua** tes bertanda `(cached)`. Binary tesnya dari 13:43, lebih tua dari compiler, jadi hasil hijau itu masih milik compiler lama.
- Mekanisme (`tools/spin.rb`, `spinel_bin`, di spinel `6626c0f05`): `spin` mencari compiler di `<dir dari $0>/spinel`. Kalau dipanggil lewat PATH (`spin test`), `$0` hanya `spin`, sehingga `File.expand_path` menunjuk ke direktori kerja. Kandidat itu tidak ada, dan fungsi mengembalikan nama polos `"spinel"`. `File.exist?("spinel")` false, sehingga mtime compiler dianggap 0 dan tidak pernah membuat cache basi (batas kesegaran #3202).
- Bukti: `cd framework && /usr/local/bin/spin test` → 0 `(cached)`, 14 tes dikompilasi ulang.
- Solusi yang dipakai: `Makefile` Kilau memakai `SPIN ?= $(shell command -v spin)` (path absolut).
- Klasifikasi: bug-tooling
- Upstream: **PR https://github.com/matz/spinel/pull/5983 di-merge oleh matz 2026-09-30 00:23 WIB** (merge commit `c5898078e`; dibuka ~00:20 WIB, commit `265ed2fea`, branch `spin-compiler-mtime-through-path`). `spinel_bin` sekarang mencari `$0` polos lewat PATH (fungsi `which` di `spin.rb`) sebelum `expand_path`. Tes baru di `tools/spin_e2e.sh` gagal sebelum dan lulus sesudah perbaikan. `make check`: semua leg lulus; corpus 4.647 pass, 1 fail (`hash_store_operand_gc_root`, timeout 10 dtk saat run paralel, lulus 5/5 bila dijalankan sendiri).
- Tindak lanjut: CodeRabbit menemukan bahwa `which` melewati komponen PATH kosong (`:` di awal/akhir, `::`), padahal shell membacanya sebagai direktori kerja. Sejak #5983, `spinel_bin` bisa memakai compiler di sebelah `spin` lain yang lebih belakang di PATH. Perbaikan (`split(":", -1)`, komponen kosong → `.`) + tes e2e dengan `spin` decoy yang compiler-nya selalu gagal (merah sebelum, hijau sesudah): **PR https://github.com/matz/spinel/pull/5997 di-merge oleh matz 2026-09-30 01:24 WIB** (commit `4fafd9ba4`; CI hijau, CodeRabbit tanpa temuan). Hanya `spin-check` yang dijalankan (tidak ada perubahan di `src/`/`lib/`).
- **Uji ulang 2026-10-07 ~11:12 WIB** (spinel `ae2c38c71`): `spin test` dengan path absolut dan dengan nama polos lewat PATH sama-sama membangun ulang setelah `bin/spinel` disentuh. Diuji dengan proyek spin kecil di scratch. Diperbaiki.

## K-019: value object yang di-`yield` ke blok berbentuk proc gagal dikompilasi (awalnya dikira soal alias)
- Lapisan: compiler (codegen alias + yield)
- Yang terjadi: `alias find first_match`, dengan `first_match` yang `yield` di dalam `with { |conn| conn.query { |row| found = yield(row) } }`, menghasilkan C tidak valid: `non-pointer operand type 'sp_Row' incompatible with NULL` / `operand of type 'sp_Row' where arithmetic or pointer type is required` di baris alias dan di `yield` terdalam. CRuby mencetak 7.
- Repro: **repro/k019_alias_of_nested_yield_method.rb** (2026-09-30).
- Diuji di spinel `6626c0f05` (terpasang) dan `76c9df044` (`master` + #6008): gagal di keduanya. Memanggil lewat nama asli (`first_match`) benar. Receiver bertipe maupun poly sama-sama gagal.
- Tidak memicu (alias benar): `yield` langsung, `yield` di dalam satu blok `each`, alias dipanggil berdampingan dengan nama aslinya. Jadi syaratnya lebih sempit; belum direduksi lebih jauh.
- Ditemukan saat menanggapi CodeRabbit di matz/spinel#6008.
- Klasifikasi: bug-compiler
- Solusi yang dipakai: tidak ada (Kilau tidak memakai alias seperti ini)
- Upstream: **diperbaiki** (matz/spinel#6028)
- **Koreksi & perbaikan (Rencana 6 Fase 2, 2026-09-30):** alias tidak berperan; memanggil `first_match` langsung gagal sama. Pemicu minimal: kelas kecil read-only (`Row`) dikompilasi sebagai *value object* (struct), lalu di-`yield` ke blok yang harus jadi proc sungguhan (blok menulis lokal luar dan receiver berasal dari Array). Tiga tempat memperlakukan struct sebagai pointer: (1) `emit_proc_call_args` mengecek `proc_slot_is_ptr` (benar untuk semua objek) sebelum cek by-value → cast `(sp_int)(uintptr_t)` struct, dan temp di-root sebagai pointer; (2) parameter blok tanpa argumen default `NULL`; (3) temp hasil `emit_poly_method_dispatch` diinisialisasi `NULL`. Helper baru `default_value_from_compiler` (nama usulan pengguna) memberi `(sp_X){0}` untuk value object, dipakai hanya di tiga tempat itu. Emitter (3) ditemukan dengan instrumentasi backtrace sementara di `buf_putn` setelah pencarian teks gagal. Tes `test/value_object_yielded_through_a_proc_block.rb` merah sebelum, hijau sesudah, GC stress lulus; CI penuh hijau di PR fork; C benchmark identik. Commit `58fc6b8e4`, **PR https://github.com/matz/spinel/pull/6028**, **di-merge oleh matz 2026-09-30 03:26 WIB** (`7304a08a2`). CodeRabbit: `SP_GC_ROOT` vs `SP_GC_ROOT_STR` untuk field String; tidak valid (`_SP_GC_SLOT_TAG` memilih tag dari tipe C slot), dibalas.

## K-020: nilai `next` di blok diabaikan saat mengetik panggilan method yang `yield`
- Lapisan: compiler (inferensi tipe + codegen blok inline)
- Ditemukan: 2026-09-30, saat menanggapi temuan CodeRabbit di PR K-007 (`next true` sebelum tail yang tak ter-resolve).
- Yang terjadi (`def run = yield`):
  - `p run { next true if 1 == 1; nil }` → Spinel mencetak **`nil`**, CRuby `true` (**nilai salah diam-diam**: `p` di-fold ke "nil").
  - `run { next true if c; "str" }` / `run { next 5 if c; "tail" }` → C gagal (`const char *` ← `sp_RbVal`).
  - `run { next 5 if c; obj.missing }` → C gagal (`sp_int` ← `sp_RbVal`).
- Mekanisme: `method_call_ret` (`analyze_util.c`) mengetik panggilan method yield-tailed dari **tail blok saja**, sedangkan `yield_value_type` sudah menggabungkan `block_next_value_ty`. Setelah diperbaiki, tail berupa panggilan tak bertipe masih ditugaskan ke slot bertipe nilai `next`.
- Perbaikan: `method_call_ret` menggabungkan tipe `next` dengan tail (void → nil); inliner blok (`codegen_iter.c`) menjalankan tail panggilan tak bertipe sebagai `(void)(...)` (ia melempar, atau placeholder nil, dan slot sudah nil). Tes `test/next_value_types_a_yield_call.rb` merah sebelum, hijau sesudah, GC stress lulus, CI fork hijau, C benchmark identik. Review CodeRabbit di fork terlewat karena kuota. Commit `f3d38f439`, **PR https://github.com/matz/spinel/pull/6092**.
- Klasifikasi: bug-compiler (nilai salah diam-diam + C gagal)
- Solusi yang dipakai: tidak perlu di Kilau (pola ini tidak dipakai)
- Upstream: **matz/spinel#6092 merged** (2026-09-30 06:53 WIB)
- **Uji ulang 2026-10-07 ~11:12 WIB** (spinel `ae2c38c71`): repro tiga kasus (`next true`, `next 5`) sama dengan CRuby (`true`, `true`, `5`). Diperbaiki.

## K-021: method `module_function` yang `yield` + `rescue`, dipanggil tanpa receiver setelah `include` top level dengan blok yang selalu raise, menghasilkan C tidak valid
- Lapisan: compiler (inline method modul via top-level include, jalur baru dari matz/spinel#6029)
- Ditemukan: 2026-09-30 saat mencabut workaround K-004.
- Yang terjadi: `include T; check("x") { raises? { raise DbErr, "boom" } }` dengan `raises?` = `yield; false; rescue DbErr; true` → `invalid argument type 'void' to unary expression` di `unless yield` milik `check`. CRuby: `ok x`.
- Tidak memicu: lewat modul (`T.check { T.raises? { raise … } }`), `raises?` tanpa receiver dengan blok yang tidak raise, `check` tanpa receiver dengan blok biasa.
- Repro: **repro/k021_include_rescue_yield_raising_block.rb**
- Klasifikasi: bug-compiler
- Solusi yang dipakai: tes Kilau memanggil `Kilau::Testing.raises_db_error?` lewat modul untuk bentuk ini; **dicabut** 2026-09-30 14:29 WIB (compiler `ea9feecfe`). Compiler terpasang lama `35ddccadb` gagal dengan error K-021 yang sama pada tes tanpa workaround, dan compiler baru lulus.
- Mekanisme (2026-09-30): dua tempat di spinel tidak me-resolve pemanggilan tanpa receiver ke modul yang di-`include` di top level, padahal inliner (#6029) melakukannya. (1) Codegen `call_targets_yielding_method` menganggap ekor blok bukan pemanggilan yang di-inline → bentuk statement → blok bernilai `void`. (2) Analyzer `yvt_callee_index` tidak mencocokkan blok call site ke `yield` method itu → nilai yang dipakai (`n = twice { 2 }`) bertipe nil; sebelumnya gagal link, sesudah perbaikan (1) saja jadi `nil` diam-diam. Keduanya kini jatuh ke `comp_included_method_index`.
- Upstream: **matz/spinel#6151 merged** (2026-09-30), commit `c6cff7c76`; tes `test/toplevel_include_yield_value_tail.rb`. C benchmark + optcarrot identik.

## K-022: method yang `yield` dengan blok bertipe berbeda di call site berbeda menghasilkan C tidak valid
- Lapisan: compiler (tipe nilai yield / inline per call site)
- Ditemukan: 2026-09-30 09:25 WIB saat memperbaiki K-021.
- Yang terjadi: `def twice = yield + yield`; `twice { "a" }` lalu `twice { 1.5 }` → `assigning to 'const char *' from incompatible type 'sp_float'` di `yield + yield`. CRuby: `"aa"`, `3.0`. Sama untuk fungsi top level, `T.twice` lewat modul, dan pemanggilan tanpa receiver setelah `include`; sudah ada sebelum perbaikan K-021.
- Repro: **repro/k022_yield_blocks_of_different_types.rb**
- Klasifikasi: bug-compiler
- Solusi yang dipakai: tidak dibutuhkan Kilau saat ini
- Mekanisme (2026-09-30): `infer_uncached` sudah mengetik `yield` sebagai poly bila nilai blok berbeda antar call site dan nilainya mengalir ke local/ivar/gvar/cvar, elemen array, atau frame rescue/ensure. Posisi argumen dan receiver pemanggilan tidak tercakup, sehingga `yield` mengambil tipe site pertama. Varian lain yang juga kena: `show(yield)` (argumen ke method pengguna) terkompilasi tapi `TypeError` saat runtime.
- Upstream: **matz/spinel#6185** (dibuka 2026-09-30) memperbaiki posisi argumen ke method pengguna (**merged**, commit `98c36b87a` setelah saran CodeRabbit: aturan argumen sadar-receiver; CI korpus penuh 2.453 + 2.453 / 4.906, 0 fail). **Sisa:** `yield + yield` / `yield * 2` (operator builtin) masih gagal compile; analyzer bisa dibuat poly, tapi codegen menurunkan operator per site ke bentuk konkret lalu memasukkannya ke slot poly tanpa box. Kandidat PR terpisah. **Perbaikan penuh 2026-09-30:** **matz/spinel#6219 merged** (2026-09-30 17:22 WIB, di `fff8bdd49`, termasuk perbaikan String `%` dan promote `/ %` dari review CodeRabbit; CI 2.463 + 2.463 / 4.926, 0 fail). Temuan ketiga CodeRabbit (String `+`/`*` dengan argumen yang dikonversi atau ditolak, mis. `yield * 2.0`, `yield + 1`) masuk setelah merge, jadi dibawa oleh **matz/spinel#6226** (commit `74e458ca7`, terbuka): analyzer mengetik `yield` poly bila menjadi receiver operator aritmetika builtin (`+ - * / %`, satu argumen), dan `sp_yield_site_type` menjawab tipe per site operator itu (String+String, String*Integer → String; Float/Integer campuran → Float; Integer+Integer → Integer kecuali mode promote), sehingga nilainya di-box ke slot poly. C benchmark + optcarrot identik; 675 tes korpus terkait lulus.

## K-023: pemanggilan tanpa receiver di subclass `BasicObject` ter-resolve ke method modul yang di-`include` di top level
- Lapisan: compiler (resolusi pemanggilan tanpa receiver)
- Ditemukan: 2026-09-30 09:36 WIB, diangkat CodeRabbit di yosefbennywidyo/spinel#7 (perbaikan K-021), diverifikasi di spinel `8fec82476` tanpa perbaikan K-021.
- Yang terjadi: `include T` di top level menambahkan T ke `Object`, yang tidak diwarisi subclass `BasicObject`. CRuby: `hello()` dan `twice { … }` di dalam `B < BasicObject` → `NoMethodError`. Spinel: `hello()` → `"hi"`, `twice` di-inline dan berjalan.
- Mekanisme: semua resolver pemanggilan tanpa receiver (`infer_uncached`, cabang top-level-include `emit_call`, `emit_inline_call_x`, dan sejak perbaikan K-021 juga `yvt_callee_index` serta `call_targets_yielding_method`) memakai `comp_included_method_index` tanpa scope pemanggil.
- Arah perbaikan: beri `comp_included_method_index` scope pemanggil dan tolak bila kelas pemanggil turunan `BasicObject` tanpa `Object` di rantainya, supaya semua resolver berubah bersama; tes `BasicObject`.
- Repro: **repro/k023_basicobject_resolves_toplevel_include.rb**
- Catatan 2026-10-02: sejak #6162, spinel **menolak saat compile** `hello()` dan `twice { }` ("unsupported call" di baris 21/26), sesuai pesan commit-nya ("a call with parentheses, arguments or a block is refused at its line"). Jadi repro ini tidak lagi menghasilkan output CRuby (`NoMethodError` dua kali); penolakan itu perilaku yang dimaksud, bukan regresi.
- Klasifikasi: bug-compiler (program yang di CRuby raise malah berjalan)
- Solusi yang dipakai: tidak dibutuhkan Kilau (tidak memakai `BasicObject`)
- Perbaikan (2026-09-30): `comp_included_method_index` kini menerima node pemanggil dan tidak menjawab apa pun dari method instance (atau blok di dalamnya) milik kelas turunan `BasicObject`; semua 10 caller berubah bersama. Method kelas tetap menjangkau modul (self-nya `Class`). Hasil: `hello` tanpa kurung → `NameError` saat runtime (sama dengan CRuby); `hello()` / `twice { }` → ditolak di barisnya (perilaku Spinel untuk pemanggilan ke method yang tidak ada). `class_is_blank_slate` pindah ke `compiler.c`. C benchmark + optcarrot identik.
- Tindak lanjut: `def` top level juga masuk ke `Object`, dan subclass `BasicObject` masih menjangkaunya (`comp_method_index`, 69 caller); di luar cakupan PR ini.
- Upstream: **matz/spinel#6162 merged** (2026-09-30), commit `c07b5c8c4` (ikut mengubah pemanggil baru `an_call_targets_nonunique`). CI dengan korpus penuh: gcc 2.439 + 2.438, clang 4.877, 0 fail.

## K-024: method builtin pada receiver `yield` dengan blok bertipe berbeda: nilai salah diam-diam atau C tidak valid
- Lapisan: compiler (codegen per site untuk nilai `yield`)
- Ditemukan: 2026-09-30 saat memperbaiki sisa K-022 (operator).
- Yang terjadi (spinel `2f2f59763`): `def w = yield.abs` dengan blok `-3` lalu `-2.5` mencetak `3` dan **`2`** (CRuby: `2.5`), jadi nilai salah tanpa error. `def w = yield.first` dengan blok Array lalu String-chars gagal compile (`incompatible pointer to integer conversion`).
- Mekanisme: sama dengan K-022. Codegen menurunkan method per site dari tipe blok site itu (`sp_yield_site_type`), tapi slot nilai method bertipe dari site pertama. Perbaikan K-022 hanya mencakup operator aritmetika; method lain butuh tipe hasil per site yang lebih umum.
- Repro: **repro/k024_yield_receiver_builtin_method.rb** (diverifikasi di spinel `df5067a63`: CRuby `3 2.5 1 1`, Spinel `3 2 1 1`; bentuk `.first` di komentar file).
- Penunjuk kode (dari perbaikan K-022, #6219/#6226):
  - `src/compiler.h` `comp_ntype` memanggil hook `sp_yield_site_type_hook`: selama codegen, node `yield` bertipe blok site yang sedang disisipkan.
  - `src/codegen_util.c` `sp_yield_site_type` + `yield_operator_site_type`: hook itu kini juga menjawab tipe per site untuk operator `+ - * / %` dengan receiver `yield`.
  - `src/analyze_infer.c`, cabang `NK_YieldNode` di `infer_uncached` (di bawah `yield_value_diverges`): daftar posisi yang membuat `yield` poly (local/ivar/gvar/cvar, array, rescue/ensure, argumen method pengguna lewat `call_may_reach_user_method`, receiver operator aritmetika).
- Arah perbaikan: perluas pasangan analyzer + hook ke method builtin pada receiver `yield`. **Analyzer dan hook harus mencakup himpunan yang sama.** Melebarkan analyzer untuk semua method tanpa hook membuat `yield.abs` berubah dari nilai salah menjadi C gagal (sudah dicoba saat K-022). Hook perlu tahu tipe hasil per site untuk method builtin; dengan tabel kecil untuk method skalar yang umum (`abs`, `size`, `length`, `to_s`, `first`, `last`), atau dengan sumber tipe return builtin yang sudah dipakai analyzer. Aturan tipe harus mengikuti apa yang dikeluarkan emitter, bukan pasangan tipe yang sah di Ruby (pelajaran #6219, lihat skill spinel-notes). Uji di mode default **dan** promote lewat `make`, termasuk semua `promote_*`.
- Klasifikasi: bug-compiler (**nilai salah** untuk `abs`)
- Solusi yang dipakai: tidak dibutuhkan Kilau saat ini
- Upstream (diperbarui 2026-10-02 ~07:05 WIB):
  - **Bagian 1** (`abs`, `-@`): **matz/spinel#7024 merged** (2026-10-01 23:49Z, merge commit `5360dc76c`). Menyusul `d3cd772e0` setelah temuan CodeRabbit: `-@` dengan site String (Int+String sebelumnya C gagal).
  - **Bagian 2** (K-024b, branch spinel `k024b-yield-receiver-element-self`, commit `1b697faaa` + `a4fef1b72` setelah rebase ke merge #7024, PR upstream **matz/spinel#7063**, **di-merge 2026-10-02 09:33 WIB** (`8d17c7db6`; fork #13 ditutup)): tabel bersama `ty_recv_builtin_result` di `src/types.c`, dibaca analyzer (`yield_recv_builtin_every_site`, arm YU_RECEIVER + `infer_call`) dan hook codegen (`yield_builtin_method_site_type`). Dua kelas aturan: pembaca elemen (`first last min max pop shift [i]`) → elemen array; salinan/urutan ulang (`itself dup clone freeze sort reverse uniq compact to_a`, plus `abs magnitude -@` untuk Int/Float) → jenis receiver. Mengikuti rantai (`yield.sort.reverse.last`). Analyzer hanya melebarkan bila **semua** site terjawab tabel. Pelajaran: hook per site hanya boleh menjawab bila analyzer mengetik call itu poly. Kalau tidak, nilai site lain dibuang jadi nil oleh arm raise-tail.
  - Matriks probe sebelum fix: ~20 method rusak (C gagal compile, atau nilai salah diam-diam untuk Int vs Float: `first`, `min`, `max`, `pop`, `shift`, `[0]`, `itself`, `magnitude`).
- **Di luar cakupan bagian 2, dan alasannya** (ground truth `--emit-types`, 2026-10-02):
  - `sum`: `IntArray#sum` = `int` di mode raise tapi `poly` di promote (bisa jadi Bignum). Jadi tipenya ditentukan mode, bukan receiver. `StrArray#sum` di CRuby raise `TypeError` (`String can't be coerced into Integer`), dan emitter lewat jalur boxed `sp_RbVal`. Butuh aturan bergerbang mode plus arm raise, jebakan yang sama dengan #6219.
  - `succ`: `Integer#succ` = `int` di raise, `poly` di promote (overflow ke Bignum, setara `+ 1`). `String#succ` = `string`. Bisa ditambah dengan gerbang `g_promote_mode` seperti `yield_operator_site_type`, tapi belum diverifikasi. (Hanya bila ada reopen pada rantai, `succ` dan nama lain di luar tabel kini terjawab per site oleh #7158; lihat K-025.)
  - `dig`: hasilnya bergantung jumlah indeks (kedalaman), dan di promote bahkan `IntArray#dig(0)` = `poly`. Bukan aturan "ikut receiver".
  - Issue terkait tapi berbeda posisi: matz/spinel#7010 (yield divergen di ABI proc, `next []`, nilai blok ke method user, inline `super`). Programnya tetap gagal dengan 4 error yang sama dengan K-024b; tidak diperbaiki dan tidak diperburuk.
- **Catatan untuk refactor umum** (diputuskan user 2026-10-02: belum dikerjakan; **lihat koreksi 2026-10-17 di bawah — ternyata TIDAK perlu refactor sebesar ini**). Perkembangan 2026-10-02: #7158 memakai *face re-inference* (`an_set_face_node` + `infer_call`, mekanisme dispatch receiver poly) sebagai sumber tipe per site, tapi hanya bila ada reopen pada rantai; arah upstream yang lebih luas ada di matz/spinel#7033 (tabel builtin) dan #7100 (`CallPlan`, sudah CLOSED, tidak pernah diadopsi).
- **Sisa cakupan (`dig`/`succ`/`sum`) dikerjakan 2026-10-17, TANPA refactor besar di atas.** Riset ulang
  (fresh, dengan plan tertulis + TDD) menemukan asumsi 2026-10-02 di atas dua kali salah, dibuktikan
  dengan `--emit-types` pada panggilan langsung (bukan lewat `yield`) SEBELUM menulis kode:
  - `dig` BUKAN "bergantung kedalaman" secara rumit — satu indeks menjawab elemen array (nilable,
    sama seperti `[]`; row `BOP_ANY_ARRAY "dig" 1 1` di `builtin_ops.c` memang melower ke getter
    nilable yang sama persis dengan `[]`), dua indeks atau lebih menjawab poly (row `2 127`-nya).
    Promote-mode TIDAK mengubah jawaban satu-indeks ini (sama seperti `[]` di sebelahnya tak berubah).
  - `sum` pada Float Array BUKAN `TY_FLOAT` di kedua mode — selalu poly (aturan `fold_sum_type`
    yang sudah ada di `src/types.c`: seed Integer(0) default tak cocok dengan elemen Float, bukan
    aturan "ikut receiver"; `[1.5].sum` CRuby jawab Float 4.0, tapi Spinel sendiri poly di keduanya).
    `sum` pada String Array JUGA tidak "tak terjawab" — poly juga, dan jalur boxed-nya memang benar
    me-raise `TypeError` CRuby saat runtime (diverifikasi menjalankan binary hasil compile).
  - `succ` persis seperti dugaan 2026-10-02 (Integer: int raise / poly promote; String: string tetap)
    TAPI ada kasus yang lupa dicek: **Symbol#succ**, ditemukan lewat review terpisah setelah PR
    pertama dibuka — `yield.succ` dengan site Symbol diam-diam salah (mencetak Integer bukan Symbol),
    diperbaiki dengan menambah arm Symbol (row builtin-nya sendiri sama persis bentuknya dengan String).
  - Jadi perbaikan sebenarnya hanya: tambah parameter `promote` + tiga arm baru ke
    `ty_recv_builtin_result` yang SUDAH ADA di `src/types.c`, pakai ulang `fold_sum_type` yang
    juga sudah ada — tidak ada fungsi baru, tidak ada ekstraksi dari `infer_call`. Mekanisme
    widening (`yield_recv_builtin_every_site`) tidak disentuh sama sekali, sesuai desain tabel ini.
  - Rencana tertulis: `RENCANA_K024_YIELD_BUILTIN_RESULT.md` di working tree spinel (lokal, tidak
    dikirim upstream). TDD penuh per arm (RED sebelum fix, GREEN sesudah) + review fresh-context
    terpisah (model lain, menemukan bug Symbol di atas + beberapa masalah komentar minor).
  - Gate ter-shard hijau, `Gate: green tree 20f5d49b8314 master 8a51e2822ad4 (linux-x86_64
    gcc-13.3.0) tests 7744/0` (https://github.com/yosefbennywidyo/spinel/actions/runs/39016853167).
    CodeRabbit + guardrails bersih (tanpa temuan). Fork PR #33 ditutup, menautkan ke PR upstream.
  - **MERGED 2026-10-17 ~09:44 WIB**: matz/spinel#9419 di-merge sebagai commit
    `b97f4462c` — **FIXED**.

## K-025: method builtin yang dibuka ulang di Array/Hash diabaikan; reopen scalar lewat `yield` gagal compile
- Lapisan: compiler (dispatch reopen kelas builtin)
- Ditemukan: 2026-10-02 saat memverifikasi temuan CodeRabbit di matz/spinel#7063.
- Yang terjadi (master `7ba5b1e10`): `class Array; def first = "arr-first"; end` lalu `[1, 2].first` mencetak `1` (CRuby `"arr-first"`). Hal yang sama berlaku untuk `sort`/`last` Array dan `size` Hash. `def w = yield.abs` dengan `Integer#abs` dibuka ulang menjadi String, dengan blok Integer dan Float, gagal compile.
- Mekanisme: reopen scalar (Integer/String/Float/...) sudah memiliki nama builtin sejak `ce2d5c1c2`. Reopen Array/Hash hanya dicapai oleh dispatch di akhir `emit_call_body`, padahal nama builtin sudah lebih dulu diambil arm builtin. Analyzer juga mengetik call itu sebagai builtin. Hook `yield_builtin_method_site_type` (#7024) menjawab tipe builtin untuk site yang kelasnya dibuka ulang.
- Repro: **repro/k025_reopened_builtin_method.rb**
- Verifikasi asal-usul (build bersih): bug Array/Hash sudah ada sebelum #7024 (`28e34cee3`). Untuk reopen scalar lewat `yield`, #7024 mengubah nilai salah menjadi C gagal pada dua bentuk, dan tidak membuat kasus yang benar menjadi salah.
- Klasifikasi: bug-compiler (nilai salah diam-diam untuk Array/Hash)
- Solusi yang dipakai: tidak dibutuhkan Kilau saat ini
- Upstream: fix di branch spinel `k025-reopened-builtin-method` (`71895e74c`), PR upstream **matz/spinel#7078**, **di-merge 2026-10-02 09:33 WIB** (`b778f39e7`; fork #17 ditutup). Matz menyusulkan `f018966dc`: arm #7078 menambah 17 baris ke `emit_call_body` (melanggar aturan ukuran fungsi #7033) dan memanggil fungsi yang tidak dimiliki method yang yield, sehingga reopen yang yield tanpa blok gagal compile; arm dipindah ke helper.
- **K-025b** (ditemukan 2026-10-02 ~09:50 WIB, setelah #7063 dan #7078 sama-sama masuk master): aturan "tolak site Array/Hash" #7063 tersisa, sehingga `yield.first` dengan reopen `Hash#first` dan site Array gagal compile; site yang kind-nya tidak ada di tabel per site (`size` di semua kind, `first` di Hash) di samping site reopen juga gagal compile, dan `yield.succ` pada blok String menjalankan reopen `Integer#succ` (nilai salah).
  - Bagian 1 (hapus aturan tolak Array/Hash): **matz/spinel#7096 di-merge 2026-10-02 12:22 WIB** (`9d889fd26`).
  - Bagian 2 (site lain dijawab builtin-nya sendiri lewat `an_yield_site_builtin_answer`, face re-inference, hanya bila ada reopen pada rantai): **matz/spinel#7158** (dibuka 2026-10-02 13:10 WIB, terbuka). Gate sharded di fork: https://github.com/yosefbennywidyo/spinel/actions/runs/36971021776 (corpus 5.583, rubyspec 2.446, bench 64, optcarrot 59662; C optcarrot dan 64 benchmark identik).
  - Batas yang diketahui: `yield.include?(v)` dengan `v` argumen poly masih menjalankan reopen Array di site String (sama seperti master).

## K-025c: `yield.include?(poly_arg)` dengan `Array#include?` dibuka ulang gagal compile C (lanjutan batas K-025b)
- Lapisan: compiler (codegen per site untuk nilai `yield`, sama keluarga dengan K-024/K-025b)
- Ditemukan: 2026-10-09, saat memeriksa batas "diketahui" yang dicatat K-025b.
- Yang terjadi (spinel master `961718cc9`): `class Array; def include?(v) = "reopened-array"; end`, lalu method `w(arg) = yield.include?(arg)` dengan satu call site `w(arg) { "abcxdef" }` (site `yield` selalu `String`) dan `arg` poly (dibaca dari array campuran) → **gagal compile C**: `assigning to 'sp_RbVal' from incompatible type 'sp_bool' (aka 'bool')`. CRuby: `true`.
- Mekanisme (dibuktikan dengan debug trace di `an_yield_site_builtin_answer`/`infer_poly_operand_call`, `src/analyze_infer.c`): akar masalahnya BUKAN mesin per-site K-024/K-025b (itu tak pernah terpanggil untuk node ini -- hanya ada satu call site, jadi `yield_recv_builtin_every_site` tak relevan). `infer_poly_operand_call` punya arm `is_membership_alias(name) && an_user_ret_disagrees(c, name, TY_BOOL)` yang mengecek SELURUH program untuk kelas mana pun yang mendefinisikan `include?`/`member?` dengan return bukan bool, lalu melebarkan ke poly -- gerbangnya `rt == TY_POLY || a0 == TY_POLY`, jadi argumen poly SAJA (bukan receiver) sudah memicunya, walau receiver-nya String konkret yang tak pernah dibuka ulang. Codegen tak punya jawaban per-site untuk jalur ini (jalur itu cuma melayani keluarga `yield_recv_builtin_every_site`), jadi `bool` native site String tertulis mentah ke slot `sp_RbVal` tanpa `sp_box_bool`.
- Repro: **repro/k025c_yield_include_poly_arg_reopen.rb**
- Klasifikasi: bug-compiler (C tidak valid, bukan sekadar nilai salah)
- Solusi yang dipakai: tidak dibutuhkan Kilau saat ini
- Upstream: **diperbaiki** (matz/spinel#8140, **di-merge 2026-10-09 05:19:45Z**, `fa03e2468`). Fix: gerbang arm `is_membership_alias` di `infer_poly_operand_call` ditambah `rt == TY_POLY` (reasoning ambiguitas receiver, sama seperti arm `is_cmp_op`/`==` di sebelahnya), jadi argumen poly saja pada receiver konkret tidak lagi memicu pelebaran. Test baru `test/yield_membership_single_site_poly_arg.rb`. Gate ter-shard di fork: https://github.com/yosefbennywidyo/spinel/actions/runs/37882294485 (`Gate: green tree 2b664e7dd264 master 9c57b440b908 tests 6560/0`).

## K-026: `respond_to?` pada receiver KONKRET (bukan boxed) masih punya gap untuk method yang baru-baru ini ditambahkan builtin-nya
- Lapisan: compiler (dispatch `respond_to?` statis, mekanisme terpisah dari matz/spinel#8153)
- Ditemukan: 2026-10-09, sebagai efek samping saat membangun `tools/respond_to_audit.rb` untuk PR `poly-respond-to-builtin-surface-completion` (matz/spinel#8153, lihat PR itu untuk konteks lengkap "mengapa boxed dan konkret adalah dua mekanisme berbeda").
- Yang terjadi (spinel master, commit sama dengan #8153 — `961718cc9` bergerak maju ke tree `03fff570a1c3`): receiver KONKRET (bukan dipaksa boxed lewat `force_poly`) salah menjawab `respond_to?` untuk sedikitnya 4 method: `Array#tally`, `Array#to_set`, `Hash#transform_keys!`, `String#unicode_normalize` — semuanya `false`, CRuby `true`. Repro terverifikasi langsung (lihat di bawah).
- Mekanisme: ini BUKAN `sp_poly_responds_builtin` (`lib/spinel_rt.h`, yang #8153 perbaiki untuk receiver BOXED/poly). Receiver konkret lewat jalur sepenuhnya berbeda: `respond_to_static_answer`/`rt_probe_answer` (`src/codegen_call.c`, ~baris 24595), yang menjawab `respond_to?` saat COMPILE TIME dengan mensintesis sebuah probe call dan mengecek apakah inferensi tipe berhasil meresolusinya (`rt_probe_answer`), bukan lewat tabel nama statis. Fungsi ini juga punya tabel Symbol/Proc/Time duplikat sendiri secara inline, independen dari `uni`/`symm`/`procm` di `sp_poly_responds_builtin`. Root cause presisi BELUM ditelusuri lebih jauh (kemungkinan: probe untuk method-method ini gagal diresolusi inferensi walau implementasinya ada, atau nama-nama ini memang belum terdaftar ke jalur probe `rt_probe_answer` sama sekali) — catatan ini mendokumentasikan gejala yang terverifikasi, bukan akar penyebab final.
- Repro: **repro/k026_concrete_respond_to_static_gaps.rb**
- Klasifikasi: bug-compiler (nilai salah diam-diam untuk `respond_to?`)
- Solusi yang dipakai: tidak dibutuhkan Kilau saat ini
- Upstream: **belum diajukan**. Sengaja TIDAK ditambal di #8153 (file/mekanisme berbeda, akan memperluas scope PR itu di luar yang diminta — lihat bagian "Scope notes" di PR tersebut). Next step: telusuri akar penyebab di `rt_probe_answer`/`respond_to_static_answer`, lalu buka PR terpisah dengan repro ini sebagai test.
- **Diverifikasi ulang 2026-10-12 ~17:48 WIB** dengan spinel master `46a9efb16` (setelah
  matz/spinel#8650, generator `respond_to?` untuk receiver BOXED): gap tidak berubah,
  masih `false/false/false/false` — #8650 memang tidak menyentuh `respond_to_static_answer`/
  `rt_probe_answer`, sesuai yang didokumentasikan. Bukan regresi baru.
- **Akar masalah ditelusuri 2026-10-13 — DUA mekanisme berbeda, bukan satu.** Dibuktikan
  dengan build spinel dari worktree (checkout `fix/inline-rbs-grep-pipe`, 1 commit di depan
  `fork/master`) dan pemanggilan LANGSUNG (bukan lewat `respond_to?`): `a.tally`, `a.to_set`,
  `h.transform_keys! { … }` ketiganya berjalan BENAR dan identik dengan CRuby — jadi method-nya
  sendiri tidak rusak, hanya probe `respond_to?`-nya yang salah menjawab. `String#unicode_normalize`
  terpisah: spinel SENGAJA menolaknya (`not supported: Unicode normalization requires shipping
  the Unicode decomposition/composition tables …`), jadi `false` di sana adalah desain, bukan
  bug dari keluarga yang sama — tidak dibahas lebih lanjut di sini.
  - **Cacat A — soal waktu (timing), kena `tally` dan `transform_keys!`/`transform_values!`:**
    `desugar_respond_to_probe` (`src/analyze_desugar.c:4710`) mensintesis 3 bentuk probe
    (`recv.m`, `recv.m { }`, `recv.m(recv)`) di DALAM fixpoint analyzer (ia butuh `infer_type`,
    yang butuh scope sudah terbangun). Tapi rewrite yang membuat `tally` benar-benar jalan
    (`desugar_builtins`, `src/analyze.c:40980`, lewat flag per-call-site `enum_copy` yang
    dikonsumsi `desugar_builtin_enum_calls`) dan rewrite untuk `transform_keys!`/
    `transform_values!` (`desugar_enum_chain_shapes`, dipanggil 2x di `src/analyze.c:41000-41001`)
    KEDUANYA jalan SEKALI SAJA, di daftar pre-pass "one-shot" sebelum scope dibangun sama sekali
    (komentar di `src/analyze_desugar.c:8937`: "before the scopes are built"). Probe yang baru
    ada belakangan (saat fixpoint) tidak pernah ada di node table waktu pre-pass itu jalan, jadi
    tidak pernah mendapat `enum_copy`/rewrite bang-nya — `desugar_builtin_enum_calls` membaca
    `enum_copy < 0` lalu `continue` (`src/analyze_desugar.c:9861`), dan probe-nya tetap jadi
    CallNode polos bernama `tally`/`transform_keys!` yang jatuh ke baris `bop_rows` yang memang
    sengaja menjawab `TY_UNKNOWN` sebagai placeholder (`src/builtin_ops.c:2369`,
    `BOP_ANY_ARRAY, "tally", …, TY_UNKNOWN, BOPE_NONE`) — `rt_probe_answer` membaca tipe itu
    sebagai "untyped" dan `respond_to?` menjawab `false`. **Dibuktikan bukan soal
    keterjangkauan (reachability)**: menambah panggilan `.tally` NYATA dan terjangkau tepat di
    sebelah `respond_to?(:tally)` di program yang sama TIDAK mengubah jawabannya — menyingkirkan
    teori "method dianggap dead code" dan mengarah tepat ke urutan pre-pass vs fixpoint.
  - **Cacat B — ketidakcocokan bentuk node, kena `to_set`:** rewrite `to_set` (`Set.new(recv.to_a)`,
    `src/analyze.c:9374`) memang jalan DI DALAM fixpoint (ia memanggil `infer_type`), tapi
    gerbangnya `nt_ref(nt, id, "arguments") < 0` — artinya "tidak ada node `ArgumentsNode` sama
    sekali", yang hanya benar untuk panggilan tanpa tanda kurung yang ditulis tangan (`recv.to_set`).
    Ketiga bentuk probe `desugar_respond_to_probe` SELALU membuat sebuah `ArgumentsNode` (bahkan
    yang 0 elemen, untuk bentuk 0 dan 1), jadi tidak satu pun pernah memenuhi gerbang itu, dan
    rewrite Set-nya tidak pernah jalan untuk probe — jatuh ke baris `bop_rows` yang sama
    (`TY_UNKNOWN`), gejala akhirnya identik dengan Cacat A walau mekanismenya beda sama sekali.
    **Dibuktikan bukan soal splice Set yang hilang**: menambah panggilan `.to_set` NYATA (dengan
    titik literal, memicu `sp_splice_builtin_extras`/kelas `Set` ikut teregistrasi) di program
    yang sama JUGA tidak mengubah jawaban `respond_to?(:to_set)`-nya.
  - Repro verifikasi (scratchpad sesi, tidak disimpan di `repro/`): `direct_tally.rb`,
    `direct_to_set.rb`, `direct_tk.rb` (panggilan langsung, semua cocok CRuby),
    `probe_plus_real.rb` (tally nyata + `respond_to?` berdampingan, jawaban tetap `false`),
    `to_set_with_mention.rb`/`tk_real.rb` (idem untuk to_set/transform_keys!).
  - Arah perbaikan (belum dikerjakan, belum diajukan upstream): kedua cacat sama-sama berakar
    dari bentuk node yang disintesis `desugar_respond_to_probe` tidak cocok dengan asumsi yang
    dipegang rewrite lain (lewat timing ATAU lewat bentuk persis node argumen). Perbaikan
    kemungkinan bukan di `rt_probe_answer` sendiri, tapi di titik probe disintesis atau di titik
    gerbang masing-masing rewrite (`enum_copy`, `desugar_enum_chain_shapes`, gerbang
    `arguments < 0` di `to_set`) supaya keduanya mengenali sebuah probe node sebagai permintaan
    tipe yang sah, bukan panggilan nyata yang perlu bentuk AST persis seperti tulisan tangan
    pengguna.
- **Cacat B (`to_set`) FIXED 2026-10-13**: `matz/spinel#8821` (commit `13b6d2333`, merge
  `11ca54e23`) **merged** — ganti gerbang `to_set`'s rewrite dari "tidak ada `ArgumentsNode` sama
  sekali" menjadi hitungan argumen sesungguhnya, jadi probe (yang selalu membawa sebuah
  `ArgumentsNode` kosong) kini cocok juga. PR yang sama juga menambah `to_set` ke `rngm[]`
  (Range lewat `sp_poly_responds_builtin`, bukan jalur probe ini — gap terpisah yang dicatat
  di PR sebagai "Range: a concrete Range does not go through that rewrite or the probe at
  all"). **Diverifikasi ulang 2026-10-16** dengan spinel master `5ab6ba17c` (lokal, `make`
  biasa bukan `make test`): `a.respond_to?(:to_set)` kini `true` SETELAH `require "set"` di
  program yang sama (perilaku benar — tanpa `require "set"`, Spinel menjawab `false` sedangkan
  CRuby pada mesin ini menjawab `true` tanpa `require` eksplisit; itu bukan regresi Spinel,
  CRuby di sini punya `set` sudah ter-load dari tempat lain sebelum skrip jalan — bukan
  dicek lebih lanjut, di luar cakupan K-026).
  `tally`/`transform_keys!` (Cacat A) masih `false`, tidak berubah oleh #8821 (mekanisme
  berbeda, PR itu tidak menyentuhnya) — **ini kandidat berikutnya yang tersisa di K-026**.
  `unicode_normalize` tetap sengaja ditolak (desain, bukan bug), tidak dibahas lebih lanjut.
- **Cacat A (`tally`/`transform_keys!`) FIXED 2026-10-16, PR dibuka upstream**: `rt_probe_answer`
  (`src/codegen_call.c`) sekarang bertanya pertanyaan kedua saat sebuah probe terbaca
  untyped: `enum_builtin_responds` (baru, `src/analyze_desugar.c`, diekspor lewat `analyze.h`)
  menjawab pertanyaan tipe-receiver yang sama dengan gerbang `ok` milik
  `desugar_builtin_enum_calls`, tanpa perlu rewrite-nya benar-benar jalan — menghindari
  kebutuhan merestrukturisasi timing pre-pass/fixpoint (opsi yang lebih berisiko, lihat
  "Arah perbaikan" di atas). Dibatasi ke dua mekanisme cacat A saja (`builtin_enum_name_index`'s
  daftar generik, dan `transform_keys!`/`transform_values!` pada receiver bertipe Hash), bukan
  digeneralisasi ke semua nama Enumerable, karena pemanggil `respond_to_static_answer` sudah
  merutekan receiver `TY_POLY`/`TY_UNKNOWN` ke jalur lain (boxed runtime, #8153) SEBELUM
  mencapai `rt_probe_answer` — hanya tipe yang benar-benar konkret yang sampai ke cek baru ini.
  Test `test/respond_to_static_enum_methods.rb` (spinel): RED sebelum fix (3 dari 6 jawaban
  salah), GREEN sesudah (cocok CRuby persis). 40 test `test/respond_to*.rb` yang sudah ada +
  test panggilan nyata `tally`/`transform_keys!`/`transform_values!` diverifikasi ulang tak
  terpengaruh. Temuan CodeRabbit di fork PR (soal method yang di-private/undef lewat reopening)
  diperiksa dan ditolak dengan bukti: `undef_method`/`remove_method` ditolak total saat compile
  (`docs/limitations.md`), dan gap `private :name` yang sama sudah ada SEBELUM fix ini untuk
  method builtin lain mana pun (`Array#first` direprodisi sebagai bukti, tak tersentuh PR ini)
  — bukan regresi, di luar cakupan PR ini. Gate ter-shard di fork: 17 job + trailer, hijau,
  `Gate: green tree 6bc5720a205b master 5ab6ba17cd43 (linux-x86_64 gcc-13.3.0) tests 7658/0`
  (https://github.com/yosefbennywidyo/spinel/actions/runs/38906207673). **PR dibuka langsung ke
  matz/spinel: matz/spinel#9344** (fork PR #30 ditutup, menautkan ke #9344).
- **Cacat A MERGED 2026-10-16**: matz/spinel#9344 di-merge oleh matz sebagai commit `ce3b19439`
  ("after the gate and all lanes passed. Thank you."), tanpa perubahan dari versi yang diajukan.
  **K-026 kini sepenuhnya FIXED** (cacat A dan B keduanya merged): `to_set` lewat #8821
  (2026-10-13), `tally`/`transform_keys!` lewat #9344 (2026-10-16). `unicode_normalize` tetap
  sengaja ditolak (desain). Tidak ada langkah tersisa untuk K-026 kecuali Kilau ingin
  upgrade compiler terinstal untuk memakai fix ini (tidak wajib — Kilau sendiri tidak
  memanggil `respond_to?(:tally)`/`(:transform_keys!)` di source-nya).

## K-027: poly-dispatch dengan fakta-kelas KOSONG (bukan tak-ada-fakta) mengecualikan setiap kandidat, termasuk yang nyata
- Lapisan: compiler (`cls_fact_excludes`, `src/analyze_cls.c`)
- Ditemukan: 2026-10-12, setelah upgrade compiler Kilau ke `a01028b4d` (yang membawa fix K-017 #8679): `make test` gagal dengan `undefined method 'kind' for an instance of Sqlite::Binds (NoMethodError)` di `migrator_test.rb`, `model_test.rb`.
- Bisect: commit pertama yang rusak `611a23da0` ("A call on a boxed receiver binds and dispatches only to the classes the receiver can hold", matz, 2026-10-12, refs matz/spinel#8530) — tapi #8530 sendiri BUKAN akar masalah, cuma commit pertama yang membuat miskomputasi lama (sebelumnya tak berbahaya) jadi tampak sebagai NoMethodError diam-diam.
- **(Koreksi 2026-10-13, baca ini dulu)** Diagnosis mekanisme di bawah ("union-find lintas `Thread::Queue`/`query_all`") **SALAH** — itu teori yang saya bangun selama investigasi dan terbukti tidak perlu. Matz (maintainer) menemukan akar masalah yang jauh lebih sederhana dalam waktu kurang dari 1 jam setelah PR merge: `src/analyze_cls.c` punya daftar `cf_opaque_name` (nama method yang analisis TIDAK diikuti kalau dipanggil — `bind`, `send`, `owner`, `receiver`, dll., karena nama-nama itu bertabrakan dengan method metaprogramming Ruby asli seperti `Method#bind`). Panggilan ke nama seperti itu membuat NILAI dan ARGUMEN panggilannya jadi "bisa apa saja" — tapi TIDAK pernah memberi tahu PARAMETER method itu sendiri untuk juga "bisa apa saja". Jadi method privat milik Kilau yang kebetulan bernama `bind` (`Connection#bind(stmt, index, binds, i)`, sama seperti paket sqlite asli) parameternya dibiarkan KOSONG (tak pernah tersentuh), bukan karena union-find — murni karena memang tak pernah di-isi siapa pun. Saya verifikasi sendiri dengan repro 17 baris TANPA `Thread::Queue`, TANPA pool wrapper, TANPA sibling method yang tak terpanggil — cukup: method privat bernama `bind` yang memanggil `.kind` pada parameternya sendiri, kelas kedua yang juga punya `kind` (agar dispatch-nya benar-benar boxed/poly), dan caller yang memanggil method LUAR-nya dua kali dengan tipe argumen berbeda (agar parameter itu butuh representasi poly sama sekali). Itu sudah cukup memicu bug yang SAMA — mengonfirmasi `Thread::Queue`/`query_all` tidak pernah diperlukan.
- Mekanisme (SUPERSEDED, disimpan untuk catatan sejarah investigasi — jangan dipercaya sebagai penyebab sebenarnya, lihat koreksi di atas): parameter `binds` milik helper privat `Sqlite::Connection#prepare`/`#bind` di-union-find-merge lintas DUA caller — `#execute` (benar-benar dipanggil, dengan argumen `Binds` konkret) dan `#query` (hanya bisa dijangkau lewat receiver yang TAK TERSELESAIKAN — `Thread::Queue#pop` dalam pool wrapper — dan dari method sibling `query_all`/`query_first` yang TIDAK PERNAH benar-benar dipanggil saat runtime, tapi tetap reachable/dianalisis). Observasi teknisnya (node union-find tertentu memang ter-cf_all) nyata terjadi, tapi sebabnya adalah panggilan opaque ke `bind` itu sendiri, bukan `query_all`/`Thread::Queue`.
- Repro: bukan di `repro/` kilau — ini bug compiler murni tanpa kaitan konteks kilau (sama seperti K-017), ditambahkan ke suite resmi spinel sendiri sebagai `test/boxed_dispatch_shared_private_helper_sibling_widen.rb` (terjemahan tanpa FFI dari bug aslinya; repro FFI asli yang faithful dipakai cuma untuk investigasi, tidak disimpan).
- Klasifikasi: bug-compiler (dispatch total gagal diam-diam untuk method yang nyata ada — bukan sekadar optimisasi yang terlewat)
- Solusi yang dipakai: upgrade compiler Kilau begitu fix ini masuk master (lihat status instalasi di bawah)
- **Akar masalah DITEMUKAN dan DIPERBAIKI sama hari (2026-10-12)**: `cls_fact_excludes` memperlakukan fakta kelas yang kosong (`s->n == 0`) sama dengan tak ada fakta sama sekali (`cls_fact_node` sudah menjawab NULL untuk CF_ALL) — jadi tidak pernah mengecualikan apa pun berdasarkan fakta kosong itu. Fakta yang benar-benar menyempit ke satu atau lebih kelas nyata (`s->n >= 1`) tidak disentuh, jadi optimisasi #8530 tetap berlaku untuk kasus umum. Dua percobaan fix sebelumnya (melebarkan `cf_call_any`'s argument loop; fallback defensif di `comp_poly_candidates_at`) masing-masing TIDAK CUKUP karena setidaknya satu consumer lain (`emit_poly_user_arms_n`, `src/codegen_poly_plan.c`) memanggil `cls_fact_excludes` lagi secara independen, melewati ringkasan kandidat yang sudah diperbaiki — pelajaran DRY: patch primitive yang dibagi, bukan ringkasan tiap consumer.
- Diverifikasi: oracle FFI (paket sqlite kilau asli) jalan sampai selesai; suite test Kilau penuh (25/25: framework, tool, examples/blog) LULUS, termasuk `migrator_test.rb`/`model_test.rb` yang tadinya gagal.
- Upstream: **diperbaiki, di-merge** — **matz/spinel#8720** (judul: "An empty class-fact answers like no fact, not like excluding every candidate"), di-merge oleh matz 2026-10-13 (merge commit `012325e97`). Gate fork hijau sebelum PR dibuka. CI upstream (clang, verify, CodeRabbit) semuanya pass, tanpa temuan.
- **Follow-up biaya run-time dari matz**: fitur baru gate (#7501, `gate-costs`) melaporkan 32 slot jadi `boxed` di ~21-22 program setelah fix ini; matz menanyakan apakah ini biaya dari fix dan apakah menyentuh benchmark/optcarrot. Dicek lokal dengan `tools/repr_diff.sh`/`tools/c_costs.sh` terhadap merge-base: terkonfirmasi itu memang biaya fix ini (receiver yang kini benar membuka poly-dispatch butuh argumennya di-box untuk calling convention yang uniform), **0 menyentuh `benchmark/*.rb` (70 file) atau optcarrot**, tidak ada operasi O(len) baru di dalam loop — seluruhnya di program `test/`/`packages/*/test` yang namanya sendiri (`boxed_*`, `poly_*`, dll.) menunjukkan tujuannya memang menguji poly-dispatch. Dijawab di komentar PR: https://github.com/matz/spinel/pull/8720#issuecomment-6129642141
- **Fix yang lebih tepat dari Matz sendiri (2026-10-13, ~1 jam setelah merge)**: commit `a58cbba58` (di master sebagai `45d534608`) menambahkan `cf_opaque_name(s->name)` ke kondisi scope-setup yang sudah memaksa `cf_all_params` untuk protocol names — jadi method bernama opaque (`bind`, dll.) kini parameternya sendiri juga ditandai "bisa apa saja", simetris dengan bagaimana PANGGILAN ke nama itu sudah diperlakukan. Dengan ini, shortcut `s->n == 0` di fix saya (#8720) **DIHAPUS** — tidak diperlukan lagi, dan menghapusnya mengembalikan optimisasi "kosong = builtin saja" untuk 32 slot/21 program yang jadi korban fix saya. Fix Matz benar DAN gratis; fix saya benar tapi bayar ongkos yang tak perlu.
- **Compiler Kilau sudah di-upgrade** (2026-10-13): `sudo make install` dijalankan user, `spinel -v` sekarang `2026.09.12+8734 (35aea8ccc)` (berisi `012325e97`, dikonfirmasi via `git merge-base --is-ancestor`; BELUM termasuk fix lanjutan `a58cbba58`/`45d534608` — upgrade lagi kalau mau ongkos boxing di 21 program lain itu juga hilang, tidak wajib untuk Kilau sendiri). `make test` Kilau dijalankan ULANG dengan compiler yang benar-benar terinstall (bukan lagi worktree lokal): **25/25 LULUS** (13/13 framework, 8/8 tool, 4/4 examples/blog), termasuk `migrator_test.rb`/`model_test.rb`.
- **Fix lanjutan Matz sekarang juga terpasang** (2026-10-13 ~11:31 WIB, di luar sesi ini):
  `spinel -v` naik lagi ke `2026.09.12+8878 (e24b53a35)`. Diverifikasi
  `git merge-base --is-ancestor a58cbba58 e24b53a35` → ya, 143 commit di depannya — jadi
  shortcut `s->n == 0` dari fix #8720 sudah terhapus di versi yang terpasang, dan ongkos
  boxing 32 slot/~21 program yang disebut di atas sudah hilang untuk Kilau juga (tidak
  hanya untuk korpus spinel sendiri). `spin clean` + `make test` diuji ulang bersih:
  **25/25 LULUS**, tanpa regresi. Tidak ada langkah tersisa dari upgrade compiler K-027.
- **Audit kode Kilau sendiri (2026-10-13)**: dicek apakah ada method lain di source Kilau (`framework/`, `tool/`, `examples/`) yang bernama seperti salah satu entri `cf_opaque_name` (`bind`, `send`, `owner`, `receiver`, `unbind`, dll.) dan BERISIKO kena pola bug yang sama. Ditemukan satu kecocokan nama: `Kilau::HTTP::Server#bind` (`framework/kilau/http/server.rb:18`) — tapi method itu **tidak punya parameter sama sekali** (`def bind` tanpa argumen), jadi tidak relevan dengan bug ini (yang spesifik soal parameter method yang catatan kelasnya kosong). **Tidak ada kode Kilau yang perlu diubah.** Satu-satunya method `bind` yang BERPARAMETER dan berisiko (`Sqlite::Connection#bind(stmt, index, binds, i)`) ada di paket eksternal `sqlite-0.1.0`, bukan source Kilau — dan sudah otomatis aman begitu compiler yang terinstall membawa fix ini.

## K-028: `private`/`protected` lewat reopening builtin class diabaikan sepenuhnya saat panggilan LANGSUNG, bukan cuma di `respond_to?`
- Lapisan: compiler (dispatch panggilan langsung ke method builtin dengan receiver literal; `respond_to_static_answer`/`rt_probe_answer`, `src/codegen_call.c`)
- Ditemukan: 2026-10-17, sebagai efek samping saat memeriksa temuan CodeRabbit yang ditolak di PR matz/spinel#9344 (lihat entri K-026 cause A). Saat itu hanya diverifikasi untuk `respond_to?`; sesi ini diverifikasi lebih luas bahwa gap-nya jauh lebih besar dari sekadar `respond_to?`.
- Repro: **repro/k028_private_reopen_builtin_method_bypassed.rb**. Dengan spinel terpasang `2026.09.12+10352 (d20573c47)`:
  ```ruby
  class Array
    private :first
  end
  begin
    p [1, 2, 3].first
  rescue NoMethodError => e
    p e.message
  end
  p [1, 2, 3].respond_to?(:first)
  ```
  CRuby: `"private method 'first' called for an instance of Array"` lalu `false`.
  Spinel: `1` (panggilan langsung BERHASIL, tidak raise sama sekali) lalu `true`.
- Mekanisme: spinel punya daftar method privat UNIVERSAL yang hardcode untuk Object
  (`object_private_method_names()`/`object_private_method_name()`, `src/codegen_call.c:28717-28734`,
  dipakai di `respond_to_static_answer` sekitar baris 29079/29177-29240) — tapi itu HANYA menjawab
  "apakah nama ini salah satu method privat bawaan Object" (`initialize`, dll.), BUKAN "apakah
  program ini, lewat reopening (`private :nama`), baru saja membuat sebuah method builtin tertentu
  jadi privat di kelasnya sendiri". Tidak ada mekanisme analisis yang melacak reopening akses-kontrol
  semacam itu pada kelas builtin (Array, Hash, String, dll.) sama sekali — bukan cuma di jalur probe
  `respond_to?`, tapi juga di jalur panggilan langsung biasa (`recv.method_name`, resolusi statis ke
  fungsi builtin C). `docs/limitations.md` baris 301 menyebut `private :center` sebagai salah satu
  kasus yang DITANGANI, tapi HANYA untuk jalur fallback splat-call pada receiver yang BISA jadi
  builtin ATAU objek user (`o.center(*a)`) — bukan untuk panggilan langsung biasa dengan receiver
  yang diketahui pasti builtin, yang jauh lebih umum.
- Klasifikasi: bug-compiler (nilai salah diam-diam: method yang di-reopen privat tetap bisa
  dipanggil langsung dan `respond_to?` tetap menjawab `true`) — perkiraan scope AWAL (lihat di
  bawah untuk koreksi) adalah "mekanisme baru lintas semua call site builtin".
- Solusi yang dipakai: tidak dibutuhkan Kilau saat ini (Kilau tidak me-reopen method builtin
  manapun jadi privat di source-nya sendiri — dicek cepat, tidak ada `private :` yang menyasar
  kelas builtin di `framework/`, `tool/`, `examples/`).
- **(Koreksi scope, 2026-10-17, sesi yang sama)** Perkiraan awal "perlu mekanisme baru" SALAH —
  ditemukan lewat investigasi lebih dalam bahwa `method_defined?`/`private_method_defined?` SUDAH
  menjawab BENAR untuk kasus persis yang sama (`Array.private_method_defined?(:first)` → `true`,
  cocok CRuby), membuktikan tabel visibility untuk kelas builtin yang di-reopen SUDAH ADA
  (`comp_method_vis_declared`, diindeks per class id, tidak peduli builtin atau bukan). Gap-nya
  cuma di 2 titik yang gagal mengonsultasikannya untuk receiver bertipe builtin (hanya dicek untuk
  `TY_OBJECT`): `emit_vis_refusal` (`src/codegen_call.c`, gerbang raise panggilan langsung) dan
  cabang instance `respond_to_static_answer` (hanya tanya `rt_probe_answer`, yang menjawab "bisa
  di-dispatch" bukan "visibility apa"). Satu helper kecil `builtin_reopen_vis_class` dipakai di
  keduanya. **Lalu ditemukan bug KEDUA yang independen** saat `Array#first`/`Hash#fetch` diuji
  bersamaan: `Hash#fetch` langsung benar begitu fix di atas terpasang, tapi `Array#first` TIDAK —
  root cause: `desugar_array_first_last`/`desugar_array_at` (`src/analyze_desugar.c`) menulis ulang
  `arr.first`/`arr.last`/`arr.at(i)` menjadi `arr[0]`/`arr[-1]`/`arr[i]` SEBELUM codegen (gerbang
  visibility yang baru diperbaiki tidak pernah sempat melihat nama method aslinya), dan gerbang
  "apakah program override nama ini" milik kedua desugar itu hanya cek `comp_method_in_chain`/
  `comp_reader_in_chain` (method yang benar-benar di-`def` ulang), BUKAN deklarasi visibility murni
  tanpa redefinisi (`private :first` tanpa `def` baru). Ditambah satu baris yang sama
  (`comp_method_vis_declared`) ke kedua gerbang itu. TDD: `test/respond_to_and_call_reopened_
  builtin_visibility.rb` (spinel), RED (4 dari 9 baris salah) → GREEN (cocok CRuby persis) setelah
  KEDUA fix terpasang. Regresi: 205 test spinel terkait (`respond_to?`, visibility, builtin reopen,
  array first/last/at) dicek satu per satu terhadap `.expected`/`.err.expected`: 205/205 cocok.
- Upstream: CI fork (clang+corpus) dan gate ter-shard (17 job + trailer) keduanya hijau,
  `Gate: green tree 49b784206974 master bd04d66fc0f7 (linux-x86_64 gcc-13.3.0) tests 7685/0`
  (https://github.com/yosefbennywidyo/spinel/actions/runs/38959381864). CodeRabbit tidak
  sempat mereview fork PR (repo ini tak dapat auto-review otomatis karena bintang <10, dan
  trigger manual kena rate limit) — dicatat apa adanya di body PR upstream, tidak diblokir
  karena bukan syarat wajib alur ini (CI+gate hijau yang wajib). Gotcha baru: label sempat
  `gate: unknown master` (bukan `gate: verified`) karena fork's `master` branch belum
  disinkronkan ke tip upstream terbaru saat gate run memakai upstream LIVE sebagai
  pembanding trailer — diperbaiki dengan `git push fork origin/master:master` lalu
  close+reopen fork PR lagi untuk re-trigger `gate-trailer.yml` (lihat memory
  `feedback_spinel_gate_trailer_automation.md`). **PR dibuka langsung ke matz/spinel:
  matz/spinel#9386** (fork PR #31 ditutup, menautkan ke #9386).
- **MERGED 2026-10-16**: matz/spinel#9386 di-merge oleh matz sebagai commit `91f83e9dd`
  ("after the gate and all lanes passed. Thank you."), tanpa perubahan dari versi yang
  diajukan.
- **Follow-up ditemukan 2026-10-17**: fix #9386 hanya memperbaiki Array/Hash. Probe lebih
  luas ke tipe builtin lain (String, Integer, Range, Symbol, Float) menemukan `respond_to?`
  masih salah (`true`, CRuby `false`) untuk `Integer#to_s`, `Range#min`, `Symbol#to_s` yang
  di-reopen privat — walau panggilan LANGSUNG sudah benar untuk semuanya (fix #9386 di
  `emit_vis_refusal` memang type-agnostic lewat `builtin_class_of_type`). Akar masalah:
  `respond_to_static_answer` (`src/codegen_call.c`) punya beberapa jalur jawaban berurutan,
  dan fix #9386 cuma mengonsultasikan tabel visibility di jalur TERAKHIR (fallback probe
  builtin) — tiga jalur SEBELUMNYA mengasumsikan semua nama publik dan jalan duluan:
  `respond_universal[]` (nama method publik Object seperti `to_s`, dicek tanpa syarat —
  inilah yang membuat `Integer#to_s`/`Symbol#to_s` salah), early-return "biarkan tak
  terselesaikan" milik Range (membuat `Range#min` salah), dan daftar nama hardcode milik
  Symbol/Proc/Time sendiri. Fix: pindahkan cek visibility ke PALING AWAL fungsi, sebelum
  semua jalur itu, lalu hapus duplikat yang jadi dead code di fallback probe. Test
  `test/respond_to_reopened_builtin_visibility_other_types.rb`: RED (3/9 salah) → GREEN
  (cocok CRuby persis). Test K-028 asli + 205 test terkait diverifikasi ulang tak terpengaruh
  (204/205 cocok, 1 false positif dari banding stdout+stderr tergabung yang sudah
  terkonfirmasi, bukan regresi nyata). Gate ter-shard hijau,
  `Gate: green tree 677ad1bb099e master 2e22c6811c17 (linux-x86_64 gcc-13.3.0) tests 7714/0`
  (https://github.com/yosefbennywidyo/spinel/actions/runs/38984145804). **PR dibuka langsung
  ke matz/spinel: matz/spinel#9404** (fork PR #32 ditutup, menautkan ke #9404).
- **MERGED 2026-10-17**: matz/spinel#9404 di-merge oleh matz sebagai commit `b3faf74df`
  ("after the gate and all lanes passed. Thank you."), tanpa perubahan dari versi yang
  diajukan. **K-028 (termasuk follow-up semua tipe builtin) kini sepenuhnya FIXED.**

## K-029: belasan method builtin lain pada receiver `yield` dengan blok bertipe berbeda masih menghasilkan C tidak valid (keluarga K-024/#9419 belum tuntas)
- Lapisan: compiler (tabel `ty_recv_builtin_result`, `src/types.c`, dan hook per-site
  codegen `yield_builtin_method_site_type`/`src/codegen_util.c` yang membacanya — sama
  mekanisme dengan K-024)
- Ditemukan: 2026-10-17, lewat sweep proaktif setelah matz/spinel#9419 (K-024's dig/succ/sum
  followup) di-merge. Tabel itu hanya mengenal daftar nama yang dipilih tangan (`abs`,
  `magnitude`, `-@`, `succ`, `sum`, `itself`, `dup`, `clone`, `freeze`, `sort`, `reverse`,
  `uniq`, `compact`, `to_a`, `first`/`last`/`min`/`max`/`pop`/`shift` tanpa argumen, `dig`,
  `[]`) — argc selalu 0 untuk sebagian besar arm (lihat `src/types.c:389`, `if (argc == 0)`
  membungkus semuanya kecuali `dig`/`[]`). Nama builtin LAIN yang dipanggil pada `yield` tanpa
  blok sendiri, di call site berbeda dengan kind konkret berbeda, melewati tabel itu dan
  menghasilkan C tidak valid — pola identik dengan K-024 sebelum #9419.
- Diverifikasi langsung (compile gagal, bukan nilai salah diam-diam) untuk sedikitnya 11 nama:
  `sort!`, `reverse!`, `rotate`, `shuffle`, `sample` (Array, kind elemen berbeda antar site →
  `incompatible pointer types assigning to 'sp_IntArray *' from 'sp_StrArray *'`); `take(n)`,
  `drop(n)`, `first(n)`, `last(n)` (bentuk SLICE, berbeda dari `first`/`last` TANPA argumen yang
  sudah ditangani — argc≠0 jatuh ke luar `if (argc==0)`, error sama dengan grup di atas);
  `fetch(i)` dan `clamp(lo, hi)` (error berbeda bentuk: `assigning to 'sp_int'/'sp_oint' from
  incompatible type 'sp_RbVal'/'const char *'`, tapi akar penyebab sama — tabel tak menjawab
  site itu). Ini BUKAN daftar lengkap — hanya sampel yang diuji; nama lain yang mengikuti
  pola "kembalikan elemen/array sejenis receiver, tanpa blok sendiri" kemungkinan sama-sama
  terkena (belum disisir satu per satu).
  **Catatan metodologi**: `uniq!`/`compact!`/`flatten` DIUJI juga dan TERNYATA SUDAH BENAR
  (cocok CRuby) walau sama-sama tak ada di tabel — kemungkinan jalur codegen-nya berbeda dari
  `sort!`/`reverse!` (mis. keduanya mungkin memang mengembalikan objek yang sama, lewat jalur
  generik yang sudah kind-agnostic), jadi tidak semua nama di luar tabel otomatis bermasalah;
  setiap kandidat perlu diverifikasi langsung, tidak diasumsikan dari pola nama saja. Satu
  jalur ternyata tidak reproducible sama sekali: `Integer#hash`/`String#hash` sempat terlihat
  beda dari CRuby tapi itu bukan bug — CRuby sendiri mengacak `hash` per proses (hash-flooding
  protection), jadi perbandingan satu kali jalan lintas proses itu sendiri tidak valid; dibuang
  dari temuan setelah dicek ulang.
- Repro: **repro/k029_yield_receiver_more_builtins_bad_c.rb** (semua 11 nama di atas, dua call
  site per nama dengan kind berbeda; CRuby jalan bersih, spinel gagal compile di 11 titik).
- Klasifikasi: bug-compiler (refusal compile palsu untuk program Ruby yang valid — gagal
  LOUD, bukan nilai salah diam-diam, tapi tetap blocker penuh untuk program yang memakainya)
- Solusi yang dipakai: tidak dibutuhkan Kilau saat ini (source Kilau tidak memanggil builtin
  ini pada receiver `yield` dengan blok bertipe campuran)
- **Keputusan 2026-10-17 (user)**: lakukan refactor generik, bukan tambah arm satu-satu.
  Investigasi menemukan `builtin_ops.c`'s `bop_rows` sudah punya lookup murni
  (`bop_find_arg`/`bop_result`) yang bisa langsung dipakai `ty_recv_builtin_result` sebagai
  fallback generik, alih-alih menulis arm tangan per nama. Dari 11 nama: 6 langsung gratis
  (row-nya sudah punya hasil konkret: `sort!`/`reverse!`/`rotate`/`shuffle`/`first(n)`/
  `last(n)`), 4 lagi gratis setelah memperbaiki row `TY_UNKNOWN` yang ternyata cuma belum
  selesai ditulis, bukan sengaja dilempar ke tempat lain (`take`/`drop`/`fetch` 1-arg/
  `sample` 0-arg), dan 2 (`sample(n)`, `clamp`) butuh parameter baru (`arg1`, dan apakah
  argumen Range literal punya bound Float) yang di-thread lewat helper baru
  (`ty_recv_call_extra_args`) yang dipanggil dari KEDUA caller tabel ini (analyzer dan
  codegen) — disiplin DRY yang sama dengan pelajaran K-027.
  **Regresi nyata ditemukan SEBELUM di-push ke mana pun** (review fresh-context, lalu
  dikonfirmasi lagi oleh CI asli): fallback generik versi awal tidak dibatasi — ia menjawab
  untuk NAMA APA PUN yang row-nya kebetulan punya hasil konkret, bukan cuma 11 nama yang
  sudah diverifikasi. `inspect` juga punya row konkret (`TY_STRING`) dan ikut lolos tanpa
  diverifikasi, merusak `test/string_encode_arguments.rb` yang sudah ada. Diperbaiki dengan
  mengubah fallback jadi ALLOWLIST eksplisit 10 nama (bukan "nama apa pun yang row-nya
  terlihat aman") — nama baru yang mau ikut harus punya tes RED/GREEN sendiri dulu, bukan
  cuma row yang terlihat konkret. Juga ditemukan (CodeRabbit) dan diperbaiki: lookup
  fallback hanya mengirim `arg0` ke `bop_find_arg`, bukan `arg1`, jadi row yang digerbangi
  argumen kedua (`IO#set_encoding`) tidak pernah bisa cocok lewat jalur ini (belum pernah
  terlihat salah karena kedua row kebetulan menjawab sama, tapi berisiko untuk row masa
  depan) — diperbaiki supaya kedua argumen dikirim.
  **Pelajaran metodologi**: sweep regresi pertama memakai filter keyword (grep nama-nama
  yang DIKIRA relevan) — ini tidak bisa menemukan `inspect` karena `inspect` tidak pernah
  dikira relevan sampai kejadian. Begitu akar masalahnya ditemukan, perbaikan sebenarnya
  (allowlist) membuktikan keamanan secara STRUKTURAL (dibaca dari kode: nama di luar
  daftar literal tidak bisa mencapai jalur itu) — jauh lebih kuat daripada sweep lari
  (yang juga dihentikan di ~22% korpus penuh karena perbaikan struktural ini sudah cukup
  menjamin tanpa perlu menghabiskan waktu menjalankan semua ~7500 file satu per satu).
- Gate ter-shard hijau, `Gate: green tree 0498906b6cd0 master 4ff65b4568a1
  (linux-x86_64 gcc-13.3.0) tests 7772/0`. Fork PR #34 ditutup, menautkan ke PR upstream.
- **PR dibuka langsung ke matz/spinel: matz/spinel#9460** (belum merge saat catatan ini
  ditulis).
- **Uji ulang 2026-10-20 (master `30e71a00a`, dibangun dari source)**: `repro/k029_yield_receiver_more_builtins_bad_c.rb` kini compile dan keluarannya identik dengan CRuby untuk ke-11 nama di atas. Sisa yang belum disisir: nama builtin lain yang mengikuti pola "kembalikan elemen/array sejenis receiver, tanpa blok sendiri" (belum diverifikasi satu per satu).

## K-030: sisir K-029 (2026-10-20): builtin lain pada receiver `yield` dengan site Integer dan Float -- Integer dijawab sebagai Float (nilai salah diam-diam)
- Lapisan: compiler (per-site builtin answer `yield_builtin_method_site_type`/`ty_recv_builtin_result`, `src/types.c` + `src/codegen_util.c`)
- Ditemukan: 2026-10-20, sapuan otomatis: 218 nama builtin yang dipanggil di `yield` dengan 7 jenis receiver (Integer, Float, String, Symbol, Array Integer, Array String, Hash), 258 probe, dibandingkan dengan CRuby. Generator: `scratchpad/sweep/gen.rb`, hasil: `scratchpad/sweep/results.txt`.
- Yang terjadi (master `30e71a00a`): site Integer dan site Float dalam satu method `yield.NAME` → site Integer keluar sebagai Float: `7 ** 2` → `49.0` (CRuby `49`); `7.conj` → `7.0`; `7.modulo(2)` → `1.0`; `7.ceil(2)` → `7.0`. Sama untuk `abs2`, `floor(2)`, `round(2)`, `truncate(2)`, `remainder(2)`, `real`, `conjugate`. Site Float tetap benar. Tanpa site Float, nilainya benar.
- Repro: **repro/k030_yield_receiver_numeric_wrong_value.rb** (keluaran: `49.0` vs CRuby `49`).
- Klasifikasi: bug-compiler, nilai salah diam-diam (lebih buruk daripada K-029, yang gagal compile)
- Solusi yang dipakai: tidak dibutuhkan Kilau saat ini
- Fix: tabel per-site untuk nama di luar allowlist (lihat status di bawah).

- **Diperbaiki upstream 2026-10-20 13:46Z** (~20:46 WIB): matz/spinel#9779, merge commit `4ab5183b5`, head `fe86b5f93`. Test: `test/yield_receiver_numeric_site_kinds.rb`. Repro K-030 identik dengan CRuby. Sapuan ulang 258 probe: 18 pindah ke OK, tanpa regresi.

## K-030b: `yield.sort` / `yield.reverse` gagal compile C saat salah satu site receiver-nya bukan Array (Hash / String)
- Lapisan: compiler (sama dengan K-030)
- Ditemukan: 2026-10-20, sapuan K-030. `sort` dan `reverse` ada di allowlist `yield_site_listed` (`src/types.c`), tetapi allowlist hanya menjawab `ty_recv_is_plain_array(recv)`; site Hash atau String membuat tabel menolak (return 0) → codegen mengeluarkan C tidak valid.
- Yang terjadi: `t_sort { [3,1,2] }` + `t_sort { {a: 1} }` → `assigning to 'sp_IntArray *' from 'sp_PolyArray *'`; `t_reverse { "abc" }` + `t_reverse { [3,1,2] }` → `assigning to 'const char *' from 'sp_IntArray *'`.
- Repro: **repro/k030b_yield_receiver_nonarray_site_bad_c.rb**
- Klasifikasi: bug-compiler (refusal palsu untuk program Ruby valid, gagal keras)
- Catatan sapuan lain: lihat K-031 (`<=>`) dan K-032 (`frozen?`) di bawah. Penolakan yang disengaja (`push`, `<<`, `append`, `unshift` dengan elemen tipe lain) adalah penolakan bernama, bukan bug. Nama Hash tanpa blok (`cycle`, `each_cons`, `each_slice`, `find_index`) ditangani di T4 (`RENCANA_K030B_K031_K032.md`, matz/spinel#10272 dan #10283).

**Diperbaiki upstream: merged 2026-10-20 15:46Z (~22:46 WIB)**, matz/spinel#9795, merge commit `9923101bd`. Fix asli commit `898cac013` di branch `k030b-yield-sort-reverse-nonarray-site`, di atas commit K-031. Dibuka sebagai matz/spinel#9795, bergantung pada #9794. Gate sharded di fork hijau (run `39431467735`, tests 8278/0 pada tree yang sama dengan hasil rebase `a154ead72`), clang di fork hijau. Test: `test/yield_receiver_sort_reverse_site_kinds.rb` + `test/infer/`. Repro K-030b identik dengan CRuby.

## K-031: `yield.<=>(2)` dengan site Integer lalu site non-numerik: TypeError saat runtime
- Lapisan: compiler (tipe jawaban per site, sama keluarga K-030)
- Ditemukan: 2026-10-20, sapuan K-030 (sisa dari catatan `<=>`).
- Yang terjadi (master `30e71a00a`): `w { 7 }` lalu `w { "abc" }` (atau Array/Hash/Symbol di posisi kedua) → spinel mencetak `1` lalu melempar `TypeError: no implicit conversion from nil to integer`. CRuby: `1`, `nil`. Urutan penting: `w { "abc" }` lalu `w { 7 }` benar (`nil`, `1`), jadi jawaban tipe diambil dari site pertama.
- Repro: **repro/k031_yield_receiver_spaceship_integer_site_typeerror.rb**
- Klasifikasi: bug-compiler, gagal keras di runtime (bukan nilai salah diam-diam)

**Diperbaiki upstream: merged 2026-10-20 15:46Z (~22:46 WIB)**, matz/spinel#9794, merge commit `9e6678d2e`. Fix asli commit `d847a1d6c` di branch `k031-yield-spaceship-site-answer`, dibuka sebagai matz/spinel#9794 dari master terbaru (tidak bertumpuk lagi). Gate sharded di fork hijau (run `39431458277`, tests 8277/0), clang di fork hijau. Test: `test/yield_receiver_spaceship_site_kinds.rb` + `test/infer/`. Repro K-031 identik dengan CRuby (`1 nil`).

## K-032: `frozen?` pada String literal bernilai `true` di spinel (BUKAN bug yield)
- Lapisan: compiler/runtime (perlakuan String literal)
- Ditemukan: 2026-10-20, sapuan K-030 (kasus `frozen?` pada site String).
- Yang terjadi: `p "abc".frozen?` dan `x = "abc"; p x.frozen?` → spinel `true true`, CRuby 4.0 `false false` (literal polos belum di-freeze, chilled). Tanpa yield dan tanpa blok.
- Repro: **repro/k032_string_literal_frozen_p.rb**
- Klasifikasi awal: nilai salah diam-diam, di luar keluarga yield. Setelah diperiksa: perbedaan yang disengaja dengan default CRuby (lihat status di bawah), bukan nilai salah.
- **Status 2026-10-20: BUKAN BUG, perilaku sengaja.** `docs/limitations.md` ("String literals are frozen by default") mendokumentasikan `frozen_string_literal: true` sebagai baseline, tanpa opt-out, dengan alasan (shared-string machinery bergantung pada jaminan literal beku). Tidak ada perubahan compiler. Yang dipegang: perbedaan yang disengaja dengan default CRuby, bukan bug.
- **Tambahan 2026-10-28** (ditemukan lewat sapuan K-033 di bawah): akibat yang sama terlihat lagi di
  `yield.reverse!` dan `yield.slice!(2)` ketika salah satu site-nya String literal --
  `can't modify frozen String: "abc" (FrozenError)` saat runtime, padahal CRuby 4.0 (string
  literal "chilled", bukan frozen) menjalankannya bersih. Ini bukan gap tabel baru seperti K-029/
  K-030/K-033 -- ini SAMA dengan root cause K-032 (literal String memang dibuat frozen oleh spinel),
  cuma kena di site call yang berbeda (mutasi in-place) daripada `frozen?` langsung. Diklasifikasikan
  di sini, bukan K-033, supaya satu root cause punya satu entri. Tetap BUKAN BUG per keputusan di atas.
- **Tambahan 2026-10-29** (ditemukan memperbaiki K-034 di bawah): akibat yang sama muncul lagi di
  `yield.clear` dan `yield.concat` begitu site String-nya bisa dicompile sama sekali (sebelum
  K-034's fix, kombinasi itu malah gagal compile, jadi gejala frozen-nya belum pernah kelihatan).
  SAMA root cause, bukan bug baru dari K-034. Tetap BUKAN BUG per keputusan di atas.

## K-033: 23 lagi builtin pada receiver `yield` tanpa blok sendiri masih salah (keluarga K-029/K-030) -- SEMUA 23 DIPERBAIKI, KEDUA PR UPSTREAM MERGED
- Lapisan: compiler (tabel `ty_recv_builtin_result`/`src/types.c` + hook codegen
  `yield_builtin_method_site_type`/`src/codegen_util.c` -- sama mekanisme dengan K-024/K-029/K-030)
- Ditemukan: 2026-10-28, menyisir caveat "unswept names" K-029 yang sebelumnya ditutup kolektif
  oleh sapuan K-030 (218 nama, 258 probe) tanpa triase satu-per-satu untuk nama di luar
  K-030/K-030b/K-031/K-032. Menjalankan ulang generator yang sama
  (`tools/yield-sweep/sweep.sh`, baru ditambahkan sesi ini) terhadap spinel master `1c98820c4`:
  73 CC_FAIL + 59 MISMATCH dari 258 probe. Mayoritas BUKAN bug baru setelah ditriase tangan:
  - penolakan elemen-beda-tipe yang disengaja, sama seperti `push`/`<<` (K-030b's catatan) --
    `append`/`concat`/`insert`/`prepend`/`unshift`/`fill` dengan argumen elemen baru;
  - metode refleksi/metaprogramming yang WAJAR berbeda per tipe (bukan bug) --
    `public_methods`/`private_methods`/`protected_methods`/`singleton_methods`;
  - `singleton_class` -- ditolak saat compile BY DESIGN (gateway ke per-object method table,
    sudah ada diagnostiknya sendiri, lihat `docs/limitations.md`), bukan bug;
  - metode yang mengembalikan Enumerator tanpa blok (`chain`/`cycle`/`lazy`/`detect`/`find`/
    `grep`/`partition`/dll.) -- `inspect` Enumerator berbeda secara wajar, noise generator;
  - `to_set`/`to_proc` -- artefak lingkungan (butuh `require "set"`, sama seperti K-026's catatan);
  - `reverse!`/`slice!` pada site String literal -- BUKAN gap tabel baru, itu gejala K-032
    (lihat tambahan di atas), dipindah ke sana.
  Sisa yang DIVERIFIKASI sebagai bug baru nyata, pola sama dengan K-029/K-030 (kode C tak valid
  atau nilai salah diam-diam karena tabel belum menjawab nama ini untuk kombinasi kind tertentu):
  - `clear`, `uniq`, `flatten`, `minmax` (0-arg) -- C tak valid lintas site Array-Integer/
    Array-String/Hash (`incompatible pointer types assigning to 'sp_IntArray *' from
    'sp_StrArray *'/'sp_SymPolyHash *'`);
  - `itself` (0-arg) -- C tak valid saat site-nya campuran cukup luas (scalar + Array + Hash
    dalam satu method), `incompatible pointer to integer conversion`;
  - `first` (0-arg) -- C tak valid KHUSUS kalau salah satu site-nya Hash: `Hash#first`
    mengembalikan pasangan `[key, value]` (bentuk Array), beda dari elemen tunggal yang
    `Array#first` kembalikan -- celah BARU dibanding klaim lama "first/last tanpa argumen
    sudah ditangani" (klaim itu hanya diuji dengan site Array, tidak pernah dengan Hash);
  - `capitalize`, `downcase`, `upcase`, `swapcase` (0-arg) -- **diverifikasi semua 4, bukan
    hanya `capitalize`**: NILAI SALAH diam-diam, bukan gagal compile. Site Symbol
    (mis. `:ab.capitalize` → `:Ab` di CRuby) dijawab `nil` di keempatnya di spinel, karena
    tabel menjawab lewat jalur site String (`sp_RbVal` string) yang tidak cocok untuk
    representasi Symbol;
  - `min`, `max` (0-arg) -- **diverifikasi, sama pola dengan `minmax`**: C tak valid
    (`assigning to 'sp_oint' from incompatible type 'sp_RbVal'`) saat salah satu site-nya
    Hash (pasangan `[key, value]` lagi, sama mekanisme dengan `first`);
  - `shift` (0-arg) -- **diverifikasi, sub-kasus BARU**: C tak valid saat site-nya Hash,
    mekanisme identik `first`/`min`/`max` (`Hash#shift` juga mengembalikan pasangan
    `[key, value]`). `shift(n)` (bentuk SLICE, argc≠0) juga CC_FAIL, pola array-kind-mismatch
    biasa (`incompatible pointer types ... 'sp_IntArray *' from 'sp_StrArray *'`).
    Catatan: `pop` (0-arg) TETAP OK -- Hash tidak punya `#pop`, jadi tidak pernah kena site
    pasangan ini; hanya `shift`/`first`/`min`/`max` yang punya varian Hash.
  - Sembilan nama arg-1/arg-2 lain -- **diverifikasi, semua pola array/elemen-sejenis-
    receiver yang sama** (tabel belum menjawab kombinasi kind ini, codegen memilih satu
    tipe C lalu gagal saat site lain memberi tipe berbeda): `[]`(1 atau 2 arg), `slice`(1
    atau 2 arg), `dig`(1 arg), `fetch`(2 arg), `delete`(1 arg), `delete_at`(1 arg),
    `assoc`(1 arg), `rassoc`(1 arg), `values_at` (0/1/2 arg), `pop(n)`.
- Repro: **repro/k033_yield_receiver_more_builtins_still_bad.rb** (9 nama representatif:
  `clear`/`uniq`/`flatten`/`minmax`/`itself`/`first`/`shift`/`values_at`/`capitalize`; CRuby
  jalan bersih, spinel gagal compile di 8 titik, nilai salah di 1 titik `capitalize`). Daftar
  lengkap 23 nama terverifikasi ada di breakdown di atas; tidak semua dimasukkan repro supaya
  tetap ringkas -- `tools/yield-sweep/sweep.sh` tetap sumber kebenaran untuk melihat semuanya.
- Alat baru: **`tools/yield-sweep/sweep.sh`** (kilau) -- generate+run+classify dalam satu
  perintah (`SPINEL=/path/to/spinel tools/yield-sweep/sweep.sh <outdir>`), menggantikan
  langkah manual gen.rb+run.sh+join yang dipakai sesi 2026-10-20 dan sesi ini. Gunakan ini
  untuk sapuan berikutnya alih-alih menulis ulang join/klasifikasi dari nol.
- Klasifikasi: bug-compiler (campuran: gagal compile LOUD untuk 18 nama -- `clear`/`uniq`/
  `flatten`/`minmax`/`itself`/`first`/`min`/`max`/`shift`(0 & n-arg)/`[]`/`slice`/`dig`/
  `fetch`/`delete`/`delete_at`/`assoc`/`rassoc`/`values_at`/`pop(n)`; nilai salah diam-diam
  untuk 4 nama -- `capitalize`/`downcase`/`upcase`/`swapcase`)
- Solusi yang dipakai: tidak dibutuhkan Kilau saat ini
- **2026-10-28/29 -- 13 dari 23 nama DIPERBAIKI lokal (belum upstream).** Diperluas dua
  allowlist di `src/types.c` (`yield_site_listed` dan `bop_result_fallback_allowed`), mekanisme
  yang sama persis dengan fix K-029/#9460 -- bukan Tier B/C, ternyata cukup gating saja karena
  row Hash/Array-nya sudah konkret:
  - `clear`, `flatten`, `first` (0-arg), `shift` (0-arg) -- ditambah ke `yield_site_listed`
    dengan `ty_is_hash(recv)` di samping `ty_recv_is_plain_array(recv)` (row Hash-nya sudah
    konkret: BOPR_SELF/TY_POLY_ARRAY/TY_POLY/TY_POLY -- beda dari `min`/`max`/`minmax`/`uniq`
    yang row Hash-nya `TY_UNKNOWN`, sengaja TIDAK disentuh);
  - `[]`, `slice`, `delete`, `delete_at`, `assoc`, `rassoc`, `values_at`, `pop(n)`, `shift(n)`
    -- ditambah ke `bop_result_fallback_allowed` (tidak perlu Hash sama sekali untuk kasus
    yang ditemukan K-033; perbaikan ini juga otomatis mencakup site Hash untuk `[]`/`slice`/
    `delete`/`assoc`/`rassoc`/`values_at` karena baris Hash-nya juga konkret).
  TDD: RED dikonfirmasi dulu lewat `git stash` (build sebelum patch gagal compile persis di
  titik yang diharapkan), lalu GREEN setelah di-restore, `test/
  yield_receiver_builtin_more_array_hash_shared.rb` (spinel) cocok CRuby persis. Sapuan
  `tools/yield-sweep/sweep.sh` penuh (258 probe) diuji ulang sebelum/sesudah: **73→57 CC_FAIL,
  59 MISMATCH tetap, 126→142 OK** -- persis 16 probe pindah ke OK (16, bukan 13 nama, karena
  beberapa nama punya >1 probe argc), nol regresi ke arah sebaliknya. `infer-test`/`reject-test`
  lolos; semua `test/yield_receiver_*.rb`/`test/respond_to*.rb` yang sudah ada tetap cocok.
  Commit lokal spinel `4c43bb779` (belum di-push ke fork/upstream, menunggu konfirmasi user).
- **2026-10-29 -- 5 LAGI dari sisa 10 DIPERBAIKI, di worktree terpisah
  (`k033-hash-min-max-uniq-dig-fetch`, belum di-push).** `min`/`max`/`uniq`
  pada site Hash ternyata TIDAK butuh row/template `builtin_ops.c` baru:
  panggilan langsung (bukan yield) `{a:1}.min`/`.max`/`.uniq` SUDAH benar
  hari ini lewat `hash_enum_redispatch` (`analyze_infer.c`) yang memperlakukan
  pasangan `[key, value]` Hash sebagai Poly Array untuk keperluan tipe --
  tabel per-site `ty_recv_builtin_result` saja yang belum pernah berkonsultasi
  ke jawaban itu. Fix: cek khusus di awal `ty_recv_builtin_result` yang,
  untuk `min`/`max`/`uniq` pada receiver Hash, mencari row di famili
  `TY_POLY_ARRAY` (bukan famili Hash yang row-nya `TY_UNKNOWN`) dan me-resolve
  `bop_result` terhadap `TY_POLY_ARRAY` juga (bukan Hash asli) -- meniru
  logika `hash_enum_redispatch` persis. Diverifikasi empiris (bukan diasumsikan
  dari pola): karena method satu baris (`def t_min = yield.min`) di-inline
  per call-site, setiap site mem-boks jawabannya sendiri ke slot poly bersama
  -- mekanisme yang sama yang sudah dipakai `sort!`/`reverse!`/dll. `dig`(1
  arg, bukan ≥1 seperti dikira sebelumnya -- CRuby sendiri `TypeError` untuk
  `dig` 2+ key kecuali value perantara punya `#dig`, jadi 2+ key sengaja
  TIDAK disentuh) dan `fetch`(2 arg, default value) pada Hash juga diperbaiki
  dengan arm tangan baru, mirip arm Array yang sudah ada, pakai `ty_hash_val`.
  **`minmax` DIKECUALIKAN setelah diuji empiris** -- site Hash di samping
  site Array compile GAGAL dengan error BERBEDA (`incompatible pointer types
  assigning to 'sp_PolyArray *' from 'sp_IntArray *'` pada baris `yield.minmax`
  method itu sendiri, bukan di titik panggil) -- gap pra-ada di jalur
  compiled-body non-inline, TIDAK terkait tabel ini; didokumentasikan apa
  adanya, tidak dipaksa.
  TDD: RED via `git stash` (langsung di-pop lagi), GREEN setelah restore,
  `test/yield_receiver_builtin_hash_pair_enumerable.rb` cocok CRuby persis.
  Sapuan 258-probe diuji ulang: **73→68 CC_FAIL**, 59 MISMATCH tetap,
  126→131 OK -- persis 5 probe pindah (min/max/uniq/dig/fetch), nol regresi.
  `infer-test`/`reject-test` lolos, semua test lama tetap cocok. Commit
  worktree `e85ebfcf2` (branch `k033-hash-min-max-uniq-dig-fetch`, belum
  di-push ke fork/upstream).

- **2026-10-29 -- `itself` dan keluarga `capitalize`/`downcase`/`upcase`/
  `swapcase` JUGA DIPERBAIKI (5 nama lagi), commit kedua di worktree yang
  sama.** Teori sebelumnya ("butuh `an_yield_site_builtin_answer` di
  `analyze_infer.c`, BUKAN `ty_recv_builtin_result`") **TERNYATA SALAH**
  -- dikoreksi setelah membaca C yang dihasilkan sungguhan (`spinel -S`)
  sebelum menulis fix, bukan menebak dari pola:
  - `itself`: ternyata tidak punya row Hash SAMA SEKALI di `builtin_ops.c`
    (bukan "row-nya `TY_UNKNOWN`" seperti min/max/uniq -- benar-benar tak
    ada baris). Tanpa site Hash terjawab, `yield_recv_builtin_every_site`
    (mekanisme nyata di balik "widen ke poly lalu box per-site" --
    ditemukan dengan membaca `analyze_infer.c`'s `YU_RECEIVER` arm, bukan
    diasumsikan) menolak men-widen SELURUH method, sehingga tetap pakai
    tipe C situs pertama (skalar `sp_int` kalau site pertamanya Integer) --
    situs Array/Hash berikutnya memaksakan pointer ke slot `sp_int` itu,
    gagal compile. Fix: tambah satu row `{ BOP_ANY_HASH, "itself", 0, 127,
    BF_ANY, BOPR_SELF, BOPE_NONE }` (emisi asli `itself` tetap lewat jalur
    universal `BOP_ANY_RECV`/`BSH_RECV` terpisah -- row ini cuma supaya
    tabel per-site ADA sesuatu konkret untuk ditemukan), lalu masukkan
    `itself` SENDIRIAN (bukan `dup`/`clone`/`freeze` yang tak pernah jadi
    bagian bug ini) ke kondisi yang menerima `ty_is_hash(recv)`.
  - `capitalize`/`downcase`/`upcase`/`swapcase`: ternyata TIDAK butuh
    `an_yield_site_builtin_answer` sama sekali -- cukup tambahkan String
    DAN Symbol ke `yield_site_listed` yang sudah ada (mekanisme SAMA
    dengan fix `itself`/Hash di atas), karena keduanya sudah punya row
    konkret (`TY_STRING`→`TY_STRING`, `TY_SYMBOL`→`TY_SYMBOL`) tapi
    sebelumnya tak satu pun site pernah dicek lewat tabel ini untuk nama
    ini. Akibatnya method tetap tak ter-widen, dan site Symbol dipaksa
    lewat representasi String (`SP_STR_B` pada Symbol yang baru di-intern
    ulang) -- bukan gagal compile, tapi `nil` diam-diam (karena representasi
    C String dan Symbol di Spinel kebetulan bisa "numpang" di slot sempit
    yang sama tanpa compiler sadar ada clash).
  TDD: RED via `git stash` (langsung di-pop lagi), GREEN setelah restore,
  `test/yield_receiver_builtin_itself_hash_and_case_methods.rb` cocok CRuby
  persis. Sapuan 258-probe: **68→67 CC_FAIL** (itself), **59→55 MISMATCH**
  (4 metode case), nol regresi. `infer-test`/`reject-test` lolos, test lama
  tetap cocok. Commit worktree kedua: `f7d87e4d3` (branch
  `k033-hash-min-max-uniq-dig-fetch`, masih belum di-push).

  **Sisa 1 nama BELUM diperbaiki: `minmax` pada site Hash.** Dicoba dengan
  mekanisme IDENTIK (row `TY_POLY_ARRAY` + masuk daftar `yield_site_listed`)
  dan GAGAL dengan error BERBEDA dari yang lain: diagnosis presisi lewat
  `spinel -S` menunjukkan jawaban site Array (`BOPE_ARRAY_MINMAX`'s
  konstruksi `sp_IntArray`) di-emit MENTAH, tidak pernah di-"box" ke slot
  poly -- beda dari jawaban berbasis panggilan fungsi biasa (`sp_IntArray_uniq`)
  yang OTOMATIS di-box. Ini gap codegen nyata dan spesifik di cara jawaban
  array hasil TEMPLATE (bukan hasil panggilan fungsi polos) di-boks ke slot
  poly -- didokumentasikan presisi, bukan dipaksakan.
  **Akar masalah presisi (ditemukan, belum diperbaiki)**: `emit_op_array_minmax`
  (`src/codegen_call_array.c:894`) PUNYA cabang poly-aware
  (`if (rt == TY_POLY_ARRAY) {...}`) yang akan menghasilkan kode yang benar --
  tapi cabang itu hanya terpakai kalau parameter `rt` yang diterima emitter
  ITU SENDIRI sudah `TY_POLY_ARRAY`. Site Array `minmax` tetap menjawab lewat
  mekanisme LAMA yang tak disentuh fix ini (`ty_recv_is_plain_array` di
  `yield_site_listed`), yang menjawab kind KONKRET milik Array itu sendiri
  (`TY_INT_ARRAY`), bukan `TY_POLY_ARRAY` -- jadi emitter dipanggil dengan
  `rt=TY_INT_ARRAY` dan mengambil cabang lain yang TIDAK pernah mem-box.
  Beda dengan `uniq` (row-nya `BOPE_NONE`, jalur emisi generik/default) yang
  SELALU dibungkus boxing oleh dispatcher di luar terlepas dari `rt` yang
  dijawab per site -- `minmax` yang punya emitter C KHUSUS (`BOPE_ARRAY_MINMAX`)
  membuat keputusan boxing-nya sendiri berdasarkan `rt`, tidak diserahkan ke
  pembungkus generik. Perbaikan yang aman butuh site Array `minmax` JUGA
  menjawab `TY_POLY_ARRAY` (bukan kind konkretnya) KHUSUS saat site Hash-nya
  hadir bersamanya -- mengubah jawaban per-site itu sendiri (bukan cuma
  tabel allowlist), berisiko meregresi kasus `minmax` Array-tunggal yang
  sudah benar kalau tidak hati-hati. Belum dicoba -- di luar budget aman
  sesi ini, kandidat kerja terpisah dengan scope jelas untuk sesi berikutnya.

- **2026-10-28 (lanjutan sesi yang sama) -- `minmax` JUGA DIPERBAIKI, diagnosis
  di atas KOREKSI DIRI.** Sebelum menyerah, dicek dulu hal paling dasar yang
  belum pernah diuji terisolasi: `minmax` dengan HANYA 2 site Array biasa
  (tanpa Hash sama sekali) -- dan itu JUGA gagal compile! Ternyata `minmax`
  tidak pernah dimasukkan ke `yield_site_listed` SAMA SEKALI (beda dari
  `min`/`max` yang sudah ada di sana sejak awal) -- bug yang lebih dasar
  daripada "gap boxing emitter" yang didiagnosis sebelumnya. "Gap boxing"
  itu BUKAN akar masalah -- itu simtom dari site Array yang belum ter-widen
  ke poly sama sekali (karena tak terdaftar), jadi `emit_op_array_minmax`
  dipanggil dengan `rt` konkret bukan `TY_POLY_ARRAY`, bukan "emitter tidak
  mau mem-box". Setelah `minmax` ditambahkan ke daftar plain-array (pola
  SAMA PERSIS seperti `min`/`max`/`clear`/`flatten`), DAN ditambahkan ke
  blok redirect Hash yang sudah ada -- keduanya bekerja langsung, termasuk
  kombinasi 3-kind penuh (Array-Int + Array-String + Hash).
  **Pelajaran metodologi**: sebelum menulis "akar masalah presisi" yang
  menyimpulkan perlu perubahan emitter besar dan berisiko, uji dulu ablasi
  PALING DASAR (di sini: "apakah base case tanpa Hash sama sekali bahkan
  sudah benar?") -- bukan diasumsikan benar hanya karena tiga nama lain
  (`min`/`max`/`uniq`) di keluarga yang sama berhasil dengan pola itu.
  TDD: RED via `git stash` (langsung di-pop lagi), GREEN setelah restore,
  `test/yield_receiver_builtin_minmax_array_and_hash.rb` cocok CRuby persis
  untuk ketiga site. Sapuan 258-probe final: **73→66 CC_FAIL** (7 nama:
  min/max/uniq/dig/fetch/itself/minmax), **59→55 MISMATCH** (4 nama case),
  **126→137 OK** -- nol regresi di SETIAP tahap sesi ini. `infer-test`/
  `reject-test` lolos, semua test lama tetap cocok. Commit `0e8fd623b`
  (branch `k033-hash-min-max-uniq-dig-fetch`, worktree
  `../spinel-wt-k033-hash-tierb`, SUDAH DIHAPUS setelah push -- commit aman
  di fork).
  **K-033 KINI TUNTAS 23/23, KEDUA PR UPSTREAM MERGED 2026-10-28:**
  **matz/spinel#10476** (Tier A, 13 nama) merged 22:51Z, merge commit
  `8b54cd405`. **matz/spinel#10481** (Tier B, 10 nama termasuk `minmax`)
  merged 23:07:30Z, merge commit `91f7d660f`. Keduanya tanpa perubahan
  diminta. **K-033 sepenuhnya tertutup -- tidak ada pekerjaan tersisa.**
  **Diverifikasi end-to-end 2026-10-29**: compiler Kilau dinaikkan ke
  `8ad86746d` (`sudo make install`, berisi kedua merge commit di atas).
  `repro/k033_yield_receiver_more_builtins_still_bad.rb` dijalankan ulang:
  output spinel cocok byte-for-byte dengan CRuby di semua 24 baris,
  termasuk baris yang sebelumnya salah (`:Ab` untuk `capitalize` pada
  Symbol, pasangan `[:a, 1]` untuk `first`/`min` pada site Hash). Tidak
  ada langkah tersisa untuk K-033.

## K-034: 16 lagi builtin pada receiver `yield` tanpa blok sendiri masih salah (keluarga K-029/K-030/K-033, satu layar lagi) -- 14/16 DIPERBAIKI, 2/16 gejala K-032
- Lapisan: compiler (tabel `ty_recv_builtin_result`/`src/types.c` + hook codegen
  `yield_builtin_method_site_type`/`src/codegen_util.c` -- mekanisme identik K-024/K-029/K-030/K-033)
- Ditemukan: 2026-10-29, menjalankan ulang `tools/yield-sweep/sweep.sh` (258 probe)
  terhadap spinel master `8ad86746d` (compiler Kilau yang baru dinaikkan, sudah berisi
  kedua PR K-033). Hasil: 153 OK, 50 CC_FAIL, 55 MISMATCH -- naik dari 137 OK yang
  dicatat di akhir K-033 (angka itu berasal dari worktree lokal sebelum kedua PR
  benar-benar merge; sapuan K-034 ini yang pertama jalan terhadap compiler ter-install
  sesungguhnya). Ditriase tangan nama per nama (bukan cuma pola nama) sebelum
  dimasukkan ke sini:
  - Mayoritas CC_FAIL BUKAN bug baru: `spinel` sudah menjawabnya dengan diagnostik
    bernama yang benar (`spinel: ... unsupported ... a call no route of the compiler
    took ...`), bukan error C mentah -- `bsearch_index`, `collect!`/`map!`/`select!`/
    `filter!`/`reject!`/`keep_if`/`delete_if`/`sort_by!` (method yang butuh blok,
    dipanggil tanpa blok -- celah terpisah, bukan keluarga ini), `end_with?`/
    `start_with?` (pada Symbol), dan `singleton_class` (ditolak by design, sudah
    didokumentasikan). Sebagian besar MISMATCH juga BUKAN bug: metode yang balikin
    Enumerator tanpa blok (`chain`/`cycle`/`lazy`/`detect`/`find`/`grep`/`partition`/
    `chunk`/`collect_concat`/`filter_map`/`flat_map`/`each_cons`/`each_entry`/
    `each_slice`/`each_with_object`/`reverse_each`/`drop_while`/`take_while`/
    `group_by`/`max_by`/`min_by`/`minmax_by`/`rfind`/`find_all`/`find_index`/
    `permutation`/`slice_after`/`slice_before` -- `inspect` Enumerator berbeda,
    noise generator yang sama dengan K-033's catatan); metode refleksi
    (`public_methods`/`private_methods`/`protected_methods`/`singleton_methods`);
    `to_set`/`to_proc` (artefak lingkungan, perlu `require "set"`); `frozen?`/
    `reverse!`/`slice!(2)` (gejala K-032 yang sama -- literal String yang
    dianggap frozen di spinel, bukan gap tabel baru).
  - Sisa yang DIVERIFIKASI sebagai bug baru nyata (pola persis K-029/K-030/K-033:
    error C mentah `incompatible pointer types ... sp_IntArray/sp_StrArray/
    sp_PolyArray/SymPolyHash`, CRuby jalan bersih di semua site):
    - **`clear`** -- REGRESI dari fix Tier A K-033: perbaikan sebelumnya cuma
      menambah site Hash ke `clear`/`flatten`/`first`/`shift`, tidak memperhitungkan
      bahwa **String** juga merespons `#clear` (`"abc".clear` -> `""`). Campuran
      String + Array-Int + Array-Str + Hash sekarang gagal compile.
    - `compact`, `concat`, `deconstruct`, `difference`, `entries`, `fetch_values`,
      `intersection`, `to_a`, `to_ary`, `union` (0-arg) -- nama-nama ini TIDAK PERNAH
      masuk `yield_site_listed` sama sekali untuk kelompok Array biasa (gagal
      compile bahkan HANYA dengan 2 site Array-Int/Array-Str, tanpa Hash sekalipun
      -- pola sama dengan temuan `minmax` di K-033: "base case tanpa Hash" belum
      pernah diuji, bukan cuma "butuh row Hash").
    - **`next`** -- alias dari `succ` (Integer/String/Symbol), yang 0-arg-nya sudah
      diperbaiki K-024 (#9419) termasuk arm Symbol -- tapi alias `next` sendiri
      tidak pernah dimasukkan ke daftar yang sama, jadi tetap gagal compile dengan
      error C mentah persis seperti sebelum K-024.
    - `flatten(2)`, `max(2)`, `min(2)`, `insert(2)` (bentuk berargumen) -- sama
      seperti bentuk 0-arg di atas, tidak pernah masuk `yield_site_listed` untuk
      bentuk SATU ARGUMEN-nya, walau bentuk 0-arg (`flatten`/`max`/`min`) atau
      tanpa argumen (`insert` butuh argumen, jadi ini murni bentuk barunya) sudah
      diperbaiki/ada di K-033.
- Repro: **repro/k034_yield_receiver_even_more_builtins_still_bad.rb** (5 nama
  representatif: `clear`/`compact`/`to_a`/`max(2)`/`next`; CRuby jalan bersih,
  semua 5 gagal compile C di spinel `8ad86746d`). Daftar lengkap 16 nama ada di
  breakdown di atas; `tools/yield-sweep/sweep.sh` tetap sumber kebenaran untuk
  melihat semuanya (lihat CC_FAIL/MISMATCH report, filter noise sesuai daftar
  di atas).
- Klasifikasi: bug-compiler (error C mentah/gagal compile LOUD untuk semua 16 nama,
  tidak ada nilai salah diam-diam di batch ini)
- Solusi yang dipakai: tidak dibutuhkan Kilau saat ini
- **Status 2026-10-29: 14/16 DIPERBAIKI, 2/16 ternyata gejala K-032 bukan bug baru.**
  Fix di `src/types.c` (branch spinel `k034-more-yield-receiver-builtins`, mekanisme
  sama persis K-033 setelah membaca row `builtin_ops.c` tiap nama dulu, bukan menebak):
  - `yield_site_listed`: `clear` ditambah `|| recv == TY_STRING` (row String-nya
    `BOPR_SELF`/`#2332`, konkret); `compact`/`to_a` dipisah dari grup
    sort/reverse/uniq/last/min/max/pop lalu ditambah `|| ty_is_hash(recv)` (row
    Hash-nya konkret, `BOPE_HASH_COMPACT`/`BOPE_HASH_TO_A`); `entries`/
    `fetch_values` ditambah baru dengan `ty_recv_is_plain_array || ty_is_hash`
    (row Hash-nya konkret untuk keduanya); `concat` ditambah baru dengan
    `ty_recv_is_plain_array || recv == TY_STRING`; `deconstruct`/`difference`/
    `intersection`/`to_ary`/`union` ditambah baru dengan `ty_recv_is_plain_array`
    saja (tidak ada di Hash/String sama sekali untuk nama-nama ini).
  - `succ`'s arm diperluas menerima nama `next` juga (alias, row terpisah per
    tipe tapi lookup-nya sudah generik lewat `name`, tidak perlu diubah).
  - `bop_result_fallback_allowed`: `flatten`/`max`/`min`/`insert` ditambah untuk
    bentuk SATU ARGUMEN (row `BOP_ANY_ARRAY` argc 0-1/1-1 konkret untuk semua
    empat). `max(n)`/`min(n)` pada site Hash TERNYATA perlu arm tambahan
    terpisah (bukan cukup allowlist) -- fallback allowlist cuma menjawab site
    Array, site Hash-nya tetap tidak terjawab sehingga seluruh method tidak
    ikut melebar (prinsip "semua site harus terjawab", sama seperti K-033).
    Ditambah satu blok baru persis setelah blok redirect 0-arg min/max/uniq/
    minmax, tapi untuk `argc==1`, lookup row di famili `TY_POLY_ARRAY` dengan
    argc 1 (bukan 0) -- diverifikasi `{a: 1}.max(2)` CRuby menjawab `[[:a, 1]]`,
    mekanisme pasangan-sebagai-poly-array yang sama dengan K-033 Tier B.
  - **`clear` dan `concat` TIDAK sepenuhnya "diperbaiki"** -- setelah bisa
    compile, keduanya sekarang kena gejala K-032 (literal String dianggap
    frozen di spinel) begitu site String-nya dicoba mutasi (`"abc".clear`/
    `.concat`) -- SAMA root cause, bukan bug baru, dicatat sebagai tambahan
    K-032 di atas, bukan di sini.
  TDD: RED dikonfirmasi (`test/yield_receiver_builtin_array_hash_string_more_shared.rb`
  gagal compile semua 16 cara sebelum fix, termasuk lewat endless-method form yang
  justru menjawab dengan diagnostik `unsupported` bernama untuk `clear` -- gotcha
  kecil: bentuk `def f = expr` (inlined per call site) vs `def f; ...; end` (shared
  body) menampakkan gejala BERBEDA untuk gap yang SAMA, keduanya digerbangi fungsi
  `yield_site_listed` yang sama). GREEN setelah fix, cocok CRuby persis (memakai
  `+"abc"` bukan literal telanjang untuk site String yang di-clear/concat, supaya
  tidak ketimpa gejala K-032 di test ini). Sapuan 258-probe sebelum/sesudah:
  **50->34 CC_FAIL, 55->57 MISMATCH (persis +2: clear/concat pindah ke sini, bukan
  regresi baru), 153->167 OK** -- 14 nama pindah bersih ke OK, nol regresi di 242
  probe lainnya (diverifikasi dengan `join` antara dua hasil sapuan). 82 test
  `yield_receiver_*`/`respond_to*` lama tetap cocok.
- Repro Kilau (`repro/k034_yield_receiver_even_more_builtins_still_bad.rb`) masih
  berlaku sebagai dokumentasi; belum diupdate untuk mencatat hasil fix -- update
  setelah compiler Kilau dinaikkan.
- **2026-10-30**: sharded gate hijau penuh (17/17 job, run
  https://github.com/yosefbennywidyo/spinel/actions/runs/40986049485, setiap
  shard `test` 1153 pass/0 fail/0 error). Fork PR #42 ditutup, **dibuka ke
  upstream sebagai matz/spinel#10571** (termasuk fix CodeRabbit untuk
  `flatten(1)` pada receiver nested array). **MERGED 2026-10-30T02:29:01Z.**
- **Diverifikasi end-to-end 2026-10-30** (dengan binary lokal `spinel`
  `8ffa1ab4a`, berisi #10571 + #10579 -- `sudo make install` masih belum
  dijalankan user, compiler terpasang masih `8ad86746d`):
  `repro/k034_yield_receiver_even_more_builtins_still_bad.rb` diperbaiki
  dulu (site `clear`-nya pakai `+"abc"`, bukan literal polos -- literal
  polos kena gejala K-032 duluan sebelum 15 baris sisanya pernah jalan,
  bukan yang mau diuji repro ini). Setelah itu: output cocok CRuby persis
  di semua 16 baris. kilau commit `c663a61`.
- **Compiler terpasang dinaikkan 2026-10-30**: `sudo make install` dijalankan
  user, `/usr/local/bin/spinel` sekarang `2026.10.25+1266 (8ffa1ab4a)`.
  Repro dijalankan ulang terhadap binary terpasang ini (bukan cuma build
  lokal): cocok CRuby persis di semua 16 baris. **K-034 tuntas sepenuhnya,
  tidak ada langkah tersisa.**
- **Tambahan 2026-10-30** (bug terpisah, ditemukan verifikasi catatan CodeRabbit
  di atas): catatan CodeRabbit soal `flatten(1)`/nested array ternyata false
  positive (branch barunya tidak reachable lewat forward inference yield), tapi
  investigasinya menemukan bug lain yang nyata dan pre-existing (bukan dari
  #10571): `yield.flatten` TANPA argumen, dicampur lintas dua site berbeda jenis
  (poly array vs typed array biasa), gagal compile C mentah
  (`incompatible pointer types ... sp_PolyArray * from sp_IntArray *`).
  Mekanisme sama keluarga ini tapi arm codegen beda (`emit_op_array_flatten`'s
  `argc == 0` branch, bukan tabel `ty_recv_builtin_result`). Diperbaiki +
  diperketat (review CodeRabbit menemukan nil-receiver dan frozen-flag ikut
  salah di fix pertama), **MERGED upstream sebagai matz/spinel#10579**
  (2026-10-30T05:02:32Z, `8ffa1ab4a`). Belum diberi nomor K- sendiri -- bukan
  dari sapuan `tools/yield-sweep/sweep.sh`, ditemukan manual; pertimbangkan
  K-036 kalau sapuan berikutnya menemukan pola serupa di nama lain.

## K-035: `*`(n), `+@`, `prepend` (0-arg) dan `slice!(1,2)` pada `yield` -- SEMUA 4 DIPERBAIKI
- Lapisan: compiler, EMPAT gap berbeda di bawah satu keluarga (K-024/K-029/
  K-030/K-033/K-034):
  1. `yield_operator_site_type` (`src/codegen_util.c`) -- fungsi yang
     me-recover jawaban tiap site operator aritmatika untuk di-box ke slot
     poly bersama -- tidak punya cabang Array sama sekali untuk `*`.
  2. `yield_site_listed`/row `builtin_ops.c` (`src/types.c`) -- `+@` tidak
     pernah digating sama sekali (beda dari `-@` yang sudah), dan row
     String-nya juga masih placeholder `TY_UNKNOWN`.
  3. Row `builtin_ops.c` untuk `prepend` (0-arg) masih placeholder
     `TY_UNKNOWN` -- butuh arm baru (bukan cuma gating), mirip pola
     `insert`'s "tanpa nilai: diri sendiri" di K-033.
  4. `str_fresh_value` (`src/codegen_call_string.c`) -- fungsi yang
     menentukan apakah receiver String "aman dimutasi tanpa ditulis-balik"
     untuk emitter `slice!(start,len)` -- tidak pernah "menembus" sebuah
     `yield` untuk melihat ekspresi blok yang sebenarnya di site itu.
- Ditemukan: 2026-10-30, triase ulang sisa 34 CC_FAIL dari sapuan K-034
  secara teliti (baca `.cc.log` tiap probe, bukan cuma pola nama).
  `*`(2)/`+@` awalnya disangka masuk kategori "struktur beda, scalar vs
  array" yang lebih berat (seperti gap `minmax` K-033) -- setelah ditrace
  sampai titik pastinya, keduanya TERNYATA gap biasa di keluarga ini juga,
  bukan sesuatu yang perlu didesain ulang. `<<`(2) yang tadinya disangka
  masuk kategori sama ternyata BUKAN bug sama sekali -- sudah dijawab
  diagnostik bernama yang benar (sama seperti `push`/`append`).
- **Fix 1 (`*`(n))**: tambah cabang Array di `yield_operator_site_type` --
  `at == TY_STRING` menjawab `TY_STRING` (join), `at == TY_INT/TY_FLOAT`
  menjawab `rt` (kind receiver sendiri, mengulang array), persis aturan
  `analyze_infer.c`'s arm untuk panggilan langsung.
- **Fix 2 (`+@`)**: `yield_site_listed`'s baris `-@` diperluas menerima
  `+@` juga; row `TY_STRING, "+@"` diubah dari `TY_UNKNOWN` ke `TY_STRING`
  (row `direct call`-nya sendiri sudah benar lewat flag `BOPF_SELF_CLASS`,
  field `result`-nya saja yang tak pernah dipakai sampai sekarang).
- **Fix 3 (`prepend`)**: row baru `{ BOP_ANY_ARRAY, "prepend", 0, 0, ...,
  BOPR_SELF, BOPE_TEMPLATE, "..." }` (self, atau `FrozenError`), identik
  pola `insert`'s row argc-0 K-033; ditambahkan ke `bop_result_fallback_allowed`.
- **Fix 4 (`slice!(1,2)`)**: setelah menambah `slice!` ke
  `bop_result_fallback_allowed` (jawaban tipe benar, compile sukses), site
  String ternyata masih crash RUNTIME (`NoMethodError`) -- ditrace dengan
  debug fprintf ber-gerbang `getenv` (bukan nebak) sampai ke
  `emit_op_string_slice`'s guard `str_fresh_value`: fungsi ini memeriksa
  BENTUK AST receiver (interpolasi, `+"..."`, variable) tapi tidak pernah
  memeriksa `NK_YieldNode` sama sekali -- padahal untuk site yang di-inline
  per-call-site, `yield` SECARA HARFIAH disubstitusi dengan ekspresi blok
  di site itu, jadi "fresh"-nya `yield` DI SITE INI sama dengan "fresh"-nya
  ekspresi blok itu sendiri. Fix: `str_fresh_value` sekarang menembus
  `yield` (pola lookup identik `sp_yield_site_type`'s sendiri -- tail
  blok `g_block_id`, diteruskan lewat level `wrap { yield }` manapun) dan
  bertanya pertanyaan yang SAMA soal ekspresi yang ditemukan.
- Repro: **test/yield_receiver_builtin_star_plusat_prepend_slice_bang.rb**
  (spinel) -- 4 nama, CRuby jalan bersih, spinel sekarang cocok persis.
- TDD + regresi: `infer-test`/`reject-test` lolos; sapuan penuh
  `yield_receiver_*`/`respond_to*`/`string_*` (569 file) cocok tanpa
  perubahan hasil, nol regresi.
- **Status 2026-10-30: SEMUA 4 DIPERBAIKI dan MERGED upstream.** Fork PR
  #44: CI clang sempat 1h15m (cache sccache dingin, dikonfirmasi BUKAN
  hang lewat sapuan lokal 9.390 file dengan timeout), GuardRails hijau,
  CodeRabbit rate-limited. Sharded gate 17/17 hijau (run `41004652314`,
  27m53s). **Dibuka ke upstream sebagai matz/spinel#10580, MERGED
  2026-10-30T05:28:28Z** (merge commit `4a8b2e89b`). Fork PR #44 ditutup.
- **Diverifikasi end-to-end 2026-10-30**: compiler Kilau dinaikkan ke
  `d0625b2a7` (`sudo make install`, berisi merge commit di atas).
  `test/yield_receiver_builtin_star_plusat_prepend_slice_bang.rb` (spinel)
  dijalankan terhadap binary terpasang: cocok persis. **K-035 tuntas
  sepenuhnya, tidak ada langkah tersisa.**

## K-036: sapuan `yield-sweep` pasca-bump 2026-11-04 -- `push`/`append`/`unshift`/`rotate!` (0-arg) DIPERBAIKI, sisanya triase/K-037 lihat di bawah

- Lapisan: diduga compiler, mekanisme yang sama dengan K-029/K-030/K-033/K-034/
  K-035 (`ty_recv_builtin_result`/`yield_builtin_method_site_type`) -- belum
  dikonfirmasi per nama di sesi ini.
- Ditemukan: 2026-11-04, `SPINEL=/usr/local/bin/spinel tools/yield-sweep/sweep.sh`
  dijalankan terhadap compiler terpasang `2026.10.25+2306 (60ab41731)` (bump
  terbaru, lihat header file ini) sebagai bagian dari sapuan rutin
  pasca-bump. 218 nama kandidat, 258 probe: **171 OK, 56 MISMATCH, 31
  CC_FAIL, 0 RUBY_ERR**.
- **PENTING -- belum ditriase tangan seperti K-034 (yang membedah byte demi
  byte mana noise vs bug nyata).** Membandingkan daftar nama mentah terhadap
  kategori "BUKAN bug" yang sudah didokumentasikan K-034 di atas, SEBAGIAN
  BESAR nama di MISMATCH/CC_FAIL kali ini kemungkinan noise yang sama:
  - Enumerator-tanpa-blok (`inspect` beda, bukan bug nyata): `chain`, `chunk`,
    `collect_concat`, `cycle`, `detect`, `drop_while`, `each_cons`,
    `each_entry`, `each_slice`, `each_with_object`, `filter_map`, `find`,
    `find_all`, `find_index`, `flat_map`, `group_by`, `max_by`, `min_by`,
    `minmax_by`, `partition`, `permutation`, `rfind`, `slice_after`,
    `slice_before`
  - Refleksi (di luar scope AOT-typed receiver): `private_methods`,
    `protected_methods`, `public_methods`, `singleton_methods`,
    `singleton_class`
  - ~~Artefak lingkungan (butuh `require "set"`): `to_set`, `to_proc`~~ **SALAH untuk
    `to_set`, dikoreksi 2026-11-09: bug nyata, lihat K-038.** `to_proc` memang celah
    kecil terpisah (`Symbol#to_proc` tanpa `&` -> NoMethodError).
  - Gejala K-032 (frozen-literal by design, bukan gap tabel baru):
    `frozen?`, `reverse!`, `slice!(2)`
  - Butuh blok, dipanggil tanpa blok (celah terpisah, bukan keluarga ini):
    `collect!`, `map!`, `select!`, `filter!`, `reject!`, `keep_if`,
    `delete_if`, `sort_by!`, `bsearch_index`
  - Pada receiver Symbol (sudah diketahui): `end_with?`, `start_with?`
  - `lazy` (ditolak by design, sudah terdokumentasi)
  - **Belum punya kategori "bukan bug" dari sesi K-034 manapun** -- kandidat
    paling layak dilihat duluan sesi berikutnya: `<<` (2-arg), `append`
    (0/1/2-arg), `fill` (1/2-arg), `find_index` (2-arg), `insert` (1/2-arg),
    `push` (0/1/2-arg), `rotate!` (0/2-arg), `unshift` (0/1/2-arg), `clear`,
    `concat` (K-034 sudah menandai `clear` dan `concat` sebagai bug NYATA,
    jadi dua ini kemungkinan besar regresi atau belum pernah benar-benar
    diperbaiki -- cek dulu sebelum asumsi), dan **`prepend`** (muncul lagi di
    MISMATCH padahal K-035 mengklaim `prepend` 0-arg SUDAH diperbaiki dan
    diverifikasi -- ini pantas dicek paling dulu, kemungkinan regresi atau
    kombinasi site yang belum tercakup fix K-035).
- Hasil mentah (classify.sh report lengkap, daftar MATCH/DIFF per nama) ada
  di memory Claude -- cari sesi 2026-11-04 di `project_spinel_next_steps` /
  cari percakapan yang menjalankan subagent sapuan ini. Direktori probe
  (`/tmp/kilau_yield_sweep_run`, 258 file × 4 artefak) TIDAK disimpan permanen
  (di `/tmp`, bisa hilang) -- jalankan ulang `tools/yield-sweep/sweep.sh`
  untuk reproduksi.
- **Triase 2026-11-04, sesi lanjutan.** Membuka probe file mentah satu per
  satu (bukan cuma cocok nama) untuk tiga nama paling mencurigakan di atas:
  - `prepend` (0-arg, bare) dan `clear`/`concat` (0-arg): **BUKAN regresi**.
    Ketiganya gagal karena probe-nya menyertakan site `"abc"` (String
    literal), yang kena K-032 (`FrozenError` palsu pada String literal) --
    site Array/Hash di baliknya tidak pernah tereksekusi. Fix K-035's
    `prepend` dan K-034's `clear`/`concat` masih valid, tidak regresi.
  - `append`, `push`, `unshift`, `rotate!` (0-arg) dan `rotate!(n)`: bug
    NYATA, pola persis K-029/K-030/K-033/K-034 -- `incompatible pointer
    types assigning to 'sp_IntArray *' from 'sp_StrArray *'` (C compile
    error mentah, bukan diagnostik bernama). `rotate!`'s row di
    `src/builtin_ops.c` sudah `BOPR_SELF` di semua argc; `push`/`append`/
    `unshift` butuh arm tulisan-tangan baru (lihat di bawah, bukan ubah row
    tabel bersama -- mengubah row itu langsung ke `BOPR_SELF` meregresi
    `test/array_push_lift_splat.rb`, panggilan langsung non-yield yang
    tidak berkaitan). **DIPERBAIKI dan MERGED upstream** sebagai
    **matz/spinel#10974** (2026-11-04 13:31Z, merge commit `b0380778877`;
    Matz: "Merged in cycle 461", tes baru cocok CRuby 4.0.9 juga di
    `--int-overflow=promote`), digabung dengan fix `find_index(2)` (K-037 di
    bawah). Riwayat fork: PR #48 ditutup dan dibuka ulang sebagai #50, lalu
    #50 ditutup sebagai duplikat setelah #10974 merged. Gate sharded gabungan
    (run 41809906662, commit dcd981372) success 17/17 pada waktu itu; gate
    21 job yang sekarang (coverage, 8 slice korpus dengan `--plan-check`,
    plan-check, 7 grup rubyspec, props, bench, optcarrot, rubyboy) success
    21/21 pada master `47d6bc11d` yang sudah memuat #10974 (run
    41882237014). Test baru
    `test/yield_receiver_push_append_unshift_rotate_bang_site_kinds.rb`
    (spinel), RED->GREEN dikonfirmasi, 112 test korpus terkait diverifikasi
    tanpa regresi. Detail penuh: memory Claude
    `project_spinel_pr_yield_push_append_unshift_rotate_bang` (dibuat sesi
    ini).
  - `insert(1,2)`, `prepend(2)`/`prepend(1,2)`, `fill(1,2)`/`fill(2)`,
    `<<(2)`, `push(2)`/`push(1,2)`, `append(2)`/`append(1,2)`,
    `unshift(2)`/`unshift(1,2)`: **bug BERBEDA, root cause lebih dalam,
    dipisah jadi K-037 di bawah** -- bukan C compile error, tapi diagnostik
    refusal resmi spinel sendiri.
  - `find_index(2)`: **bug KETIGA, independen**, dipisah jadi K-037 juga
    (penjelasan dan fix di bawah). **DIPERBAIKI**, MERGED upstream #10974.
- **Sisa nama lain** (Enumerator-tanpa-blok, refleksi, artefak lingkungan,
  gejala K-032, butuh-blok, Symbol, `lazy`) kemungkinan besar noise seperti
  sudah dicatat sebelumnya -- tidak ditriase ulang byte-per-byte sesi ini,
  masih berupa hipotesis dari pencocokan nama dengan kategori K-034.
- **Triase CC_FAIL sisa, 2026-11-09 ~21:50 WIB** (compiler `719eae492`, sapuan ulang
  258 probe: 177 OK / 56 MISMATCH / 25 CC_FAIL / 0 RUBY_ERR; probe dan log dibuka
  satu per satu, bukan cuma dicocokkan nama). 25 CC_FAIL, semuanya diagnostik
  resmi bernama, tak ada C compile error mentah dan tak ada nama baru:
  - 12 push-family berargumen: by design, lihat K-037.
  - 8 bang/enumerator-method tanpa blok (`map!`, `collect!`, `select!`, `filter!`,
    `reject!`, `keep_if`, `delete_if`, `sort_by!`, `bsearch_index`): CRuby
    mengembalikan `Enumerator` (`#<Enumerator: [3, 1, 2]:bsearch_index>`);
    spinel tak memodelkan Enumerator tanpa blok dan menolak dengan `unsupported
    Array#<nama> ... a call no route of the compiler took`. Bukan celah tabel,
    dan kode nyata selalu memberi blok. Tak ada tindakan.
  - `lazy` dan `singleton_class`: by design (rantai Lazy di ivar/konstanta;
    `singleton_class` tak didukung AOT), pesan penolakannya sendiri menjelaskan.
  - `Symbol#end_with?`/`start_with?` TANPA argumen: satu-satunya celah kecil yang
    nyata. Hanya gagal bila site yield bercampur String dan Symbol (`w { "ab" };
    w { :ab }` dengan `yield.end_with?`). Dengan argumen (`end_with?("b")`),
    langsung pada Symbol, atau hanya site Symbol, semuanya kompilasi dan cocok
    CRuby. Pemanggilan tanpa argumen tak berguna (selalu `false`), jadi prioritas
    sangat rendah; tidak diperbaiki.
  - 56 MISMATCH tidak dibuka ulang byte demi byte; tetap hipotesis noise K-034
    (Enumerator `inspect`, refleksi, K-032).
- **Triase 56 MISMATCH, 2026-11-09 ~22:10-22:40 WIB, per site** (tiap `w { ... }` dijadikan
  program sendiri: 198 site; 34 OK, 164 DIFF; lalu 65 Enumerator dikonsumsi lewat
  `take(3)`). Versi pertama triase ini hanya membandingkan baris awal output dan
  melewatkan site setelah crash pertama; sebagian klaimnya terbukti keliru dan
  dikoreksi di sini. 164 DIFF:
  - 71 Enumerator vs Enumerator: beda `inspect` saja (`:each` vs `:find`/`:group_by`,
    `[[:a, 1]]` vs `{a: 1}`, Generator). **Perilaku identik**: 62 dari 65 dikonsumsi
    lewat `take(3)` cocok CRuby; 3 sisanya `find(2)`/`detect(2)`/`rfind(2)` di mana
    CRuby malah error (`ifnone` bukan callable) dan spinel lebih longgar.
  - 56 refleksi di luar scope AOT (`private_methods`, `protected_methods`,
    `public_methods`, `singleton_methods`; NoMethodError di semua site).
  - 25 Enumerator berargumen: `chain(n)`, `chunk`, `each_entry(n)`, `find`/`detect`
    (2 arg), `rfind(1,2)`, `permutation(1,2)` -> NoMethodError (CRuby: Enumerator).
    Tak berguna dalam praktik.
  - 7 K-032 (literal `"abc"` beku): `clear`, `concat`, `prepend`, `reverse!`,
    `slice!`, `frozen?`.
  - 3 K-038 (`yield.to_set`, gagal di SETIAP site, termasuk Array saja) dan 2
    `to_proc` yang hanya beda alamat/inspect Proc.
  - **Dikoreksi**: `rfind` tanpa blok -> `nil`, dan `Symbol#to_proc` ->
    NoMethodError, TIDAK terjadi per site; keduanya hanya di program campuran
    (site Array Integer + Array String; site Symbol + Hash). Satu pola dengan
    `Symbol#end_with?` tanpa argumen di atas: poly receiver kekurangan arm.
  - 34 site OK: probe-nya MISMATCH hanya karena crash site lain atau program campuran.
  - **Bug nyata: K-038 (`yield.to_set`) dan K-039 (`Array#rfind` pada poly array).**
- **Sapuan ulang 2026-11-12 ~22:25 WIB** (compiler terpasang `d1878a068`, 258 probe):
  **178 OK / 66 MISMATCH / 14 CC_FAIL / 0 RUBY_ERR** (sebelumnya 177 / 56 / 25).
  - 14 CC_FAIL = 12 push-family berargumen (K-037, by design) + `lazy` +
    `singleton_class`; ke-14 log-nya penolakan bernama, bukan C error.
  - 11 probe pindah dari CC_FAIL ke MISMATCH: `map!`, `collect!`, `select!`, `filter!`,
    `reject!`, `keep_if`, `delete_if`, `sort_by!`, `bsearch_index` tanpa blok, dan
    `Symbol#end_with?`/`start_with?` tanpa argumen. Dulu ditolak saat compile; sekarang
    lolos compile dan gagal saat jalan dengan `spinel: Array#<nama> is not supported
    (NotImplementedError)`. Perubahan upstream, bukan dari PR kita: kesalahan pindah
    dari waktu build ke waktu jalan.
  - 1 probe pindah MISMATCH ke OK: `to_set` (K-038).
  - 66 MISMATCH dikelompokkan dari pola keluaran spinel, TIDAK dibedah per site seperti
    2026-11-09: 26 beda `inspect` Enumerator, 22 `NotImplementedError` (11 di atas +
    refleksi + bentuk Enumerator berargumen), 10 NoMethodError (`chain`, `chunk`,
    `each_entry`, `slice_after`/`slice_before`, `rfind(2)`, `Symbol#to_proc`), 6
    FrozenError + `frozen?` (K-032), `public_methods` (kini menjawab, isi dan urutan
    beda). Semua nama sudah ada di triase 2026-11-09; tidak ada nama baru.
  - `rfind` tanpa blok pada site campuran kini menjawab Enumerator (dulu `nil`);
    `inspect`-nya `[2, 1, 3]:each`, CRuby `[3, 1, 2]:rfind`.
  - Kesimpulan: tidak ada bug baru dari sapuan ini.
- **Status: SEBAGIAN diperbaiki** (klaster `push`/`append`/`unshift`/
  `rotate!` dan `find_index(2)` MERGED sebagai matz/spinel#10974; argumen
  push-family di K-037 ditutup sebagai by design), sisanya masih hipotesis noise yang belum diverifikasi ulang.

## K-037: `push`/`append`/`unshift`/`insert`/`prepend`/`fill`/`<<` BERARGUMEN pada receiver `yield` -- ditolak diagnostik resmi (BY DESIGN, DITUTUP 2026-11-09); `find_index(2)` DIPERBAIKI

- Lapisan: compiler, tapi BUKAN mekanisme sama dengan K-036/K-029-035.
  K-036 adalah soal tabel jawaban-tipe (`yield_site_listed`/
  `bop_result_fallback_allowed` di `src/types.c`) untuk RECEIVER. K-037 ini
  soal **inferensi elemen-array whole-program**: Array literal seperti
  `["b", "a"]` diinferensikan sebagai `StrArray` (representasi C homogen,
  elemen `const char *`), tapi kalau nanti di-push sebuah Integer
  (`.push(2)`), CRuby membiarkannya (Array CRuby heterogen) sementara
  Spinel menolak di compile time karena `StrArray`-nya tidak bisa menyimpan
  Integer di slot `const char *` miliknya.
- Root cause tepat: `emit_op_array_push`/`emit_coerce` di
  `src/codegen_call_array.c` (fungsi generik "typed array push", sekitar
  baris 2446-2482) memanggil `emit_coerce(c, argv[a], elem, CO_HOLD, "an
  Array push", b)` begitu argumen yang didorong bukan Array/Hash/object dan
  bukan nilai boxed/unresolved -- untuk Integer ke slot `const char*`
  (StrArray), tidak ada conversion, jadi `unsupported_feature` dipanggil
  dengan pesan persis yang kita lihat ("an Array push given a Integer,
  which no conversion keeps in its const char * slot"). Ini BUKAN bug di
  jalur "yield per-site" K-036 pakai (receiver-nya sudah benar typed per
  site setelah fix K-036) -- ini murni Array literal `["b","a"]` yang
  seharusnya SEJAK AWAL diinferensikan sebagai `PolyArray` (bukan
  `StrArray`), karena somewhere di program itu ada push Integer ke
  dalamnya. Confirmed: kalau receiver-nya memang `TY_POLY_ARRAY` (bukan
  StrArray konkret), `emit_op_array_push`'s cabang poly (baris 1258-1273)
  sudah benar: `emit_boxed(argv[0])`, tidak ada masalah.
- **Kenapa ini jauh lebih besar dari K-036**: memperbaikinya butuh
  mengubah/melebarkan keputusan tipe elemen Array LITERAL di analisis
  whole-program (kapan sebuah Array literal harus dianggap Poly karena
  nanti di-push nilai kelas lain), bukan sekadar menambah nama ke satu
  tabel baris tunggal. Berisiko tinggi (bisa melebar ke SEMUA Array
  literal di program, bukan cuma yang lewat `yield`) dan belum ada test
  RED/GREEN yang mengisolasi scope-nya.
- `find_index(2)` (**DIPERBAIKI, MERGED upstream #10974**). Gejala: `yield.find_index(2)` dengan
  site Array (`[3, 1, 2]`) dan site Hash (`{a: 1}`) gagal dikompilasi:
  `passing 'sp_int' ... to parameter of incompatible type 'sp_oint'` pada
  pembungkus `sp_box_oint(...)` site Hash. Hanya terjadi ketika site Hash
  ikut ada (site Array sendiri, dan `index(2)`, aman).
  - Root cause (diperbaiki dari catatan awal yang keliru: bukan jalur generic
    Enumerable/desugar): emitter index/find_index untuk poly array di
    `src/codegen_call_array.c` (`emit_op_array_index_v`, sekitar baris 2101)
    memakai `oint_open`, yang memutuskan lewat `node_is_oint`. Untuk node
    ini hasilnya false, sehingga nilai dibungkus `sp_oint_arg(...)` menjadi
    `sp_int`. Padahal node itu `RK_BOXED` (repr kind 7), dan konsumen
    per-site membungkusnya dengan `sp_box_oint` (`oint_box`) yang mengharapkan
    `sp_oint` mentah. Dua pengambil keputusan tidak sepakat.
  - Fix: untuk node `RK_BOXED`, `sp_oint` dibiarkan mentah; node lain tetap
    lewat `oint_open` lama. Test: `test/yield_receiver_find_index_hash_site.rb`
    (+ `.expected` dari CRuby), termasuk site Hash yang mengembalikan Integer
    (`u { {"a" => 1} }` -> `0`). Verifikasi: repro `tools/yield-sweep`
    p0098 cocok CRuby; `.nil?` pada hasil yang sama juga cocok.
  - Repro minimal: `def w; v = yield.find_index(2); p v; end; w { [3,1,2] }; w { {a: 1} }`.
- **Re-verifikasi 2026-11-09 (spinel master `719eae492`, build lokal tanpa install):**
  sapuan penuh 258 probe -> **177 OK, 56 MISMATCH, 25 CC_FAIL, 0 RUBY_ERR**
  (K-036: 171/56/31), jadi 6 probe CC_FAIL pulih. 25 CC_FAIL sisa seluruhnya
  kategori yang sudah dicatat: 12 push-family berargumen (`<<`, `append`,
  `fill`, `insert`, `prepend`, `push`, `unshift`), 9 bang-method tanpa blok,
  `end_with?`/`start_with?` (Symbol), `lazy`, `singleton_class`. Tidak ada
  nama baru.
- **Push-family berargumen = BY DESIGN, bukan bug.** `docs/limitations.md`
  "A typed array holds one kind of element": Array yang semua elemen
  terlihatnya String dikompilasi sebagai `StrArray`; push nilai kelas lain
  yang terlihat saat compile ditolak dengan diagnostik bernama (dan di
  run-time jadi `TypeError`), bukan dikoersi. Pengecualiannya hanya store
  yang compiler lihat dua sisinya (`a << "x"` pada `Array.new(0, 0)`).
  Program `w { [3,1] }; w { ["b"] }` dengan `v.push(2)` di dalam `w`
  menghasilkan TypeError di run-time, CRuby tidak. Jangan investasi di
  widening elemen-array global (risiko melebar ke semua Array literal);
  workaround di sisi kilau: Array heterogen eksplisit / hindari push
  lintas-kelas pada receiver `yield`.
- Argumen push-family (`push(2)`, `insert`, `<<`, dst): **DITUTUP 2026-11-09 sebagai
  by design**, tanpa perubahan kode. Perilakunya sesuai `docs/limitations.md` ("A
  typed array holds one kind of element"). Widening tipe elemen Array literal
  global sengaja tidak dikerjakan (risiko melebar ke semua Array literal, tanpa
  test RED/GREEN terisolasi). Workaround di sisi kilau tercatat di atas.

## K-038: `yield` sebagai ARGUMEN konstruktor yang `initialize`-nya memakai `block_given?`/`yield` -> LocalJumpError palsu atau nilai salah diam-diam

- Lapisan: compiler, codegen inliner konstruktor untuk method yang punya `yield`
  (`src/codegen_call.c`, sekitar baris 262-330 dan loop binding argumen sekitar
  baris 430-500, spinel `9e757e96a`).
- Ditemukan: 2026-11-09 ~22:10 WIB sebagai `yield.to_set` (triase MISMATCH K-036);
  akar dibedah ~23:00 WIB. Judul awal ("`yield.to_set` -> LocalJumpError") dan dugaan
  awal (rewrite `to_set` menyalin node `yield`) KELIRU.
- Ablasi (satu detail per percobaan, semua lain tetap):
  - `Set.new(yield)` gagal sama persis -> bukan rewrite `to_set`.
  - `Foo.new(yield)` dengan `initialize(e); @x = e; end` BENAR; kelas buatan sendiri
    yang `initialize`-nya `block_given?` GAGAL (`repro/k038_*`) -> bukan khusus
    Set; pemicunya `initialize` yang memakai `block_given?` atau `yield`.
  - Method biasa `f(yield)`, class method `Foo.make(yield)`, instance method
    `Foo.new.go(yield)` dan `x = yield; Foo.new(x)` semuanya BENAR -> hanya jalur
    inline konstruktor.
  - Konstruktor bersarang tanpa `yield` di argumen BENAR.
- Mekanisme (dari C yang dihasilkan, `spinel -S`): `Set.new(yield)` di-inline dari
  `packages/set/set.rb`; argumen diikat sebagai `lv__y4_enum = (..., sp_raise_cls(
  "LocalJumpError", ...))`. Di `codegen_call.c` inliner menyetel
  `g_block_id = fwd_block ? saved_block : block` (baris ~308) SEBELUM argumen
  di-lower; loop binding hanya memulihkan `g_self`/rename ke konteks pemanggil,
  bukan konteks blok. `YieldNode` dalam argumen lalu melihat `g_block_id < 0`
  (tanpa blok literal) -> raise (`codegen_expr.c:~6900`).
- **Varian diam-diam, lebih parah** (`repro/k038b_*`): bila panggilan `.new` membawa
  blok literal, `yield` di argumen malah ditautkan ke blok literal itu:
  `Foo.new(yield) { |x| x * 10 }.r` dengan `b { 5 }` -> spinel `0`, CRuby `50`;
  tanpa error apa pun. (Varian dengan `initialize` yang hanya `block_given?` plus
  blok ditolak dengan diagnostik bernama.)
- Dampak: `Set.new(yield)`, `yield.to_set`, `[yield].to_set`, dan konstruktor
  stdlib/paket lain berbentuk sama. Yang terjadi di praktik hanya bila `yield`
  ditulis langsung di argumen; mengikat ke variabel dulu adalah workaround.
- **Perbaikan, 2026-11-09 ~23:45 WIB (lokal, BELUM di-push, belum ada PR):** worktree
  `~/apps/me/gems/spinel-k038`, branch `yield-in-yielding-ctor-arg` dari `origin/master`
  `6490d1880`, commit `1f55ad25c`. Inliner konstruktor (`emit_ctor_yield_inline`)
  memakai snapshot `InlineBlockCtx` yang sudah dipakai inliner method biasa: konteks
  blok pemanggil dipulihkan selama argumen di-lower, konteks callee dikembalikan
  sebelum body. Default parameter tetap di konteks callee (`def initialize(a, b =
  yield(a))` tak berubah). `InlineBlockCtx` + save/restore pindah ke
  `codegen_internal.h`. Test: `test/yield_in_yielding_initialize_argument.rb`
  (+ `.expected` dari CRuby 4.0.6, `--enable-frozen-string-literal`).
  - Bukti: merah di master (`LocalJumpError` pada panggilan pertama), hijau dengan
    fix; hijau di mode raise dan promote lewat `make build/test-results/<n>.ok`, dan
    di bawah `SPINEL_GC_STRESS=1`. Dua varian lain dari probe ikut benar: `Bar.new(yield,
    k: 9) { }` (master diam-diam `[0, 9, 0]`, fix `[4, 9, 0]` = CRuby) dan
    `Foo.new(yield) { |x| x }` dengan `initialize` yang hanya `block_given?` (master
    `TypeError` palsu, fix `true`).
  - Tanpa efek samping: C hasil emisi (`-S --no-line-map`) 627/628 tes korpus yang
    punya `initialize` + `yield`/`block_given?` dan 74/74 benchmark IDENTIK dengan
    master; hanya test baru yang berbeda.
  - Lokal: `make reject-test` pass, `tools/refusals.sh` pass (820 records), `make
    infer-test` pass (pertama gagal pada pemeriksaan "seeded table", karena
    `spinel_rbs_extract` belum terbangun; setelah `make all` lulus, dan C kedua compiler
    identik untuk probe itu).
  - Gate fork, 2026-11-09 15:47-16:30Z (run 42648142423, branch
    `gate/yield-in-yielding-ctor-arg` = commit fix + commit workflow khusus fork, di atas
    master `6490d1880`): **22/22 job sukses**. Jumlahnya dibaca, bukan hanya warna:
    korpus 8 slice 10.539 tes 0 gagal 0 error; `bench` 74 pass; optcarrot checksum
    59662; rubyboy OK; pkg-ondemand 38 pass; rubyspec language 670+670, string 858,
    array 819, hash 297, range 210, matchdata 154, symbol 123, true/false 7+7 (tiap
    suite "all expected-PASS examples still pass"); plan-check 0 refuse-wrong, 0
    errors; scale-test mixin 2.43x (batas 2.55). Nama test baru tak tercetak di log
    slice (hanya ringkasan), jadi keikutsertaannya disimpulkan dari glob `test/*.rb`.
  - Branch di fork: `yield-in-yielding-ctor-arg` dan `gate/yield-in-yielding-ctor-arg`.
  - Gate kedua (run 42656773133, 16:38-17:19Z, basis `8739cf73c`): 22/22 hijau, korpus
    10.540 tes. Lalu rebase SEKALI ke master `c45adb7de` (keputusan user: tanpa gate
    ulang penuh; satu-satunya commit master yang menyentuh `codegen_call.c` ada di
    `emit_bivar_copy_wrap`, jauh dari inliner konstruktor). Di `c45adb7de`: merah di
    master, hijau dengan fix (raise, promote, GC stress), C 701/702 + optcarrot identik.
  - **PR upstream dibuka 2026-11-10: matz/spinel#11451** (branch fork
    `yield-in-yielding-ctor-arg`, commit `46d001886`). Menunggu review/merge; setelah
    merge: `git pull` + `make install` di spinel oleh user, lalu hapus workaround di kilau
    bila ada, dan simpan branch `gate/yield-in-yielding-ctor-arg` di fork.
- Repro: `repro/k038_yield_receiver_to_set_localjumperror.rb`,
  `repro/k038b_ctor_yield_arg_with_block_wrong_value.rb`.
- Status: **TUNTAS, MERGED upstream** sebagai matz/spinel#11451 (2026-11-09 17:54Z, merge `036c65df9`,
  "Merged into master in cycle 664 ... with its commit as written"; commit `46d001886` jadi leluhur
  master tanpa diubah). Kedua repro kilau (`k038_*`, `k038b_*`) cocok CRuby dengan compiler ber-fix.
  **Diverifikasi 2026-11-12 ~22:20 WIB dengan compiler terpasang `2026.10.25+4639 (d1878a068)`**: `k038_*` dan
  `k038b_*` kompilasi sukses dan keluarannya identik dengan CRuby 4.0.6.

## K-039: `Array#rfind` pada receiver poly array -> NoMethodError run-time / C compile error mentah

- Lapisan: compiler, `Array#rfind` (baru di Ruby 4.0) tak punya arm untuk `PolyArray`.
- Ditemukan: 2026-11-09 ~22:35 WIB, triase per site 56 MISMATCH K-036, compiler
  `2026.10.25+3775 (719eae492)`. Awalnya tampak sebagai "rfind tanpa blok -> nil";
  dengan blok (pemakaian nyata) gejalanya lebih parah.
- Gejala, dengan blok, receiver campuran (Array Integer di satu site, Array String
  di site lain):
  - lewat parameter biasa: kompilasi sukses, run-time `undefined method 'rfind' for
    an instance of Array (NoMethodError)` (CRuby `2`, `"a"`);
  - lewat receiver `yield`: C compile error mentah `initializing 'sp_oint' with an
    expression of incompatible type 'const char *'`.
  - Tanpa blok di program campuran: `nil` (CRuby: Enumerator).
- Tidak terjadi untuk receiver bertipe tunggal, dan `find` pada receiver campuran
  yang sama benar. Di spinel sudah ada `test/rfind_live_receiver.rb` (kasus bertipe).
- Repro: `repro/k039_poly_array_rfind_nomethoderror.rb`.
- Status awal (2026-11-09): belum diperbaiki, akar belum dibedah. Dampak praktis rendah (`rfind` baru
  di 4.0), tapi bentuk `yield.rfind { }` menghasilkan C error mentah, kategori terburuk.
- **Status 2026-11-12 (diperbarui setelah merge): DIPERBAIKI UPSTREAM** di matz/spinel#11670 (merge `8335ea4e2`,
  2026-11-12 03:30Z), branch `rfind-poly-receiver` (`4b30ab489`). Gate sharded di fork 22/22 hijau (run 43133500712).
  Satu commit itu menutup KEDUA bentuk; `930d73bb9` yang disebut di catatan sebelumnya hanyalah amend perantara.
  **Diverifikasi 2026-11-12 dengan compiler `d1878a068`**: repro (bentuk parameter), bentuk `yield`, dan kelas
  sendiri beserta Array keluaran identik dengan CRuby. Rantai tindak lanjut yang juga MERGED: #11675 (kelas
  program yang mendefinisikan `rfind` di samping Array), #11680 (regresi `rfind.each`), #11684 (`a&.rfind` dan
  subkelas Array), #11685 (jalan hidup saat blok mengubah array), #11686 (slot blok nilable pada loop find
  bertipe), #11688 + #11691 (`find(ifnone)` pada receiver poly, termasuk `false` dan fallback yang menjawab
  `nil?`). **Batas yang tersisa:** `rfind(ifnone)` pada receiver poly, dan `rfind` tanpa blok pada receiver poly
  (nil, CRuby: Enumerator).
  - **Akar (kedua bentuk masih terjadi di `494deaacb`), tiga lapis, semuanya perlu diperbaiki:**
    1. `desugar_enum_named_call` (`src/analyze.c`) menurunkan `rfind` hanya untuk receiver bertipe array dan
       keputusannya terpasang permanen. Receiver poly tak pernah diturunkan (NoMethodError). Untuk receiver
       `yield` keputusan jatuh saat tipenya masih array Integer milik blok pertama; tipe lalu melebar ke poly dan
       tersisa loop `find` bertipe Integer di sekitar blok berparameter poly (C error).
    2. Klon `find` generik (`builtins/enumerable.rb`) dibuat per SITE panggilan di pre-pass dari nama yang
       tertulis di sumber. Site yang tertulis `rfind` tak punya salinan, dan program yang hanya menulis `rfind`
       tak memuat file builtin itu (`sp_splice_builtins`, `src/spinel_parse.c`).
    3. Begitu salinan ada, `desugar_builtin_enum_calls` ikut mengalihkan `rfind` bertipe yang ber-flag (loop
       mundur di tempat) ke klon yang berjalan maju: hasilnya elemen pertama, bukan terakhir. Node ber-flag harus
       dilewati.
  - **Perbaikan:** receiver poly dan receiver `yield` memakai `reverse.find` lewat klon generik (hanya bila tak ada
    kelas program yang mendefinisikan `rfind`); site `rfind` diberi salinan `find` di pre-pass seperti `index`
    diberi `find_index`; `rfind` ikut memicu pemuatan `builtins/enumerable.rb`; node ber-flag dilewati. Array
    bertipe tetap memakai loop mundur di tempat. Tes: `test/rfind_poly_receiver.rb` (bentuk parameter dan `yield`).
  - **Batas yang sengaja tidak ditutup di #11670:** (a) kelas program yang mendefinisikan `rfind` sendiri dan ikut
    jadi receiver poly di samping Array masih NoMethodError untuk Array-nya (ditutup di follow-up bertumpuk,
    branch `rfind-own-class-poly`, lihat di bawah); (b) `rfind` tanpa blok pada receiver poly masih `nil`
    (CRuby: Enumerator); (c) `find(ifnone)`/`rfind(ifnone)` pada receiver poly tidak didukung (keterbatasan
    keluarga `find` yang sudah ada, temuan CodeRabbit di #11670).
  - **Setelah merge:** selesai 2026-11-12 (lihat verifikasi di atas).

## K-040: `scale-test: colliding constant work ... -8.10x` -- bukan bug; tes upstream itu kehilangan kepekaan

- **Status 2026-11-12 (diukur ulang di master `d1878a068`): celah diperbaiki upstream oleh pihak lain.** matz/spinel#11481
  (indeks pasangan konstanta `program_writes_const_in`), #11482 (`qualify` menjawab pertanyaan same-leaf dari tulisan yang
  diurut sekali) dan #11483 (hash bacaan `compute_reachable`), ketiganya MERGED 2026-11-10 02:15Z oleh FrancescoK, tepat
  saat investigasi ini berjalan; tak satu pun dari kita. Selisih colliding - distinct (`spinel-work -c`, unit kerja):
  N=400 -128 rb, N=800 -629 rb, N=1600 -844 rb (sebelumnya -2,04 M / -8,10 M / -31,4 M). Celah kuadratik hilang; tes
  `scale-test` kembali peka. Tak ada yang perlu diajukan. Entri di bawah adalah catatan sejarah.

- Lapisan: tes upstream (`Makefile` target `scale-test`, `test/scale/const_collisions.sh`),
  bukan compiler dan bukan kilau. Tidak diajukan ke upstream; menunggu keputusan user.
- Ditemukan: 2026-11-10 ~00:00-00:40 WIB, dari dua run gate fork (42648142423 dan
  42656773133) yang sama-sama mencetak `scale-test: colliding constant work at 2x the
  classes is -8.10x (-2043728, -8103369 units; limit 2.20)`. Pertanyaan awal: apakah fix
  K-038 ikut andil. **Tidak**: keempat program probe tidak mendefinisikan `initialize`
  (inliner konstruktor kembali sebelum berbuat apa pun), dan C hasil emisinya identik
  antara compiler dasar dan compiler dengan fix.
- Apa yang diukur: N kelas yang tiap-tiapnya menulis dan membaca konstanta `SIZE`
  (N = 400 dan 800), "colliding" (semua `SIZE`) dikurangi "distinct" (`SIZE_i`): ongkos
  tabrakan saja. Rumus: `a = cca - cda; b = ccb - cdb; r = b / max(a, 1_000_000)`;
  lulus bila `r <= 2.2`. Angka negatif lulus sendirinya.
- Angka mentah (`build/spinel-work`, spinel `c45adb7de`, unit kerja): colliding 106.394.310
  (400) dan 262.238.490 (800); distinct 108.438.038 dan 270.341.859; jadi `a = -2.043.728`,
  `b = -8.103.369`, `r = -8.10`. Cocok persis dengan log gate.
- **Negatif bukan hal baru:** komit yang menambah tes (`3f28a42c5`, 2026-11-05) sendiri
  mencatat "-0.15 M and -1.12 M units now". Lantai 1 juta unit memang ada untuk kasus
  ini. Yang berubah: dalam ~234 komit analisis berikutnya selisihnya melebar sekitar
  7x (-1,12 M -> -8,10 M di N = 800), karena program "distinct" makin mahal dibanding
  "colliding".
- **Akibatnya tes kehilangan kepekaan.** Bug yang dulu ditangkapnya menambah +2,78 M unit
  di N = 800 atas baseline waktu itu (komit yang sama: 0,84 M dan 2,78 M, 3,30x), yakni
  sekitar 3,9 M di atas keadaan terperbaiki (-1,12 M). Dengan b sekarang -8,10 M,
  menghidupkan kembali bug itu memberi b sekitar -4,2 M: **masih lulus** (ambang
  +2,2 M). Saat tes ditulis, bug yang sama memberi +2,78 M dan gagal. Ini aritmetika dari
  angka di pesan komit dengan asumsi ongkos bug tak bergantung pada ukuran baseline;
  BELUM diuji dengan menyuntikkan bug.
- Pengamatan tak terverifikasi: kedua keluarga program tumbuh ~2,47x tiap kelas digandakan
  (colliding 106,4 M -> 262,2 M; distinct 108,4 M -> 270,3 M), lebih dari 2,2x yang jadi
  batas tes lain. Selisihnya menghilangkan ini dari pandangan; tak ada tes lain yang
  tercatat memeriksa total.
- Kalau mau diajukan upstream (keputusan user): usul yang paling kecil adalah mengukur
  `ccb` terhadap `cca` sendiri (rasio kolom colliding saja, tanpa pengurangan) di samping
  selisihnya, atau menggeser baseline distinct. Cek dulu pesan komit `3f28a42c5` dan
  Refs #10787 supaya tidak menyalahi maksud aslinya.
- Cara mengulang pengukuran (tanpa `make scale-test` penuh): `make -j2 build/spinel-work`,
  lalu `sh test/scale/const_collisions.sh 800 colliding > cc.rb`, dan
  `build/spinel-work -c -o x.c cc.rb`; angka ada di baris `spinel-work: <unit>`.
- **Pengukuran lanjutan 2026-11-10 ~01:10 WIB (`spinel-work`, spinel `c45adb7de`, unit
  kerja, `-c`):** N = 100/200/400/800/1600, colliding 22,0 M / 47,1 M / 106,4 M / 262,2 M /
  722,3 M; distinct 22,2 M / 47,6 M / 108,4 M / 270,3 M / 753,7 M. Rasio tiap penggandaan
  naik terus (colliding 2,14 -> 2,26 -> 2,46 -> 2,75x). Cocok dengan `unit(N) = ~205 rb*N +
  ~154*N^2` (colliding) dan `~205 rb*N + ~164*N^2` (distinct): prediksi 106,5 M / 262,1 M /
  720,7 M lawan terukur 106,4 M / 262,2 M / 722,3 M. Jadi KEDUA program punya suku kuadrat
  sendiri (54% dari unit di N = 1600), bukan hanya selisihnya. `--emit-rbs` (tanpa emisi C)
  berperilaku sama (2,09 -> 2,58x), jadi suku kuadrat itu ada di analisis, bukan emisi.
- Selisih colliding - distinct juga kuadratik: -0,15 M / -0,51 M / -2,04 M / -8,10 M /
  -31,4 M, yaitu sekitar -12,7*N^2 (lantai 1 M unit tak menolong). Sinyal bug asli
  (+3,9 M di N = 800, sekitar +6,1*N^2) berpangkat sama, tetapi koefisiennya lebih kecil
  dari celah baseline (12,7). **Karena itu menaikkan N atau menurunkan batas tidak bisa
  memulihkan kepekaan**: selisihnya tak akan pernah positif.
- Opsi perbaikan (dari yang paling dianjurkan): (A) penghitung per-pass: baca `g_nt_work`
  sebelum/sesudah pass konstanta (`elab_const_keys` dan separuh konstanta `qualify`),
  cetak delta, dan bandingkan colliding saja di N = 400/800 sebagai rasio biasa (<= 2,2)
  seperti tes lain, tanpa baseline distinct; (B) kecilkan probe (buang kelas `In` dan baca
  `::SIZE` tingkat atas) supaya suku kuadrat bersama mengecil; (C) tolak "celah tak boleh
  menyusut": rapuh, celahnya sudah bergeser 7x dalam 4 hari; (D) uji-mutasi: hidupkan kembali
  bug-nya (balikkan `3f28a42c5` di scratch branch) dan pastikan tes merah, sebelum
  mempercayai angka apa pun. D juga menguji aritmetika di atas. Belum ada yang dikerjakan.
- **Uji-mutasi, 2026-11-10 ~03:00 WIB (worktree scratch `~/apps/me/gems/spinel-k040`, branch
  lokal `k040-mutation`, tidak di-push; master `73bd5d78f` + dua bagian bug lama dari
  `3f28a42c5` disuntikkan lewat `K040_MUT`: 1 = jalan pembacaan `qc_rewrite_reads`, 2 =
  perbandingan semua pasangan, 3 = keduanya).** Pembalikan murni komit itu tak bisa
  diterapkan (336 komit di belakang; fungsinya kini `qc_value_collisions`), jadi disuntik
  manual. Rumus tes yang sama, `r = b / max(a, 1 M)`:
  sehat a = -2.043.729, b = -8.103.369, r = -8,10x; mutasi 1 b = -3.882.448 (-3,88x);
  mutasi 2 b = -8.421.369 (-8,42x); mutasi 3 (bug lama utuh) a = -1.052.283, b = -4.200.448
  (-4,20x). **Keempatnya lulus: tes TIDAK mendeteksi bug yang ditulis untuknya.** Prediksi
  aritmetika (sekitar -4,2 M) terbukti. Bug lama menambah +1,07 M (N = 400) dan +4,22 M
  (N = 800) pada total, kuadratik (3,9x tiap penggandaan), selaras dengan komit asli.
- **Prototipe opsi (A), penghitung per-pass, TERBUKTI memisahkan keduanya.** Dua hook
  (14 baris, `repro/k040/01_scale_test_per_pass.patch`, bisa diterapkan ke master
  `73bd5d78f` dan ke `c45adb7de`) mencetak `spinel-work-qvc` (kerja di dalam
  `qc_value_collisions`) dan `spinel-work-eck` (di dalam `elab_const_keys`) di samping
  `spinel-work`. Hanya program colliding, rasio N = 800 / N = 400:
  `qvc` sehat 192.493 -> 384.893 = **2,00x**; bug lama (mutasi 1 dan 3) 1.262.938 ->
  4.605.814 = **3,65x**; ambang 2,2 memisahkan dengan margin di kedua sisi. `eck` 2,00x di
  semua kondisi. Tanpa baseline distinct dan tanpa lantai 1 M. Colliding sehat linear
  tepat: 2,00x di setiap penggandaan N = 100 .. 3200 (`qvc` = sekitar 481*N).
- Usul tes pengganti (belum ditulis ke Makefile, belum dijalankan lewat `make scale-test`):
  baca baris `spinel-work-qvc: <n>` di `sw`, hitung `qb / qa` untuk "400 colliding" dan
  "800 colliding" terhadap `CONST_COLLISIONS_LIMIT` 2,2, buang pengurangan distinct dan
  lantai 1 M. Perubahan Makefile sekitar 10 baris, ditambah 14 baris di `analyze.c` dan
  `main.c`.
- **Pengamatan sampingan (belum diselidiki akarnya):** pass yang sama pada program
  DISTINCT yang sehat kuadratik: `qvc` 50.889 / 141.722 / 443.395 / 1.526.758 / 5.613.435 /
  21.466.767 untuk N = 100 .. 3200 (rasio 2,78 -> 3,82x), sekitar `308*N + 2,0*N^2`. Mutasi 2
  menambahnya sedikit (perbandingan pasangan, +0,08 M di N = 800). Dugaan (BELUM diuji):
  tiap tulisan nonkolisi diperiksa terhadap semua tulisan kelas (`qc_leaf_elsewhere`).
  Kecil dalam angka mutlak (1,5 M dari 270 M di N = 800, sekitar 0,6%) dan program nyata
  jarang punya ribuan kelas dengan konstanta masing-masing, jadi prioritas rendah; tetapi
  ini keluarga program yang SAMA dengan baseline tes lama.
- Yang TIDAK dijelaskan: celah total -8,1 M di N = 800 hanya sekitar 1,1 M berasal dari
  `qvc` (colliding 0,38 M, distinct 1,53 M); sisa sekitar 7 M ada di pass lain yang lebih
  murah untuk program colliding. Belum diselidiki pass mana.
- Berikutnya (keputusan user): ajukan ke upstream sebagai issue berisi tabel mutasi di
  atas dan patch pengukuran (tes ini wilayah matz), atau biarkan sebagai catatan. Worktree
  `~/apps/me/gems/spinel-k040` menyimpan `build/spinel-work` dan mutasi; hapus bila tidak
  jadi (`git worktree remove --force ../spinel-k040`).
- **Tes pengganti DITULIS dan DIVERIFIKASI, 2026-11-10 ~03:40 WIB** (belum di-push, belum ada issue/PR
  upstream): `repro/k040/01_scale_test_per_pass.patch` (4 file, +44/-16: dua penghitung kerja di
  `analyze.c`/`main.c`, pemeriksaan `scale-test` di `Makefile` atas program colliding SAJA, satu catatan di
  `test/scale/const_collisions.sh`; pengurangan distinct dan lantai 1 M dibuang). Diverifikasi di pohon bersih
  dari master `cfc17dbe2`: `spinel-work` terbangun dan seluruh `make scale-test` lulus (rc 0, 324 dtk), dengan
  baris `colliding constant work in qc_value_collisions ... 2.00x (192493, 384893 units)` dan `colliding
  constant keying work ... 2.00x (90021, 180192 units)`. Dengan bug lama disuntikkan (`K040_MUT=3`, patch
  `03_mutation_harness.patch` di atas 01) tes GAGAL: `3.65x (1263738, 4607414 units; limit 2.20)`,
  `scale-test: FAIL (...)`, `make: *** Error 1` (tes lama lulus di keduanya). Alat lain:
  `02_work_by_pass.patch` (`SPINEL_WORK_PASSES=1` mencetak kerja per pass lewat hook `nt_set_pass`; jumlahnya
  sama persis dengan total `spinel-work`). Lihat `repro/k040/README.md`.
- **Akar celah -8,10 M di N = 800 (total, per pass).** `infer_write_types` -5,200 M (64%); `an_desugar_register`
  -1,131 M; `compute_reachable` -0,964 M; `an_storage` -0,338 M; kerja di luar pass berlabel -0,251 M; sisanya
  sekitar -0,22 M. Semua kuadratik di keluarga distinct (celah N = 400 -> 800 sekitar 4x). Dari ablasi bentuk
  program: tanpa pembacaan `Ci::SIZE_i` di level atas, `infer_write_types` identik dan linear di kedua keluarga;
  celah `an_desugar_register` ada bahkan tanpa pembacaan (varian `writes`: -0,62 M); `compute_reachable` dan
  `an_storage` baru muncul bersama pembacaan. **Terbukti** (penghitung di `program_writes_const_in`):
  `program_writes_const_in_tree` dipanggil 0 kali di colliding dan N kali di distinct, kerja 1.283.200 (N = 400)
  dan 5.126.400 (N = 800) = tepat `8,0·N^2`; itu 98,6% celah `infer_write_types` dan 63% celah total. Dugaan
  yang DIBANTAH penghitung: `comp_const_intern` (pencarian linear `lv_find`) identik di kedua keluarga (79.800
  dan 319.600 = `N^2/2`, karena setelah `qualify` konstanta yang bertabrakan pun bernama unik per kelas), jadi
  bukan sumber celah. Belum teridentifikasi: `an_desugar_register`, `compute_reachable`, `an_storage` (sampel
  stack menunjuk `elab_header_entity` 131 vs 35 sampel dan `comp_const_intern` 81 vs 42, tidak dibuktikan).
- Akar poin "kuadratik pada program distinct di pass tabrakan sendiri": lihat K-041 (a).

## K-041: kerja kompilasi kuadratik untuk banyak konstanta TANPA tabrakan (pengamatan, prioritas rendah)

- **Status 2026-11-12 (diukur ulang di master `d1878a068`): (a), (b) dan celah `compute_reachable` DIPERBAIKI UPSTREAM** lewat
  #11482, #11481 dan #11483 (lihat K-040; keduanya jalan dalam hitungan jam setelah catatan ini). Total kerja distinct:
  N=400 125,3 M, N=800 272,6 M, N=1600 630,6 M (rasio 2,17x lalu 2,31x per penggandaan; dulu 2,5x-2,75x), selisih ke
  colliding kini sub-1 M. **Tersisa:** (c) `comp_const_intern`/`lv_find` dan (d) pass superlinear pada 800 pernyataan
  `t +=` berurutan di level atas di KEDUA keluarga; total masih sedikit di atas linear. Belum diselidiki ulang per pass.
  Prioritas tetap rendah, bukan bug kebenaran, tidak diajukan.

- Lapisan: compiler (spinel `c45adb7de` .. `cfc17dbe2`). Ditemukan 2026-11-10 ~01:00-03:30 WIB saat menyelidiki K-040.
  Bukan bug kebenaran; hanya kerja yang tumbuh `O(R·C)` pada program dengan ribuan kelas, tiap kelas
  menulis/membaca konstanta bernama sendiri (keluarga "distinct" di `test/scale/const_collisions.sh`). Dalam
  angka mutlak kecil (<= 2% dari seluruh kerja di N = 800). Semua angka: unit kerja `spinel-work`.
- (a) **`qc_leaf_elsewhere` di `qc_value_collisions`** (`src/analyze.c`): untuk tiap tulisan konstanta
  `depth > 0` yang TIDAK bertabrakan, memindai semua definisi kelas (`cws`, `cwn` = 2N: `class Ci` dan
  `class Ci::In`) dengan `sp_streq`. Fase 4 (loop penyaring) = 20.632 / 81.265 / 322.538 / 1.285.101 /
  5.130.178 untuk N = 100 .. 1600 = `2,0·N^2`. **Terbukti ablasi:** dengan `qc_leaf_elsewhere` dilewati fase 4
  menjadi 10.178 di N = 1600 dan seluruh pass kembali linear (123 rb -> 247 rb -> 493 rb, 2,00x);
  `qc_is_class_write` tak berperan (hanya membandingkan bilangan bulat, tak terhitung). Di program colliding
  fase ini 0 karena `two[i]` benar dan sisa kondisi dilompati.
- (b) **`program_writes_const_in_tree`** (`src/analyze_util.c`, dipanggil lewat `class_may_have_const` dari
  `const_path_reaches_leaf_const` saat `infer_constant_path` membaca `Ck::NAME`): memindai semua definisi
  kelas (`NT_FOREACH_KIND`, `sp_streq` per definisi) untuk tiap pasangan (kelas, konstanta); memo
  (`g_pwc`) hanya menolong pasangan yang berulang, dan di sini semuanya unik: N panggilan x 8N unit = `8,0·N^2`
  (5,13 M di N = 800). Sampel stack (`sample`) menunjuk `class_may_have_const` 363 dari ~900 sampel teratas.
  **Terbukti penghitung** (0 panggilan di colliding karena `qualify` sudah mengganti nama konstanta yang
  bertabrakan sehingga pembacaannya tak lewat jalur ini).
- (c) `comp_const_intern` -> `lv_find`: pencarian linear atas tabel konstanta, `N^2/2` (319.600 di N = 800)
  di KEDUA keluarga. Variabel global sudah punya indeks hash (`gvar_ix`, komentarnya menyebut alasannya);
  konstanta belum. Kecil, dan bukan sumber celah K-040.
- (d) Tidak diselidiki: bentuk probe (800 pernyataan `t += ...` berurutan di level atas) membuat pass lain
  superlinear di KEDUA keluarga: `mark_nullable_int_locals` 3,49x per penggandaan (27,0 M di N = 800),
  `an_desugar_register` 3,53x (21,4 M), `resolve_parents` 3,90x (5,3 M), `elab_program` 3,30x (5,7 M);
  ini suku `~154·N^2` dalam model total K-040. Plus celah distinct di `an_desugar_register`,
  `compute_reachable`, `an_storage` (lihat K-040).
- Gagasan perbaikan (TIDAK dicoba; tiap satu harus dibuktikan C hasil emisi korpus identik): (a) urutkan `cws`
  menurut nama sekali (`qc_value_collisions` sudah mengurutkan tulisan menurut nama, tekniknya sama dengan
  `3f28a42c5`) lalu `bsearch`; (b) indeks definisi kelas menurut nama sekali per versi tree (cache `g_pwc` sudah
  mengikuti `nt->version`), sehingga satu pertanyaan hanya melihat definisi bernama itu; (c) indeks hash untuk
  `c->consts` seperti `gvar_ix`.
- Mengapa tidak ada tes di `scale-test` untuk (a)/(b): tes seperti itu GAGAL di master hari ini (celah
  `infer_write_types` 3,96x per penggandaan), jadi tidak bisa ditambahkan sebagai gerbang tanpa perbaikannya.
- Status: dicatat saja; belum diajukan ke upstream; bukan bagian PR mana pun.

## K-042: `respond_to?(:to_set)` pada Array/Hash konkret menjawab `false` bila program tidak memakai Set di tempat lain

- Lapisan: compiler, probe `respond_to?` statis untuk receiver konkret (keluarga K-026).
- Ditemukan: 2026-11-12 ~22:50 WIB, saat menjalankan ulang semua `repro/*.rb` pada compiler
  terpasang `2026.10.25+4639 (d1878a068)`: `repro/k026_*` tidak lagi identik dengan CRuby.
- Yang terjadi: `p [1, 2].respond_to?(:to_set)` dan bentuk Hash mencetak `false` (CRuby 4.0.6:
  `true`; Set adalah core di 4.0). Range menjawab `true`.
- Syarat, ditemukan lewat ablasi satu detail: program TIDAK me-`require "set"` dan tidak
  memakai Set di mana pun. Menambah salah satu dari `require "set"`, `Set.new([1])`, atau
  `[3].to_set` di baris lain membuat jawabannya `true`. Tes upstream
  `test/respond_to_static_to_set.rb` (dari #8821) memuat `require "set"`, jadi tidak
  menangkap bentuk ini.
- Tidak diketahui: apakah ini regresi sejak #8821 atau memang tidak pernah tertutup untuk
  program tanpa `require`; belum dibisect dan akar di compiler belum dibaca.
- Repro: `repro/k042_respond_to_to_set_without_set_use.rb` (CRuby `true true true`, spinel
  `false false true`).
- Klasifikasi: nilai salah diam-diam, dampak praktis sangat rendah (program yang bertanya
  `respond_to?(:to_set)` tanpa pernah memakai Set).
- **Akar (2026-11-13):** pemindai sumber `sp_set_hit` (`src/spinel_parse.c`), yang memutuskan splice implisit
  `require "set"`, hanya mengenali konstanta `Set` dan `.to_set`; simbol `:to_set` tidak dihitung, jadi paket Set
  tak dimuat. Dampaknya lebih luas: `send(:to_set)`, `public_send(:to_set)` dan `map(&:to_set)` juga gagal
  (NoMethodError run-time). Perbaikan: `:to_set` sebagai simbol ikut memicu splice. Branch spinel
  `respond-to-to-set-no-set` (`c7b15e0bc`), tes `test/to_set_named_by_symbol_only.rb`; gate fork run 43341670445.
  Gap terpisah yang ditemukan di jalan dan TIDAK ikut: `method(:to_set).call` (NameError) = K-043, dan
  `size` pada Set hasil `to_set` di dalam blok (NoMethodError, juga dengan `.to_set` tertulis) = K-044.
- **Status 2026-11-13: DIPERBAIKI UPSTREAM** di matz/spinel#11723 (merge `4d4a23cee`, 2026-11-13 03:37Z, commit
  `04c9ca973` apa adanya, gate fork 22/22 run 43347782606 pada `459ac4f11`). Diverifikasi dengan compiler terpasang
  `2026.10.25+4731 (01ef5b4b2)`: repro K-042 `true true true` = CRuby, dan `test/to_set_named_by_symbol_only.rb`
  identik dengan snapshot. K-043 dan K-044 tetap gagal seperti dicatat (tidak tersentuh).

## K-043: `method(:to_set)` sobre builtin -> NameError run-time (Array) / C compile error (Range)

- Lapisan: compiler, objek Method untuk `to_set` pada receiver builtin (bukan pemindai K-042: gejalanya tetap
  ada dengan `require "set"`).
- Ditemukan: 2026-11-13, saat memperbaiki K-042, compiler `d1878a068`.
- Gejala: `p [1, 1].method(:to_set).call.size` -> `undefined method 'to_set' for class 'Array' (NameError)`
  (CRuby 4.0.6: `1`). `p (1..3).method(:to_set).call.size` -> C compile error mentah `operand of type
  'sp_Range' where arithmetic or pointer type is required` (CRuby: `3`), kategori terburuk.
- Pengamatan sampingan (belum diselidiki, mungkin keluarga yang sama): `[1, 1].method(:map).call { |x| x + 1 }`
  mencetak `#<Enumerator: [1, 1]:map>` (CRuby `[2, 2]`), yaitu blok pada `Method#call` untuk builtin dibuang;
  `method(:to_a).call` benar.
- Repro: `repro/k043_method_object_to_set.rb` (bentuk Array; bentuk Range ada di gejala di atas).
- Klasifikasi: Array = gagal keras run-time; Range = C error mentah. Dampak praktis rendah (`method(:to_set)`
  jarang), tetapi C error mentah melanggar aturan "penolakan harus bernama" di CLAUDE.md spinel.
- **Akar sebagian (2026-11-13):** `emit_call_method_obj_arms` memakai `CallPlan` (`cplan_method_call`) yang menyatakan
  `to_set` "absent" untuk Array: `to_set` bukan baris builtin-op, melainkan lowering `LR_TO_SET` (`recv.to_set` ->
  `Set.new(recv.to_a)`, `src/analyze.c`), sehingga objek Method tak punya target untuk dipanggil. Memperbaikinya berarti
  mengajari objek Method memanggil metode hasil lowering, wilayah kerja Method yang besar dan berisiko; belum dicoba.
- **Akar sebenarnya (2026-11-14, mengoreksi "akar sebagian" di atas):** bukan soal lowering `LR_TO_SET`. Capture
  `recv.method(:sym)` pada receiver builtin dibuatkan wrapper `def __bam_N(__bam_r) = __bam_r.sym` hanya bila tabel
  fakta builtin menyatakan kelas receiver punya nama itu (`builtin_method_known`, `src/analyze.c`), dan tabel itu
  hanya memuat method MILIK kelasnya sendiri. Jadi SEMUA nama yang dimiliki Enumerable gagal di Array/Hash, bukan
  hanya `to_set`: `[1, 2].method(:inject)`, `method(:group_by)`, `{a: 1}.method(:map)` semuanya NameError. Milik
  Comparable dan Numeric sudah punya pengecualian (`builtin_comparable_owns`, `builtin_numeric_owns`); Enumerable belum.
  Ditemukan dengan membandingkan C hasil emit `method(:to_a)` (ada `sp___bam_N`) dengan `method(:to_set)` (langsung
  `sp_raise_cls("NameError")`), lalu probe `inject`/`group_by` yang gagal sama.
- **Perbaikan:** `builtin_enumerable_owns` + `builtin_enumerable_arity` (`src/builtin_names.c`, 47 nama dengan arity
  CRuby 4.0.9) masuk ke gerbang wrapper, owner (`Enumerable`) dan dua titik arity. Branch spinel `method-obj-to-set`
  (`168f569a7` di atas master `0a6027869`), tes `test/method_obj_enumerable_owned_builtin.rb` (merah tanpa perbaikan;
  hijau default, promote, GC stress), sweep per-situs 58/58 cocok CRuby, 253 tes Method lama PASS, C optcarrot + 74
  benchmark identik, gate fork run 43568870044 **23/23**. PR **matz/spinel#11809** dibuka 2026-11-14 15:56 WIB.
- **Batas yang tersisa (tertulis di PR):** 14 nama Enumerable dikeluarkan dari tabel dan tetap seperti di master
  (`chunk`, `grep`, `grep_v`, `tally`, `collect_concat`, `drop_while`, `minmax_by`, `take_while`, `each_with_object`,
  `lazy`; belum dicoba: `chunk_while`, `slice_when`, `cycle`, `sum`); receiver Range masih C error mentah untuk nama
  APA PUN (`(1..3).method(:size)`), gap tersendiri; blok pada `m.call { }` dibuang untuk semua Method builtin.
- **2026-11-14 16:29 WIB: #11809 MERGED** (merge `e9878ab03`, parent kedua `168f569a7`). Diverifikasi di master
  `b06753016` (build lokal): `method(:to_set).call.size` / `method(:inject).call(:+)` / `{a: 1}.method(:map).arity`
  mencetak `1 6 0` = CRuby. Temuan CodeRabbit di PR itu dicatat sebagai K-046.
- **Lanjutan, Range Integer (2026-11-14 ~19:30 WIB):** `(1..3).method(:size)` adalah C error untuk nama apa pun karena
  `sp_Range` (nilai) di-cast ke pointer slot self. Perbaikan di spinel branch `method-obj-range-receiver` (`6377223b1`,
  lokal): Range dibawa lewat holder satu-elemen seperti Float (`poly_self`), dan nama yang tidak ada menaikkan NameError
  CRuby. Tes `test/method_obj_range_receiver.rb`; sapuan 26 method milik Range: 22 cocok, 4 selisih bukan dari jalur
  Method (`step`/`%` menjawab Array juga pada panggilan langsung, nilai `hash`, `===` tak punya bentuk wrapper).
  Batas: nama milik Enumerable pada Range belum dilayani; `==` dua Method dari Range yang sama `false` (CRuby `true`);
  `unbind.bind` ditolak; Range Float dan String = K-047. Setelah rebase ke master `db1348ab2` (`c5b072842`): gate fork
  run 43596698490 **23/23**, PR **matz/spinel#11839** dibuka 2026-11-14 malam. Satu run GC stress lokal pernah
  melaporkan selisih yang tak terulang dalam 80 run; ditulis apa adanya di body PR.
- **2026-11-14 18:13Z: #11839 MERGED** (merge `269631382`). `test/method_obj_range_receiver.rb` PASS di master
  `c0d01d67d` (2026-11-15).
- Status: SELESAI di upstream untuk Array/Hash (#11809) dan Range Integer (#11839), terpasang `c0d01d67d`. Range
  String/Float = K-047, masih terbuka.

## K-044: Set hasil `.to_set` di dalam blok tidak menjawab `size`/`length`

- Lapisan: compiler, dispatch metode pada Set yang dibuat oleh rewrite `to_set` -> `Set.new`.
- Ditemukan: 2026-11-13, saat memperbaiki K-042, compiler `d1878a068`. Bukan K-042: `require "set"` ada.
- Gejala: `s = [[1, 1], [2]].map { |a| a.to_set }; p s[0].size` -> `undefined method 'size' for an instance of
  Set (NoMethodError)` (CRuby 4.0.6: `1`). Sama untuk `length` dan untuk `s.map(&:size)`.
- Ablasi: dengan `Set.new(a)` menggantikan `a.to_set` hasilnya identik dengan CRuby, dan `s.first.class` serta
  `s.first.include?(1)` pada Set hasil `to_set` benar. Jadi hanya `size`/`length` pada Set dari `to_set` di dalam blok
  yang hilang; belum dicoba di luar blok dan belum diketahui apakah elemen array bersarang (IntArray) berperan.
- Repro: `repro/k044_to_set_in_block_size_missing.rb`.
- Klasifikasi: gagal keras run-time (NoMethodError), bukan nilai salah diam-diam.
- **Akar (2026-11-13):** lebih luas dari `size`: pada Set hasil `to_set` di blok, `size`, `length`, `empty?` dan `add`
  gagal, sedangkan `count`, `include?`, `to_a`, `first`, `min`, `sum` benar (dijawab salinan Enumerable tanpa arm milik
  Set). Array yang dibangun blok bernilai poly, jadi `s[0].size` lewat dispatch poly yang armnya diambil dari kelas yang
  boleh dipegang receiver (`cls_fact_excludes`). Fakta kelas (`src/analyze_cls.c`) dihitung SEBELUM rewrite `to_set` ->
  `Set.new`, jadi `a.to_set` terbaca "builtin[any]" dan Set (kelas paket) tereksklusi; arm-nya tak pernah di-emit. Dump
  `SPINEL_CLS_FACTS=1`: `size receiver: none +builtin[any]` untuk `to_set`, `Set` untuk `Set.new`. Ablasi `Set.new` literal
  tambahan di program TIDAK membantu (bukan soal `instantiated`).
- **Perbaikan:** `to_set` tanpa argumen menambah keturunan Set ke fakta panggilannya bila program punya Set
  (`cf_builtin_rule`). Branch spinel `to-set-in-block-size` (`5eb08c280`), tes `test/to_set_in_block_poly_receiver.rb`
  (merah tanpa perbaikan), 29 tes `to_set` PASS, gate fork run 43437988230.
- **2026-11-14 ~13:55 WIB:** branch di-rebase sekali ke master `020275b35` (`b1ad23d31`, sesi lain, 08:45 WIB); gate fork
  ulang run 43542978762 **23/23 sukses** pada `ebdb460b3` (= `b1ad23d31` + dua commit workflow fork-only). Dibuktikan ulang
  di worktree terpisah pada master `bac2b4d72`: tes merah tanpa perbaikan, hijau dengan perbaikan (default, promote,
  `SPINEL_GC_STRESS=1`), 10 tes `test/*to_set*.rb` PASS, `git merge-tree` bersih. Repro satu baris
  `repro/k044_to_set_in_block_size_missing.rb` sudah mencetak `1` di master murni; bentuk lain di tes PR masih gagal.
- **2026-11-14 13:47 WIB:** user menyetujui; `b1ad23d31` di-push ke fork dan PR dibuka sebagai matz/spinel#11805.
  **MERGED 14:33 WIB** (merge `6b43fe94d`, parent kedua `b1ad23d31`, commit apa adanya). Diverifikasi 15:57 WIB di
  master `ee365bf41` (build lokal, belum `make install`): `size` / `empty?` / `add(5).size` pada Set dari `to_set` di
  blok mencetak `1 false 2` = CRuby.
- Status: SELESAI di upstream (#11805). Compiler terpasang belum di-bump.

## K-046: `Method#arity` salah bila method builtin di-reopen secara bersyarat

- Lapisan: compiler, objek Method untuk builtin (`cplan_bam_reopen_target == -2`, "belum pasti builtin atau def program").
- Ditemukan: 2026-11-14 ~17:00 WIB, dari temuan CodeRabbit (Minor) pada matz/spinel#11809, compiler `b06753016`.
- Gejala: `if ARGV.empty?; class Array; def inject(a, b) = 1; end; end; p [1].method(:inject).arity` -> `-1`
  (CRuby 4.0.9: `2`). Hal yang sama untuk nama MILIK kelasnya, juga di compiler lama `01ef5b4b2`:
  `[1].method(:size).arity` -> `0` (CRuby `2`), `1.method(:clamp).arity` -> `-1` (CRuby `3`).
  Reopen TANPA syarat benar (`2`), dan `m.call(1, 2)` di bawah reopen bersyarat benar (`1`).
- Catatan jujur: untuk nama Enumerable (`inject`), sebelum #11809 bentuk ini DITOLAK saat kompilasi (penolakan bernama
  pada `arity`); sesudahnya terkompilasi dan mencetak nilai salah. Jadi #11809 memperluas gap lama ke satu bentuk baru.
- Dicoba: penjaga yang disarankan CodeRabbit (`rd != -2` di cabang Enumerable, `src/codegen_call_method.c`) TIDAK cukup:
  jawabannya menjadi `0`, tetap salah. Perbaikan sebenarnya = arity dibaca saat run-time dari `sp_BoundMethod` (atau
  ditolak) untuk seluruh keluarga, bukan hanya cabang Enumerable.
- Repro: `repro/k046_method_arity_conditional_builtin_reopen.rb`.
- Klasifikasi: nilai salah diam-diam, bentuk langka (reopen bersyarat atas builtin + `Method#arity`).
- **Akar yang lebih luas (2026-11-14 ~18:00 WIB, master `b06753016`):** bukan soal `arity`. Reopen BERSYARAT atas kelas
  builtin diperlakukan sebagai tanpa syarat untuk PANGGILAN BIASA juga. `if ARGV.empty?; class Array; def size = 77;
  end; end; p [1, 2].size` dijalankan dengan satu argumen (syarat salah): CRuby `2`, Spinel `77`. Method baru pada
  builtin sama: `class String; def shout = upcase; end` di bawah syarat salah -> CRuby NoMethodError, Spinel `"A"`.
  Untuk KELAS PROGRAM bentuk yang sama benar (`77` / `2`), jadi mesin versi (entry/cells) ada tetapi tidak dipakai
  untuk reopen builtin. C hasil emit: wrapper `__bam_N` memanggil `sp_Array_inject` langsung, tanpa uji versi.
  Di dalam pendekatan itu `m.call` menjalankan def program (benar bila syarat benar) sedangkan `m.arity` menjawab
  arity builtin (benar hanya bila syarat salah): tidak konsisten, tetapi memperbaiki `arity` saja tidak membuat program
  benar di kedua dunia. `docs/limitations.md` tidak memuat baris tentang ini.
- Penilaian: perbaikan sebenarnya = versi run-time untuk method reopen builtin (komentar `cplan_bam_reopen_target`
  menyebutnya "until a run-time version of the method tells"), wilayah yang sedang dikerjakan matz (#10866,
  `call_target`, method-table check). Bukan PR kecil. Belum diperbaiki, belum diajukan sebagai issue.
- Repro tambahan: `repro/k046b_conditional_builtin_reopen_call.rb` (jalankan dengan dan tanpa argumen).
- **2026-11-14 ~18:30 WIB:** diverifikasi ulang di master `548d2b672` (hasil sama), lalu dilaporkan sebagai issue
  **matz/spinel#11819** (tiga repro + bentuk Method; menawarkan PR penolakan saat kompilasi bila itu jawaban yang
  diinginkan). Janji PR `arity` di thread CodeRabbit #11809 dikoreksi secara terbuka (r4573455672), menunjuk ke issue.
- **Komentar di issue (2026-11-14/15):** FrancescoK (15:21Z) menilai perbaikan bersihnya ada di langkah #10866, yaitu
  "method builtin sebagai versi 0". Matz (23:15Z) memperbaiki bentuk laporan di `55761e4946` dan mendaftar tiga bentuk
  yang masih terbuka. Dua di antaranya ia tutup sendiri di commit berikutnya, lalu issue ditutup (00:10Z, komentar
  6886386871).
- **Perbaikan matz (tiga commit, semuanya `Refs #11819`):**
  - `55761e4946`: `if c; class Array; def ...` dibaca seperti `class Array; if c; def ...`. Pass conditional-defs
    mempertahankan syarat di reopen top-level kelas builtin (`cdef_builtin_class`), dan load record menerapkan def itu
    hanya di cabang yang jalan (`LrStmt.bmay`, `lr_def_applied`). Arm else = method asli builtin. Def yang tidak bisa
    jatuh kembali ke builtin karena arity (mis. `def inject(s)`) ditolak dengan diagnostik bernama.
  - `abb97b0b6a`: menambal regresi commit pertama (def tanpa syarat yang sudah ada sebelumnya, `class Numeric; def
    secs`, ikut dianggap "mungkin tak terdefinisi", jadi `1.secs` menjawab nil). Kini hanya def `cond_lone` yang kena
    syarat. Bentuk yang sama pada KELAS PROGRAM yang sudah dibuka sebelumnya (`class Foo; end; if c; class Foo; def bar`)
    ternyata juga salah dan ikut diperbaiki (`cond_reopen`). Klaim di issue kita bahwa kelas program "sudah benar" hanya
    diuji untuk override, tidak untuk nama baru.
  - `962bd8d97e`: alias yang dibuat ulang di bawah syarat dan dipanggil pada nilai builtin (`5.minute`) kini mengikuti
    version entry alias, tidak lagi di-rename sekali saat inferensi.
- **Diverifikasi 2026-11-15 11:48 WIB di master `c0d01d67d`** (juga compiler terpasang): `repro/k046b` = CRuby untuk
  kedua cabang (`77` / `2`). `repro/k046` (`def inject(a, b)` lalu `.arity`) kini DITOLAK saat kompilasi ("a def under a
  condition only the run time decides, of a name another method answers ... is not supported"), sesuai rancangan, tidak
  lagi nilai salah. Tes upstream `cond_reopen_of_builtin_class`, `cond_reopen_of_program_class`,
  `alias_version_on_builtin_value` PASS.
- **Yang tidak ditangani (daftar matz, dicek ulang di `c0d01d67d`, kondisi salah = dijalankan dengan argumen):**
  - alias di bawah syarat untuk def yang hanya dibuat cabang itu (`if c; class Integer; def soft; alias yell soft`):
    syarat salah -> Spinel `:s`, CRuby NoMethodError (nilai salah diam-diam);
  - `if c; Fiber.attr_reader :tag` dengan syarat salah: Spinel `nil`, CRuby NoMethodError;
  - alias method builtin yang dibuat ulang di bawah syarat (`alias half ceil if c`). Probe kita untuk alias PERTAMA KALI
    (`class Float; alias half ceil if ARGV.empty?; end; p 1.5.half`) menemukan arah sebaliknya: syarat BENAR -> Spinel
    NoMethodError, CRuby `2`. Bentuk tanpa syarat benar. Sudah ada sebelum perbaikan matz (sama di `bac2b4d72`). Belum
    dilaporkan ke upstream.
- **Akar sisa (2026-11-15):** hanya node `def` yang diberi versi (`desugar_conditional_defs`). Alias bersyarat di body
  kelas dibuang (`register_aliases` membaca `elab_entries` tanpa `ELAB_ENTRY_MAY`); alias di reopen bersyarat tetap
  berlaku karena `lr_def_applied` hanya menerapkan `bmay` ke def `cond_lone`; reader `attr_*` dibuat setelah pass itu.
  Dilaporkan ke matz di #11819 (komentar 6891695030), diserahkan ke langkah #10866 (alias/attr_* menulis cell).
- **Temuan sampingan, FiberError:** arm "no method" dispatcher memakai `raise` tanpa receiver, yang di method Fiber/Thread
  berarti `Fiber#raise`/`Thread#raise` (Thread dengan def Integer: C gagal compile). Perbaikan: `raise` itu ditandai
  `kernel_recv`. PR **matz/spinel#11888** dibuka 2026-11-15 ~13:00 WIB (head `5069056a8`, gate fork 43680023920 23/23).
- Status: SELESAI di upstream (issue #11819 ditutup, tiga commit matz), terpasang `c0d01d67d`. Sisa alias/attr diserahkan
  ke #10866; FiberError/Thread = PR #11888 MERGED 2026-11-15 09:25Z.

## K-047: Method pada Range String menjawab nilai salah diam-diam; Range Float masih C error

- Lapisan: compiler, objek Method untuk receiver Range (keluarga K-043).
- Ditemukan: 2026-11-14 ~19:25 WIB, saat mengerjakan lanjutan K-043 (Method pada Range Integer), compiler `548d2b672`.
- Gejala (a), nilai salah tanpa error: `r = ("a".."c"); p r.method(:to_a).call` -> `[]` (CRuby 4.0.9:
  `["a", "b", "c"]`). Panggilan langsung `r.to_a` benar. `r.method(:size).call` -> `nil`, kebetulan sama dengan CRuby.
- Gejala (b), C error mentah: `p (1.0..2.0).method(:include?).call(1.5)` -> `operand of type 'sp_FloatRange' where
  arithmetic or pointer type is required` (CRuby: `true`). Sama dengan bentuk Range Integer sebelum diperbaiki.
- Dicoba dan DITARIK: memperluas aturan holder (`poly_self`, `src/analyze.c`) ke `TY_FLOAT_RANGE` dan `TY_STR_RANGE`.
  Range String: `to_a`, `include?`, `first(2)`, `last`, `min`, `count` jadi benar, tetapi `size` menjawab `3` (CRuby
  `nil`), `owner` menjawab `Array` (CRuby `Range`), dan nama yang tidak ada tidak lagi menaikkan NameError.
  Range Float: objek Method-nya tak bertipe (`undefined method 'call' for unknown`). Jadi keduanya butuh pekerjaan
  sendiri (kelas builtin untuk gerbang wrapper: `bcls` hanya memetakan `TY_RANGE` ke "Range").
- Repro: `repro/k047_method_obj_string_range_wrong_value.rb` (bentuk a; bentuk b ada di gejala).
- Klasifikasi: (a) nilai salah diam-diam, kategori terburuk, tetapi bentuknya langka; (b) C error mentah.
- Akar masalah (diukur 2026-11-20 ~17:00 WIB, master `1296acff9`; repro itu kini segfault exit 139, bukan `[]`):
  1. `desugar_builtin_method_obj` (`src/analyze.c`) membuat wrapper `def __bam_N(__bam_r) = __bam_r.to_a`, parameter bertipe String Range.
  2. `desugar_str_range_methods` lalu mengganti receiver `r.method(:to_a)` dengan `r.to_a` (Array), sebab `method`/`public_method` tidak ada di
     `range_native` dan sengaja keluar dari `range_object_face` (`is_object_receiver_handoff`, `src/builtin_names.c`, untuk to_enum/instance_eval).
  3. Codegen mengikat `self` Method ke pointer Array, tetapi thunk `sp___bam_N` menerima `sp_StrRange` by value: `.call` meneruskan pointer
     ke parameter struct, `sp_srange_to_a` membaca alamat 0x3 (EXC_BAD_ACCESS). Compiler lama membaca sampah yang sama dan menjawab `[]`.
  Cakupan: Range String `to_a`, `include?`, `first`, `min`, `each_slice` crash atau sampah; `size` nil kebetulan; Range Float `include?` C error; Range Integer benar.
  Arah perbaikan (belum dikerjakan): pass `desugar_str_range_methods` membiarkan `method`/`public_method`, dan StrRange dibawa lewat slot self
  (holder PolyArray seperti jalur `bam_poly`); minimal: penolakan bernama, bukan crash.
- Status: akar masalah diketahui; belum diperbaiki; belum diajukan ke upstream.
- **Ukur ulang 2026-12-12, `2026.11.29+5734 (377c2aebd2)`:** **masih ada.** `r.method(:to_a).call` dan `r.method(:include?).call("b")` pada Range String segfault (exit 139); `(1.0..2.0).method(:include?).call(1.5)` masih C error (`operand of type 'sp_FloatRange'`).
- **Ukur ulang 2026-12-23 ~09:25 WITA, `2026.12.22+747 (cf1d36fc5f)`:** **TERTUTUP.** matz/spinel#17697 MERGED 2026-12-23 (merge `cf1d36fc5f`): objek Method pada Range String kini terikat ke Range itu. Repro identik dengan CRuby; `(1.0..2.0).method(:include?).call(1.5)` menjawab `true`, sama dengan CRuby.

## K-048: `super` tanpa argumen di `initialize` exception yang punya parameter rest -> C error mentah

- Lapisan: compiler, konstruktor exception (`super` implisit meneruskan elemen parameter rest).
- Ditemukan: 2026-11-15, saat menyiapkan matz/spinel#11888 (temuan sampingan K-046), compiler `c0d01d67d`.
- Gejala: `class AppError < StandardError; def initialize(*args); super; end; end; p AppError.new("x").message` ->
  `incompatible pointer types assigning to 'const char *' from 'sp_PolyArray *'` (CRuby 4.0.6: `"x"`). Array rest
  diteruskan utuh sebagai message.
- Ablasi: kena untuk `(*a, **k)` dan `(*a)`, baik di subclass program maupun di reopen `StandardError`, `RuntimeError`,
  `NameError`, `NoMethodError`, `KeyError`. Aman dengan `(m = nil)`, dengan `super(*a)` eksplisit, dan di reopen `Array`.
- Repro: `repro/k048_exception_init_rest_zsuper_c_error.rb`.
- Klasifikasi: C error mentah (melanggar kontrak penolakan bernama); polanya umum di kelas error kustom.
- Status: **TERTUTUP** (2026-11-15). matz memperbaikinya sendiri di master (`728e0e567`, `zspread` di `emit_super`: `*rest`
  dan `**kwrest`, tanpa SystemCallError/SystemExit) beberapa jam setelah issue #11889 dibuka; PR kita #11906 ditutup sebagai
  "already on master". Repro identik dengan CRuby di master `93d7883bd`. SystemCallError/SystemExit dengan `super`
  rest/splat tetap ditolak bernama: lihat K-052 (diperbaiki #11954, 2026-11-16).

## K-049: ivar di method yang ditambahkan ke kelas exception builtin -> C error mentah

- Lapisan: compiler, layout ivar untuk reopen exception builtin.
- Ditemukan: 2026-11-15, bersama K-048, compiler `c0d01d67d`.
- Gejala: `class RuntimeError; def initialize(m = nil); super(m); @own = 1; end; end` lalu `raise "boom"` ->
  `no member named 'iv_own' in 'struct sp_Exception_s'` (CRuby: `"boom"`). `docs/limitations.md` (baris Time) menyatakan
  exception menyimpan ivar di tabel per objek, jadi ini bug, bukan batasan.
- Ablasi: kena di reopen `RuntimeError`/`StandardError`/`NoMethodError`, juga di method non-initialize yang dipanggil;
  ditambah `attr_reader` -> penolakan "unsupported call". Aman di subclass program (`MyErr < StandardError`), di method yang
  tak pernah dipanggil, dan di reopen `Array`.
- Repro: `repro/k049_builtin_exception_reopen_ivar_c_error.rb`.
- Klasifikasi: C error mentah.
- Status: **TERTUTUP** (2026-11-15). matz sempat memperbaikinya sendiri (`521212347`), lalu menarik aturannya (`2776fa4e1`,
  "your rule ... is the general one") dan menggabungkan rantai kita apa adanya: #11907 (`793f80f44`), #11909 (subclass
  Array/Hash/exception berbagi ivar reopen, `e2e8a0185` + `1f726d510`), #11908 (`self` String subclass + String berbagi
  ivar, `7f6dac7b0` + `1c948131b`). Lanjutan #11913 (subclass tanpa method sendiri: `instance_variables` menjawab `[]`)
  terbuka. Ikut merged dari temuan yang sama: #11901 (`raise "msg"` menjalankan `initialize` reopen RuntimeError) dan
  #11902 (tipe parameter method reopen exception dari receiver exception builtin). Repro identik dengan CRuby di
  master `93d7883bd`.

## K-050: method yang tidak ada pada Fiber ditolak saat kompilasi

- Lapisan: compiler, dispatch pada receiver Fiber.
- Ditemukan: 2026-11-15, saat menyiapkan matz/spinel#11888, compiler `c0d01d67d`.
- Gejala: `f = Fiber.new { }; p((f.tag rescue [$!.class, $!.message]))` -> `unsupported call: node 11 (CallNode 'tag')
  recv=LocalVariableReadNode/ty33` saat kompilasi. CRuby menaikkan NoMethodError saat run-time, dan Spinel sendiri
  melakukannya untuk `[1].tag`.
- Repro: `repro/k050_fiber_undefined_method_refused.rb`.
- Klasifikasi: beda perilaku (penolakan bernama, bukan nilai salah); program yang menyelamatkan NoMethodError tak bisa
  di-compile.
- Status: dicatat; belum diajukan ke upstream.
- **Ukur ulang 2026-12-12, `2026.11.29+5734 (377c2aebd2)`:** **masih ada**: `unsupported call ... 'tag'` saat kompilasi (1 refusal).
- **Ukur ulang 2026-12-23 ~18:20 WITA, `2026.12.22+1118 (ec3b9fc963)`:** **TERTUTUP.** matz/spinel#17763 MERGED 2026-12-23; repro menjawab `[NoMethodError, "undefined method 'tag' for an instance of Fiber"]`, sama dengan CRuby.

## K-051: `NoMethodError#initialize` milik program dijalankan oleh arm dispatcher def bersyarat

- Lapisan: compiler, arm "no method" dari `desugar_conditional_defs` (`disp_raise_with`, cabang `nomethod_own_init`).
- Ditemukan: 2026-11-15, saat menyiapkan matz/spinel#11888, compiler `c0d01d67d`.
- Gejala (a): dengan `class NoMethodError; def initialize(m = nil) = super("own: " + m.to_s); end` dan def bersyarat
  yang tidak jalan, error-nya berpesan `"own: undefined method 'tag' ..."`. CRuby tidak pernah menjalankan
  `initialize` program untuk error panggilan gagal: pesannya tanpa `own: `. Sama untuk kelas program, Fiber, dan
  Thread (Fiber/Thread sejak #11888).
- Gejala (b): dengan `def initialize(*a, **k) = super(*a, **k)`, program ditolak saat kompilasi ("a method argument given
  a String, which no conversion keeps in its sp_PolyArray * slot"). CRuby berjalan normal.
- Repro: `repro/k051_own_nomethoderror_init_run_by_arm.rb` (jalankan dengan argumen).
- Klasifikasi: (a) nilai salah (pesan); (b) penolakan bernama. Bentuknya langka.
- Status: dicatat; disebut di body PR #11888 sebagai batasan lama. **2026-11-16: diperbaiki, PR matz/spinel#11961**
  (branch `nomethod-arm-skips-program-initialize`, `cc9157306`, gate fork 23/23): cabang `raise NoMethodError, msg`
  dihapus, panggilan `.new` arm ditandai `builtin_new` dan codegen melewati `initialize` reopen untuknya. Gejala (b)
  sudah tidak ditolak di master saat itu, tapi `name`/`receiver` nil; keduanya kini identik dengan CRuby.
  matz merge commit pertama saja (`1dd33c481` = `cc9157306`, 04:59Z). Follow-up `b0b9a9276` (temuan CodeRabbit:
  `::NameError` saat modul membayangi nama; tanpa itu C gagal dikompilasi) masih di PR yang tetap OPEN; komentar
  penjelasan diposting 2026-11-16 05:31Z; matz merge `b0b9a9276` di siklus berikutnya sebagai `2d39a7b3c` (05:38Z),
  PR #11961 MERGED. **K-051 SELESAI upstream**; terpasang di kilau dan diverifikasi (`c892caf09`, bump 2026-11-16 malam: repro dengan argumen identik dengan CRuby). Temuan CodeRabbit kedua
  (`self.new`) ditolak dengan bukti: lihat K-056.

## K-052: `super` dengan rest/splat ke kelas `Errno::*`/`SystemExit` ditolak saat kompilasi (SELESAI, #11954)

- Lapisan: compiler, konstruktor exception (`emit_super`, `src/codegen.c` ~17066; `codegen_call.c` ~5632).
- Ditemukan: 2026-11-15, saat memeriksa bentuk yang disebut matz di penutupan #11906, master `93d7883bd`.
- Gejala: subclass `Errno::ENOENT` (atau `Errno::*` lain) / `SystemExit` dengan `def initialize(*args); super; end` (juga
  `(*args, **kw)`) ditolak: "unsupported a bare super forwarding a rest, keyword or block parameter to
  SystemCallError#initialize" (atau `SystemExit#initialize`). Bentuk eksplisit `super(*args, **kw)` juga ditolak ("a splat,
  keyword or block argument to a SystemCallError constructor"). CRuby 4.0.6 menjalankannya:
  - subclass `Errno::ENOENT`: `(msg = nil, func = nil)`, errno dari kelas. `new("file.txt", "open")` ->
    `"No such file or directory @ open - file.txt"`, errno 2; tiga argumen -> ArgumentError `(given 3, expected 0..2)`;
  - subclass `SystemExit`: `(status = true, msg = nil)`. `new(3, "bye")` -> status 3, pesan "bye"; `new(false)` -> status 1;
    tiga argumen -> ArgumentError `(given 2, expected 0..1)` (pesan CRuby memang begitu);
  - subclass langsung `SystemCallError` (tanpa errno sendiri): CRuby menaikkan TypeError untuk argumen apa pun, jadi
    bentuk ini tidak dipakai program yang benar.
- Sebab: helper runtime `sp_syserr_super(exc, msg, func)` dan `sp_sysexit_super(exc, status, msg)` menerima argumen
  posisi tetap, sedangkan panjang rest/splat baru diketahui saat run-time. Penolakannya bernama (sesuai kontrak), tetapi
  tidak tercatat di `docs/limitations.md`. Bentuk lain yang disebut matz (exception yang `initialize`-nya menerima
  argumen sendiri: KeyError, NameError, NoMethodError, FrozenError, StopIteration) sudah identik dengan CRuby.
- Repro: `repro/k052_syserr_sysexit_rest_super_refused.rb` (CRuby menjalankan semua baris; Spinel menolak empat
  `initialize`).
- Klasifikasi: penolakan bernama (bukan nilai salah); pola di kelas error kustom yang membungkus errno/exit.
- Status: user memilih **diperbaiki** (2026-11-15): bongkar array rest/splat saat run-time ke slot `Errno::*` (pesan, nama
  fungsi) dan `SystemExit` (status, pesan), dengan ArgumentError CRuby bila kelebihan, untuk bentuk `super` polos dan
  eksplisit. **SELESAI 2026-11-16:** diperbaiki di matz/spinel#11954 (MERGED 02:16Z, `81bac3b7e`): argumen dikumpulkan
  saat run-time, Hash keyword tidak kosong menjadi satu argumen tambahan, block diabaikan; hanya `super(...)` yang masih
  ditolak (bernama). Repro identik dengan CRuby pada compiler terpasang `81bac3b7e` (bump 2026-11-16).

## K-053: `NameError#respond_to?(:args)` menjawab `true`

- Lapisan: compiler/runtime spinel, refleksi exception.
- Ditemukan: 2026-11-16, saat memeriksa tetangga K-051, compiler `81bac3b7e`.
- Gejala: `NameError.new("m", :x).respond_to?(:args)` menjawab `true`; CRuby `false` (`args` hanya milik
  NoMethodError). Memanggil `e.args` sesudahnya menaikkan NoMethodError, jadi kode yang menjaga `args` dengan
  `respond_to?` crash pada NameError (mis. NameError dari panggilan mirip variabel).
- Lingkup sebenarnya (diukur 2026-11-16): pada receiver exception bertipe statis, SEMUA 16 accessor bergerbang kelas
  (`key receiver args private_call? reason exit_value tag value status success? signo signm name errno error_code
  result`) menjawab `true` untuk SEMUA kelas exception, termasuk StandardError. Receiver dinamis (mis. dalam loop
  `each`) sudah benar.
- Sebab: `respond_to_static_answer` memakai probe yang mengetik `e.<nama>`; accessor itu diketik untuk exception apa
  pun (pembaca run-time yang menaikkan NoMethodError), jadi probe selalu "ya". Run-time `sp_poly_responds_builtin`
  sudah menggerbang per kelas lewat `sp_exc_is_a`.
- Repro: `repro/k053_nameerror_respond_to_args.rb`.
- Klasifikasi: nilai salah (refleksi).
- Status 2026-11-16: diperbaiki lokal di worktree `../spinel-k053`, branch `nameerror-respond-to-gated-accessor`
  (rebased `d04364e64`, base `e6b86345c`): nama bergerbang pada receiver exception memakai jawaban run-time
  (`emit_respond_to_exc_cls`), kecuali Object milik program mendefinisikan nama itu. Gate fork run 43806060797 hijau 23/23; di-rebase ke `2d39a7b3c` (`dded46e1a`), **PR matz/spinel#11962** dibuka 2026-11-16, **MERGED** 07:33Z sebagai `22a374a5f`. Temuan CodeRabbit (argumen kedua dibuang) tidak terbukti: dibalas dengan probe. Sisa: K-055. Terpasang di kilau (`c892caf09`) dan diverifikasi: `k053` identik dengan CRuby.

## K-054: `super` dari `NoMethodError#initialize` reopen melewati `NameError#initialize` reopen

- Lapisan: compiler, `super` dari reopen exception builtin.
- Ditemukan: 2026-11-16, saat memeriksa tetangga K-051, compiler `81bac3b7e`.
- Gejala: program membuka ulang `NameError` dan `NoMethodError`, keduanya dengan `initialize` yang memanggil `super`.
  `NoMethodError.new("x").message` menjadi `"M: x"`; CRuby `"N: M: x"` (super dari NoMethodError mencapai `initialize`
  NameError milik program, karena NoMethodError < NameError).
- Repro: `repro/k054_reopen_super_to_reopen_initialize.rb`.
- Klasifikasi: nilai salah (pesan). SELESAI upstream: matz/spinel#12058, commit pertama `1c996e939` merged 2026-11-17
  10:19Z (`d6a4f9954`) dan commit lanjutan `68783a916` (dua temuan CodeRabbit, terbukti nyata: batas delapan reopening
  di `exc_reopen_definers`, dan parameter block `&blk` pada initialize di atasnya) lewat merge kedua `802c1de3d`.
  Belum ada di compiler terpasang kilau (`8a6d3fa76`); repro `k054` berubah setelah bump berikutnya.

## K-055: subclass program dari exception builtin menjawab `false` untuk accessor bergerbang induknya

- Lapisan: compiler, `respond_to?` statis pada receiver bertipe kelas program (`rto_exact_class_answer` /
  `obj_responds_answer`).
- Ditemukan: 2026-11-16, saat memeriksa tetangga K-053, compiler `81bac3b7e` dan branch K-053.
- Gejala: `class MyKE < KeyError; end; MyKE.new("m").respond_to?(:key)` menjawab `false`; CRuby `true`.
- Sebab (dugaan): jalur objek membaca tabel method program dan tabel builtin (`builtin_arity.inc`), yang tidak punya
  baris accessor exception; hanya run-time yang tahu kelas gerbang tiap nama. Perbaikan perlu jawaban run-time di
  jalur objek, atau daftar gerbang kedua di compiler (duplikasi, hindari).
- Repro: `repro/k055_exc_subclass_respond_to_gated_accessor.rb`.
- Klasifikasi: nilai salah (refleksi). SELESAI upstream: matz/spinel#12061, `f2fa1e366` (2026-11-17 10:19Z), termasuk
  commit lanjutan `87852a2e3` (temuan CodeRabbit nyata: `private :key`/`protected :key` pada subclass harus menjawab
  false). Satu tabel pemilik di `builtin_names.c` (`gated_exception_accessor_owners`), bukan daftar kedua di compiler.
  Belum ada di compiler terpasang kilau (`8a6d3fa76`).

## K-056: `def self.new` di reopen `NoMethodError` gagal dikompilasi C

- Lapisan: compiler, konstruktor kelas exception builtin yang dibuka ulang.
- Ditemukan: 2026-11-16, saat memeriksa temuan CodeRabbit kedua di matz/spinel#11961, compiler `81bac3b7e`
  (sama di branch #11961).
- Gejala: `class NoMethodError; def self.new(*a, **k) = super; end; p NoMethodError.new("x").message` gagal di C:
  `unknown type name 'sp_NoMethodError'`. CRuby mencetak `"x"`. Tidak butuh def bersyarat.
- Dampak: karena ini, baris `reopen_builtin_new` yang disorot CodeRabbit (`builtin_new` harus menang atas `self.new`
  program) belum bisa dicapai tes mana pun; temuan itu ditolak dengan bukti ini. Setelah K-056 diperbaiki, periksa ulang
  temuan itu (CRuby memang tidak menjalankan `self.new` program untuk error panggilan gagal).
- Repro: `repro/k056_reopened_exception_self_new.rb`.
- Klasifikasi: C compile error (melanggar kontrak "penolakan bernama, bukan error C"). SELESAI upstream: matz/spinel#12065 (MERGED 2026-11-17 12:06Z)
  (2026-11-17): penolakan bernama `super in self.new of a Struct, Data, exception or native class` untuk reopen builtin
  exception, tiga tes di `test/reject/` dan catatan di `test/collect/refusals.expected` (gate pertama gagal di
  `props` sebelum catatan itu ada). Menjalankan `self.new` program untuk reopen tidak dikerjakan.

## K-057: builtin exception tanpa reopen sendiri, di bawah builtin ter-reopen, melewati `initialize` reopen itu

- Lapisan: compiler, konstruktor exception builtin yang berada di bawah kelas builtin yang di-reopen.
- Ditemukan: 2026-11-17, saat memperbaiki K-054, compiler `2b5fcb9ee` (juga di `8a6d3fa76`).
- Gejala: `class StandardError; def initialize(msg = nil) = super("S[#{msg}]"); end` lalu `ArgumentError.new("a").message`
  menjadi `"a"`; CRuby `"S[a]"`. Sama untuk `FrozenError.new("f")`. Jalannya bukan lewat `super`, jadi perbaikan K-054
  (super dari reopen ke reopen di atasnya) tidak menyentuhnya.
- Repro: `repro/k057_builtin_below_reopen_skips_reopen_initialize.rb` (diukur 2026-11-17: Spinel `"a"`, `"f"`).
- Klasifikasi: nilai salah (pesan). SELESAI upstream: matz/spinel#12068 (MERGED 2026-11-17 12:59Z): `.new` dan tiga bentuk `raise` menjalankan
  `initialize` reopening di atasnya lewat `exc_reopen_initialize_above`. Commit pertama `e9c8db479`; CodeRabbit memberi tiga
  temuan, SEMUANYA nyata (diuji terhadap CRuby), dan dua adalah REGRESI dari commit pertama: (1) default yang membaca `self`
  (`msg = self.class.name`) gagal dikompilasi C; (2) `NameError.new("n", :field)` melempar ArgumentError dan
  `KeyError.new("k", receiver: 1, key: :kk)` kehilangan key dan receiver (compiler lama benar); (3) block panggilan tidak
  sampai ke `&blk`. Diperbaiki di commit lanjutan `d9dbccd70` (komentar PR 2026-11-17 11:43Z): `self` diikat ke exception
  yang dibangun dan hoist ditaruh di dalam statement-expression (pola `ctor_alloc_init`), block diteruskan lewat
  `emit_ctor_block_slot`, dan rute reopening di atasnya hanya dipakai bila panggilan paling banyak berisi pesan.
  Gate fork run 44061558907 hijau (commit pertama), tidak diulang untuk commit lanjutan. Sisanya: K-058.

## K-058: error runtime, `Errno::*` dan kelas dengan argumen sendiri melewati `initialize` reopen `StandardError`

- Lapisan: compiler/runtime spinel, konstruksi exception.
- Ditemukan: 2026-11-17, saat memperbaiki K-057 (compiler `2b5fcb9ee` + K-054).
- Gejala: dengan `class StandardError; def initialize(msg = nil) = super("S[#{msg}]"); end`, `[1].fetch(9)` dirangkum
  `"index 9 outside of array bounds: -1...1"` (CRuby `"S[index 9 ...]"`: CRuby membangun error runtime lewat `initialize`
  hasil reopen), dan `Errno::ENOENT.new("x")` menjadi `"No such file or directory - x"` (CRuby `"S[No such file or directory - x]"`).
- Bentuk ketiga (ditemukan 2026-11-17 dari temuan CodeRabbit di #12068): kelas yang `initialize`-nya mengambil lebih dari
  pesan (`NameError.new("n", :field)`, `KeyError.new("k", receiver: 1, key: :kk)`) membaca argumennya secara native; untuk
  panggilan seperti itu reopening di atasnya sengaja dilewati (sebelumnya rute reopening merusak name/key/receiver).
  Atributnya benar (`:field`, `:kk`, `1`), pesannya `"n"`/`"k"` tanpa `S[...]` (CRuby `"S[n]"`/`"S[k]"`).
- Sebab (dugaan): error runtime dibangun langsung oleh runtime C (`sp_raise_cls`) tanpa memanggil initialize program;
  famili `Errno::*` terbuka, jadi `builtin_ancestor_at` tidak punya rantai statis untuk ditelusuri.
- Repro: `repro/k058_runtime_raised_and_errno_skip_reopen_initialize.rb`.
- Klasifikasi: nilai salah (pesan). DIPECAH TIGA BENTUK (diselidiki 2026-11-18):
  - **Bentuk 1, error yang dilempar runtime** (`[1].fetch(9)`, `1/0`, `Integer("zz")`, `Enumerator#next`, `File.open`): SELESAI upstream,
    matz/spinel#12116 (MERGED 2026-11-18 12:05Z, `ead198371`, termasuk commit lanjutan `d6f93c318`). Dugaan di atas benar: perlu jawaban
    run-time. Runtime memanggil hook `sp_user_exc_reinit` yang dibuat codegen; hook menjalankan `initialize` reopen terdekat (menurut
    garis turunan) pada exception buatan runtime. Probe CRuby 4.0.6: SEMUA pelempar runtime menjalankannya KECUALI `NameError`/
    `NoMethodError` dan `KeyError` (pesan polos); `FrozenError` menjalankannya tetapi CRuby memberi pesan TANPA `inspect` receiver
    (`S[can't modify frozen String: ]`), punya kita menyertakannya (batas yang diketahui). `raise` tulisan program tetap memakai versi
    `initialize` per situs (`sp_raise_cls_u`). Tindak lanjut review: matz/spinel#12122 (MERGED 2026-11-18 14:03Z: cek alokasi + tes pakai `Dir.mktmpdir`).
    Diverifikasi 2026-11-19 pada kompiler terpasang `b98b368a1`: baris runtime-raised `repro/k058_*` identik; hanya bentuk 2/3 yang masih beda.
  - **Bentuk 2, `Errno::ENOENT.new("x")`** (jalur konstruksi compiler, bukan runtime): DIPERBAIKI di fork, cabang `k058-syserr-reopen-initialize`
    (`935bf3ace`, di-push 2026-11-20); PR matz/spinel#12210 dibuka 2026-11-20 setelah gate fork 22/22 hijau (run 44676476543, base `7e9948d6e`; merge ke master terbaru bersih, 387 tes terkait lulus di tree gabungan). Sebab sebenarnya: `syserr_initialize` CRuby membangun pesan errno lalu memanggil
    `super` dengannya, jadi reopen di atas `SystemCallError` berjalan pada pesan JADI, apa pun argumen panggilannya. Empat jalur melewatinya:
    arm `.new` constant-path langsung ke builder syserr; `raise Errno::X, "m"` memakai nama tanpa kualifikasi sehingga pencarian reopen tak
    pernah ditanya; `SystemCallError.new("x")` menjalankan reopen pada "x" mentah (`S[x]`, CRuby `S[unknown error - x]`); class dalam variabel
    (`k = Errno::EPIPE; k.new`) dibangun di fallback dinamis runtime tanpa hook. Reopen `SystemCallError`/kelas `Errno` itu sendiri tetap seperti
    semula. Tes `exc_syserr_construct_reopen_initialize`; 387 tes exc/exception/reinit/errno/syserr/raise lulus; GC stress identik.
  - **Bentuk 3, `NameError.new("n", :field)` / `KeyError.new("k", receiver: 1, key: :kk)`** (juga `NoMethodError.new(m, name, args)`,
    `FrozenError.new("f", receiver:)`, `SystemExit.new(3, "bye")` dan bentuk `raise`-nya): DIPERBAIKI di fork, cabang `k058-shape3-name-key-reopen`
    (`4d7fc7b9d`, kini di-rebase ke master `1296acff9` setelah #12210 merged = `bb5ef3458`, build+882 tes terkait lulus+`check-range` bersih, belum di-push; semula ditumpuk di atas #12210; di-push ke fork 2026-11-20 dan dibuka sebagai PR fork yosefbennywidyo/spinel#51 dengan base `k058-syserr-reopen-initialize`; BELUM ada PR upstream, gate fork belum dijalankan). `initialize` bawaan kelas-kelas itu membaca argumennya sendiri lalu memanggil
    `super` dengan pesan saja, jadi reopen `StandardError`/`Exception` berjalan pada pesan itu sementara name/key/receiver/status tetap tercatat.
    Konstruksi native dipertahankan dan reopen dijalankan sesudahnya (pembungkus yang sama dengan bentuk 2). Reopen kelas itu sendiri, atau kelas
    di antaranya dan `StandardError` (reopen `NameError` di bawah `NoMethodError`), mendapat argumen lain dari CRuby, jadi dibiarkan seperti semula.
    Tes `exc_native_args_construct_reopen_initialize`; 531 tes terkait lulus; GC stress identik; `check-range` bersih tanpa pertumbuhan fungsi.

## K-060: `class Errno::ENOENT; def initialize ...; end; end` (reopen kelas Errno itu sendiri) gagal dikompilasi C

- Lapisan: compiler, reopen builtin exception di famili `Errno::*`.
- Ditemukan: 2026-11-20 ~11:40 WIB, saat memperbaiki K-058 bentuk 2 (compiler `7e9948d6e`); sama pada kompiler terpasang, jadi bukan akibat perbaikan itu.
- Gejala: `class Errno::ENOENT; def initialize(m = nil) = super("E[#{m}]"); end` lalu `Errno::ENOENT.new("a")` gagal di C:
  `use of undeclared identifier 'sp_2_pool_count'` / `'sp_2_pool_max'` (makro `SP_POOL_DEFINE`). CRuby `"No such file or directory - E[a]"`.
- Klasifikasi: C compile error (melanggar kontrak "penolakan bernama, bukan error C"). BELUM diselidiki. Reopen `StandardError` di atasnya sehat.
- Repro: lihat gejala; belum ada berkas `repro/`.

## K-061: `KeyError.new("k", **kw)` tidak mencatat `key`/`receiver` dari hash keyword dinamis

- Lapisan: compiler, konstruksi exception native. Ditemukan 2026-11-20 saat bentuk 3 K-058 (master `7e9948d6e`+#12210).
- Gejala: `kw = {receiver: 3, key: :q}; x = KeyError.new("kw", **kw); x.key` -> ArgumentError "no key is available" (CRuby `:q`, `x.receiver` 3).
  Juga `**{key: :lit}`, `NameError.new("n", :f, **h)`, `NoMethodError.new(m, name, args, **h)` dan `FrozenError.new("f", **h)` (receiver hilang).
  Dengan keyword literal benar. Tanpa reopen apa pun, jadi bukan akibat K-058.
- Sebab: arm compile-time untuk kelas-kelas ini hanya membaca keyword literal `key:`/`receiver:`; hash dengan elemen `**h` jatuh ke konstruktor pesan biasa.
- Perbaikan (fork, cabang `k061-keyerror-kwsplat`, `98f34d781`, dari master `d309cbff1`, di-push 2026-11-20; PR matz/spinel#12225 dibuka 2026-11-20 setelah gate fork 22/22 hijau, run 44692393077, base `d309cbff1`; merge ke master `e3f10570c` bersih, 615 tes terkait lulus di tree gabungan):
  panggilan seperti itu mengambil jalur `.new(*args)` yang sudah ada (run time mengumpulkan argumen dan membaca hash keyword seperti initialize,
  termasuk ArgumentError untuk keyword tak dikenal). Kondisinya ada di helper `exc_new_args_at_run_time` supaya `emit_new_call_arms` tak bertambah.
  Subclass dan `super(msg, **o)` sudah lewat jalur itu. Tes `exc_kwsplat_attrs_construct`; 617 tes terkait lulus; `check-range` bersih.
- Catatan interaksi: dengan reopen `StandardError#initialize`, `KeyError.new("a", **kw).message` baru benar (`S[a]`) setelah shape 3 (#51) bergabung dengan ini.

## K-062: `NoMatchingPatternKeyError#key` tidak ada saat runtime

- Lapisan: compiler/runtime. Ditemukan 2026-11-20. `NoMatchingPatternKeyError.new("nm", matchee: {a: 1}, key: :b).key` -> NoMethodError
  "undefined method 'key'" saat runtime (CRuby `:b`); `#matchee` ditolak bernama saat kompilasi. Belum diselidiki: refusal bernama vs implementasi.

## K-063: `UncaughtThrowError.new(tag, value, fmt)` tidak memformat pesan

- Lapisan: compiler, konstruksi exception native. Ditemukan 2026-11-20. `UncaughtThrowError.new(:t, 1, "tag %p").message` -> `"t"` (CRuby
  `"tag :t"`). Tanpa reopen apa pun. Belum diselidiki.

## K-064: reopen `SystemCallError#initialize` itu sendiri gagal dikompilasi C (PR matz/spinel#12235 OPEN, gate fork 23/23 hijau, run 44699756156)

- Lapisan: compiler, analisis keterjangkauan. Ditemukan 2026-11-20 lewat temuan CodeRabbit di #12210; ada sebelum #12210.
- Gejala: `class SystemCallError; def initialize(m = nil) = super("SCE[#{m}]"); end` (bahkan hanya itu + `p 1`) -> C: `call to undeclared function
  'sp_SystemCallError_initialize'`. Juga `LoadError`, `NoMemoryError`, `SystemStackError` (4 kelas; diukur dengan menjalankan semua kelas Exception CRuby).
- AKAR MASALAH (diukur dengan instrumentasi sementara, bukan dugaan): loop emisi (codegen.c) melewati scope yang `reachable=0`; scope
  `SystemCallError#initialize` memang `reachable=0`, sedangkan `IOError#initialize` `reachable=1`. Di analyze.c `cr_live_reach_as` menahan method
  instance akar (initialize) selama `held_i[k]` (kelas dianggap tak pernah dibangun), dan `cr_live_start` hanya membuka kelas yang bukan
  `cr_live_gated`. `cr_live_gated` mengecualikan kelas ber-`is_builtin_const`, diisi dari `is_builtin_class_name(name)`; keempat kelas itu hanya
  exception (bukan nama kelas builtin), jadi `gated=1` dan initialize-nya tak dijangkau, sementara dispatcher hook `sp_user_exc_reinit`
  memanggilnya. Reopen `StandardError`/`KeyError`/`IOError`/dll tak terkena karena nama kelas builtin.
- Perbaikan: `cr_live_runtime_built` (analyze.c): kelas exception builtin tak ditahan karena runtime membangunnya tanpa `new` di program.
  Cabang `k064-reopen-systemcallerror-init` (`a809c6fab`, satu commit di atas master `e3f10570c`, bebas dari #12210). Tes
  `exc_reopen_unbuilt_exception_initialize` (4 error C tanpa perbaikan, PASS dengan); 906 tes terkait lulus; `check-range` bersih. Di-push ke fork 2026-11-20; gate fork `gate/k064-reopen-systemcallerror-init` (`902e9277d`) run 44699756156 dimulai setelah fork dipastikan kosong (0 run aktif); PR upstream belum dibuka.
- Sisa yang TERUKUR dan terpisah:
  - `class Errno::ENOENT` (reopen kelas Errno itu sendiri, K-060): tabel kelas menyimpannya dengan nama daun `ENOENT`, jadi `emit_class_new`
    (`is_builtin_reopen(nama)`) memperlakukannya sebagai kelas program: struct `sp_ENOENT` + `SP_POOL_DEFINE(ENOENT)` -> `sp_2_pool_count`.
    `excf_fill` (`is_exc_name(nama daun)`) juga tak mengenalinya sebagai reopen. Akarnya nama daun vs nama berkualifikasi; belum diperbaiki.
  - K-066: setelah K-064 terkompilasi, `Errno::ENOENT.new("x")` dan `raise Errno::EPIPE, "z"` tetap tak menjalankan reopen `SystemCallError`
    (`"No such file or directory - x"`, CRuby `"SCE[x]"`: CRuby menjalankan reopen itu pada argumen mentah dan `super` menimpa pesan errno).
    Di kode #12210 `exc_builtin_reopen_initialize` mengembalikan -1 untuk famili syserr dan `syserr_reinit_initialize` menolak pemilik syserr; ini
    persis temuan CodeRabbit nomor 2: reopen milik famili syserr harus lewat jalur argumen mentah, hanya reopen DI ATAS `SystemCallError` lewat
    pesan jadi. Perlu cabang yang ditumpuk di #12210.
  - `File.open` pada path tak ada: CRuby memanggil `initialize(path, "rb_sysopen")` (dua argumen terpisah); hook kita memberi pesan jadi. Beda dan tak terkait K-064.

## K-065: block konstruktor tidak diteruskan ke `initialize(&blk)` reopen pada konstruksi `Errno::*`

- Lapisan: compiler. Ditemukan 2026-11-20 lewat temuan CodeRabbit di #12210; sama sebelum #12210 (reopen tak berjalan di jalur ini, jadi tak terlihat).
- Gejala: `class StandardError; def initialize(m = nil, &blk) = (@b = blk; super("S[#{m}]")); end` lalu `Errno::ENOENT.new("x") { :ok }.b` -> nil
  (CRuby `Proc`); `ArgumentError.new("y") { :ok }.b` benar (Proc). Pembungkus `syserr_reinit_*` memanggil `emit_reinit_init_text`, yang menambah `NULL`
  untuk `&blk`; perlu `emit_ctor_block_slot` milik panggilan. Belum diperbaiki.

## K-059: `initialize` reopen builtin exception yang memakai parameter block-nya gagal dikompilasi C

- Lapisan: compiler, konstruktor exception builtin yang dibuka ulang.
- Ditemukan: 2026-11-17, saat menguji perbaikan K-054 (compiler `2b5fcb9ee`); sama di `8a6d3fa76` (terpasang), jadi bukan
  akibat perbaikan K-054..K-057.
- Gejala: `class IndexError; def initialize(m = nil, &blk); x = blk.nil?; super("I:" + m.to_s); end; end` lalu
  `IndexError.new("k")` gagal di C: `call to undeclared function 'sp_IndexError_initialize'`. CRuby `"I:k"`. Tanpa memakai
  `blk` di badan, program yang sama dibangun (parameter `&blk` yang hanya dilewatkan tidak memicunya).
- Sebab (dugaan): initialize yang memakai block parameter-nya dipancarkan sebagai klon bentuk-proc dengan nama lain,
  sedangkan pemanggil memakai `mc_method` dengan nama biasa.
- Repro: `repro/k059_reopened_builtin_initialize_uses_block_param.rb` (diukur 2026-11-17: C compile error).
- Klasifikasi: C compile error (melanggar kontrak "penolakan bernama, bukan error C"). SELESAI upstream: matz/spinel#12111
  (lihat di bawah). Sebab sebenarnya BUKAN dugaan di atas: `initialize` yang memakai `blk.nil?`, `block_given?` atau `yield` adalah
  *yielder* (`yields = 1`), jadi tak punya fungsi C sendiri; klon proc-form-nya hanya dibuat untuk kelas exception milik program
  (`exc_init`), bukan untuk reopen builtin, sedangkan jalur konstruktor reopen (`emit_exc_reopen_construct_as`) dan `super` antar-reopen
  memanggil fungsi biasa. `blk.call` tidak kena (bukan yielder). Perbaikan: klon dibuat juga untuk reopen, kedua jalur memanggil klon;
  tes `exc_reopen_initialize_block_param`; satu tes lama (`exception_builtin_below_reopen_initialize_guards`) yang mencatat batas lama
  diperbarui. MERGED 2026-11-18 08:08Z sebagai matz/spinel#12111 (`b170b41c9`); temuan CodeRabbit pasca-merge (super terencana ke
  initialize yang yield) ditolak dengan bukti: ~10 bentuk `super` dan 24 tes reopen tak pernah mencapai jalur yang disebutnya. Repro
  `repro/k059_*` identik dengan CRuby, DIVERIFIKASI 2026-11-19 di kilau pada kompiler terpasang `b98b368a1`. TERTUTUP.

## K-045: halaman list (S3) 26-37% lebih lambat, build 4x lebih lama dan binary 2,3x lebih besar pada compiler `d1878a068` dibanding `38dc57dde`

- Lapisan: compiler/runtime spinel. BUKAN kode Kilau (dibuktikan di bawah). Bukan bug kebenaran.
- Ditemukan: 2026-11-13 ~08:05 WIB, setelah tiga sesi ulang S3 menunjukkan rasio Kilau/Rails turun dari
  1,62x (September) ke 1,20x di c1 dengan Rails yang tidak berubah.
- Bukti (`bench/results/20261113-0805-ab-compiler/`, run berselang-seling lama/baru dalam satu sesi,
  baterai + Low Power Mode, jadi hanya pasangan di dalam satu log yang sebanding):
  - **Kode Kilau September (`2ee4980`) vs sekarang (`27ba1a6`), keduanya dibangun `d1878a068`**: setara.
    S3 c1 1.425 / 1.449 / 1.441 (lama) vs 1.445 / 1.456 / 1.452 req/s (baru). Kode Kilau gugur sebagai penyebab.
  - **Sumber yang SAMA (`2ee4980`), compiler `38dc57dde` vs `d1878a068`**: S3 c1 2.001 / 1.914 / 1.843 vs
    1.456 / 1.461 / 1.474 req/s (compiler lama 26-37% lebih cepat); c16 2.777 / 2.999 / 2.715 vs
    1.850 / 1.601 / 1.682 (50-87% lebih cepat).
  - **Hanya halaman list yang kena.** `GET /_ping`: 6.339 / 6.330 (lama) vs 6.766 / 6.754 (baru) di c1;
    `GET /posts/42`: 5.377 / 5.390 vs 5.555 / 5.541. Di dua skenario itu compiler baru 3-7% lebih CEPAT.
  - **Build dan ukuran, sumber sama:** `spin build blog` 3,95 dtk dan binary 0,82 MB dengan `38dc57dde`;
    ~16,3 dtk dan 1,80 MB dengan `d1878a068` (keduanya di baterai).
- Petunjuk, belum bukti: `sample` 5 dtk di bawah beban c1 pada `/posts`. Di puncak stack binary baru ada yang
  hampir tak muncul di binary lama: `_tlv_get_addr` 327 vs 91 sampel, `madvise` 164 vs 0,
  `__psynch_mutexwait` 147 vs 0, `sp_bytestr` 130 vs 0, `sp_str_byte_len` 61 vs 0. Arah yang ditunjuk:
  jalur String/byte dan alokator (pelepasan memori ke OS, kunci). Halaman list menyusun ~6,8 KB HTML dari
  100 baris lewat `buf <<` dan `Html.escape`; itu yang membedakannya dari dua skenario lain.
- Tidak diketahui: commit mana di antara ~3.260 commit itu; apakah satu perubahan atau akumulasi; apakah
  `-O`/flag build default berubah. Belum dibisect, belum ada repro mikro di luar Kilau.
- Dampak: satu-satunya skenario tempat Kilau kalah dari Rails di bawah konkurensi, dan waktu build yang
  dulu ~2-4 dtk sekarang ~16 dtk.
- **Diukur ulang 2026-11-13 ~14:15 WIB pada `01ef5b4b2`: tidak berubah.** `spin build blog` 15,97 / 15,99 / 16,01 dtk;
  binary 1,98 MB. S3 c1 1.453 / 1.451 / 1.454 req/s (pada `d1878a068`, kondisi daya sama: 1.449 dan 1.429);
  rasio terhadap `kilau-puma` di sesi yang sama 1,17 (kemarin 1,15-1,18).
- **Akar bagian kecepatan (2026-11-14 ~09:15 WIB): BUKAN regresi upstream, melainkan build lokal tanpa optimasi.**
  `~/apps/me/gems/spinel/config.mk` (gitignored, bertanggal 2026-10-18) berisi `COPT=-O0 -g0`, sehingga setiap
  `make install` sejak itu memasang compiler DAN `libspinel_rt.a` yang dibangun `-O0`. Compiler `38dc57dde` pada A/B
  2026-11-13 dibangun di worktree bersih (`-O2`), jadi A/B itu membandingkan `-O2` dengan `-O0`.
  - Repro mikro `repro/k045/list_render.rb` (halaman list tanpa HTTP/SQLite): compiler terpasang 4,7-5,4 dtk,
    `38dc57dde` 1,9-2,4 dtk. Ablasi `repro/k045/ablate/`: hanya `String#gsub` yang melambat (10 juta `gsub` tanpa
    cocok: 0,8-1,1 dtk lama, 2,3-3,2 dtk terpasang); `<<` dan `Integer#to_s` setara. `sample`: `sp_bytestr` dan
    `sp_str_byte_len` (tidak ter-inline) di puncak.
  - Master `020275b35` dibangun bersih di worktree tanpa `config.mk` (`-O2`): `gsub` 1,0-1,1 dtk, setara compiler lama.
    `sp_str.o` terpasang 116 KB vs 160 KB, dan `sp_str_byte_len` out-of-line hanya di arsip terpasang.
  - Halaman list asli, berselang-seling, baterai + Low Power Mode (`bench/results/20261114-0906-ab-runtime-opt/`;
    `old` = compiler terpasang `01ef5b4b2` `-O0`, `new` = master `020275b35` `-O2`): c1 1.292 / 1.080 / 807 vs
    1.948 / 2.020 / 2.029 req/s; c16 1.827 / 1.877 / 1.910 vs 2.858 / 3.077 / 2.813. Angka `-O2` setara
    `38dc57dde` pada 2026-11-13 (1.843-2.001 dan 2.715-2.999). Mesin sedang dipakai sesi lain saat pengukuran.
  - Teori yang gugur: pemindahan `gsub` ke `sp_str_cold.c` (`081f8c282`); salinan lokal `sp_bytestr` tidak mengubah apa pun.
- **Yang TETAP dari upstream:** waktu build dan ukuran. `spin build blog_routes` dengan master `-O2`: 15,1 / 17,8 dtk dan
  1,78 MB (terpasang `-O0`: 17,3-25,5 dtk, 1,96 MB), melawan 3,95 dtk / 0,82 MB pada `38dc57dde`. Belum dibisect.
  Rincian satu binary (`spinel bin/blog_routes.rb -o x`, kedua compiler `-O2`, sumber Kilau sama, sccache mati):
  `38dc57dde` 2,7-2,8 dtk dan 0,86 MB; master `bac2b4d72` 7,1 dtk dan 1,76 MB. Emisi C saja (`-c`): 0,36-0,39 dtk dan
  28.332 baris / 1,89 MB C melawan 1,64-1,71 dtk dan 40.977 baris / 3,01 MB C. Jadi C yang dihasilkan 1,6x lebih besar,
  emisi 4,5x lebih lama, dan sisanya (kira-kira 2,4 dtk -> 5,4 dtk) adalah `cc`. Compiler terpasang `-O0` memperparah
  emisi (7,8 dtk tercatat 2026-11-12).
- **Diukur 2026-11-16 ~21:40 WIB, `81bac3b7e` vs `c892caf09`, keduanya `-O2`, AC (Low Power Mode mati)** (`bench/results/20261116-2150-ab-k045-O2/`):
  tidak ada perbedaan. S3 c1 rata-rata 3.943 (lama) vs 4.002 req/s (baru); c16 4.814 vs 4.772 (selisih <= 1,5%, di dalam
  derau antar-ulangan, p99 setara). `spin build blog_routes` dari bersih (3x): 6,71 / 6,71 / 6,74 dtk (lama) vs
  6,71 / 6,69 / 6,69 dtk (baru), binary 1.758.856 vs 1.757.816 byte; `blog`: 6,81 vs 7,86 dtk (satu run), 1.781.192 vs
  1.780.104 byte. Jadi #11961/#11962 dan commit lain di antaranya tidak menggeser kecepatan, waktu build, maupun ukuran.
  Catatan pembanding: angka mutlak sekarang (AC) ~2x angka 2026-11-14 (baterai + Low Power Mode, S3 c1 ~1.950-2.030),
  jadi jangan dibandingkan lintas kondisi daya. Waktu build 6,7 dtk juga di AC dan kedua sisi memakai sccache hanya untuk
  build compiler, bukan untuk `cc` program (tidak diverifikasi terpisah); dibanding 15,1-17,8 dtk 2026-11-14 (baterai)
  belum bisa disimpulkan sebagai perbaikan. Ukuran binary tetap 1,76 MB, ~2x `38dc57dde` (0,82-0,86 MB): bagian
  ukuran/waktu build K-045 tetap terbuka.
- **Akibat:** semua angka `kilau-spinel` sejak 2026-10-18 (termasuk perbandingan server 2026-11-12/13, FINDINGS §6)
  diukur dengan runtime `-O0` dan perlu diukur ulang setelah compiler dipasang ulang dengan `-O2`.
  **Diukur ulang 2026-11-16 22:24 WIB** (`bench/results/20261116-2200-servers-O2-ac`, `-O2`, AC): S3 c1 `kilau-spinel` 3.999
  req/s (2,15x `kilau-cruby`, 2,46x `rails-puma`), c16 4.809 (0,95x Rails); lihat FINDINGS §6 bagian `-O2` dan AC.
- Status: bagian kecepatan terjelaskan (konfigurasi lokal, tidak ada yang perlu diajukan ke upstream); bagian waktu
  build/ukuran masih terbuka. Langkah berikut: user memasang ulang spinel tanpa `COPT=-O0` (atau `make install COPT=-O2`),
  lalu ukur ulang S3 dan tabel server.


## K-067: variabel lokal yang menunjuk atribut objek, dioper ke fungsi yang memanggil `[]=` padanya, lalu ditulis lagi: "type inference did not converge in 128 rounds"

- Lapisan: compiler (inferensi tipe). Ditemukan 2026-11-21 saat Tugas 3 irisan kedua (sesi/CSRF), dibuat ulang di compiler `2026.10.25+7123 (b1354828a)` pada 2026-11-21 ~15:30 WIB.
- Gejala: `repro/k067_local_attr_index_assign_no_converge.rb` (program murni Ruby, 21 baris, tanpa kode Kilau) mencetak
  `spinel: warning: type inference did not converge in 128 rounds; the output may be built from unsettled types (please report this program)`.
  Binary tetap terbentuk dan mencetak `1`, sama dengan CRuby; yang rusak adalah jaminan tipenya (keluaran dibangun dari tipe yang belum stabil), jadi program yang lebih besar bisa salah diam-diam.
- Bentuk pemicu: `jar = r.session` (atribut objek) -> `tok(jar)` (fungsi yang melakukan `s["csrf"] = ...` pada argumennya) -> `jar["user"] = "7"` (tulis lagi lewat variabel lokal).
- Ablasi yang dijalankan (satu detail dilepas, sisanya sama; 2026-11-21 ~15:30 WIB):
  - `r.session` dipakai langsung, tanpa variabel lokal (`repro/k067b_attr_index_assign_direct_converges.rb`): konvergen, tanpa peringatan.
  - memanggil `jar.put("user", "7")` dengan `def put` menggantikan `def []=` (kedua tempat): konvergen. **Nama `[]=` ikut menentukan**; ini ablasi yang paling informatif.
  - tanpa pemanggilan `tok(jar)`: konvergen. Tanpa tulis kedua `jar["user"] = ...`: konvergen. `tok` diganti tulis `jar["csrf"] = "abc"` langsung (tanpa fungsi): konvergen. Jadi ketiganya (lokal, fungsi, tulis kedua) perlu.
  - Dilaporkan Tugas 3 (tidak diulang di sini): menulis SEBELUM memanggil fungsi juga gagal; ivar awal non-nil juga gagal.
- Akar masalah: **belum ditemukan**. Yang terbukti hanya syarat di atas. Belum dibaca/diinstrumentasi `analyze_infer*.c` untuk menemukan slot mana yang tak berhenti bergeser.
- Klasifikasi: bug compiler (peringatan non-konvergensi; hasil tetap benar pada repro). Belum ada issue/PR di spinel; kandidat perbaikan (pengguna memutuskan).
- Dampak di Kilau dan solusi: handler dan `Page.for` memanggil `request.session[...]` langsung, tidak pernah mengikatnya ke variabel lokal yang kemudian ditulis; stub di `framework/test/session_guard_test.rb` menjelaskannya. `make test` memuat tak satu pun peringatan ini.
- **Ukur ulang 2026-12-12, `2026.11.29+5734 (377c2aebd2)`:** **masih ada**: peringatan `did not converge in 128 rounds` tetap muncul; keluaran program sama dengan CRuby.
- **Ukur ulang 2026-12-23 ~09:25 WITA, `2026.12.22+747 (cf1d36fc5f)`:** peringatan **tidak muncul lagi** pada `k067` maupun `k067b`, keluaran sama dengan CRuby. Commit yang menghilangkannya tidak ditelusuri. Solusi di Kilau (tidak mengikat `request.session` ke lokal) belum dilepas.

## K-068: `OpenSSL::HMAC` dengan kunci `nil` (lewat parameter) atau data `nil` tidak raise di Spinel; CRuby raise TypeError

- Lapisan: paket `openssl` Spinel (`/usr/local/lib/spinel/packages/openssl/openssl/digest.rb`, `HMAC.hexdigest` / `HMAC.digest`). Ditemukan 2026-11-21 saat Tugas 2; diukur ulang ~15:35 WIB di `+7123`.
- Gejala (`repro/k068_hmac_nil_key_does_not_raise.rb`; keluaran CRuby 4.0.6 vs Spinel):
  - `mac(nil, "x")` lewat parameter yang juga menerima String: CRuby `TypeError`; Spinel `4cbc9609...` (HMAC kunci kosong).
  - `HMAC.hexdigest("SHA256", "k", nil)`: CRuby `TypeError`; Spinel `8bb990c4...` (HMAC data kosong).
  - Pemanggilan dengan `nil` literal sebagai kunci: berbeda menurut program. Di program yang parameternya hanya pernah menerima `nil` Spinel raise `TypeError` seperti CRuby (diukur di skrip uji sementara); di `repro/k068...rb` (parameter juga menerima String) ia mengembalikan digest kunci kosong. Perilakunya bergantung pada tipe yang disimpulkan, bukan satu aturan.
- Akar masalah (terukur sebagian): `HMAC.hexdigest` meneruskan `key`/`data` langsung ke `Crypto.hmac_sha256_hex(key, data)` tanpa pemeriksaan nil, dan digest yang keluar sama dengan digest string kosong, jadi `nil` dibaca sebagai `""`. Bagian runtime/FFI di bawahnya tidak dibaca.
- Klasifikasi: divergensi perilaku dengan CRuby di paket stdlib; berbahaya untuk kunci (rahasia kosong menandatangani diam-diam).
- Dampak di Kilau: `Kilau::Session#initialize` raise `ArgumentError` untuk rahasia `nil` atau kosong (tes `nil secret raises` di `framework/test/session_test.rb`), sehingga perilaku sama di kedua runtime. `Password` memvalidasi `nil`/kosong sebelum PBKDF2.
- **Ukur ulang 2026-12-12, `2026.11.29+5734 (377c2aebd2)`:** **masih ada**: kunci `nil` lewat parameter, `nil` literal, dan data `nil` menghasilkan digest tanpa error; CRuby raise TypeError.

- **Perbaikan 2026-12-12:** PR matz/spinel#14890 MERGED 2026-12-13 (`a00b2e6629`, commit `0b14547be4`; gate fork run 48982180516, 24/24 hijau pada basis `485d5505b1`). Akar: class method `HMAC.hexdigest`/`.digest` tidak mengoersi `key`/`data`; `nil` di slot String-atau-nil sampai ke runtime sebagai NULL dan dibaca `""`. Terpasang sejak bump 2026-12-14.

## K-069: method `[]` / `[]=` buatan sendiri (`Kilau::Session`) melebar ke untyped; mengganti nama keduanya menghapus pelebaran itu

- Lapisan: inferensi tipe compiler; pengamatan kinerja, BUKAN bug kebenaran (semua tes lulus). Jawaban untuk R10, lihat di tabel.
- Ditemukan: 2026-11-21 saat Tugas 2; ablasi dijalankan ~15:20 WIB di `+7123` (salinan sementara `framework/`, program uji `Session.new` -> `[]=` -> `[]` -> `to_cookie_value` -> `Session.load`).
- Pengukuran (`spinel --warn-widen`, jumlah peringatan yang menyebut `session/session.rb`; `http/form.rb` dihitung terpisah):
  - dasar: 7 peringatan di `session.rb` (`[]` key dan return, `[]=` key dan value, `delete` key, `replace` data dan return) dan 3 di `form.rb` (return `decode`, param `encode`/`unescape`).
  - `[]` dan `[]=` diganti nama `get`/`set`: 1 peringatan di `session.rb` (`delete` key), 2 di `form.rb`; **return `Form.decode` tidak lagi melebar**, dan `replace` tidak lagi melebar.
  - hanya `[]` diganti: 6 di `session.rb` (`[]=` key dan value dan `replace` tetap). Hanya `[]=` diganti: 5 (`[]` dan `replace` tetap).
  - `Form.decode` dengan konstruksi bertipe (`out = {"" => ""}; out.clear`): TIDAK ada perubahan (7 dan 3 peringatan; return `decode` tetap Hash[untyped, untyped]). Teori "akarnya `out = {}`" (Tugas 2) gugur.
  - `delete` tetap melebar walau `[]`/`[]=` diganti nama; nama `delete` mungkin ikut slot dengan `Hash#delete`, tidak diuji.
- Catatan kompiler pada baseline menyebut `route_trie.rb:36` dan `uri.rb` sebagai sumber nilai yang masuk ke slot `[]=` (`passed 'segment' is untyped`): pemanggil `[]=` lain di program ikut membentuk slot method bernama `[]=` milik `Session`. Pembuktian itu belum ada: upaya membuat repro kecil dua kelas dengan `[]=` yang saling melebarkan (2026-11-21) TIDAK menghasilkan pelebaran lintas-kelas, jadi tidak ada repro minimal; `repro/k069_session_widen.sh` hanya driver non-minimal.
- Repro: `repro/k069_session_widen.sh` (skrip shell, bukan `.rb`, supaya tak ikut perbandingan `repro/*.rb`; bukan repro minimal karena seluruh kerangka dianalisis). Ia menghitung peringatan yang menyebut `session.rb` pada `framework/test/session_test.rb`, lalu pada salinan sementara dengan `[]`/`[]=` diganti `get`/`set` (beserta pemanggil di tes), dan menghapus salinannya. Keluaran terukur 2026-11-21 ~21:19 WIB, `+7123`, dengan skrip yang kini menulis ulang SEMUA titik panggil Session dan berhenti bila ada yang terlewat: **original: 9 peringatan** (`secret` pada `load`, `verified_hex` dan `initialize`; `key` pada `reserved?`; `[]` key dan return; `[]=` key dan value; return `replace`), **renamed: 3** (hanya ketiga `secret`, yang tidak ada hubungannya dengan `[]`/`[]=`). Jadi mengganti nama menghilangkan 6 dari 9. Angka sebelumnya di entri ini (6 menjadi 0, diukur 2026-11-21 ~16:25 WIB) tidak valid dua kali: tes sesi waktu itu lebih pendek, dan skrip lama tidak menulis ulang semua pemanggil (mis. `Kilau::Session.load(...)["k"]`, `rs[...]`, `other[...]`), sehingga bandingannya tidak setara; ulasan CodeRabbit pada PR #3 menunjuknya. (Hitungan 7 di atas memakai program uji lain, yang juga memanggil `delete`.)
- Akar masalah: terukur hanya sampai "mengganti nama `[]`/`[]=` menghilangkan peringatan"; mekanisme penggabungan tidak terbukti. Biaya: lihat R10.
- Klasifikasi: batas inferensi (kinerja). Kilau tidak mengubah nama `[]`/`[]=` karena `session["user_id"]` adalah API Rails-like yang dituju.

## K-070: `OpenSSL::Digest.hexdigest("SHA256", nil)` mengembalikan digest string kosong; CRuby raise TypeError

- Lapisan: paket `openssl` Spinel (`packages/openssl/openssl/digest.rb`). Celah serupa K-068, ditemukan 2026-12-12 saat menelusurinya.
- Repro: `repro/k070_digest_hexdigest_nil.rb`, diukur 2026-12-12 pada `2026.11.29+5734 (377c2aebd2)`: CRuby `TypeError`; Spinel `e3b0c442...` (SHA-256 dari string kosong), tanpa error.
- Akar (terbukti 2026-12-12): class method meneruskan ke `new(name).hexdigest(data)`, dan `#digest(data = nil)` menganggap `nil` berarti "tanpa argumen". Kena juga `.digest`, `.base64digest`, `#digest(nil)` dan `#hexdigest(nil)`; `#base64digest(nil)` memang sama di CRuby. Jalur ini berbeda dari K-068.
- Klasifikasi: divergensi perilaku, salah diam-diam. Status: **PR matz/spinel#14906 MERGED** (`79a61bd679`; susulan untuk argumen Symbol `:__sp_absent`: PR matz/spinel#15123 MERGED 2026-12-14, `715c59d3ae`) (commit `2ef5d447f5`; gate fork run 48988160592, 24/24 hijau pada basis `50e08ceb27`). Terpasang sejak bump 2026-12-14.

## K-071: salt `nil` di `PKCS5.pbkdf2_hmac` dan `KDF.hkdf` raise NoMethodError, bukan TypeError

- Lapisan: paket `openssl` Spinel (`kdf.rb`). Ditemukan 2026-12-12 bersama K-070.
- Repro: `repro/k071_kdf_nil_salt_no_method_error.rb`, diukur pada `377c2aebd2`: keduanya `NoMethodError` di Spinel, `TypeError` di CRuby.
- Akar: belum ditelusuri.
- Klasifikasi: hanya kelas error yang berbeda (program tetap gagal). Status: **belum diperbaiki**.
- **Ukur ulang 2026-12-23 ~09:25 WITA, `2026.12.22+747 (cf1d36fc5f)`:** **TERTUTUP.** matz/spinel#17612 MERGED 2026-12-22; repro identik dengan CRuby (`TypeError`).

## Irisan kedua (sesi, CSRF, autentikasi): fakta desain dan tabel pengukuran

Fakta desain yang harus diketahui pengguna kerangka ini (diperiksa terhadap kode dan `make e2e`, 2026-11-21):

- **Sesi = cookie bertanda tangan, tanpa penyimpanan di server.** Isinya `<hex(Form.encode)>.<hex HMAC-SHA256>` dengan nama `kilau_session`, `Path=/; HttpOnly; SameSite=Lax; Max-Age=1209600` (14 hari). Konsekuensi: **keluar (`POST /logout`) hanya mengosongkan salinan di klien.** Cookie lama yang disalin sebelum keluar tetap sah selama umurnya: server memaksa umur mutlak 14 hari sejak tulis terakhir (payload memuat waktu terbit `_iat`, kunci cadangan yang tak bisa dibaca/ditulis kode aplikasi; cookie lebih tua dari `Session::MAX_AGE`, bertanggal lebih dari 60 dtk di depan, atau tanpa stempel dimuat sebagai sesi kosong; stempel diperbarui tiap cookie ditulis ulang, jadi hanya berubah bila sesi berubah). Tak ada pencabutan, tak ada penghitung sisi server, dan **tak ada rotasi kunci**: mengganti rahasia mengeluarkan semua orang. Menutupnya butuh penyimpanan sesi di server (di luar irisan ini). Isi cookie TIDAK dienkripsi, hanya ditandatangani: jangan simpan rahasia di sesi (hanya `user_id` dan token CSRF).
- **`Kilau::Session::Guard` membungkus dispatcher apa pun** (`Guard.wrap(dispatcher, app_context)`), jadi dispatcher hasil `kilau gen routes` tidak berubah. Opt-in: aktif bila konfigurasi punya `session.secret` atau `session.enabled`. Tanpa rahasia, hanya lingkungan bernama persis `development` (satu peringatan stderr) dan `test` (diam) memakai kunci bawaan; SEMUA nama lain (`production`, `staging`, `Production`, ...) menolak boot dengan `Config::Error` (itu untuk biner Spinel; di bawah `Kilau::RackApp`, hanya CRuby, aplikasi dibangun pada request pertama, jadi rahasia yang hilang baru menimbulkan `Config::Error` di sana dan server Rack menjawab 500, bukan gagal boot), dan di luar keduanya rahasia minimal 32 byte (`openssl rand -hex 32`). `KILAU_SESSION_SECRET` menimpa berkas (`make e2e` menjalankan satu putaran dengan itu: tanpa peringatan).
- **Pemeriksaan CSRF terjadi sebelum routing**: `PUT /posts` tanpa token menjawab 403, bukan 405. Verb yang diperiksa adalah verb kawat (mengganti dengan `_method` tidak menghindarinya). Token ada di sesi (`csrf`) dan dikirim sebagai kolom form `authenticity_token`.
- **Templat menerima satu argumen `page`** (`Kilau::Page`: `user_email`, `token`, `layout`), bukan dua string, karena argumen layout harus ada di setiap templat yang meng-extend-nya. `Page.for(request)` memanggil `Csrf.token(request.session)` langsung (K-067).
- **Pemilihan layout per platform** (`web`/`app`/`android`/`ios`) belum ada; `Page#layout` selalu `"web"`. Rancangan dan hasil spike ada di `docs/HANDOFF.md`.
- `require_login` hanya memeriksa `session["user_id"]` tak kosong: user yang dihapus dari DB dengan cookie hidup tetap lolos (belum ada penghapusan user). Pendaftaran terbuka dan membocorkan "email sudah terdaftar" (sengaja); login tidak.

Tabel pengukuran (`bench/session_cost.sh`; blog `-O2` bawaan, 8 worker (`SPINEL_WORKERS=8`), pool 5, `KILAU_ENV=production`, `GET /posts` dengan 100 post; oha 10 dtk x 3 ulangan, terbaik dari tiga, req/s; p50/p99 ms dari ulangan terbaik). Compiler `2026.10.25+7123 (b1354828a)`. **Mesin dipakai bersama pekerjaan lain (load average 4-9) selama sesi 2-4, jadi bandingkan baris hanya di dalam satu sesi dan dengan hati-hati.** Daya: hanya sesi 4 tercatat di berkas yang disimpan (`bench/results/20261121-0859-session/meta.txt`: baterai, 78% di awal dan 77% di akhir, Low Power Mode mati); keadaan daya sesi lain tidak tercatat di berkas yang disimpan. **Hanya sesi 4 punya berkas mentah yang dikomit; sesi 1-3 (dan pengukuran jumlah worker) berasal dari versi skrip yang lebih lama dan hanya ada di prosa ini dan di laporan tugas, jadi kesimpulan bertumpu pada sesi 4.**

| Sesi | beban awal | cookie | c1 req/s (p50/p99) | c16 req/s (p50/p99) |
|---|---|---|---|---|
| 1 (skrip lama, tanpa berkas tersimpan; beban tak dicatat) | - | tanpa | 2.570,7 (0,37/0,56) | 2.830,9 (5,45/12,40) |
| | | valid | 2.478,7 (0,39/0,55) | 2.686,2 (5,16/18,95) |
| | | rusak | 2.347,0 (0,41/0,61) | 2.844,7 (5,35/12,77) |
| 2 (skrip lama, tanpa berkas tersimpan; beban ~6) | 5,9 | tanpa | 1.376,4 (0,68/1,30) | 2.255,0 (4,70/37,13) |
| | | valid | 1.349,7 (0,70/1,24) | 2.072,9 (5,28/38,14) |
| | | rusak | 1.340,9 (0,69/1,26) | 2.181,8 (5,48/34,57) |
| 4 (berkas dikomit; baris berselang-seling, beban awal ~7,5) | 7,6 | tanpa | 1.232,0 (0,71/1,76) | 2.402,1 (6,09/18,65) |
| | | valid | 1.200,7 (0,72/2,09) | 2.404,4 (5,69/21,52) |
| | | rusak | 1.173,4 (0,74/2,19) | 2.539,2 (5,99/14,82) |

Sesi 3 (urut per baris, beban ~7) dibuang: ulangan baris pertama jatuh 2.302 -> 1.614 -> 1.352 di tengah jalan (beban berubah). Pembacaan: di c1 urutan tanpa cookie > cookie valid > cookie rusak muncul di semua sesi, dengan selisih valid 1,9-3,6% dan rusak 2,6-8,7% di bawah tanpa cookie (sesi 4, yang dikomit: valid 2,5%, rusak 4,8%); di c16 selisihnya di dalam derau antar-ulangan (satu ulangan c16 sampai 20% di atas lainnya dalam sesi 4). Cookie rusak sedikit lebih lambat dari valid di c1 (dugaan, tidak diuji: sesi baru + token baru + `Set-Cookie`). Satu HMAC verifikasi ~1-1,4 us (R8), jadi biaya sesi yang terukur lebih besar dari HMAC itu sendiri; sumbernya tidak dipisahkan (pencarian email user di DB untuk nav, decode form, token).

Biaya login (`POST /login`, token dan sandi benar), per sesi (jumlah ulangan: 3; hanya sesi 4 berkas dikomit):

| Sesi | 5 login berurutan (curl, dtk) | oha c1 login/s (3 ulangan) | oha c8 login/s (3 ulangan) |
|---|---|---|---|
| 1 (tanpa berkas) | 0,750-0,765 | 1,4 [1,4 1,4 1,4] | 4,2 [3,9 3,6 4,2], p50 1.762 ms, p99 3.563 ms |
| 2 (tanpa berkas) | 1,029-1,051 | 1,1 [1,0 1,1 1,0] | 4,4 [3,7 4,4 4,0] |
| 3 (tanpa berkas) | 1,171-1,213 | 1,1 [0,9 1,0 1,1] | 4,5 [3,6 4,5 4,0] |
| 4 (dikomit) | 0,856-0,868 | 1,1 [1,1 0,9 0,8] | 2,8 [2,7 2,8 2,8], p50 2.856 ms, p99 5.829 ms |

Jawaban untuk pertanyaan "8 worker, ~640 ms PBKDF2 per login": **satu proses menopang jauh di bawah 8/0,64 = 12,5 login/dtk**: 2,8 login/dtk di sesi 4 (satu-satunya yang berkas mentahnya dikomit, mesin dibebani, load average ~8) dan 4,2-4,5 di sesi 1-3 (tanpa berkas tersimpan; sekitar 3x satu worker). Pengukuran tambahan tanpa berkas tersimpan (urut, beban tak dicatat, ulangan 3) mengubah `SPINEL_WORKERS`: 1 worker 1,6 login/s di c8 (c1 1,5), 4 worker 3,0 (c1 1,5), 8 worker 4,4 (c1 1,5). Naiknya tidak linear; penyebabnya (jumlah core efektif, kunci GC/alokator, thread Spinel) TIDAK diuji. Satu login memakai ~0,64 dtk CPU untuk PBKDF2 saja (R8) dan 0,86 dtk di sesi 4 (dikomit, mesin dibebani; sesi lama tanpa berkas: 0,75-1,2 dtk); selama itu worker yang melayaninya tidak melayani request lain di thread itu. Pelajaran: jangan taruh login di proses yang sama dengan halaman latensi-rendah tanpa membatasi laju, atau turunkan `DEFAULT_ITERATIONS`.
