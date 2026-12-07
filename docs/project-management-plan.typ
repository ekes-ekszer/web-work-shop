= Projektmenedzsment-terv
<appendix-project-management>

== Cél és munkamódszer

A terv az Ékes Ékszer fejlesztésének feladat-, felelősség-, mérföldkő- és kockázatkezelését írja le. A GitHub issue-k a cél és a munka nyomon követésére, a Kanban-tábla a folyamatban lévő feladatok áttekintésére szolgál. A változtatások pull requesten keresztül kerülnek integrálásra, felülvizsgálat és automatizált ellenőrzés után.

Az issue-hoz kötött ág és pull request összekapcsolja a termékigényt, a megvalósítást és a felülvizsgálatot. Az ág neve az issue típusát, területét és számát követi; a pull request címe Conventional Commits formátumú. A gyökér `justfile` ismételhető fejlesztési, build-, ellenőrzési és dokumentumgenerálási parancsokat biztosít, így csökken a kézi folyamatlépések eltérésének kockázata.

== Szerepkörök és felelősségek

#align(center)[#table(
  columns: 3,
  align: (col, row) => (auto, auto, auto).at(col),
  inset: 6pt,
  [Szerepkör], [Felelősség], [Csapattag],
  [Projektkoordináció], [Hatókör, ütemezés, issue-k, Kanban és kockázatok követése.], [A csapat rögzíti],
  [Frontend-fejlesztés], [Astro oldalak, szerkesztő, hozzáférhetőség és kliensoldali ellenőrzések.], [A csapat rögzíti],
  [Adatmodell-fejlesztés], [Rust-modellek, TypeScript-kötések és modelltesztek.], [A csapat rögzíti],
  [Dokumentáció és minőségbiztosítás],
  [Követelmények, tesztek, pull request felülvizsgálat, build és átadás.],
  [A csapat rögzíti],
)]

Az SRS Pal Anita és Berkeczi Róbert nevét tünteti fel szerzőként, de a repository nem dokumentálja a fenti szerepek személyenkénti kiosztását. A tényleges felelősöket a csapatnak kell rögzítenie.

== PBS: terméklebontási struktúra

#align(center)[#table(
  columns: 3,
  align: (col, row) => (auto, auto, auto).at(col),
  inset: 6pt,
  [Azonosító], [Termékelem], [Elfogadási eredmény],
  [P1], [Ékes Ékszer webalkalmazás], [A bemutatóoldal és a nyaklánc-testreszabó buildelhető és futtatható.],
  [P1.1], [Márka-bemutatóoldal], [A márka bemutatása és a szerkesztő elérése működik.],
  [P1.2], [Nyaklánc-testreszabó], [Az elemek, gyöngysorok és méretek szerkeszthetők; a terv URL-lel megosztható.],
  [P1.3], [Adatmodell és típuskapcsolat], [A Rust-modellekből generált TypeScript-típusok a frontendben használhatók.],
  [P1.4], [Termékdokumentáció], [Az SRS, a termékdokumentáció és a diagramok egy PDF-be exportálhatók.],
  [P1.5], [Ellenőrzött build], [A build- és ellenőrző parancsok lefutnak; a prototípus bemutatható.],
)]

== WBS: munkalebontási struktúra

#align(center)[#table(
  columns: 4,
  align: (col, row) => (auto, auto, auto, auto).at(col),
  inset: 6pt,
  [WBS], [Munkacsomag], [Eredmény / készre jelentési feltétel], [Felelős szerepkör],
  [1.0],
  [Követelményelemzés és SRS],
  [Követelmények azonosítóval, hatókörrel és megvalósítási állapottal.],
  [Projektkoordináció, dokumentáció],

  [2.0],
  [UX és részletes tervezés],
  [Wireframe, architektúra, PBS/WBS és UML-nézetek.],
  [Frontend-fejlesztés, dokumentáció],

  [3.0], [Bemutatóoldal és testreszabó], [Astro felület és kliensoldali szerkesztési folyamat.], [Frontend-fejlesztés],
  [4.0], [Adatmodell és típusgenerálás], [Rust-modellek, TypeScript-kötések és tesztek.], [Adatmodell-fejlesztés],
  [5.0],
  [Integráció és minőségbiztosítás],
  [Astro ellenőrzés, Clippy, tesztek, build és felülvizsgálat.],
  [Minőségbiztosítás, fejlesztők],

  [6.0],
  [Dokumentáció és átadás],
  [Friss PDF, futtatási útmutató, teszteredmények és bemutatható prototípus.],
  [Dokumentáció, projektkoordináció],
)]

Az egyes munkacsomagokat kisebb, becsült és felelőshöz rendelt GitHub issue-kra kell bontani. A tényleges felelős és issue-azonosító a projekt tábláján rögzítendő.

== Megvalósítási fázisok

#align(center)[#table(
  columns: 2,
  align: (col, row) => (auto, auto).at(col),
  inset: 6pt,
  [Fázis], [Elvárt eredmény],
  [Termékmeghatározás], [Felhasználói igények, termékhatókör és követelményalap rögzítése.],
  [Rendszertervezés], [UX-folyamat, architektúra, PBS/WBS és UML-nézetek kialakítása.],
  [Alapfunkciók], [Komponensválasztás, nyakláncsor-szerkesztés és tervmegosztás integrálása.],
  [Minőségbiztosítás], [Automatizált ellenőrzések, manuális elfogadási tesztek és kódreview.],
  [Kiadásra előkészítés], [Dokumentáció, teszteredmények és bemutatható, ellenőrzött build.],
)]

Az egyes fázisok cél- és záródátumát, felelősét és aktuális állapotát a GitHub-projektben kell vezetni; ez a dokumentum folyamatmodellt ad, nem helyettesíti a naprakész munkatervet.

== Kockázatok

#align(center)[#table(
  columns: 3,
  align: (col, row) => (auto, auto, auto).at(col),
  inset: 6pt,
  [Kockázat], [Hatás], [Kezelés],
  [A terv URL-paraméterben utazik, ezért a link mérete nagy konfigurációnál problémát okozhat.],
  [A megosztás kényelmetlenné válhat.],
  [A prototípus ellenőrzi a sor- és gyöngyszámot; tartós megosztáshoz később szerveroldali tárolás szükséges.],

  [A prototípus nem tartalmaz tartós mentést vagy rendelést.],
  [A felhasználó nem tud fiókhoz kötött tervet vagy rendelést kezelni.],
  [A jelenlegi hatókör elválasztása a jövőbeli termékcéltól.],

  [A tervezés és implementáció eltér egymástól.],
  [Az ábrák és leírások elavulnak, a fejlesztői döntések nehezen ellenőrizhetők.],
  [A változással együtt frissüljön a forrásdiagram és a termékleírás; a PDF-export legyen automatizálva.],

  [A felelősségek vagy a Kanban-állapot nem naprakész.],
  [Nem követhető a hozzájárulás és a fázis állapota.],
  [Minden issue-hoz legyen felelős és állapot; a táblát rendszeresen frissítse a csapat.],
)]

== Projektkövetési hivatkozások

- GitHub-projekt/Kanban URL: a csapat adja meg.
- Dátumozott fázis- és aktivitási állapot: a GitHub-projektben vezetendő.
- Tényleges személyenkénti szerepkiosztás: a fenti táblázatban rögzítendő.
