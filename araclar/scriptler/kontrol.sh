#!/usr/bin/env bash
# Kullanim: ./araclar/scriptler/kontrol.sh [proje]     (varsayilan: libft)
# Subject'in teknik kurallarini kontrol eder. Kodun dogrulugunu TEST ETMEZ.

set -u
KOK="$(cd "$(dirname "$0")/../.." && pwd)"
PROJE="${1:-libft}"
PDIR="$KOK/Projects/$PROJE"
KO=0
ok()  { echo "  [ OK ] $1"; }
ko()  { echo "  [ KO ] $1"; KO=$((KO + 1)); }
bil() { echo "  [ -- ] $1"; }

[ -d "$PDIR" ] || { echo "Klasor yok: $PDIR"; exit 1; }
echo "== $PROJE kontrolu ($PDIR)"

# --- 1. Dosyalar ---
echo "-- Dosyalar"
for f in Makefile README.md; do
	[ -s "$PDIR/$f" ] && ok "$f var" || ko "$f yok ya da bos"
done
if [ "$PROJE" = "libft" ]; then
	[ -s "$PDIR/libft.h" ] && ok "libft.h var" || ko "libft.h yok ya da bos"
	FAZLA=$(cd "$PDIR" && find . -mindepth 1 \( -name '.*' -prune \) -o -print \
		| sed 's|^\./||' | grep -vE '^(Makefile|libft\.h|README\.md|ft_[A-Za-z0-9_]+\.c)$' \
		| grep -vE '\.(o|a)$')
	if [ -n "$FAZLA" ]; then ko "Teslim edilmeyecek dosya/klasor var: $(echo $FAZLA)"; else ok "Fazla dosya yok"; fi
	SAYI=$(ls "$PDIR"/ft_*.c 2>/dev/null | wc -l)
	bil "ft_*.c sayisi: $SAYI / 43"
fi

# --- 2. Makefile icerigi ---
echo "-- Makefile"
MK="$PDIR/Makefile"
if [ -s "$MK" ]; then
	for kural in all clean fclean re '\$\(NAME\)'; do
		grep -qE "^$kural[[:space:]]*:" "$MK" && ok "kural: $(echo $kural | tr -d '\\')" || ko "kural eksik: $(echo $kural | tr -d '\\')"
	done
	for bayrak in -Wall -Wextra -Werror; do
		grep -q -- "$bayrak" "$MK" && ok "bayrak $bayrak" || ko "bayrak $bayrak yok"
	done
	grep -qE '(^|[^a-z])cc([^a-z]|$)' "$MK" && ok "derleyici cc" || ko "cc kullanilmiyor"
	grep -qw 'ar' "$MK" && ok "ar kullaniliyor" || ko "ar bulunamadi"
	grep -qw 'libtool' "$MK" && ko "libtool YASAK" || ok "libtool yok"
	grep -q 'std=c99' "$MK" && ko "-std=c99 YASAK" || true
else
	ko "Makefile bos, derleme kontrolleri atlandi"
fi

# --- 3. Derleme, relink, clean/fclean (gecici kopyada) ---
if [ -s "$MK" ]; then
	echo "-- Derleme (gecici kopyada)"
	TMP=$(mktemp -d)
	cp -r "$PDIR"/. "$TMP"/
	rm -f "$TMP"/*.o "$TMP"/*.a
	if (cd "$TMP" && make >/tmp/kontrol_make.log 2>&1); then
		ok "make basarili"
		if [ "$PROJE" = "libft" ]; then
			[ -f "$TMP/libft.a" ] && ok "libft.a kok dizinde olustu" || ko "libft.a kok dizinde yok"
		fi
		IKINCI=$(cd "$TMP" && make 2>&1)
		if echo "$IKINCI" | grep -qE '(^|[[:space:]])(cc|gcc|clang|ar)[[:space:]]'; then
			ko "RELINK: ikinci make yeniden derledi"
		else
			ok "relink yok"
		fi
		if [ "$PROJE" = "libft" ] && [ -f "$TMP/libft.a" ]; then
			GLOB=$(nm "$TMP/libft.a" 2>/dev/null | awk '$2 ~ /^[BDCG]$/ {print $3}')
			[ -n "$GLOB" ] && ko "global degisken: $(echo $GLOB)" || ok "global degisken yok"
			DIS=$(nm -u "$TMP/libft.a" 2>/dev/null | awk '{print $NF}' | grep -v '^ft_' \
				| grep -vE '^(malloc|free|write|_.*)$' | sort -u)
			[ -n "$DIS" ] && ko "izin verilmeyen dis fonksiyon: $(echo $DIS)" || ok "dis fonksiyonlar: sadece malloc/free/write"
		fi
		(cd "$TMP" && make clean >/dev/null 2>&1)
		ls "$TMP"/*.o >/dev/null 2>&1 && ko "make clean .o dosyalarini silmedi" || ok "make clean"
		(cd "$TMP" && make fclean >/dev/null 2>&1)
		ls "$TMP"/*.a >/dev/null 2>&1 && ko "make fclean kutuphaneyi silmedi" || ok "make fclean"
		(cd "$TMP" && make re >/dev/null 2>&1) && ok "make re" || ko "make re basarisiz"
	else
		ko "make BASARISIZ:"
		tail -15 /tmp/kontrol_make.log | sed 's/^/        /'
	fi
	rm -rf "$TMP"
fi

# --- 4. Norminette ---
echo "-- Norminette"
if command -v norminette >/dev/null 2>&1; then
	NORM=$(cd "$PDIR" && norminette 2>&1 | grep -v ': OK!$')
	[ -z "$NORM" ] && ok "norminette" || { ko "norminette hatalari:"; echo "$NORM" | sed 's/^/        /'; }
else
	bil "norminette kurulu degil (python3 -m pip install --user norminette)"
fi

# --- 5. README ---
if [ -s "$PDIR/README.md" ]; then
	echo "-- README"
	head -1 "$PDIR/README.md" | grep -qE '^\*This project has been created as part of the 42 curriculum by .+\*$' \
		&& ok "ilk satir italik ve dogru" || ko "ilk satir subject'teki italik cumle degil"
	for b in Description Instructions Resources; do
		grep -qiE "^#+ .*$b" "$PDIR/README.md" && ok "bolum: $b" || ko "bolum eksik: $b"
	done
	grep -q 'TODO' "$PDIR/README.md" && ko "README'de TODO kalmis" || ok "TODO yok"
fi

echo "== Ozet: $KO KO"
[ $KO -eq 0 ]
