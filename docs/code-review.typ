= Kódreview-nyilvántartás
<appendix-code-review>

Ez a dokumentum a termékkód változtatásainak felülvizsgálati eredményét rögzíti. A nyilvántartást a tényleges pull request és beszélgetés alapján kell kitölteni; ez a sablon önmagában nem igazolja, hogy felülvizsgálat történt.

A felülvizsgálat fókusza a viselkedés helyessége, a változtatás érthetősége és karbantarthatósága, az érintett tesztek, valamint a felhasználói adatok és megosztási folyamat kockázatai. A változtatást nem a szerzője hagyja jóvá.

== Review-feljegyzés

#align(center)[#table(
  columns: 2,
  align: (col, row) => (auto, auto).at(col),
  inset: 6pt,
  [Mező], [Érték],
  [Pull request URL], [Kitöltendő],
  [Felülvizsgált commit/ág], [Kitöltendő],
  [Szerző], [Kitöltendő],
  [Felülvizsgáló], [Kitöltendő],
  [Dátum], [Kitöltendő],
  [Felülvizsgálat hatóköre], [Kitöltendő],
  [Döntés], [Jóváhagyva / módosítás szükséges],
)]

== Megállapítások és lezárás

#align(center)[#table(
  columns: 5,
  align: (col, row) => (auto, auto, auto, auto, auto).at(col),
  inset: 6pt,
  [Azonosító], [Súlyosság], [Fájl vagy hely], [Megállapítás], [Javítás / lezárás],
  [Kitöltendő], [Blokkoló / jelentős / kisebb], [Kitöltendő], [Kitöltendő], [Nyitott / javítva / elfogadva],
)]

Rögzíteni kell azt is, ha nem született megállapítás, és hivatkozni kell a review-t lezáró PR-beszélgetésre vagy jóváhagyásra.
