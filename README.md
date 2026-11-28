# KAVERN – čišćenje i održavanje (sajt)

Jednostrani, responzivni sajt (HTML5 + CSS3 + vanilla JavaScript, bez frameworka).

## Struktura

```
kavern-sajt/
├── index.html            – sadržaj sajta
├── style.css             – izgled (mobile-first)
├── script.js             – sva logika + PODEŠAVANJA na vrhu fajla
├── favicon.svg / favicon.ico / apple-touch-icon.png – ikonice
├── images/               – 8 fotografija sajta
├── deploy/               – .htaccess, robots.txt, sitemap.xml za hosting (kavern.rs)
├── build.sh              – pravi paket za hosting (build/KAVERN-COMPLETE-DEPLOYMENT.zip)
└── KAVERN-HOSTING-INSTRUCTIONS.md – uputstvo za postavljanje na Mint Hosting
```

Slike: `portali-hero.jpg` (hero + galerija), `portali-luk.jpg` (galerija), `restoran-dizalica.jpg` (kartica „Pranje portala na visini“ + galerija), `kauc-prepost-1..4.jpg` (Pre/Posle; 1 i 2 su levo/desno, 3 i 4 gore/dole), `o-nama-radnik.jpg` (O nama).

## Objavljivanje na kavern.rs

1. Posle svake izmene pokrenite `bash build.sh`.
2. Sadržaj foldera `build/package/website/` (ili `kavern-website-upload.zip`) ide u `public_html` na hostingu. Detaljno: `KAVERN-HOSTING-INSTRUCTIONS.md`.

Ako menjate malu skriptu u `<head>` fajla `index.html`, `build.sh` će javiti novi `sha256-…` broj koji treba upisati u `deploy/.htaccess` (red `Content-Security-Policy`), inače browser tu skriptu blokira.

## Izmene (sve na vrhu `script.js`)

- **Telefon / WhatsApp / e-mail / radno vreme:** objekat `CONFIG`. Broj se menja na celom sajtu odjednom. (Broj i mejl su zbog Google-a upisani i u `index.html`, u bloku `application/ld+json`. Ako ih promenite, promenite ih i tamo.)
- **Cene nameštaja:** objekat `PRICES`. Cena može biti broj (`1200`), raspon (`[200, 300]`), početna cena (`{ od: 4500 }` → „od 4.500 din“) ili tekst (`'po dogovoru'`).
- **Cene majstorskih usluga:** objekat `HANDYMAN_PRICES` (kategorije i stavke).
- **Uključi/isključi „Majstorske usluge“:** `const SHOW_HANDYMAN = true;` → `false` uklanja i sekciju i stavku u meniju.

## Intro animacija

Prvo prskanje vode po staklu, pa ga skidač briše jednim potezom, pa se pojavi logo. Traje oko 3,2 s i crta se na `<canvas>`, bez slika.
Prikazuje se jednom po sesiji, ima dugme „Preskoči“ (radi i taster Esc) i ne prikazuje se korisnicima koji su uključili *smanjeno kretanje*.
Za ponovno gledanje zatvorite karticu ili u konzoli pokrenite `sessionStorage.clear()`.
