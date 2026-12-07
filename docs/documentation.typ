= Ékes Ékszer
<ékes-ékszer>
== Termék- és műszaki dokumentáció
<termék-és-műszaki-dokumentáció>
#strong[Verzió:] 1.1 \\
#strong[Dátum:] 2026. december 7. \\
#strong[Termék:] Ékes Ékszer

#line(length: 100%)

== Tartalomjegyzék
<tartalomjegyzék>
+ #link(<termékáttekintés>)[Termékáttekintés]
+ #link(<termékhatókör>)[Termék és hatókör]
+ #link(<felhasználói-igények>)[Felhasználói igények]
+ #link(<technikai-kialakítás>)[Technikai kialakítás]
  - #link(<architektúra>)[Architektúra és adatmodell]
  - #link(<felhasználói-élmény>)[Felhasználói élmény]
  - #link(<technológiai-döntések>)[Technológiai döntések]
  - #link(<fejlesztési-munkafolyamat>)[Fejlesztési munkafolyamat]
+ #link(<működés-és-minőség>)[Működés és minőség]
  - #link(<tervkészítési-folyamat>)[Tervkészítési folyamat]
  - #link(<minőségellenőrzés>)[Minőségellenőrzés]
+ #link(<termékállapot>)[Jelenlegi állapot és termékirány]
+ #link(<software-requirements-specification-srs>)[Szoftverkövetelmény-specifikáció]
+ #link(<appendix-project-management>)[Projektmenedzsment-terv]
+ #link(<appendix-test-management>)[Tesztmenedzsment-terv]
+ #link(<appendix-code-review>)[Kódreview-nyilvántartás]

#pagebreak()
== 1. Termékáttekintés
<termékáttekintés>
Az Ékes Ékszer egy webes nyaklánctervező, amely a magyar néptánchagyományok ihlette ékszerek személyre szabását teszi lehetővé. A látogató kiválaszthatja a szalagot, a végdíszt és a zárógyöngyöt, megszerkesztheti a gyöngysorokat, majd megoszthatja a tervet.

A jelenlegi alkalmazás egy márkabemutató oldalt és egy böngészőben futó szerkesztőt tartalmaz. A látogató fiók nélkül készíthet konfigurációt. Nincs szerveroldali API, tartós mentés, rendeléskezelés vagy fizetés.

Ez a dokumentum a termék jelenlegi viselkedését, technikai felépítését és a repositoryból alátámasztható tervezési indokokat foglalja össze. A részletes, azonosítókkal ellátott követelmények külön SRS-ben találhatók.

== 2. Termék és hatókör
<termékhatókör>
Az elsődleges felhasználó olyan vásárló, aki nyakláncot szeretne összeállítani és a tervét az ékszert elkészítő kézművessel megosztani. A kézműves oldali átvétel jelenleg még nem része az alkalmazásnak.

A prototípusban elérhető a komponensek kiválasztása, a gyöngysorok és méretek szerkesztése, a JSON-előnézet, valamint az URL-en keresztüli megosztás. A terv a `design` URL-paraméterben, Base64URL-kódolású JSON-ként utazik. Ez megoszthatóvá teszi a konfigurációt, de nem jelent titkosítást vagy szerveroldali tárolást.

== 3. Felhasználói igények
<felhasználói-igények>
A tervezési folyamatnak lehetővé kell tennie, hogy a vásárló gyorsan kiválassza az ékszer fő elemeit, áttekintse a gyöngysorok konfigurációját, majd a tervet továbbítható formában kapja meg. A szerkesztés fiók nélkül indul; a megosztott hivatkozás a prototípusban magát a tervet tartalmazza.

==== Fő felhasználói esetek
<fő-felhasználói-esetek>
#image(".generated/use-case.svg", width: 100%)

A funkcionális és nem funkcionális követelmények, azonosítóik és megvalósítási állapotuk a #link(<software-requirements-specification-srs>)[Szoftverkövetelmény-specifikációban] találhatók, a dokumentum végén.

== 4. Technikai kialakítás
<technikai-kialakítás>
=== 4.1 Architektúra és adatmodell
<architektúra>
Az Astro szolgáltatja az oldalakat és az Astro-komponenseket. A nyaklánc-testreszabó állapota és interakciói a böngészőben futnak. A Rust-csomag a nyaklánc adatmodelljét határozza meg; a belőle generált TypeScript-kötéseket használja a frontend.

