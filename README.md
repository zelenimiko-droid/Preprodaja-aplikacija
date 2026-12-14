# Preprodaja

Mobilna aplikacija za kupovinu i prodaju polovnih stvari: telefona, slušalica, patika, lopti, laptopova, satova i drugih predmeta. Izrađena u Flutter-u u okviru predmeta **Mobilne informacione tehnologije** na Fakultetu tehničkih nauka u Novom Sadu.

Mihajlo Micic IT71/2024

## Funkcionalnosti

- Pregled oglasa u mreži sa filterom po kategoriji
- Detalji oglasa (cena, stanje, grad, opis, prodavac)
- Praćenje oglasa (omiljeni) sa posebnim ekranom
- Postavljanje novog oglasa uz validaciju forme
- Prijava i registracija korisnika
- Profil korisnika sa odjavom
- Admin panel: statistika i brisanje oglasa
- Donja navigacija sa četiri sekcije: Početna, Praćeni, Postavi oglas, Profil

## Uloge korisnika

| Uloga | Mogućnosti |
|-------|------------|
| Gost | Pregled oglasa i detalja, praćenje oglasa |
| Registrovani korisnik | Sve što i gost, uz postavljanje oglasa i profil |
| Administrator | Sve što i korisnik, uz Admin panel (brisanje oglasa) |

## Tehnologije

- Flutter i Dart
- Provider (upravljanje stanjem)
- Planirano za backend: Node.js / Express, PostgreSQL / Prisma, JWT autentifikacija, Dio za REST pozive

## Struktura projekta

```
lib/
  models/      modeli podataka (Listing, AppUser)
  providers/   stanje aplikacije (oglasi, praćeni, korisnik)
  screens/     ekrani aplikacije
  services/    sloj za podatke (trenutno probni podaci)
  theme/       boje i tema (siva pozadina, žuti akcenti)
  widgets/     zajednički widgeti (kartica oglasa, polje za unos, ...)
```

## Pokretanje

```
flutter pub get
flutter run
```

## Probni nalozi

Backend još ne postoji, pa je prijava probna: prolazi bilo koja lozinka od najmanje 6 karaktera.

- Običan korisnik: bilo koji email, npr. `mihajlo@gmail.com`
- Administrator: `admin@preprodaja.rs`

## Status

Frontend je završen u okviru kontrolne tačke 2 i radi nad probnim podacima. Servisni sloj je pripremljen tako da se probni podaci kasnije zamene pravim REST pozivima ka backendu.