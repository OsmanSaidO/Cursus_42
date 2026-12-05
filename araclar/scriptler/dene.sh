#!/usr/bin/env bash
# Kullanim: ./araclar/scriptler/dene.sh <isim> [proje]
#   araclar/testler/main_<isim>.c dosyasini Projects/<proje>/ft_*.c ile derler ve calistirir.
#   Ornek: ./araclar/scriptler/dene.sh strlen
#   Testte bsd/string.h kullaniyorsan: BSD=1 ./araclar/scriptler/dene.sh strlcpy

set -u
KOK="$(cd "$(dirname "$0")/../.." && pwd)"
ISIM="${1:-}"
PROJE="${2:-libft}"
PDIR="$KOK/Projects/$PROJE"
MAIN="$KOK/araclar/testler/main_$ISIM.c"
CIKTI="/tmp/dene_$ISIM"

if [ -z "$ISIM" ]; then
	echo "Kullanim: $0 <isim> [proje]   (ornek: $0 strlen)"
	ls "$KOK/araclar/testler/" 2>/dev/null | sed -n 's/^main_\(.*\)\.c$/  \1/p'
	exit 1
fi
[ -f "$MAIN" ] || { echo "Bulunamadi: $MAIN"; exit 1; }

EK=""
[ "${BSD:-0}" = "1" ] && EK="-lbsd"

echo "== Derleniyor: main_$ISIM.c + Projects/$PROJE/ft_*.c"
if ! cc -Wall -Wextra -Werror -g -I "$PDIR" "$MAIN" "$PDIR"/ft_*.c -o "$CIKTI" $EK; then
	echo "== DERLEME HATASI (yukaridaki ilk hatadan basla)"
	exit 1
fi

echo "== Calisiyor"
"$CIKTI"
KOD=$?
echo "== Cikis kodu: $KOD"

if command -v valgrind >/dev/null 2>&1; then
	echo "== valgrind"
	valgrind --leak-check=full --errors-for-leak-kinds=all --error-exitcode=42 -q "$CIKTI" >/dev/null
	if [ $? -eq 42 ]; then echo "== valgrind: SORUN VAR (yukaridaki mesajlara bak)"; else echo "== valgrind: temiz"; fi
else
	echo "== (valgrind kurulu degil: sudo apt install valgrind)"
fi
rm -f "$CIKTI"
