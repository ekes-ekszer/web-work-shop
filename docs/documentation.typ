= Ékes Ékszer
<ékes-ékszer>
== Projekt- és alkalmazásdokumentáció
<projekt--és-alkalmazásdokumentáció>
#strong[Verzió:] 1.0 \
#strong[Dátum:] 2026. november 29. \
#strong[Projekt:] Web Work Shop

#line(length: 100%)

== Tartalomjegyzék
<tartalomjegyzék>
+ #link(<bevezető>)[Bevezető]
+ #link(<a-projekt-célja>)[A projekt célja]
+ #link(<követelményspecifikáció>)[Követelményspecifikáció]
  - #link(<felhasználói-követelmények>)[3.1 Felhasználói követelmények]
  - #link(<rendszerkövetelmények>)[3.2 Rendszerkövetelmények]
+ #link(<tervezés>)[Tervezés]
  - #link(<architektúra>)[4.1 Architektúra]
  - #link(<modulok-és-adatmodell>)[4.2 Modulok és adatmodell]
  - #link(<felhasználói-felület-terve>)[4.3 Felhasználói felület terve]
  - #link(<projektmenedzsment-github-és-kanban>)[4.4 Projektmenedzsment]
  - #link(<schematic>)[4.5 Schematic]
+ #link(<az-alkalmazás-működése>)[Az alkalmazás működése]
  - #link(<a-felület-konkrét-megvalósítása>)[5.1 A felület konkrét megvalósítása]
  - #link(<hardver--és-futtatási-környezet>)[5.2 Hardver- és futtatási környezet]
+ #link(<összegzés>)[Összegzés]
  - #link(<további-fejlesztési-lehetőségek>)[6.1 További fejlesztési lehetőségek]
+ #link(<software-requirements-specification-srs>)[Software Requirements Specification]

#pagebreak()
== 1. Bevezető
<bevezető>
Az Ékes Ékszer egy hagyományos magyar népi ékszerek ihlette webes projekt. A jelenlegi alkalmazás egy márkabemutató oldalt és egy nyaklánc-testreszabó felületet tartalmaz. A látogató kiválaszthatja a nyaklánc szalagját, végdíszét és zárógyöngyét, majd beállíthatja a gyöngysorokat és azok méreteit.

A projekt technológiai alapját az Astro frontend és egy Rust nyelven definiált adatmodell adja. Az adatmodellből a `ts-rs` könyvtár TypeScript-típusokat generál, így a frontend és a Rust-modellek egymással összhangban álló adatszerkezeteket használhatnak.

Ez a dokumentáció az elkészült prototípust írja le. A szerkesztő böngészőoldalon működik; jelenleg nincs mögötte adatbázis, felhasználói fiók, rendelési folyamat vagy szerveroldali API.

== 2. A projekt célja
<a-projekt-célja>
A projekt célja egy vizuálisan igényes, könnyen kezelhető felület létrehozása, ahol a látogató személyre szabhat egy népi ékszer ihlette nyakláncot, és a konfigurációt megosztható formában továbbadhatja.

A jelenlegi változat céljai:

- a márka történetének és értékeinek bemutatása;
- a szalag, a végdísz és a zárógyöngy kiválasztásának lehetővé tétele;
- gyöngysorok összeállítása és méretezése;
- a konfiguráció adatainak megjelenítése;
- a terv megosztása URL-lel vagy kóddal;
- a frontend és a Rust-adatmodell közötti típuskapcsolat bemutatása.

A prototípus nem kezel fizetést, készletet, rendelést vagy ügyféladatokat.

== 3. Követelményspecifikáció
<követelményspecifikáció>
=== 3.1 Felhasználói követelmények
<felhasználói-követelmények>
A felhasználó fiók létrehozása nélkül:

