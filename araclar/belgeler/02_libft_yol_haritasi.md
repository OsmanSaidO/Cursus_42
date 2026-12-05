# Libft yol haritası

Subject: **Libft v19.3** · Program: `libft.a` · Teslim: `Makefile`, `libft.h`, `ft_*.c`, `README.md`

Bu dosyada **çözüm kodu yok**. Her fonksiyon için şunlar var: ne yaptığı, dikkat edilecekler
(çoğu soru şeklinde, cevabı sen bulacaksın) ve neyi test edeceğin. Değerlendirmede her satırı
anlatacaksın. Kodu kendin yazmadıysan bu mümkün olmaz.

Bitirdiğin maddeyi `[ ]` → `[x]` yap, commit'le.

---

## Durum

▶ **Şu an:** Adım 0 (`libft.h` iskeleti) → ardından `ft_isalpha`

| Bölüm | Fonksiyon sayısı | Durum |
|---|---|---|
| Adım 0: libft.h iskeleti | — | ⏳ |
| A. Karakter (is/to) | 7 | ⏳ (isalpha, isalnum başlandı) |
| B. String | 8 | |
| C. Bellek | 6 | |
| D. malloc'lu libc | 2 | |
| E. Makefile | — | |
| F. Çıktı (fd) | 4 | |
| G. Yeni string üretenler | 7 | |
| H. Bağlı liste | 9 | |
| **Toplam** | **43** | |

---

## Her fonksiyon için döngü

