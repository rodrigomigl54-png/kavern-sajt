# KAVERN – postavljanje sajta na Mint Hosting (kavern.rs)

Uputstvo ide redom, korak po korak. Ne preskačite korake.

---

## 0. Pre nego što počnete – šta je ovaj sajt

| Pitanje | Odgovor |
|---|---|
| Tehnologija | Statički sajt: HTML5 + CSS3 + čist JavaScript. Nema frameworka i nema „build“ alata. |
| Backend (PHP, Node.js…) | **Nema.** Ništa ne treba pokretati na serveru. |
| Baza podataka (MySQL…) | **Nije potrebna.** Ne pravite bazu. |
| Promenljive okruženja (.env) | **Nisu potrebne.** Na sajtu nema lozinki ni ključeva, pa paket nema ni `.env` fajl. |
| Slanje mejlova sa servera (SMTP) | **Nije potrebno.** Forma otvara WhatsApp ili mejl program posetioca sa već popunjenom porukom. Poruka stiže na `kavern.odrzavanje@gmail.com` iz mejla posetioca. |
| Spoljne usluge | Google Fonts (slova Inter i Montserrat), `wa.me` (WhatsApp linkovi). Za njih ne treba nalog. |
| Da li radi na deljenom (shared) hostingu | **Da.** Statički sajt radi na svakom hostingu. `.htaccess` fajl je pisan za Apache i LiteSpeed, koje koristi većina deljenih hostinga u Srbiji. |

> **Šta nisam mogao da proverim:** sajt Mint Hostinga nije bio dostupan iz okruženja u kome je paket pravljen. Zato su nazivi menija ispod dati za **cPanel**, najčešći kontrolni panel, sa alternativom za **DirectAdmin** i **Plesk**. Tačne podatke za vaš nalog (adresu panela, nameservere, IP adresu servera) imate u **mejlu dobrodošlice od Mint Hostinga** i u samom panelu. Gde god u uputstvu piše **[iz vašeg panela]**, uzmite podatak odatle.

---

## 1. Šta je u paketu

```
KAVERN-COMPLETE-DEPLOYMENT.zip
├── kavern-website-upload.zip   ← OVO otpremate na hosting (korak 3)
├── website/                    ← isti fajlovi, neraspakovani (za FTP, korak 3B)
│   ├── .htaccess               ← HTTPS, www → bez www, bezbednost, keš (skriven fajl!)
│   ├── index.html
│   ├── style.css
│   ├── script.js
│   ├── favicon.svg, favicon.ico, apple-touch-icon.png
│   ├── robots.txt, sitemap.xml
│   └── images/ (8 fotografija)
├── KAVERN-HOSTING-INSTRUCTIONS.md   ← ovo uputstvo
├── README.md                        ← kratak opis paketa
└── docs/
    ├── IZMENE-SAJTA.md              ← kako se menjaju cene, telefon, mejl
    └── SHA256SUMS.txt               ← kontrolni zbirovi fajlova
```

**Glavni `index.html` mora da bude direktno u `public_html`**, a ne u nekom podfolderu.

---

## 2. Prijava u Mint Hosting kontrolni panel

1. Otvorite mejl dobrodošlice od Mint Hostinga. U njemu su adresa kontrolnog panela, korisničko ime i lozinka **[iz vašeg panela]**.
   - Najčešće je u pitanju klijentska zona na sajtu hostinga, pa dugme **„Login to cPanel“** (ili DirectAdmin/Plesk) pored vašeg hosting paketa.
2. Proverite da je domen **kavern.rs** naveden kao **glavni domen (primary domain)** hosting paketa.
   - Ako nije: cPanel → **Domains** → **Create A New Domain** → upišite `kavern.rs`, a za Document Root ostavite `public_html`. Ako panel ponudi poseban folder (npr. `public_html/kavern.rs`), u koracima 3 i 4 koristite **taj** folder umesto `public_html`.

---

## 3. Otpremanje sajta (upload)

### 3A. Preko File Managera (preporučeno)

1. cPanel → **Files** → **File Manager**.
   - DirectAdmin: **System Info & Files** → **File Manager**. Plesk: **Files**.
2. Uđite u folder **`public_html`**. To je web root, folder u kome sajt mora da se nalazi.
   - Plesk ga zove `httpdocs`, a DirectAdmin `domains/kavern.rs/public_html`.