+ megnyithatja az alkalmazás bemutatóoldalát és a nyaklánc-szerkesztőt;
+ kiválaszthatja a szalagot, a végdíszt és a zárógyöngyöt;
+ szín szerint szűrheti a szalag- és végdísz-katalógust;
+ kiválaszthatja az újonnan hozzáadandó gyöngy alapszínét;
+ hozzáadhat, szerkeszthet, kiüríthet vagy eltávolíthat gyöngysorokat és gyöngyöket;
+ módosíthatja a sorok és a nyaklánc végének hosszát;
+ megoszthatja a konfigurációt URL-lel vagy kóddal.

A megosztás a terv adatait az URL `design` paraméterében hordozza. Ez nem felhasználói fiókhoz kötött, szerveren tárolt terv.

==== Használatieset-diagram
<használatieset-diagram>
#image(".generated/use-case.svg", width: 100%)

#pagebreak()
=== 3.2 Rendszerkövetelmények
<rendszerkövetelmények>
==== 3.2.1 Funkcionális követelmények
<funkcionális-követelmények>
#align(center)[#table(
    columns: 3,
    align: (col, row) => (auto, auto, auto).at(col),
    inset: 6pt,
    [Azonosító], [Követelmény], [Állapot],
    [F-01], [A rendszer jelenítsen meg bemutatóoldalt a márka történetével és értékeivel.], [Megvalósítva],
    [F-02], [A felhasználó választhasson szalagot, végdíszt és zárógyöngyöt.], [Megvalósítva],
    [F-03], [A szalag- és végdísz-katalógus szín szerint szűrhető legyen.], [Megvalósítva],
    [F-04], [A felhasználó adhasson hozzá gyöngysort, és módosíthassa annak hosszát.], [Megvalósítva],
    [F-05],
    [A felhasználó gyöngyöket adhasson a sorhoz, cserélhesse a színüket, illetve üríthesse a sort.],
    [Megvalósítva],

    [F-06], [A konfiguráció adatai olvasható formában jelenjenek meg.], [Megvalósítva],
    [F-07], [A konfiguráció URL-lel vagy kóddal megosztható legyen.], [Megvalósítva],
    [F-08], [Sikertelen vágólap-másolás esetén a kód kézzel is kijelölhető legyen.], [Megvalósítva],
    [F-09], [A tervek szerveren történő mentése és a felhasználói fiókok kezelése.], [Nincs megvalósítva],
    [F-10], [Rendelés és online fizetés kezelése.], [Nincs megvalósítva],
  )
]

==== 3.2.2 Nem funkcionális követelmények
<nem-funkcionális-követelmények>
- #strong[Karbantarthatóság:] a frontend és az adatmodell elkülönített csomagokban található.
- #strong[Típusbiztonság:] a Rust-modellekből generált TypeScript-típusok biztosítják a közös adatstruktúrákat.
- #strong[Használhatóság:] a szerkesztő számozott lépésekre bontja a testreszabást, a kiválasztásokat pedig látható állapotjelzésekkel mutatja.
- #strong[Akadálymentesség:] a felület szemantikus HTML-elemeket, megnevezett vezérlőket és billentyűzetes kezelést alkalmaz. A gyöngyszín-választó nyílbillentyűkkel, Home, End és Escape billentyűkkel is kezelhető.
- #strong[Kompatibilitás:] a felület reszponzív stílusokat tartalmaz. A támogatott böngészők köre és a hozzájuk tartozó teszteredmények nincsenek rögzítve.
- #strong[Teljesítmény, biztonság és rendelkezésre állás:] számszerű célértékek nincsenek meghatározva. A terv megosztása URL-paraméterrel történik, nem titkosított vagy hozzáférés-vezérelt tárolással.

== 4. Tervezés
<tervezés>
=== 4.1 Architektúra
<architektúra>
A rendszer jelenlegi felépítése kliensoldali. Az Astro szolgáltatja az oldalakat és a komponenseket; a szerkesztő állapotát és műveleteit a böngészőben futó JavaScript kezeli. A Rust-csomag adatmodelleket definiál, és ezekből generálódnak a frontend által használt TypeScript-típusok.

Jelenleg nincs backend HTTP API, adatbázis vagy tartós szerveroldali adattárolás.

#image(".generated/architecture.svg", width: 100%)

