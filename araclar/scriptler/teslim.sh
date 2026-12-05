#!/usr/bin/env bash
# Kullanim: ./araclar/scriptler/teslim.sh <proje> <intra-repo-klasoru>
#   Ornek: ./araclar/scriptler/teslim.sh libft ~/teslim_libft
# Once kontrol.sh calisir; KO varsa durur. Sonra Projects/<proje>/ icini
# intra reposunun KOKUNE kopyalar (.o, .a ve gizli dosyalar haric). Commit/push SEN yaparsin.

set -u
KOK="$(cd "$(dirname "$0")/../.." && pwd)"
PROJE="${1:-}"
HEDEF="${2:-}"
if [ -z "$PROJE" ] || [ -z "$HEDEF" ]; then
	echo "Kullanim: $0 <proje> <intra-repo-klasoru>"; exit 1
fi
PDIR="$KOK/Projects/$PROJE"
[ -d "$PDIR" ] || { echo "Proje yok: $PDIR"; exit 1; }
[ -d "$HEDEF/.git" ] || { echo "$HEDEF bir git reposu degil. Once: git clone <intra-adresi> $HEDEF"; exit 1; }
[ "$(cd "$HEDEF" && pwd)" = "$KOK" ] && { echo "Hedef bu repo olamaz"; exit 1; }

if ! "$KOK/araclar/scriptler/kontrol.sh" "$PROJE"; then
	echo
	echo "!! Kontrolde KO var, kopyalama yapilmadi. Duzelt ve tekrar dene."
	exit 1
fi

echo "== $HEDEF temizleniyor (.git haric)"
find "$HEDEF" -mindepth 1 -maxdepth 1 ! -name '.git' -exec rm -rf {} +
echo "== Kopyalaniyor"
(cd "$PDIR" && find . -mindepth 1 -maxdepth 1 ! -name '.*' ! -name '*.o' ! -name '*.a' -exec cp -r {} "$HEDEF"/ \;)
echo "== $HEDEF icerigi:"
ls -la "$HEDEF"
echo
echo "Simdi: cd $HEDEF && make && make && make fclean && norminette"
echo "Sonra: git add -A && git commit -m \"$PROJE\" && git push"
