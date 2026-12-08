# ATEK303 + Launchkey Mini MK3 (mod do użytku własnego)

Mod oparty na ATEK303 1.6.1 (Animatek, GPL-3.0). Dodaje obsługę Novation Launchkey Mini MK3 (przez TRS albo USB).
Dodaje też jedną zmianę zachowania: preset wczytuje tylko brzmienie (opis niżej). Ekran główny ma stały układ nazw stron w dwóch rzędach, z podświetloną aktualną. Reszta firmware'u działa tak samo jak w oryginale.

## Ustawienia Launchkeya

- **Pady w trybie Drum:** Shift + pad oznaczony „Drum”. Pady wysyłają wtedy kanał 10, nuty 36–51.
- **Gałki w trybie Custom:** Shift + pad oznaczony „Custom” w rzędzie trybów gałek. Wysyłają CC 21–28, jak na
  Twoim zrzucie z Components.
- Klawisze bez zmian (kanał 1). Jeśli w OPTIONS > MIDI IN CH ustawiono konkretny kanał, musi się zgadzać z klawiszami.
  Pady, gałki i RECORD działają na każdym kanale.

## Pady

| Pad | Zwykle | W edytorze kroków |
| --- | --- | --- |
| 1–8 (górny rząd) | strony: VCF, VOICE, PATT, SEQ, DELAY, CHORUS, DRIVE, REVERB | to samo (zamyka edytor) |
| 9 | PRESET − (poprzedni zapisany) | ◀ krok wstecz |
| 10 | PRESET + (następny zapisany) | krok ▶ dalej |
| 11 | GENERATE | PAUZA (krok bez nuty, potem dalej) |
| 12 | MUTATE TIME | TIE (ligatura, potem dalej) |
| 13 | MUTATE NOTES | ACC: trzymaj i graj klawisz = nuta z akcentem; stuknij = akcent na kroku pod kursorem |
| 14 | MUTATE ACC/SLIDE | SLIDE: tak samo jak ACC |
| 15 | UNDO | UNDO |
| 16 | EDYTOR (otwiera) | wyjście z edytora |

## Presety = tylko brzmienie

Wczytanie presetu (pady, pokrętło PRESETS, lista, edytor webowy) zmienia tylko brzmienie: VOICE (z GATE) i efekty.
Sekwencja zostaje bez zmian: pattern, STEPS, SCALE, ROOT, TEMPO, oktawa, LOCK i gałki strony PATT. Preset wchodzi od
razu, także przy grającym sekwencerze. SAVE nadal zapisuje w presecie wszystko, ale przy wczytywaniu część
sekwencyjna jest pomijana.

## Gałki

- **1–4:** zawsze CUTOFF, RESO, ENV MOD, DECAY.
- **5–8:** cztery pokrętła strony, która jest na ekranie. Na stronie VCF sterują stroną VOICE (ACCENT, TUNE, WAVE,
  GATE), żeby nie dublować gałek 1–4.
- Gałka ustawia wartość od razu, bez „łapania”. Jeśli poruszysz gałką parametru, którego nie ma na ekranie, na górze
  ekranu pokaże się jego nazwa i wartość.

## Przyciski i klawisze

- **RECORD:** edytor kroków od kroku 1. Klawisze wpisują nuty krok po kroku. Ponowne RECORD wychodzi z edytora.
- **> (obok padów):** GLO, czyli OPTIONS. Drugie naciśnięcie je zamyka.
- **STOP SOLO MUTE (pod nim):** SAVE, tak jak na FM-1. Pierwsze naciśnięcie otwiera zapis, drugie zapisuje. Przy zajętym slocie pyta OVERWRITE? i na YES przestawia się dowolnym pokrętłem FM-1.
- **PLAY:** start i stop. Launchkey nie wysyła zegara MIDI, więc po ~0,15 s bez zegara ATEK303 gra we własnym tempie.
  Zegar z DAW (Start + zegar) działa jak wcześniej.
- **Klawisze** zachowują się jak klawisze FM-1:
  - w edytorze wpisują nutę w krok i przesuwają kursor dalej (przy zatrzymanym sekwencerze słychać nutę);
  - poza edytorem przy zatrzymanym sekwencerze grają;
  - przy grającym sekwencerze transponują.

## Pliki moda

- `app/app.c`: bloki oznaczone `LAUNCHKEY` (`midi_in`, `lk_*` przed `input()`, Start bez zegara w `seq_chunk`).
- `app/tests/launchkey.txt`: test w symulatorze (53 sprawdzenia); `./run_tests.sh` uruchamia wszystkie testy.
- `../.github/workflows/build-launchkey.yml`: budowanie `.fwsc` na GitHubie.