=== 4.2 Modulok és adatmodell
<modulok-és-adatmodell>
#align(center)[#table(
    columns: 2,
    align: (col, row) => (auto, auto).at(col),
    inset: 6pt,
    [Modul], [Felelősség],
    [Astro oldalak], [A bemutatóoldal és a `/create` útvonal megjelenítése.],
    [`NecklaceCustomizer.astro`],
    [A szerkesztő felülete, a konfiguráció állapota, a katalógusok, a gyöngysor-műveletek és a megosztás kezelése.],

    [`Layout.astro`], [Közös HTML-váz, metaadatok és oldalelrendezés.],
    [Rust `necklace` modell], [A nyaklánc, a sorok, a gyöngyök, a szalag és a végdísz adatstruktúráinak meghatározása.],
    [Generált TypeScript-típusok], [A Rust-adatmodellek frontendoldali típusainak biztosítása.],
  )
]

A `Necklace` adatstruktúra fő mezői:

#align(center)[#table(
    columns: 2,
    align: (col, row) => (auto, auto).at(col),
    inset: 6pt,
    [Mező], [Jelentés],
    [`rows`], [A nyaklánc gyöngysorainak listája.],
    [`ribbon`], [A kiválasztott szalag azonosítója.],
    [`end_band`], [A kiválasztott végdísz azonosítója.],
    [`end_pearl`], [A kiválasztott zárógyöngy azonosítója.],
    [`end_length_mm`], [A nyaklánc végének hossza milliméterben.],
  )
]

Egy `NecklaceRow` a gyöngyazonosítók sorrendjét (`pattern`) és a sor teljes hosszát (`full_length_mm`) tárolja. A modellben szerepel továbbá `Pearl`, `Ribbon`, `EndBand`, `Color` és `Millimeters` típus is.

==== Adatmodell osztálydiagramja
<adatmodell-osztálydiagramja>
Az osztálydiagram a Rust-adatmodell típusait és a mezőkön keresztül kifejezett kapcsolatokat mutatja. A `Necklace` sorokat értékként tartalmazza; a katalóguselemekre azonosítókon keresztül hivatkozik.

#image(".generated/data-model.svg", width: 100%)

==== Adatbázisterv
<adatbázisterv>
A jelenlegi verzió nem használ adatbázist, ezért adatbázis-séma és adatbázis-kapcsolat nincs. A konfiguráció a böngészőben áll össze, és megosztáskor Base64URL-kódolású JSON kerül az URL-be. A megosztható URL birtokában a terv visszatölthető; a kódolás önmagában nem jelent titkosítást.

=== 4.3 Felhasználói felület terve
<felhasználói-felület-terve>
A szerkesztő öt fő, számozott szekcióból áll:

+ szalag kiválasztása;
+ végdísz kiválasztása;
+ zárógyöngy kiválasztása;
+ az új gyöngyök alapszínének beállítása;
+ gyöngysorok és méretek szerkesztése.

A katalógusok kártyákat és színmintákat használnak. A gyöngysor hossza léptetővezérlővel állítható. Egy már felvett gyöngyre kattintva színválasztó jelenik meg. A megosztási panel a kódot, a másolási lehetőségeket és a konfiguráció JSON-előnézetét tartalmazza.

A felület reszponzív CSS-szabályokat tartalmaz. A bemutatóoldal mobilnézetben egymás alá rendezi a fő tartalmi blokkokat, és elrejti a navigáció kevésbé fontos elemeit.

=== 4.4 Projektmenedzsment – GitHub és Kanban
<projektmenedzsment-github-és-kanban>
A repository README-je GitHub-issue-khoz kapcsolódó munkafolyamatot dokumentál. Az ágak elnevezése követheti az issue típusát, területét és számát; a pull request címei Conventional Commits formátumhoz igazodnak. A projekt gyökérkönyvtárában található `justfile` automatizálja többek között a fejlesztői indítást, a buildet és az ellenőrzéseket.

