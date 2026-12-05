# Subject okuma ve teslim

## Bir subject nasıl okunur?

Her yeni projede subject'i baştan sona oku ve aşağıdaki tabloyu o proje için doldur.
Libft'in cevapları örnek olarak yazılı.

| Subject'teki bölüm | Sorulacak soru | Libft v19.3 |
|---|---|---|
| Common Instructions | Genel kurallar neler? | Norm, çökme ve sızıntı yok, `cc -Wall -Wextra -Werror`, relink yok, `$(NAME) all clean fclean re` |
| AI Instructions | Yapay zekâyı nerede kullanabilirim? | Önce kendin düşün, hazır cevap isteme |
| Program name | Ne üretilecek? | `libft.a` |
| Files to submit | Hangi dosyalar teslim edilecek? | `Makefile`, `libft.h`, `ft_*.c` **ve** `README.md` (README başka bir bölümde isteniyor!) |
| External functions | Hangi hazır fonksiyonları kullanabilirim? | Part 1: hiçbiri (calloc/strdup → `malloc`) · Part 2–3: fonksiyona göre `malloc`, `free`, `write` |
| Libft authorized | Kendi libft'imi kullanabilir miyim? | n/a (projenin kendisi bu) |
| Technical considerations | Projeye özel kurallar neler? | Global değişken yok · yardımcı fonksiyonlar `static` · her şey kök dizinde · kullanılmayan dosya yok · `ar` kullanılacak, libtool yasak · `libft.a` kök dizinde oluşacak |
| Mandatory | Zorunlu kısım ne? | 43 fonksiyon (23 + 11 + 9) |
| Bonus | Bonus var mı? | Bu sürümde yok (linked list zorunlu kısımda) |
| Readme Requirements | README'de neler olmalı? | İlk satır italik ve hazır cümle · Description · Instructions · Resources (+ AI kullanımı) · kütüphanenin ayrıntılı açıklaması |
| Submission | Teslimde nelere dikkat edilmeli? | Dosyalar **kök dizinde**, isimleri doğru. Değerlendirmede küçük bir değişiklik istenebilir |

> "Files to submit" satırı her zaman tam liste değildir. Subject'in **tamamını** oku.

Fonksiyon tablolarında her fonksiyon için şunlara bak: **Prototype** (birebir aynısı yazılmalı) · **Return value**
(hata durumunda ne döner, genelde `NULL`) · **External functs** (o fonksiyonda izin verilen hazır fonksiyonlar).

## Kök dizin ne demek?

Reponun en üst klasörü. Teslim reposunu `git clone` ile indirip `ls` yazdığında şunlar **doğrudan** görünmeli:

```
Makefile  README.md  ft_atoi.c  ft_bzero.c  ...  libft.h
```

`src/` ya da `include/` gibi alt klasörler olmamalı. `make` çalıştırıldığında `libft.a` da aynı yerde oluşmalı.

## Teslim adımları

Intra'nın git sunucusuna genelde sadece kampüs ağından erişilir. Bu yüzden teslimi kampüste yap.

**1. Son kontrol**
```bash
cd ~/Cursus_42 && git pull
./araclar/scriptler/kontrol.sh libft          # Özet: 0 KO olmalı
```
Elle de kontrol et:
- [ ] `libft.h` ve `Makefile` dosyalarını kendin yazdın ve her satırını açıklayabiliyorsun
- [ ] `Projects/libft/README.md`: login doğru, AI kullanımı gerçeği anlatıyor, `<!-- TODO -->` satırları silinmiş
- [ ] `02_libft_yol_haritasi.md` → "Değerlendirmeye hazırlık" bölümündeki sorulara cevap verebiliyorsun

**2. Intra reposunu indir (bir kere)**

Intra'da libft proje sayfasındaki git adresini kopyala (`git@vogsphere...` ile başlar):
```bash
git clone <intra-git-adresi> ~/teslim_libft
```

**3. Kopyala, kontrol et, gönder**
```bash
cd ~/Cursus_42
./araclar/scriptler/teslim.sh libft ~/teslim_libft
cd ~/teslim_libft
ls -la                          # sadece: Makefile libft.h README.md ft_*.c (+ .git)
make && make && make fclean     # ikinci make hiçbir şey derlememeli
norminette
git add -A && git commit -m "libft" && git push
```

**4. Gerçekten gitti mi?** Değerlendiricinin göreceği hali boş bir klasöre indirip kontrol et:
```bash
rm -rf /tmp/kontrol && git clone <intra-git-adresi> /tmp/kontrol && cd /tmp/kontrol && ls && make; cd ~
```

**5. Sonrası:** Intra'da değerlendirme talep et. Değerlendirmede kendi test main'lerini kullanabilirsin, subject buna izin veriyor.
Puan tam değilse hatayı `Projects/libft/` içinde düzelt ve 1. adımdan tekrar başla.

## Yeni bir proje açarken

```bash
cd ~/Cursus_42 && git pull
mkdir -p Projects/<proje>
# subject'i araclar/belgeler/<proje>_subject.pdf olarak kaydet, yukarıdaki tabloyu doldur
```
Libft kullanılabilen projelerde (Libft authorized: yes) libft'in kaynak dosyalarını ve Makefile'ını
`Projects/<proje>/libft/` klasörüne kopyala. Projenin Makefile'ı önce libft'i derlemeli.
