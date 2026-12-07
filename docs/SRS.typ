= Szoftverkövetelmény-specifikáció (SRS)
<software-requirements-specification-srs>
== Ékes Ékszer
<srs-title>
#strong[Verzió:] 0.1.0
#strong[Állapot:] A prototípushoz igazított alapkövetelmény; csapat általi jóváhagyásra vár
#strong[Szerzők:] Pal Anita, Berkeczi Róbert
#strong[Dátum:] 2026.12.07

#line(length: 100%)

== 1. Rendeltetés és termékhatókör
<purpose-and-product-scope>
Az Ékes Ékszer tervezett formájában olyan webalkalmazás, amely a magyar
néptánchagyományok ihlette nyakláncok megtervezését teszi lehetővé. A vásárlók
összeállíthatják a nyakláncot, majd megoszthatják annak specifikációját az
ékszert elkészítő kézművessel.

Ez a specifikáció különválasztja a tervezett terméket a jelenlegi
megvalósítástól. A repository egy Astro frontendet, generált TypeScript-
kötésekkel rendelkező Rust-adatmodelleket és egy nyaklánc-testreszabó
prototípust tartalmaz. A prototípusban kiválaszthatók a nyaklánc elemei,
szerkeszthetők a gyöngysorok, és URL-en keresztül megoszthatók a tervek; a
tartós mentés, a fiókkezelés és a rendelés még nincs megvalósítva.

=== 1.1 A hatókör része
<in-scope>
- A nyakláncsorok és gyöngymintáik összeállítása.
- A terv előnézetének megjelenítése szerkesztés közben.
- A kézművessel megosztható tervspecifikáció előállítása.
- Alap biztosítása a vásárlói tervek kézműves általi megtekintéséhez.

=== 1.2 A jelenlegi megvalósítás hatókörén kívül
<out-of-scope-for-the-current-implementation>
- Vásárlói fiókok, hitelesítés és jogosultságkezelés.
- Online fizetés, rendelésteljesítés és készletkezelés.
- A kézműves katalógusának adminisztrációja.
- E-mailes kézbesítés, PDF-generálás és képexport.

== 2. Felhasználók és szerepkörök
<users-and-roles>
A jelenlegi alkalmazásban nincsenek felhasználói fiókok vagy szerepkör-alapú
hozzáférés-vezérlés.

== 3. Funkcionális követelmények
<functional-requirements>
Az ebben a fejezetben szereplő követelmények a tervezett terméket írják le. A
jelenlegi prototípus részben megvalósítja a testreszabásra és a tervmegosztásra
vonatkozó követelményeket; a megvalósított funkciókat az 5. fejezet foglalja
össze.

=== 3.1 Nyaklánctervezés
<necklace-design>
- #strong[FR-3.1.1:] A rendszer tegye lehetővé a vásárló számára a nyakláncsorok számának beállítását.
- #strong[FR-3.1.2:] A rendszer tegye lehetővé, hogy a vásárló a termékkatalógusból válasszon gyöngyöket az elérhető típus, méret, anyag és szín alapján.
- #strong[FR-3.1.3:] A rendszer tegye lehetővé a gyöngyök sorrendjének megadását minden nyakláncsorban.
- #strong[FR-3.1.4:] A rendszer jelenítse meg az aktuális terv vizuális előnézetét, és frissítse azt a konfiguráció módosításakor.
- #strong[FR-3.1.5:] A rendszer tegye lehetővé az alkalmazandó nyakláncméretek és zárási módok beállítását.

=== 3.2 Tervspecifikáció és megosztás
<design-specification-and-sharing>
- #strong[FR-3.2.1:] A rendszer adjon áttekinthető összefoglalót az elkészült tervről a kézműves számára.
- #strong[FR-3.2.2:] A rendszer tegye lehetővé, hogy a vásárló megossza a mentett tervet a kézművessel.
- #strong[FR-3.2.3:] A terv összefoglalója tartalmazzon elegendő információt a kiválasztott gyöngyök, azok sorrendje és mennyisége azonosításához.

A tárolási formátum, a megőrzési idő és a megosztás módja még nincs
meghatározva. Az exportformátumok és az e-mailes kézbesítés nem követelményei a
jelenlegi megvalósításnak.