A konkrét Kanban-tábla állapota és a feladatok aktuális oszlopai a forráskódból nem állapíthatók meg. Ezeket a dokumentáció véglegesítése előtt az aktuális GitHub-projekt alapján kell kiegészíteni.

=== 4.5 Schematic
<schematic>
A projektben nincs külön hardveres kapcsolási rajz vagy elektronikai egység. A rendszer webalkalmazásból és a hozzá tartozó fejlesztői eszközökből áll.

== 5. Az alkalmazás működése
<az-alkalmazás-működése>
=== 5.1 A felület konkrét megvalósítása
<a-felület-konkrét-megvalósítása>
A bemutatóoldal a projekt történetét és értékeit jeleníti meg, valamint hivatkozásokat biztosít a szerkesztőhöz. A `/create` útvonalon található nyaklánc-szerkesztő egy kezdeti, példaként szolgáló konfigurációval indul.

A szerkesztőben a felhasználó:

- a szalag- és végdísz-katalógust színcsalád szerint szűrheti;
- kiválaszthatja a végdíszt és a zárógyöngyöt;
- beállíthatja, milyen színű gyöngy kerüljön a sorba a hozzáadás gombbal;
- új sort adhat hozzá, módosíthatja a hosszát, illetve törölheti a sort vagy annak gyöngyeit;
- egy meglévő gyöngyre kattintva módosíthatja annak színét;
- kimásolhatja a megosztási URL-t vagy a kódot.

A konfiguráció változásakor frissül a JSON-előnézet és az oldal URL-jének `design` paramétere. Megnyitáskor a szerkesztő megpróbálja visszaállítani az URL-ben kódolt tervet. A beolvasott adatokat ellenőrzi, többek között a választható azonosítók, a sorok száma, a pozitív méretek és a soronkénti gyöngyszám alapján. Hibás vagy nem elfogadható adat esetén a felület a kezdő konfigurációval indul.

Ha a vágólap nem érhető el vagy a másolás sikertelen, a felület kézi másolásra megjeleníti a kódot.

=== 5.2 Hardver- és futtatási környezet
<hardver--és-futtatási-környezet>
A futtatáshoz nincs szükség külön hardverre. A fejlesztői környezet fő elemei:

- Node.js 22.12 vagy újabb és npm;
- Rust és Cargo;
- a projektfeladatokat futtató `just`;
- a Rust-változások automatikus figyeléséhez opcionálisan `cargo-watch`.

Fejlesztés közben a frontend helyi címe alapértelmezés szerint `http://localhost:4321`. A projekt build- és ellenőrző parancsai a repository gyökérkönyvtárában lévő `justfile`-ban találhatók.

== 6. Összegzés
<összegzés>
A projekt egy márkaarculatot bemutató Astro weboldalt és egy kliensoldali nyaklánc-testreszabót valósít meg. A felhasználó összeállíthatja a nyaklánc fő elemeit, módosíthatja a gyöngysorokat, majd URL vagy kód segítségével megoszthatja a tervet. A Rust-modellekből generált TypeScript-típusok alapot adnak a frontend és az adatmodell összekapcsolásához.

A rendszer jelenleg prototípus: a megosztás nem szerveroldali mentés, és nem része a működésnek a rendelés, a fizetés, az adminisztráció vagy a felhasználókezelés.

=== 6.1 További fejlesztési lehetőségek
<további-fejlesztési-lehetőségek>
- API és adatbázis kialakítása a tervek tartós tárolásához;
- felhasználói fiókok és a tervek hozzáférésének kezelése;
- a katalógusok adatainak külső konfigurációból vagy adatbázisból történő betöltése;
- a terv nyomtatható vagy PDF-formátumú specifikációjának elkészítése;
- rendelési és fizetési folyamat megvalósítása;
- automatizált tesztek és böngésző-kompatibilitási ellenőrzések bővítése;
- mérhető teljesítmény-, akadálymentességi és biztonsági célértékek meghatározása;
- a GitHub Kanban-tábla tényleges állapotának és a csapatszerepeknek a dokumentálása.

#pagebreak()
#include "SRS.typ"
