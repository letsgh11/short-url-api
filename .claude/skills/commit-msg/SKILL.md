---
name: commit-msg
description: Proponuje wiadomość commita w konwencji Conventional Commits na podstawie zmian w indeksie (git diff --staged). Niczego nie commituje.
argument-hint: "[wskazówka, np. zakres albo powód zmiany]"
disable-model-invocation: true
allowed-tools: Bash(git diff *)
disallowed-tools: Bash(git add *) Bash(git commit *) Bash(git push *)
---

Wskazówka od użytkownika (może być pusta): $ARGUMENTS

## Stan repo

!`git status`

## Ostatnie commity

!`git log -8 --format='%h %s'`

## Zmiany w indeksie (staged)

!`git diff --staged --stat ; git diff --staged -- . ':!*.lock' ':!*package-lock.json' | head -600`

## Instrukcje

1. Opisuj wyłącznie zmiany z indeksu (`git diff --staged`). Zmiany poza indeksem i pliki nieśledzone pomijaj.
   Jeśli indeks jest pusty, nie proponuj wiadomości: napisz to, wymień zmienione pliki ze stanu repo i podpowiedz `git add <plik>`.
2. Dobierz typ:
   - `feat`: nowa funkcja widoczna dla użytkownika API albo frontendu
   - `fix`: naprawa błędu
   - `docs`: tylko dokumentacja
   - `test`: tylko testy
   - `refactor`: zmiana kodu bez zmiany zachowania
   - `chore`: narzędzia, zależności, konfiguracja, CI
3. Napisz wiadomość po angielsku, w formacie `typ(zakres): opis`:
   - zakres jest opcjonalny, np. `frontend`
   - opis w trybie rozkazującym (`add`, nie `added`), małą literą, bez kropki, pierwsza linia do 72 znaków
   - treść po pustej linii tylko wtedy, gdy powód zmiany nie wynika z tytułu. Pisz, dlaczego, a nie co. Linie do 72 znaków
   - zmiana łamiąca zgodność: `!` przed dwukropkiem i stopka `BREAKING CHANGE: ...`
   - nie podpisuj commitów: bez `Co-Authored-By` i stopek o Claude
4. Opisuj tylko to, co widać w zmianach. Jeśli nie znasz powodu zmiany, nie zgaduj go. Jeśli diff został ucięty (600 linii),
   obejrzyj resztę przez `git diff --staged -- <plik>`.
5. Pokaż jedną wiadomość w bloku kodu, gotową do skopiowania. Pod nią dodaj krótką uwagę tylko wtedy, gdy:
   - zmiany dotyczą niezależnych spraw: zaproponuj podział na commity z plikami i wiadomością dla każdego
   - w zmianach jest coś, czego nie należy commitować (`.env`, `*.db`, hasła, tokeny): ostrzeż i podaj plik, ale nie cytuj wartości
6. Nigdy nie wykonuj commita: nie uruchamiaj `git add`, `git commit` ani `git push`, także w innej formie (np. `git -C`, alias, skrypt).
   Skończ na pokazaniu wiadomości. Decyzję podejmuje użytkownik.