== 4. Nem funkcionális követelmények
<non-functional-requirements>
- #strong[Karbantarthatóság:] A frontend maradjon önállóan buildelhető és futtatható.
- #strong[Kompatibilitás:] A termékfelület megvalósítása után az alkalmazás legyen használható az aktuális asztali és mobilböngészőkben.
- #strong[Biztonság:] A később megvalósuló mentési és megosztási funkciók védjék a vásárlói tervadatokat, és szükség szerint korlátozzák a mentett tervekhez való hozzáférést. A hitelesítés és a szükséges hozzáférési modell még meghatározandó.
- #strong[Teljesítmény- és rendelkezésreállási célok:] Számszerű célértékek még nincsenek; ezeket az éles üzembe állítás előtt meg kell határozni.

== 5. Jelenlegi megvalósítás és architektúra
<current-implementation-and-architecture>
=== 5.1 A repository összetevői
<repository-components>
#align(center)[#table(
    columns: 2,
    align: (col, row) => (left, left).at(col),
    inset: 6pt,
    [Összetevő], [Jelenlegi megvalósítás],
    [Frontend], [Astro 7 alkalmazás az `apps/frontend` könyvtárban, Astro React-integrációval.],
    [Nyaklánc-testreszabó],
    [Böngészőben futó prototípus a nyaklánc elemeinek kiválasztására, a gyöngysorok szerkesztésére és a tervek URL-en keresztüli megosztására.],

    [Adattárolás], [Nincs adatbázis vagy tartós adattárolás beállítva.],
    [Helyi fejlesztés],
    [A gyökérkönyvtárban található `justfile` parancsokat biztosít a frontend és az adatmodell-könyvtár futtatásához, buildeléséhez és ellenőrzéséhez.],
  )
]

== 6. Felhasználói felületre vonatkozó hivatkozások
<user-interface-references>
- #strong[Figma-terv:] #link(
    "https://www.figma.com/design/uZC856mBdonOGqfALBivDy/Untitled?node-id=0-1&p=f&t=L9xWF1Tnb3o1mp65-0",
  )[Ékes Ékszer terve]
- #strong[Testreszabó felhasználói folyamata:] #link(
    "./CUSTOMIZER_WORKFLOW.md",
  )[A nyaklánc-testreszabó felhasználói folyamata]
- #strong[Tervezett fő felületi elemek:]
  - A nyaklánc előnézete.
  - Nyakláncsor- és gyöngyválasztó vezérlők.
  - Tervösszefoglaló a kézműves számára.

A jelenlegi prototípus vezérlőket biztosít a nyaklánc elemeinek kiválasztásához,
a gyöngysorok szerkesztéséhez és a tervek URL-en keresztüli megosztásához. A
tartós adattárolás, a felhasználói fiókok és a kézműves általi felülvizsgálati
folyamat még nincs megvalósítva.

== 7. Adatok és külső függőségek
<data-and-external-dependencies>
A jelenlegi alkalmazás nem használ adatbázist, külső szolgáltatást vagy
termékspecifikus integrációt. A gyöngykatalógus, a tervtárolás és a megosztás
módja a kapcsolódó funkciók megvalósításakor kerül kiválasztásra. A nyaklánc-
tervek PDF- vagy képexportja és az e-mail-szolgáltatások nem részei a
termékhatókörnek; a repository dokumentációs PDF-je fejlesztési feladatként
készül.

== 8. Megvalósítási ütemterv
<delivery-roadmap>
- ☒ #strong[Alapok:] Az Astro frontend, a Rust-adatmodellek és a gyökérkönyvtár fejlesztői parancsainak kialakítása.
- ◐ #strong[Tervezési folyamat:] Az elemek kiválasztása, valamint a nyakláncsorok és gyöngyök szerkesztése elkészült; külön vizuális nyaklánc-előnézet nincs.
- ◐ #strong[Tervösszefoglaló:] JSON-előnézet rendelkezésre áll; a kézműves munkáját támogató tervspecifikáció még nincs megvalósítva.
- ◐ #strong[Adattárolás és megosztás:] Az URL-kódolású tervmegosztás elkészült; szerveroldali adattárolás és mentett tervek nincsenek.
- ☐ #strong[Kézműves-munkafolyamat:] Meg kell határozni és meg kell valósítani, hogyan férnek hozzá a kézművesek a vásárlói tervspecifikációkhoz.
- ☐ #strong[Éles üzemre felkészítés:] Mérhető teljesítmény-, biztonsági, akadálymentességi és telepítési követelményeket kell meghatározni, majd ezek teljesülését ellenőrizni.
