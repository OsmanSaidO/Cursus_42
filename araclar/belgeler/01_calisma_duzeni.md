# Çalışma düzeni

## Repo yapısı

```
Cursus_42-/                     ← GitHub: OsmanSaidO/Cursus_42-
├── Projects/
│   └── libft/                  ← SADECE teslim edilecekler: Makefile, libft.h, README.md, ft_*.c
└── araclar/                    ← teslim EDİLMEYEN her şey
    ├── belgeler/               ← bu notlar (+ subject PDF'leri, git'e gitmez)
    ├── scriptler/              ← dene.sh, kontrol.sh, teslim.sh
    └── testler/                ← test main'lerin (main_xxx.c)
```

Bu repo senin **çalışma masan**. Puanlanan yer ise intra'daki teslim reposu (vogsphere).
Teslim günü `Projects/libft/` klasörünün **içi**, teslim reposunun **köküne** kopyalanır (bkz. `03_teslim.md`).

> Repo şu an **public** görünüyor. 42 kodunu herkese açık tutmamak için GitHub'da
> Settings → Danger Zone → Change visibility → **Private** yap.

## Her oturum

```bash
cd ~/Cursus_42
git pull                                  # başlarken: diğer bilgisayardaki değişiklikleri al
# ... çalış ...
git add -A && git commit -m "ne yaptım" && git push    # kalkmadan önce
```

| Komut | Ne yapar |
|---|---|
| `git status` | Hangi dosyalar değişti? |
| `git diff` | Satır satır neler değişti? |
| `git log --oneline` | Geçmiş commit'ler |
| `git restore dosya` | Kaydedilmemiş değişikliği geri alır (⚠️ geri dönüşü yok) |

`pull` sırasında "divergent branches" hatası alırsan bir kere şunu çalıştır: `git config --global pull.rebase false`

## SSH anahtarları

- `~/.ssh/id_ed25519.pub` → **açık** anahtar. GitHub'a (ve teslim için intra'ya) eklenir.
- `~/.ssh/id_ed25519` → **gizli** anahtar. Kimseye verilmez.
- Her bilgisayarın kendi anahtarı olur. Kayıtlı anahtarları https://github.com/settings/keys adresinde görebilirsin.
- `Permission denied (publickey)` hatası alırsan: `cat ~/.ssh/id_ed25519.pub` çıktısını GitHub'a ya da intra'ya ekle. Test için: `ssh -T git@github.com`

## Kampüs bilgisayarında ilk kurulum (bir kere)

```bash
ssh-keygen -t ed25519 -C "kampus"          # anahtar yoksa; tüm sorulara Enter
cat ~/.ssh/id_ed25519.pub                  # → GitHub'a ekle (gerekirse intra'ya da)
git clone git@github.com:OsmanSaidO/Cursus_42-.git ~/Cursus_42
chmod +x ~/Cursus_42/araclar/scriptler/*.sh
```

## Scriptler

| Komut | Ne yapar |
|---|---|
| `./araclar/scriptler/dene.sh strlen` | `araclar/testler/main_strlen.c` dosyasını tüm `ft_*.c` ile derler, çalıştırır, valgrind varsa sızıntıyı da kontrol eder |
| `./araclar/scriptler/kontrol.sh libft` | Subject kurallarını kontrol eder: dosya listesi, Makefile kuralları, relink, global değişken, yasak fonksiyon, norminette |
| `./araclar/scriptler/teslim.sh libft ~/teslim_libft` | Önce kontrol eder, sonra sadece teslim dosyalarını intra reposuna kopyalar |

Scriptleri sadece yardımcı araç olarak kullan, kodunu kendin anlayarak yaz.
`dene.sh` tüm `ft_*.c` dosyalarını birlikte derler. Bu yüzden yarım kalmış, derlenmeyen bir dosya varsa önce onu düzelt.

## Araçlar

- `norminette dosya.c`: Norm kontrolü. Kampüs bilgisayarlarında kurulu gelir.
  Evde kurmak için: `python3 -m pip install --user norminette`
- `valgrind --leak-check=full ./program`: Bellek sızıntısı kontrolü. Kurulum: `sudo apt install valgrind`
- VS Code'da 42 header: "42 Header" eklentisi. Kullanıcı adını `osoy`, e-postayı `osoy@student.42kocaeli.com.tr` olarak ayarla.

## Yapay zekâ kullanımı

Subject'in AI kuralları: önce kendin düşün, hazır cevap isteme, öğrendiğin şeyi anlatabilir ol.
Claude'u şunlar için kullan: kavram açıklaması (pointer, memmove, Makefile), yazdığın kodda hatanın **yerini ve sebebini** bulmak, değerlendirmeye hazırlık soruları.
Teslim edeceğin kodu Claude'a yazdırma. README'deki "AI usage" kısmına ne için kullandığını dürüstçe yaz.
