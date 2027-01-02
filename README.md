# Termux Otomatik İndirici

Telefondaki **Termux** ile **TikTok, YouTube, X, Facebook** ve **Telegram**'dan video/müzik indirir, TikTok'un çevrimdışı önbelleğindeki videoları kurtarır. Geliştirici: **Samiullah Dilsuz**

## 📲 Sıfırdan kurulum (komple kopyala-yapıştır)

**Önce:** [Termux](https://f-droid.org/packages/com.termux/) ve **Termux:API** uygulamalarını **aynı yerden** (F-Droid ya da [GitHub](https://github.com/termux/termux-app/releases)) kur. Play Store sürümü çalışmaz.

**Sonra Termux'u aç ve şu tek bloğu yapıştır:**

```bash
pkg update -y && pkg install -y curl && curl -fsSL https://raw.githubusercontent.com/semih155/termux-downloader/main/install.sh | bash
```

Depolama izni penceresi çıkınca **İzin ver**'e bas. Kurulum yaklaşık 5-10 dakika sürer ve her şeyi kendisi kurar.

| Komut | Ne yapar |
|---|---|
| `indir` | İndirme menüsünü açar |
| `telegram` | Telegram indiricisini açar (ilk seferde bir kere giriş yapılır, sonra hep kayıtlı kalır) |
| Paylaş → Termux | Linki otomatik indirir (t.me linkleri Telegram indiriciye gider) |

> Telegram için ilk seferde [my.telegram.org](https://my.telegram.org) adresinden alınan **API ID** ve **API HASH** istenir. Bilgiler sadece telefonda, `~/.telegram-indir` içinde saklanır.
> TikTok önbellek kurtarma (menü 8, 9) için telefonda **root** gerekir.

---

## ▶️ Kullanım

### Otomatik mod (paylaş menüsü)
1. TikTok, YouTube, X vb. uygulamada videonun **Paylaş** düğmesine bas.
2. Listeden **Termux**'u seç.
3. İndirme başlar. Hiçbir şey sormaz.

> TikTok linkleri varsayılan olarak **video** iner. İstersen Ayarlar'dan müzik (mp3) yapabilirsin.
> Uzun videolarda (5 dk üstü) kalite sorar.

### Manuel mod
Termux'ta şunu yaz:

```bash
indir
```

Açılan menü:

| Seçenek | Ne işe yarar |
|---|---|
| Link yapıştır ve indir | Linki yapıştır, **video / mp3 / ikisi birden** seç |
| TikTok kayıtlı klasörlerim | TikTok'ta kaydettiğin klasörleri toplu indir |
| Başarısız indirmeleri tekrar dene | İnternet yüzünden inmeyenleri tekrar dener |
| TikTok hesabı (giriş) | Kendi hesabındaki klasörler için giriş |
| Site çerezleri | YouTube, X, Facebook ve diğer siteler için çerez |
| Ayarlar | Klasör, deneme sayısı, Wi-Fi, isim etiketi, kapak resmi, uyumlu mp4 vb. |
| Güncelle | Scripti ve yt-dlp'yi günceller |
| TikTok önbelleğinden kaydet | TikTok'un çevrimdışı önbelleğindeki videoları (root gerekir) onarıp `TermuxIndirilenler/TikTok/Onbellek` içine mp4 olarak kaydeder. Eksik ya da bozuk (oynatılamaz) videoları kaydetmez ve ayrıca sayar. Bitince sorarsa önbellek kopyalarını silebilir (onay ister) |
| Kaydedilen TikTok videolarını kontrol et | Önceden kaydedilen videoları tarar, oynatılamayanları silmeden `Hatali` klasörüne taşır |

---

## 🆕 3.8.0

| Menü | Ne yapar |
|---|---|
| 11 | TikTok'ta beğendiklerini en son beğenilenden eskiye indirir (son 20 / 50 / hepsi), inenleri atlar |
| 12 | Ayar, koleksiyon, kapak ve çerezleri parolalı tek dosyaya yedekler / geri yükler (Telegram oturumu hariç) |
| 13 | Eksik paket, izin, Termux:API ve root kontrolü, eksikleri kurar |

Kapak resmi repoda `kapak.jpg` olarak durur ve telefonda yoksa geri getirilir. Ayarlar > 13'ten değiştirince GitHub'a yükleme sorulur. Repo herkese açıksa resim de herkese açıktır.

---

## ⏬ Paylaşım sırası (3.9.0)

Art arda paylaşılan videolar tek ekranda sırayla iner. YouTube dönüştürme ve etiketleme arkada yapılır. İlk ekran kapanırsa kalanlar sonraki paylaşımda devam eder.

---

## 🎵 TikTok kayıtlı klasörler (toplu indirme)

1. Menüden **TikTok hesabı → sessionid yapıştır** ile giriş yap.
   - tarayıcıdan tiktok.com'a gir, hesabına giriş yap
   - Chrome (bilgisayar): `F12 → Application → Cookies → https://www.tiktok.com` içinden **sessionid** değerini kopyala
   - **Şifre istenmez.** sessionid hesabına giriş anahtarıdır, kimseyle paylaşma.
2. **TikTok kayıtlı klasörlerim → Klasör ekle** de.
   TikTok'ta: Profil → Kaydedilenler → klasörü aç → Paylaş → Bağlantıyı kopyala → buraya yapıştır.
3. Klasör için **Video / Müzik (mp3) / Video + mp3** seç. Seçim **hatırlanır**, istediğin zaman değiştirebilirsin.
4. Klasörü seçip **İndir** de. Daha önce inenler atlanır.

---

## 📁 İndirilenler nereye gidiyor?

`Download/TermuxIndirilenler/` içinde:

```
TikTok/            videolar
Muzik/TikTok/      mp3'ler
YouTube/  Twitter/  Facebook/  <site adı>/
```

Dosyalar galeriye ve müzik uygulamasına otomatik eklenir. mp3 ve mp4 etiketlerinde sanatçı olarak **Samiullah Dilsuz** yazar (Ayarlar'dan değiştirilebilir).

---

## 📺 Videolar her telefonda oynasın (Uyumlu mp4)

**3.8.1:** Dönüştürme yalnızca YouTube videolarına uygulanır. TikTok ve diğer siteler olduğu gibi kalır.

YouTube gibi sitelerde en yüksek kalite bazen **VP9/AV1 + Opus** gelir. Bu bazı telefonlarda "desteklenmiyor" hatası verir. Script bunu otomatik çözer:

1. Önce **H.264 + AAC** (her telefonun oynattığı format) tercih eder. Çevirme gerekmez, hızlıdır.
2. İndirme bitince dosyayı kontrol eder. Uyumsuzsa ffmpeg ile **H.264 + AAC mp4**'e çevirir (Snaptube'un verdiği format).

Ayarlar → **Uyumlu mp4** ile açılır/kapanır (varsayılan: açık).
Not: Çevirme gerektiğinde telefon işlemcisine göre uzun sürebilir. YouTube'da H.264 en fazla 1080p'dir, 4K için çevirme gerekir.

---

## 🍪 Her siteden indirme, YouTube "bot değilsin" hatası

Script TikTok'la sınırlı değil: YouTube, X (Twitter), Facebook ve yt-dlp'nin desteklediği (1000+) siteden indirir.

YouTube bazen **"Sign in to confirm you're not a bot"** der. Sırayla dene:
1. **VPN'i kapat** ya da başka ülkeye geç. VPN IP'leri sık engellenir.
2. `pkg install nodejs` (kurulum scripti zaten kurar). Script bunu otomatik kullanır.
3. Olmadı: `indir` → **Site çerezleri → YouTube** ile çerez ekle. Ana hesabını değil, **yedek bir Google hesabını** kullan.

Çerez dosyası (cookies.txt) nasıl alınır: tarayıcıda *Get cookies.txt LOCALLY* eklentisini kur (telefonda Kiwi Browser), siteye giriş yap, **Export** de, dosyayı İndirilenler'e kaydet, menüden yolunu yaz. Aynı bölümden X, Facebook ve herhangi başka site için de çerez eklenebilir.

---

## 🎚 Varsayılan kalite

YouTube ve uzun videolarda kalite sorulunca **Enter = 360p**. Başka bir sayı yazarsan o kalite iner. Varsayılanı Ayarlar → **Varsayılan kalite**'den değiştirebilirsin (360 / 480 / 720 / 1080 / en yüksek).

---

## 🔁 İnternet kesilirse / yavaşsa

- İnternet koparsa **bekler**, bağlantı gelince **kaldığı yerden devam eder** (kısmi dosya korunur). 1 saate kadar bekler, Termux'u kapatma.
- Kopmalar deneme hakkından sayılmaz. Gerçek hatalarda **4 kez** (Ayarlar'dan değişir) bekleyerek yeniden dener.
- 2. denemede yt-dlp'yi kendi günceller (TikTok/YouTube sık değişir).
- İnmeyenler **başarısızlar listesine** düşer, menüden tekrar denenir. Kısmi dosya orada da korunur.
- **Hız:** Aynı anda **16 parça** iner (Ayarlar → *Paralel parça sayısı*). Ek olarak *aria2c çoklu bağlantı* açılabilir (`pkg install aria2`). Not: hız en çok internet hattına ve sunucuya bağlıdır; paralel bağlantı sunucu tek bağlantıyı yavaşlatıyorsa işe yarar.
- İstersen **sadece Wi-Fi'de indir** ayarını aç.

---

## 🛠 Sorun giderme

| Sorun | Çözüm |
|---|---|
| `indir` komutu bulunamıyor | `ln -sf ~/bin/termux-url-opener $PREFIX/bin/indir` çalıştır |
| Paylaş menüsünde Termux çıkmıyor | `ls ~/bin/termux-url-opener` ile dosyayı kontrol et, yoksa kurulum komutunu tekrar çalıştır |
| İndirme hata veriyor | Termux'ta `pip install -U yt-dlp` çalıştır |
| Depolama hatası | `termux-setup-storage` çalıştır, izin ver |
| TikTok klasörü inmiyor | Menüden giriş (sessionid) yenile, sonra tekrar dene |
| Hatanın ayrıntısı | `cat ~/.termux-downloader-last.log` |

Ayarlar `~/.termux-downloader.conf` dosyasında durur. Güncelleme ayarlarına dokunmaz.

---

## 🔄 Güncelleme
Script günde bir kez kendini kontrol eder ve otomatik günceller. Elle güncellemek için `indir` → **Güncelle**.

## 🗑 Kaldırma
```bash
rm -f ~/bin/termux-url-opener ~/bin/indir ~/.shortcuts/termux-url-opener ~/.termux-downloader*
```

---

## 🏷️ İsim ve kapak resmi

İndirilen ve önbellekten kaydedilen tüm dosyalara (mp4 ve mp3) ayarlardaki isim; sanatçı, albüm sanatçısı, besteci, yazar ve telif alanlarına yazılır. Açıklama, link ve kanal bilgisi silinir (Ayarlar > 15 ile kapatılabilir). Kapak resminin (ya da bir klasörün) yolunu Ayarlar > 13'e bir kere yazarsın, yol hatırlanır ve her seferinde oradan alınır. Klasör yazarsan içindeki en yeni resim kullanılır. Yol yazmazsan telefonun dosya seçicisi açılır (Termux:API gerekir). Seçili değilse indirmeden önce sorar. Etiketleme videoyu yeniden çevirmez.

---

## ✈️ Telegram indirici

Termux'ta `telegram` yaz ya da `indir` menüsünden **10**'u seç. Kanal linki ya da tekli mesaj linki (`t.me/kanal/123`) yapıştır. İlk girişten sonra oturum kayıtlı kalır, bir daha kod sorulmaz. Dosyalar `TermuxIndirilenler/Telegram/<kanal adı>` içine iner. Yarım kalan indirmeler kaldığı yerden devam eder.

## 🐦 Twitter/X

Twitter/X'ten inen video ve seslere isim etiketi ve kapak resmi eklenmez, dosyalar olduğu gibi bırakılır. Diğer tüm siteler (TikTok, YouTube, Facebook, genel siteler, Telegram) eskisi gibi etiketlenir.

## 🔒 Ekran kapalıyken indirme

Uzun sürebilecek işler (tek link indirme, TikTok koleksiyonu/profili, TikTok önbelleğinden kaydetme, Telegram indirici) `termux-wake-lock` kullanır: başlarken kilidi tutar, iş bitince (başarılı ya da hatalı) otomatik bırakır.

## 🧩 Ses/görüntü birleşmemiş dosyalar

yt-dlp bazen görüntü ve sesi birleştiremeden format numaralı (`Ad.f134.mp4` gibi) yarım bir dosya bırakabilir. Script artık her indirmeden sonra bunu kontrol eder: düzgün birleşmiş hâli zaten varsa fazlalık kopyayı siler; yoksa sesi otomatik tamamlamaya çalışır, olmazsa dosyayı silmeden "başarısız indirmeler" listesine ekler (menü 3 ile tekrar denenir). Menü **11) Eksik/kopya video dosyalarını tara** ile tüm kütüphaneni tek seferde tarayıp eski kopyaları temizleyebilir, sesi eksik kalan dosyaları listeleyebilirsin.