3. Ako u folderu već postoje fajlovi koje je postavio hosting (npr. `index.html`, `default.html`, `index.php` sa porukom „Coming soon“), **obrišite ih**. Folder `cgi-bin` i fajl `.well-known` (ako postoji) **ne dirajte**.
4. Uključite prikaz skrivenih fajlova: dugme **Settings** (gore desno) → čekirajte **Show Hidden Files (dotfiles)** → **Save**. Bez toga nećete videti `.htaccess`.
5. Kliknite **Upload** i izaberite fajl **`kavern-website-upload.zip`**. Uzimate ga iz raspakovanog `KAVERN-COMPLETE-DEPLOYMENT.zip`, **ne** sam `KAVERN-COMPLETE-DEPLOYMENT.zip`. Sačekajte 100%.
6. Vratite se u `public_html`, desnim klikom na `kavern-website-upload.zip` izaberite **Extract**, a za odredište ostavite **`/public_html`** → **Extract Files**.
7. Proverite da u `public_html` sada direktno stoje:
   `.htaccess`, `index.html`, `style.css`, `script.js`, `favicon.svg`, `favicon.ico`, `apple-touch-icon.png`, `robots.txt`, `sitemap.xml` i folder `images` sa 8 slika.
   - Ako vidite **`public_html/website/index.html`** ili neki drugi podfolder, otpremili ste pogrešan ZIP. Premestite fajlove (**Select All → Move**) direktno u `public_html`.
8. Obrišite `kavern-website-upload.zip` iz `public_html`, jer na serveru više nije potreban.

### 3B. Preko FTP-a (ako File Manager pravi problem)

1. Podatke za FTP (server, korisničko ime, lozinka, port 21) imate u mejlu dobrodošlice ili u cPanel → **FTP Accounts** **[iz vašeg panela]**.
2. U programu FileZilla se povežite i otvorite `public_html` na desnoj strani.
3. Na levoj strani otvorite folder **`website`** iz paketa, označite **sve njegove fajlove i folder `images`** (ne sam folder `website`) i prevucite ih u `public_html`.
4. U FileZilli uključite **Server → Force showing hidden files** da biste proverili da je `.htaccess` otpremljen.

### Prava pristupa (permissions)

Uobičajeno je da su folderi **755**, a fajlovi **644**. File Manager ovo podesi sam. Ako sajt prijavi grešku **403 Forbidden**, proverite prava u File Manageru: desni klik → **Change Permissions**.

---

## 4. Baza podataka i promenljive okruženja

**Ništa od ovoga ne radite.** Sajt nema bazu, PHP ni `.env`. Ako panel ponudi WordPress ili „Website Builder“, **ne instalirajte ih** u `public_html`, jer bi pregazili sajt.

---

## 5. Povezivanje domena kavern.rs sa hostingom

Ovde postoje dve situacije. Pogledajte gde je domen registrovan.

### Situacija A – domen je kupljen kod Mint Hostinga, zajedno sa hostingom
Domen je obično već povezan. Proverite u klijentskoj zoni: **Domeni → kavern.rs → Nameservers**. Tu treba da stoje Mint-ovi nameserveri **[iz vašeg panela / mejla dobrodošlice]**. Ako stoje, idite na korak 6.

### Situacija B – domen je kupljen kod drugog registra (.rs registar)
Imate dva načina. Koristite **samo jedan**.

**B1 – promena nameservera (preporučeno, najjednostavnije)**
1. Prijavite se kod registra gde ste kupili domen.
2. Otvorite **kavern.rs → Nameserveri / DNS serveri**.
3. Upišite nameservere Mint Hostinga tačno kako piše u mejlu dobrodošlice **[iz vašeg panela]**, npr. `ns1.<mint-domen>` i `ns2.<mint-domen>`. **Ne izmišljajte ih**, uzmite ih iz mejla.
4. Sačuvajte. Za .rs domene promena obično važi za nekoliko sati, a najviše 24–48 h.

**B2 – samo DNS zapisi (ako nameserveri ostaju kod registra)**
U DNS zoni domena kod registra podesite:

| Tip | Naziv (Host) | Vrednost | TTL |
|---|---|---|---|
| A | `@` (ili `kavern.rs`) | **IP adresa vašeg hosting servera [iz vašeg panela]** | 3600 |
| CNAME | `www` | `kavern.rs` | 3600 |

- IP adresu servera nalazite u cPanel-u, u desnoj koloni **General Information → Shared IP Address**, ili u mejlu dobrodošlice.
- Ako već postoje A zapisi za `@` ili `www` sa drugom IP adresom, **izmenite ih**. Nemojte dodavati duple.
- Postojeće **MX** zapise **ne dirajte**, ako ih ima.

### Kako proveriti da je domen povezan
Otvorite <https://dnschecker.org>, upišite `kavern.rs`, izaberite **A** i kliknite **Search**. Kada većina lokacija pokazuje IP adresu vašeg servera, domen je povezan.