A jelenlegi architektúrában nincs HTTP API, adatbázis vagy tartós szerveroldali adattárolás.

#image(".generated/architecture.svg", width: 100%)

<modulok-és-adatmodell>
#align(center)[#table(
  columns: 2,
  align: (col, row) => (auto, auto).at(col),
  inset: 6pt,
  [Modul], [Felelősség],
  [Astro oldalak], [A bemutatóoldal és a `/create` útvonal megjelenítése.],
  [`NecklaceCustomizer.astro`],
  [A konfiguráció állapota, a katalógusválasztás, a gyöngysor-műveletek és a megosztás kezelése.],

  [Rust `necklace` modell], [A nyaklánc, a sorok, a gyöngyök, a szalag és a végdísz adatstruktúráinak meghatározása.],
  [Generált TypeScript-típusok], [A Rust-adatmodell frontendoldali típusainak biztosítása.],
)]

A `Necklace` a sorokat (`rows`), a kiválasztott szalagot (`ribbon`), végdíszt (`end_band`), zárógyöngyöt (`end_pearl`) és a nyaklánc végének méretét (`end_length_mm`) tárolja. A `NecklaceRow` a gyöngyazonosítók sorrendjét (`pattern`) és a sor hosszát (`full_length_mm`) tartalmazza.

==== Adatmodell-ábra
<adatmodell-ábra>
A modellábra a Rust forrásából generálódik, ezért a típusokat és kapcsolatokat a megvalósított modell alapján jeleníti meg.

#image(".generated/data-model.svg", width: 100%)

=== 4.2 Felhasználói élmény
<felhasználói-élmény>
A szerkesztő a komponensválasztást és a gyöngysor-építést elkülönített szakaszokba rendezi. Látható kiválasztási állapotokat, színmintákat és billentyűzettel kezelhető gyöngyszín-választót használ. A részletes kezelési lépéseket a [nyaklánc-testreszabó útmutató](CUSTOMIZER_WORKFLOW.md) mutatja be.

=== 4.3 Technológiai döntések
<technológiai-döntések>
A repository nem tartalmaz a fejlesztés idején rögzített architektúra-döntési naplót. Az alábbi indoklás a jelenlegi implementáció és függőségek alapján foglalja össze az előnyöket és a kompromisszumokat; nem állítja, hogy ezek a döntések korabeli jegyzőkönyvben szerepeltek.

#align(center)[#table(
  columns: 3,
  align: (col, row) => (auto, auto, auto).at(col),
  inset: 6pt,
  [Választás], [Indoklás], [Kompromisszum vagy állapot],
  [Astro],
  [A márkabemutató és terméktartalom kevés kliensoldali interakciót igényel; az Astro mellett a testreszabó böngészőoldali JavaScriptet futtathat.],
  [A szerkesztő állapotkezelését saját kliensoldali kód valósítja meg; a bonyolultabb interakciók növelhetik a karbantartási költséget.],

  [Rust és Serde],
  [A nyaklánc konfigurációja explicit, szerializálható típusokban szerepel, ezért az adatmodell a frontendtől függetlenül ellenőrizhető.],
  [A modell módosításakor a frontendkötéseket újra kell generálni.],

  [`ts-rs`],
  [A TypeScript-típusokat a Rust-modellekből generálja, csökkentve a két nyelvben külön karbantartott szerződések eltérésének kockázatát.],
  [A generálási lépést a fejlesztői munkafolyamatban fenn kell tartani.],

  [`syn` és `quote`],
  [A Rust forrás AST-ként dolgozható fel, így a modellábra közvetlenül a mezőkből és típuskapcsolatokból állítható elő.],
  [Fejlesztői dokumentációs eszközök; nem futásidejű alkalmazásfüggőségek.],

  [Kliensoldali állapot és URL-megosztás],
  [A terv szerver és adatbázis nélkül visszaállítható a megosztott hivatkozásból, ami illeszkedik a prototípus hatóköréhez.],
  [Az URL nem titkos és mérete korlátozott; ez nem helyettesíti a tartós vagy hozzáférés-vezérelt tárolást.],

  [Astro React-integráció],
  [Az integráció és a React-csomagok konfigurálva vannak a frontendben.],
  [A jelenlegi testreszabó Astro-komponens és natív böngészőoldali JavaScript; Reactet jelenleg nem használ. Ha nincs terv React-alapú felületelemekre, a függőség eltávolítása mérlegelhető.],

  [PlantUML és Typst],
  [A diagramok szöveges forrásként felülvizsgálhatók, a Typst pedig ismételhető PDF-exportot biztosít.],
  [A dokumentumok exportjához PlantUML, Graphviz és Typst szükséges.],
)]

