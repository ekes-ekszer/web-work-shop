= Ékes Ékszer webshop
<ékes-ékszer>
== Alkalmazás- és műszaki dokumentáció
<alkalmazás-és-műszaki-dokumentáció>

#line(length: 100%)

== Tartalomjegyzék
<tartalomjegyzék>
+ #link(<alkalmazásáttekintés>)[Alkalmazásáttekintés]
+ #link(<alkalmazáshatókör>)[Alkalmazás és hatókör]
+ #link(<felhasználói-igények>)[Felhasználói igények]
+ #link(<technikai-kialakítás>)[Technikai kialakítás]
  - #link(<architektúra>)[Architektúra és adatmodell]
  - #link(<felhasználói-élmény>)[Felhasználói élmény]
  - #link(<technológiai-döntések>)[Technológiai döntések]
  - #link(<fejlesztési-munkafolyamat>)[Fejlesztési munkafolyamat]
+ #link(<működés-és-minőség>)[Működés és minőség]
  - #link(<tervkészítési-folyamat>)[Tervkészítési folyamat]
  - #link(<minőségellenőrzés>)[Minőségellenőrzés]
+ #link(<alkalmazásállapot>)[Jelenlegi állapot és továbbfejlesztési irány]
+ #link(<software-requirements-specification-srs>)[Szoftverkövetelmény-specifikáció]
+ #link(<appendix-project-management>)[Projektmenedzsment-terv]
+ #link(<appendix-test-management>)[Tesztmenedzsment-terv]
+ #link(<appendix-code-review>)[Kódreview-nyilvántartás]

#pagebreak()
== 1. Alkalmazásáttekintés
<alkalmazásáttekintés>
Az Ékes Ékszer egy nyaklánctervezést támogató webalkalmazás. A magyar néptánchagyományok ihlette nyakláncok összeállításához a felhasználó kiválaszthatja a szalagot, a végdíszt és a zárógyöngyöt, megszerkesztheti a gyöngysorokat, megtekintheti az összeállítást, majd megoszthatja a tervet.

A jelenlegi alkalmazás egy bemutatóoldalt és egy böngészőben futó nyaklánc-szerkesztőt tartalmaz. A felhasználó fiók létrehozása nélkül készíthet és oszthat meg konfigurációt.

== 2. Az alkalmazás célja és hatóköre
<alkalmazáshatókör>
Az alkalmazás elsődleges felhasználója olyan érdeklődő, aki nyakláncot szeretne összeállítani és a tervét az ékszert elkészítő kézművessel megosztani.

A prototípus funkciói közé tartozik az alkotóelemek kiválasztása, a gyöngysorok és méretek szerkesztése, a JSON-előnézet, valamint az URL-en keresztüli megosztás. A terv a `design` URL-paraméterben, Base64URL-kódolású JSON-ként kerül átadásra. A konfiguráció hivatkozással megosztható, de ez nem jelent titkosítást vagy szerveroldali tárolást.

== 3. Felhasználói igények
<felhasználói-igények>
Az alkalmazás tervezési folyamatának lehetővé kell tennie, hogy a felhasználó kiválassza a nyaklánc fő elemeit, áttekintse a gyöngysorok összeállítását, majd megosztható formában továbbadja a tervet. A szerkesztés fiók nélkül használható; a prototípusban a megosztott hivatkozás magát a tervet tartalmazza.

==== Fő felhasználói esetek
<fő-felhasználói-esetek>
#image(".generated/use-case.svg", width: 100%)

A funkcionális és nem funkcionális követelmények, azonosítóik és megvalósítási állapotuk a #link(<software-requirements-specification-srs>)[Szoftverkövetelmény-specifikációban] találhatók, a dokumentum végén.

== 4. Technikai kialakítás
<technikai-kialakítás>
=== 4.1 Architektúra és adatmodell
<architektúra>
Az Astro szolgáltatja az alkalmazás oldalait és Astro-komponenseit. A nyaklánc-szerkesztő állapota és interakciói a böngészőben futnak. A Rust-csomag határozza meg a nyaklánc adatmodelljét; a frontend az ebből generált TypeScript-kötéseket használja.

#image(".generated/architecture.svg", width: 100%)