---

## 6. SSL sertifikat (HTTPS) – aktivacija

SSL mora da radi **pre nego što pošaljete link bilo kome**.

1. Sačekajte da domen pokazuje na server (korak 5).
2. cPanel → **Security** → **SSL/TLS Status**.
   - DirectAdmin: **Account Manager → SSL Certificates → Free & automatic certificate from Let's Encrypt**.
   - Plesk: **SSL/TLS Certificates → Let's Encrypt**.
3. Čekirajte **kavern.rs** i **www.kavern.rs**, pa kliknite **Run AutoSSL** (ili **Issue / Request**).
4. Posle nekoliko minuta oba naziva treba da imaju zeleni katanac / status **„AutoSSL Domain Validated“**.
   - Ako piše da domen ne pokazuje na server, DNS još nije proradio (korak 5). Sačekajte nekoliko sati i ponovite.
5. Ako Mint Hosting ne nudi besplatan Let's Encrypt/AutoSSL, napišite podršci: *„Molim aktivaciju besplatnog SSL sertifikata za kavern.rs i www.kavern.rs.“*

### HTTPS i www preusmerenje – već podešeno
Fajl `.htaccess` iz paketa već radi sledeće, i to je testirano na Apache serveru:

| Kada posetilac otvori | Završi na |
|---|---|
| `http://kavern.rs` | `https://kavern.rs/` |
| `http://www.kavern.rs` | `https://kavern.rs/` |
| `https://www.kavern.rs` | `https://kavern.rs/` |
| `https://kavern.rs/index.html` | `https://kavern.rs/` |

Glavna adresa sajta je **`https://kavern.rs`**, bez www.

- U cPanel-u **nemojte** dodatno uključivati **Domains → Force HTTPS Redirect** niti **Redirects**, jer `.htaccess` to već radi.
- Ako posle aktivacije SSL-a browser javi **„Too many redirects“**, panel ima uključeno sopstveno preusmerenje. Isključite ga (Force HTTPS Redirect), a `.htaccess` ostavite.
- Dok SSL nije aktiviran, `.htaccess` već šalje posetioce na `https://`, pa browser prikazuje upozorenje o sertifikatu. To je normalno do koraka 6. Zato SSL aktivirajte odmah.

### HSTS (opciono, posle nedelju dana)
Kada HTTPS radi bez problema bar nekoliko dana, u `.htaccess` možete ukloniti `#` ispred reda `Header always set Strict-Transport-Security ...`. Tada browseri više nikad ne pokušavaju http. **Ne uključujte ovo pre nego što je SSL potpuno stabilan.**

---

## 7. Provera da HTTPS radi

1. Otvorite `http://kavern.rs` (sa **http**). Adresa mora sama da pređe na `https://kavern.rs/`, a pored nje treba da stoji **katanac** 🔒.
2. Isto proverite za `www.kavern.rs`, i on mora da završi na `https://kavern.rs/`.
3. Kliknite katanac → **Connection is secure** → **Certificate is valid**. Sertifikat mora da važi za `kavern.rs`.
4. Spoljna provera: <https://www.ssllabs.com/ssltest/>, upišite `kavern.rs`. Ocena A ili B je u redu.
5. Provera bezbednosnih zaglavlja (opciono): <https://securityheaders.com>, upišite `https://kavern.rs`.

---

## 8. Kompletna provera sajta posle postavljanja

Proverite na **telefonu** i na **računaru**. Na telefonu probajte i van Wi-Fi mreže, preko mobilnih podataka.

**Učitavanje**
- [ ] `https://kavern.rs` se otvara. Prvi put se vidi intro: prskanje vode, brisanje stakla, logo. Dugme **„Preskoči“** radi.
- [ ] Sve fotografije se vide: hero, kartica „Pranje portala na visini“, 4 Pre/Posle slajdera, 5 slika u galeriji, slika u „O nama“.
- [ ] U tabu browsera vidi se ikonica (kućica sa kapljicom).

**Meni i dugmad**
- [ ] Svaka stavka menija vodi na svoju sekciju: Početna, Usluge, Cenovnik, Pre/Posle, Galerija, O nama, Majstorske usluge, Kontakt. Na telefonu se meni otvara ikonom ☰.
- [ ] **Pozovite 069 200 6808**: na telefonu otvara poziv ka 069 200 6808.
- [ ] **WhatsApp**: otvara razgovor sa 069 200 6808.
- [ ] **E-mail**: otvara novu poruku na adresu **kavern.odrzavanje@gmail.com**.
- [ ] Na telefonu su dole desno dva okrugla dugmeta, Poziv i WhatsApp.

