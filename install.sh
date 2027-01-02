#!/data/data/com.termux/files/usr/bin/bash
REPO_USER="semih155"
REPO_NAME="termux-downloader"
BRANCH="main"
RAW="${TT_RAW:-https://raw.githubusercontent.com/$REPO_USER/$REPO_NAME/$BRANCH}"
FALLBACK_VERSION="3.9.3"

fail() { echo; echo "❌ $1"; echo "   Sorun düzelince aynı kurulum komutunu tekrar yapıştırabilirsin, kaldığı yerden devam eder."; exit 1; }

echo "══════════════════════════════════════"
echo "   TERMUX OTOMATİK İNDİRİCİ - KURULUM"
echo "   Geliştirici: Samiullah Dilsuz"
echo "══════════════════════════════════════"
export DEBIAN_FRONTEND=noninteractive

echo "[1/5] Paketler güncelleniyor..."
pkg update -y -o Dpkg::Options::="--force-confold" || fail "pkg update başarısız. İnterneti kontrol et (gerekirse:  termux-change-repo)."
pkg upgrade -y -o Dpkg::Options::="--force-confold" || echo "⚠️  pkg upgrade tamamlanamadı, devam ediliyor..."

echo "[2/5] Gerekli programlar kuruluyor..."
pkg install -y python ffmpeg termux-api curl nodejs aria2 unzip openssl-tool || fail "Programlar kurulamadı."

echo "[3/5] Python paketleri kuruluyor (yt-dlp, telethon)..."
pip install -U yt-dlp yt-dlp-ejs telethon || fail "pip paketleri kurulamadı."

echo "[4/5] Script indiriliyor..."
mkdir -p "$HOME/bin" "$HOME/.shortcuts"
TMPF="$HOME/.termux-downloader-install.tmp"
curl -fsSL "$RAW/termux-url-opener" -o "$TMPF" || { rm -f "$TMPF"; fail "Script indirilemedi (GitHub'a ulaşılamadı ya da dosya yok)."; }
if ! bash -n "$TMPF" 2>/dev/null || ! grep -q "menu_main" "$TMPF"; then rm -f "$TMPF"; fail "İndirilen dosya geçerli bir script değil."; fi
mv -f "$TMPF" "$HOME/bin/termux-url-opener"
chmod +x "$HOME/bin/termux-url-opener"
cp "$HOME/bin/termux-url-opener" "$HOME/.shortcuts/termux-url-opener"
chmod +x "$HOME/.shortcuts/termux-url-opener"
# Paylaş menüsü ~/bin/termux-url-opener dosyasını çalıştırır; widget için ~/.shortcuts'a da konur.
# Komutlar: `indir` (menü) ve `telegram` (Telegram indirici) aynı scripti çalıştırır.
for k in indir telegram; do
    ln -sf "$HOME/bin/termux-url-opener" "$HOME/bin/$k"
    ln -sf "$HOME/bin/termux-url-opener" "$PREFIX/bin/$k"
done
V=$(curl -fsSL --max-time 8 "$RAW/VERSION" 2>/dev/null | tr -d ' \r\n')
case "$V" in [0-9]*.[0-9]*.[0-9]*) ;; *) V="$FALLBACK_VERSION" ;; esac
echo "$V" > "$HOME/.termux-downloader-version"

[ -s "$HOME/.termux-downloader-cover.jpg" ] || curl -fsSL "$RAW/kapak.jpg" -o "$HOME/.termux-downloader-cover.jpg" 2>/dev/null || rm -f "$HOME/.termux-downloader-cover.jpg"

echo "[5/5] Depolama izni isteniyor..."
termux-setup-storage || true
echo
echo "✅ Kurulum tamamlandı! (v$V)"
echo "   • Depolama izni penceresi çıkarsa  İzin ver  'e bas."
echo "   • Menü için:               indir"
echo "   • Telegram indirici için:  telegram"
echo "   • Link paylaşıp Termux'u seçince otomatik indirir."