<modulok-és-adatmodell>
#align(center)[#table(
  columns: 2,
  align: (col, row) => (auto, auto).at(col),
  inset: 6pt,
  [Modul], [Felelősség],
  [Astro oldalak], [A bemutatóoldal és a `/create` szerkesztőútvonal megjelenítése.],

  [Rust `necklace` modell], [A nyaklánc, a sorok, a gyöngyök, a szalag és a végdísz adatstruktúráinak meghatározása.],
  [Node.js], [A fejlesztői munkafolyamat és a frontend buildelésének támogatása.],[just], [A fejlesztői munkafolyamat ismételhető parancsokkal történő automatizálása.],
)]

A `Necklace` a sorokat (`rows`), a kiválasztott szalagot (`ribbon`), végdíszt (`end_band`), zárógyöngyöt (`end_pearl`) és a nyaklánc végének méretét (`end_length_mm`) tárolja. A `NecklaceRow` a gyöngyazonosítók sorrendjét (`pattern`) és a sor hosszát (`full_length_mm`) tartalmazza.

==== Adatmodell-ábra
<adatmodell-ábra>
A modellábra a Rust forrásából generálódik, ezért a típusokat és kapcsolatokat a megvalósított modell alapján jeleníti meg.

#image(".generated/data-model.svg", width: 100%)

=== 4.2 Felhasználói élmény
<felhasználói-élmény>
A szerkesztő a nyaklánc alkotóelemeinek kiválasztását és a gyöngysorok összeállítását elkülönített szakaszokba rendezi. Látható kiválasztási állapotokat, színmintákat és billentyűzettel kezelhető gyöngyszín-választót használ. A részletes kezelési lépéseket a [nyaklánc-szerkesztő útmutató](CUSTOMIZER_WORKFLOW.md) mutatja be.

=== 4.3 Technológiai döntések
<technológiai-döntések>
A repository nem tartalmaz a fejlesztés idején rögzített architektúra-döntési naplót. Az alábbi indoklás a jelenlegi implementáció és függőségek alapján foglalja össze az előnyöket és a kompromisszumokat; nem állítja, hogy ezek a döntések korabeli jegyzőkönyvben szerepeltek.

#align(center)[#table(
  columns: 3,
  align: (col, row) => (auto, auto, auto).at(col),
  inset: 6pt,
  [Választás], [Indoklás], [Kompromisszum vagy állapot],
  [Astro],
  [Az alkalmazás bemutatóoldala kevés kliensoldali interakciót igényel; az Astro mellett a nyaklánc-szerkesztő böngészőoldali JavaScriptet futtathat.],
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
  [A jelenlegi szerkesztő Astro-komponens és natív böngészőoldali JavaScript; Reactet az alkalmazás jelenleg nem használ. Ha nincs terv React-alapú felületelemekre, a függőség eltávolítása mérlegelhető.],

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
A `/create` oldal a kezdő konfigurációból vagy a `design` URL-paraméterben átadott tervből indul. A paraméter dekódolása után az alkalmazás ellenőrzi az alkotóelem-azonosítókat, a sorok számát, a méreteket és a gyöngyök számát; érvénytelen adat esetén a kezdő konfigurációt tölti be.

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

== 6. Az alkalmazás jelenlegi állapota és továbbfejlesztési irányai
<alkalmazásállapot>
Az Ékes Ékszer jelenlegi verziója lehetővé teszi a nyaklánc fő elemeinek kiválasztását, a gyöngysorok szerkesztését és a konfiguráció megosztását. Az Astro-alapú felület és a Rust-adatmodell közötti összhangot generált TypeScript-kötések biztosítják.

Az alkalmazás jelenleg prototípus: a megosztott URL maga tartalmazza a tervet, amelyet az alkalmazás nem tárol szerveren. A prototípus nem biztosít felhasználói fiókokat, rendeléskezelést vagy fizetést; ezek nem részei a jelenlegi alkalmazás hatókörének.

=== Továbbfejlesztési irányok
<további-fejlesztési-lehetőségek>
- Tartós tervtárolás, felhasználói fiókok és megosztott tervek hozzáférés-kezelése.
- Az alkalmazásban használható alkotóelemek katalógusának külső konfigurációból vagy adatbázisból történő betöltése.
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