=== 4.4 Fejlesztési munkafolyamat
<fejlesztési-munkafolyamat>
A GitHub issue-k a feladat és a követelmény közötti kapcsolatot, az issue-hoz kötött ágak pedig a változtatás eredetét teszik követhetővé. A pull request lehetőséget ad a felülvizsgálatra az integráció előtt. A Conventional Commits formátumú címek és a `just check` parancs ismételhető minőségellenőrzési kaput adnak.

A részletes munkacsomagok, felelősségek, mérföldkövek és kockázatok a dokumentum projektmenedzsment-függelékében találhatók. A felülvizsgálatok rögzítésére külön kódreview-függelék szolgál.

== 5. Működés és minőség
<működés-és-minőség>
=== 5.1 Tervkészítési folyamat
<tervkészítési-folyamat>
A `/create` oldal a kezdő konfigurációból vagy a `design` URL-paraméterben átadott tervből indul. A paraméter dekódolása után az alkalmazás ellenőrzi a katalógusazonosítókat, a sorok számát, a méreteket és a gyöngyök számát; érvénytelen adat esetén a kezdő konfigurációra áll vissza.

Szerkesztéskor a kliensoldali állapot frissül, újrarenderelődik a vezérlőfelület és a JSON-előnézet, majd az aktuális terv visszakerül az URL-be. Másoláskor a felhasználó megosztási hivatkozást vagy kódot kérhet. Sikertelen vágólapművelet esetén a kód kézzel kijelölhetővé válik.

==== Szerkesztési folyamat
<szerkesztési-folyamat>
#image(".generated/activity.svg", width: 100%)

==== Megosztási folyamat
<megosztási-folyamat>
#image(".generated/sequence.svg", width: 100%)

=== 5.2 Minőségellenőrzés
<minőségellenőrzés>
A Rust-kód egységtesztekkel és Clippyval, az Astro frontend `astro check` és build lépésekkel ellenőrizhető. A jelenlegi repositoryban nincs automatizált böngészőteszt-csomag, ezért a felhasználói folyamatokat manuálisan kell validálni.

A részletes tesztstratégia, elfogadási esetek és futási napló a dokumentum tesztmenedzsment-függelékében található. Az automatizált ellenőrzések futtatására a `just check`, a teljes alkalmazás buildelésére a `just build`, az egyetlen dokumentum-PDF exportjára a `just docs-pdf` szolgál.

== 6. Jelenlegi állapot és termékirány
<termékállapot>
Az Ékes Ékszer jelenlegi verziója lehetővé teszi a nyaklánc fő elemeinek kiválasztását, a gyöngysorok szerkesztését és a konfiguráció megosztását. Az Astro felület és a Rust-adatmodell között generált TypeScript-kötések tartják összhangban az adatstruktúrákat.

Ez prototípus, nem teljes kereskedelmi szolgáltatás. A megosztott URL maga tartalmazza a tervet; a rendszer nem tárolja azt szerveren, és nem biztosít fiókot, rendeléskezelést vagy fizetést.

=== Továbbfejlesztési irányok
<további-fejlesztési-lehetőségek>
- Tartós tervtárolás, felhasználói fiókok és megosztott tervek hozzáférés-kezelése.
- Külső konfigurációból vagy adatbázisból betöltött termékkatalógus.
- A kézműves számára egyértelmű, nyomtatható tervspecifikáció.
- Rendelési és fizetési folyamat.
- Automatizált böngészőtesztek és támogatott böngészőkre vonatkozó ellenőrzések.
- Mérhető teljesítmény-, akadálymentességi és biztonsági célértékek.

#pagebreak()
#include "SRS.typ"
#pagebreak()
#include "project-management-plan.typ"
#pagebreak()
#include "test-management.typ"
#pagebreak()
#include "code-review.typ"