**Sadržaj**
- [ ] Cenovnik: 3 taba se menjaju, a u prvom je 14 stavki.
- [ ] Pre/Posle: klizač se pomera prstom i mišem.
- [ ] Galerija: klik otvara uvećanu sliku. Strelice i X rade, na računaru i Esc.
- [ ] Majstorske usluge: pretraga (npr. „bojler“) i dugmad za kategorije rade.

**Forma „Zahtev za procenu“**
- [ ] Prazna forma → **Pošalji na WhatsApp** prikazuje crvene poruke o greškama.
- [ ] Popunjena forma → **Pošalji na WhatsApp** otvara WhatsApp sa gotovom porukom. Pošaljite sebi probnu poruku.
- [ ] **Pošalji mejlom** otvara mejl ka `kavern.odrzavanje@gmail.com` sa popunjenim tekstom. Pošaljite probni mejl i proverite da je stigao, i u folderu **Spam**.

**Tehnička provera**
- [ ] `https://kavern.rs/robots.txt` i `https://kavern.rs/sitemap.xml` se otvaraju.
- [ ] `https://kavern.rs/.htaccess` daje **403 Forbidden**. Tako treba, fajl je zaštićen.
- [ ] Pregled linka: pošaljite `https://kavern.rs` sebi na Viber ili WhatsApp. Treba da se prikaže naslov i slika.

---

## 9. Posle puštanja sajta (preporuke)

1. **Google Search Console** (<https://search.google.com/search-console>): dodajte `https://kavern.rs`, potvrdite vlasništvo (najlakše preko DNS TXT zapisa) i pod **Sitemaps** prijavite `sitemap.xml`.
2. **Google Business profil** (<https://business.google.com>): upišite adresu sajta `https://kavern.rs`.
3. **Stara adresa na GitHub Pages** (`rodrigomigl54-png.github.io/kavern-sajt`): kada `kavern.rs` proradi, isključite je (GitHub → repozitorijum → **Settings → Pages → Unpublish site**). Tako Google neće videti dva ista sajta, a niko neće naći vaš GitHub nalog preko starog linka.

---

## 10. Kasnije izmene sajta

- Cene, telefon, mejl, radno vreme i uključivanje „Majstorskih usluga“: vidi `docs/IZMENE-SAJTA.md`. Sve se menja na vrhu `script.js`.
- Izmenjen fajl otpremite u `public_html` preko File Managera (**Upload**, pa potvrdite zamenu postojećeg fajla).
- **Važno:** ako menjate malu skriptu u `<head>` dela `index.html`, mora da se promeni i `sha256-…` vrednost u `.htaccess`. Inače browser blokira tu skriptu i intro animacija se ne prikazuje, mada ostatak sajta i dalje radi. Iz izvornog projekta pokrenite `bash build.sh` i on će ispisati tačnu vrednost.
- Browser čuva CSS i JS do 7 dana, a slike do 30 dana. Ako posle izmene ne vidite promenu, osvežite stranicu sa **Ctrl+F5**. Ako ste menjali sliku, dajte novoj slici novo ime.

---

## Rešavanje problema

| Problem | Uzrok i rešenje |
|---|---|
| Vidi se stranica hostinga („Coming soon“, „Index of /“) | Stari fajlovi hostinga nisu obrisani ili su fajlovi u podfolderu. Ponovite korak 3, stavke 3 i 7. |
| **500 Internal Server Error** | Server ne prihvata neku stavku iz `.htaccess`. Privremeno preimenujte `.htaccess` u `htaccess-iskljuceno.txt`. Ako sajt proradi, javite podršci Mint Hostinga da vam ne radi `.htaccess`, uz tekst fajla. |
| **Too many redirects** | Duplo HTTPS preusmerenje. Isključite „Force HTTPS Redirect“ u panelu (korak 6). |
| Upozorenje „Not secure“ / greška sertifikata | SSL još nije izdat. Uradite korak 6 i sačekajte DNS. |
| Slike se ne vide | Folder `images` nije otpremljen ili nije direktno u `public_html`. Nazivi su osetljivi na velika i mala slova. |
| Nema intro animacije | Ili ste je već videli u ovoj sesiji (prikazuje se jednom po sesiji; otvorite novu privatnu karticu), ili je `index.html` menjan bez ažuriranja hash vrednosti u `.htaccess` (korak 10). |
| Sajt izgleda „staro“ posle izmene | Keš browsera. Pritisnite Ctrl+F5 ili otvorite privatnu karticu. |