1. `Projects/libft/ft_xxx.c` dosyasını yaz (42 header'ı + `#include "libft.h"`).
2. Prototipini `libft.h`'e ekle.
3. Test main'ini **proje klasörünün dışına** yaz: `araclar/testler/main_xxx.c`
   (kalıp: `araclar/testler/main_ornek.c`).
4. Çalıştır: `./araclar/scriptler/dene.sh xxx`
   Bu script derler, çalıştırır ve valgrind kuruluysa bellek sızıntısını da kontrol eder.
5. `norminette Projects/libft/ft_xxx.c`
6. Takıldığın ya da emin olmadığın yer varsa kodu Claude'a göster. Hazır kod isteme, hatayı açıklatıp kendin düzelt.
7. `git add -A && git commit -m "ft_xxx" && git push`

> Test main'leri `Projects/libft/` içine **girmez**. Subject kullanılmayan dosya teslim etmeyi yasaklıyor.

## Her dosyada geçerli kurallar

- Global değişken **yasak**.
- Yardımcı fonksiyon gerekiyorsa aynı dosyada `static` olarak tanımla. `libft.h`'e yazılmaz.
- Dosya `cc -Wall -Wextra -Werror` ile **uyarısız** derlenmeli.
- Norm: fonksiyon başına en fazla 25 satır, dosya başına en fazla 5 fonksiyon, satır başına en fazla 80 sütun, tek satırda tek değişken tanımı, `for` yasak.
- Çökme (segfault, double free), sızıntı veya Norm hatası **0 puan** demek.

---

## Adım 0: `libft.h` iskeleti (şimdi)

`ft_isalnum` içinde `ft_isalpha`'yı çağıracaksan header'a **şimdiden** ihtiyacın var.
Bu yüzden header'ı en sona bırakmak yerine baştan kuruyoruz ve her fonksiyonla birlikte büyütüyoruz.

İçinde olacaklar, sırasıyla:
1. 42 header'ı
2. Include guard: `#ifndef LIBFT_H` / `# define LIBFT_H` / … / `#endif`
   ❓ Aynı header iki kere include edilirse guard olmadan ne olur?
3. `# include <stddef.h>` (`size_t` için). Başka bir şeye ihtiyaç olursa o zaman ekle.
4. Prototipler, her biri `;` ile biter. Tip ile isim arasında **TAB** olmalı.
5. Part 3'e gelince `t_list` struct'ı (subject s.14, Norm biçiminde).

Prototipleri nereden alacaksın:
- **Part 1:** `man 3 strlen` gibi man sayfalarından. Başına `ft_` ekle. `restrict` geçiyorsa **sil** (subject bunu yasaklıyor).
- **Part 2 ve 3:** Subject'teki "Prototype" satırlarından, **birebir**. ⚠️ `ft_lstsize` bu sürümde `unsigned int` döndürüyor.

`"libft.h"` (tırnak) = "proje klasöründe ara" · `<stddef.h>` (köşeli parantez) = "sistem header'ı"

---

# PART 1: libc fonksiyonları

Dış fonksiyon **yok**. Tek istisna: D bölümündeki ikisi `malloc` kullanır.

## A. Karakter fonksiyonları

`int` alır, `int` döner. Önce `man ascii` tablosuna bak.
Subject kuralı: beş `is` fonksiyonu eşleşme varsa **1**, yoksa **0** döndürmeli.

- [ ] `ft_isalpha`: harf mi?
- [ ] `ft_isdigit`: `'0'`–`'9'` mu?
- [ ] `ft_isalnum`: harf ya da rakam mı? 💡 Yazdığın iki fonksiyonu kullanabilirsin.
- [ ] `ft_isascii`: 0–127 aralığında mı?
- [ ] `ft_isprint`: basılabilir mi? ❓ 32 (boşluk) ve 127 (DEL) basılabilir mi?
- [ ] `ft_toupper` / `ft_tolower` ❓ Harf değilse ne döner? ❓ `'a' - 'A'` kaç?

Dikkat: sayı yerine `'a'` yaz, kod daha okunur olur. `c` bir `int`, yani -1 ya da 300 de gelebilir.
**Test:** -1'den 255'e kadar her değeri orijinaliyle karşılaştır. `is` fonksiyonlarında orijinal 1024 gibi bir değer dönebilir, bu yüzden "ikisi de sıfır mı / ikisi de sıfırdan farklı mı" diye kontrol et.

## B. String fonksiyonları

- [ ] `ft_strlen`: dönüş tipi `size_t`.
- [ ] `ft_strchr`: ilk eşleşmenin adresi, yoksa `NULL`.
  ❓ `c == '\0'` ise ne döner? ❓ `c` neden `(char)` olarak karşılaştırılır? ❓ `const char *` alıp `char *` döndürmek için ne gerekir?
- [ ] `ft_strrchr`: son eşleşme.
- [ ] `ft_strncmp`: en fazla `n` karakter karşılaştırır. Fark `(unsigned char)` olarak hesaplanır. ❓ `n == 0` ise?
- [ ] `ft_strlcpy`: en fazla `size - 1` karakter kopyalar ve `'\0'` koyar. **Her zaman** `strlen(src)` döndürür. ❓ Neden?
- [ ] `ft_strlcat` ⚠️ en çok hata yapılan fonksiyon. `size`, `dst`'nin **toplam** kapasitesi.
  Kağıtta çöz: `dst="abc"`, `src="defgh"`, `size=6` → `dst` ne olur, ne döner? Peki `size=2` ise?
- [ ] `ft_strnstr`: `big`'in ilk `len` karakterinde `little`'ı arar. ❓ `little` boşsa? ❓ Eşleşme `len`'i taşarsa?
- [ ] `ft_atoi`: boşlukları atla (9–13 ve 32), **tek** işaret oku, rakamları oku, rakam olmayan ilk karakterde dur.

**Test:** Orijinallerle karşılaştır. `strchr` için dönen adresleri `%p` ile yazdır. strlcpy/strlcat/strnstr glibc'de yok:
`#include <bsd/string.h>` ekleyip `-lbsd` ile derle (`sudo apt install libbsd-dev`), ya da beklenen değeri man sayfasından kendin hesapla.
atoi için dene: `"42"`, `"  -42abc"`, `"+-5"`, `"--5"`, `""`, `"2147483647"`, `"-2147483648"`.

## C. Bellek fonksiyonları

`void *` alırlar. İçeride `unsigned char *` ile bayt bayt çalış. `'\0'`'da **durmazlar**, tam `n` bayt işlerler.

- [ ] `ft_memset`: dönüş `s`. ❓ `int c`'nin hangi kısmı yazılır?
- [ ] `ft_bzero` 💡 Bir satırda, başka bir fonksiyonu çağırarak.
- [ ] `ft_memcpy`: bellek bölgeleri çakışırsa davranış tanımsız.
- [ ] `ft_memmove` ⭐ Değerlendirmede neredeyse kesin sorulur. Kağıda çiz: `"0123456789"` dizisinde `src = s`, `dst = s + 2`, `n = 5`.
  ❓ `dst > src` ise kopyalamaya hangi uçtan başlamalısın?
- [ ] `ft_memchr`, `ft_memcmp`: `(unsigned char)` ile karşılaştır.

**Test:** İki buffer hazırla. Birine orijinali, diğerine kendi fonksiyonunu uygula, sonucu `memcmp` ile karşılaştır. Dönüş adresini de kontrol et. memmove'da iki yönlü çakışmayı da dene.

## D. malloc kullanan iki fonksiyon

- [ ] `ft_strdup` ❓ Kaç bayt ayırırsın?
- [ ] `ft_calloc`: `nmemb * size` bayt ayırır ve sıfırlar.
  ❓ Çarpım `size_t`'yi taşarsa ne olur? 💡 Bölme işlemi taşmaz, `SIZE_MAX` ile düşün.
  ⚠️ **Subject kuralı:** `nmemb` ya da `size` 0 ise `NULL` değil, `free()` edilebilecek geçerli bir pointer döndürmeli.

**Test:** Dönen her şeyi `free` et. `dene.sh` valgrind ile sızıntıyı gösterir.

## E. Makefile (Part 1 bittiğinde)

Subject'in istedikleri: `NAME = libft.a` · derleyici `cc` · bayraklar `-Wall -Wextra -Werror` · kurallar `$(NAME) all clean fclean re` ·
kütüphane `ar` ile oluşturulacak (libtool yasak) · `libft.a` Makefile ile aynı klasörde · **relink olmayacak**.

Öğrenmen gerekenler: değişkenler (`SRCS`, `OBJS = $(SRCS:.c=.o)`) · `hedef: bağımlılıklar` + **TAB** ile başlayan komut ·
`%.o: %.c` kalıp kuralı · `$<` ve `$@` · `ar rcs` (r, c ve s harfleri ne demek?) · `.PHONY`

Kontrol: `./araclar/scriptler/kontrol.sh libft`. İkinci `make` hiçbir şey derlememeli.

---

# PART 2: Ek fonksiyonlar

## F. Çıktı fonksiyonları (sadece `write`)

- [ ] `ft_putchar_fd` ❓ `write` adres ister. `c`'nin adresini nasıl verirsin?
- [ ] `ft_putstr_fd` 💡 İki yöntem var: karakter karakter yazmak ya da tek `write` çağrısı. Farkını anlatabilmelisin.
- [ ] `ft_putendl_fd`
- [ ] `ft_putnbr_fd` ❓ Basamakları soldan sağa nasıl yazarsın (özyineleme)? ⚠️ `INT_MIN`: `-n` int'e sığmaz. ❓ `0` için ne yazılır?

**Test:** `0`, `42`, `-42`, `INT_MAX`, `INT_MIN`. fd 2'ye yazdığını `./program 2>/dev/null` ile gizleyip farkı gör.

## G. Yeni string üreten fonksiyonlar (malloc)

- [ ] `ft_substr` ❓ `start >= strlen(s)` ise boş string `""` döner. ❓ `len` kalan karakterden fazlaysa kaç bayt ayırırsın?
- [ ] `ft_strjoin`
- [ ] `ft_strtrim` 💡 `ft_strchr` ve `ft_substr` işine yarar.
- [ ] `ft_itoa`: önce basamakları say, sonra string'i sondan başa doğru doldur. `0`, negatif sayılar ve `INT_MIN`'i dene.
- [ ] `ft_strmapi` (**yeni** string döner) / `ft_striteri` (**yerinde** değiştirir). Fonksiyon pointer'ı kullanırlar.
- [ ] `ft_split` ⭐ En zor fonksiyon.
  1. Kelimeleri say (yan yana ayırıcılar, baştaki ve sondaki ayırıcılar boş kelime üretmez).
  2. `kelime_sayısı + 1` elemanlı dizi ayır, son eleman `NULL`.
  3. Kelimeleri kopyala.
  4. ⚠️ Arada bir malloc başarısız olursa o ana kadar ayrılan **her şeyi** free et ve `NULL` dön.
  5. 25 satırı aşacak, `static` yardımcı fonksiyonlara böl.
  Kenar durumlar: `""`, `"   "`, `"tek"`, `",,a,,b,,"`

**Test:** Sonuçları `printf("[%s]\n", ...)` ile yazdır. Köşeli parantezler baştaki/sondaki boşlukları görünür yapar. Sonra hepsini free et.

---

# PART 3: Bağlı liste

`t_list` struct'ını subject'ten `libft.h`'e ekle.

```
lst ─► [content|next] ─► [content|next] ─► [content|NULL]
```

- [ ] `ft_lstnew`
- [ ] `ft_lstadd_front` ❓ Neden `t_list **` alıyor?
- [ ] `ft_lstsize`: dönüş tipi `unsigned int`.
- [ ] `ft_lstlast` ❓ Liste boşsa?
- [ ] `ft_lstadd_back` ❓ Liste boşsa?
- [ ] `ft_lstdelone`: `del(content)` ve ardından `free(node)`. Sonraki düğüme dokunmaz.
- [ ] `ft_lstclear` ⚠️ Düğümü free etmeden önce `next`'i bir değişkende sakla. En sonda `*lst = NULL` yap.
- [ ] `ft_lstiter`
- [ ] `ft_lstmap` ❓ Arada malloc başarısız olursa yeni listeyi **ve** `f`'nin ürettiği içeriği nasıl temizlersin?

**Test:** `ft_lstnew(ft_strdup("a"))` ile 3 düğümlü bir liste kur. Boyutunu ve son düğümü yazdır, listeyi gez. En sonda `ft_lstclear(&l, free)` çağır ve valgrind ile kontrol et.

---

## Değerlendirmeye hazırlık

- memcpy ile memmove arasındaki fark (çizerek göster) · bellek fonksiyonlarında neden `unsigned char` kullanılıyor
- strlcpy/strlcat neden `src`'nin uzunluğunu döndürüyor · calloc'ta taşma kontrolü ve 0 durumu
- split'te malloc başarısız olursa ne oluyor · lstclear'da `next` neden önce saklanıyor
- Makefile'ın her satırı · relink nedir · statik (`.a`) ile dinamik (`.so`) kütüphane arasındaki fark
- Küçük bir değişiklik istenebilir (ör. "putnbr'yi 16'lık tabanda yazdır"). Kodunu anladıysan birkaç dakikalık iş.
