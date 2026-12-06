# Ékes Ékszer
## Projekt- és alkalmazásdokumentáció

**Verzió:** 1.0  
**Dátum:** 2026. november 29.  
**Projekt:** Web Work Shop

---

## Tartalomjegyzék

1. [Bevezető](#1-bevezető)
2. [A projekt célja](#2-a-projekt-célja)
3. [Követelményspecifikáció](#3-követelményspecifikáció)
   - [3.1 Felhasználói követelmények](#31-felhasználói-követelmények)
   - [3.2 Rendszerkövetelmények](#32-rendszerkövetelmények)
4. [Tervezés](#4-tervezés)
   - [4.1 Architektúra](#41-architektúra)
   - [4.2 Modulok és adatmodell](#42-modulok-és-adatmodell)
   - [4.3 Felhasználói felület terve](#43-felhasználói-felület-terve)
   - [4.4 Projektmenedzsment](#44-projektmenedzsment-github-kanban)
   - [4.5 Schematic](#45-schematic)
5. [Az alkalmazás működése](#5-az-alkalmazás-működése)
   - [5.1 A felület konkrét megvalósítása](#51-a-felület-konkrét-megvalósítása)
   - [5.2 Hardver- és futtatási környezet](#52-hardver--és-futtatási-környezet)
6. [Összegzés](#6-összegzés)
   - [6.1 További fejlesztési lehetőségek](#61-további-fejlesztési-lehetőségek)

<div style="break-before: page; page-break-before: always;"></div>


## 1. Bevezető

Az Ékes Ékszer egy hagyományos magyar népi ékszerek ihlette webes projekt. A jelenlegi alkalmazás egy márkabemutató oldalt és egy nyaklánc-testreszabó felületet tartalmaz. A látogató kiválaszthatja a nyaklánc szalagját, végdíszét és zárógyöngyét, majd beállíthatja a gyöngysorokat és azok méreteit.

A projekt technológiai alapját az Astro frontend és egy Rust nyelven definiált adatmodell adja. Az adatmodellből a `ts-rs` könyvtár TypeScript-típusokat generál, így a frontend és a Rust-modellek egymással összhangban álló adatszerkezeteket használhatnak.

Ez a dokumentáció az elkészült prototípust írja le. A szerkesztő böngészőoldalon működik; jelenleg nincs mögötte adatbázis, felhasználói fiók, rendelési folyamat vagy szerveroldali API.


## 2. A projekt célja

A projekt célja egy vizuálisan igényes, könnyen kezelhető felület létrehozása, ahol a látogató személyre szabhat egy népi ékszer ihlette nyakláncot, és a konfigurációt megosztható formában továbbadhatja.

A jelenlegi változat céljai:

- a márka történetének és értékeinek bemutatása;
- a szalag, a végdísz és a zárógyöngy kiválasztásának lehetővé tétele;
- gyöngysorok összeállítása és méretezése;
- a konfiguráció adatainak megjelenítése;
- a terv megosztása URL-lel vagy kóddal;
- a frontend és a Rust-adatmodell közötti típuskapcsolat bemutatása.

A prototípus nem kezel fizetést, készletet, rendelést vagy ügyféladatokat.


## 3. Követelményspecifikáció

### 3.1 Felhasználói követelmények

A felhasználó fiók létrehozása nélkül:

1. megnyithatja az alkalmazás bemutatóoldalát és a nyaklánc-szerkesztőt;
2. kiválaszthatja a szalagot, a végdíszt és a zárógyöngyöt;
3. szín szerint szűrheti a szalag- és végdísz-katalógust;
4. kiválaszthatja az újonnan hozzáadandó gyöngy alapszínét;
5. hozzáadhat, szerkeszthet, kiüríthet vagy eltávolíthat gyöngysorokat és gyöngyöket;
6. módosíthatja a sorok és a nyaklánc végének hosszát;
7. megoszthatja a konfigurációt URL-lel vagy kóddal.

A megosztás a terv adatait az URL `design` paraméterében hordozza. Ez nem felhasználói fiókhoz kötött, szerveren tárolt terv.

#### Használatieset-diagram

```plantuml
@startuml
left to right direction

actor "Felhasználó" as U
usecase "Bemutatóoldal megtekintése" as A
usecase "Szerkesztő megnyitása" as B
usecase "Szalag kiválasztása" as C
usecase "Végdísz kiválasztása" as D
usecase "Zárógyöngy kiválasztása" as E
usecase "Gyöngysorok szerkesztése" as F
usecase "Méretek beállítása" as G
usecase "Terv megosztása" as H

U --> A
U --> B
U --> C
U --> D
U --> E
U --> F
U --> G
U --> H
@enduml
```
<div style="break-before: page; page-break-before: always;"></div>


### 3.2 Rendszerkövetelmények

#### 3.2.1 Funkcionális követelmények

| Azonosító | Követelmény | Állapot |
|---|---|---|
| F-01 | A rendszer jelenítsen meg bemutatóoldalt a márka történetével és értékeivel. | Megvalósítva |
| F-02 | A felhasználó választhasson szalagot, végdíszt és zárógyöngyöt. | Megvalósítva |
| F-03 | A szalag- és végdísz-katalógus szín szerint szűrhető legyen. | Megvalósítva |
| F-04 | A felhasználó adhasson hozzá gyöngysort, és módosíthassa annak hosszát. | Megvalósítva |
| F-05 | A felhasználó gyöngyöket adhasson a sorhoz, cserélhesse a színüket, illetve üríthesse a sort. | Megvalósítva |
| F-06 | A konfiguráció adatai olvasható formában jelenjenek meg. | Megvalósítva |
| F-07 | A konfiguráció URL-lel vagy kóddal megosztható legyen. | Megvalósítva |
| F-08 | Sikertelen vágólap-másolás esetén a kód kézzel is kijelölhető legyen. | Megvalósítva |
| F-09 | A tervek szerveren történő mentése és a felhasználói fiókok kezelése. | Nincs megvalósítva |
| F-10 | Rendelés és online fizetés kezelése. | Nincs megvalósítva |

#### 3.2.2 Nem funkcionális követelmények

- **Karbantarthatóság:** a frontend és az adatmodell elkülönített csomagokban található.
- **Típusbiztonság:** a Rust-modellekből generált TypeScript-típusok biztosítják a közös adatstruktúrákat.
- **Használhatóság:** a szerkesztő számozott lépésekre bontja a testreszabást, a kiválasztásokat pedig látható állapotjelzésekkel mutatja.
- **Akadálymentesség:** a felület szemantikus HTML-elemeket, megnevezett vezérlőket és billentyűzetes kezelést alkalmaz. A gyöngyszín-választó nyílbillentyűkkel, Home, End és Escape billentyűkkel is kezelhető.
- **Kompatibilitás:** a felület reszponzív stílusokat tartalmaz. A támogatott böngészők köre és a hozzájuk tartozó teszteredmények nincsenek rögzítve.
- **Teljesítmény, biztonság és rendelkezésre állás:** számszerű célértékek nincsenek meghatározva. A terv megosztása URL-paraméterrel történik, nem titkosított vagy hozzáférés-vezérelt tárolással.


## 4. Tervezés

### 4.1 Architektúra

A rendszer jelenlegi felépítése kliensoldali. Az Astro szolgáltatja az oldalakat és a komponenseket; a szerkesztő állapotát és műveleteit a böngészőben futó JavaScript kezeli. A Rust-csomag adatmodelleket definiál, és ezekből generálódnak a frontend által használt TypeScript-típusok.

Jelenleg nincs backend HTTP API, adatbázis vagy tartós szerveroldali adattárolás.

```plantuml
@startuml
left to right direction

component "Felhasználó böngészője" as U
component "Astro oldalak" as P
component "NecklaceCustomizer komponens" as C
component "Böngészőoldali állapot és megosztás" as S
component "Generált TypeScript-típusok" as T
component "Rust adatmodellek" as R
component "ts-rs generálás" as G

U --> P
P --> C
C --> S
R --> G
G --> T
T ..> C : típusellenőrzés
@enduml
```

### 4.2 Modulok és adatmodell

| Modul | Felelősség |
|---|---|
| Astro oldalak | A bemutatóoldal és a `/create` útvonal megjelenítése. |
| `NecklaceCustomizer.astro` | A szerkesztő felülete, a konfiguráció állapota, a katalógusok, a gyöngysor-műveletek és a megosztás kezelése. |
| `Layout.astro` | Közös HTML-váz, metaadatok és oldalelrendezés. |
| Rust `necklace` modell | A nyaklánc, a sorok, a gyöngyök, a szalag és a végdísz adatstruktúráinak meghatározása. |
| Generált TypeScript-típusok | A Rust-adatmodellek frontendoldali típusainak biztosítása. |

A `Necklace` adatstruktúra fő mezői:

| Mező | Jelentés |
|---|---|
| `rows` | A nyaklánc gyöngysorainak listája. |
| `ribbon` | A kiválasztott szalag azonosítója. |
| `end_band` | A kiválasztott végdísz azonosítója. |
| `end_pearl` | A kiválasztott zárógyöngy azonosítója. |
| `end_length_mm` | A nyaklánc végének hossza milliméterben. |

Egy `NecklaceRow` a gyöngyazonosítók sorrendjét (`pattern`) és a sor teljes hosszát (`full_length_mm`) tárolja. A modellben szerepel továbbá `Pearl`, `Ribbon`, `EndBand`, `Color` és `Millimeters` típus is.

#### Adatmodell osztálydiagramja

Az osztálydiagram a Rust-adatmodell típusait és a mezőkön keresztül kifejezett kapcsolatokat mutatja. A `Necklace` sorokat értékként tartalmazza; a katalóguselemekre azonosítókon keresztül hivatkozik.

<!-- generated-rust-data-model-class-diagram -->

#### Adatbázisterv

A jelenlegi verzió nem használ adatbázist, ezért adatbázis-séma és adatbázis-kapcsolat nincs. A konfiguráció a böngészőben áll össze, és megosztáskor Base64URL-kódolású JSON kerül az URL-be. A megosztható URL birtokában a terv visszatölthető; a kódolás önmagában nem jelent titkosítást.

### 4.3 Felhasználói felület terve

A szerkesztő öt fő, számozott szekcióból áll:

1. szalag kiválasztása;
2. végdísz kiválasztása;
3. zárógyöngy kiválasztása;
4. az új gyöngyök alapszínének beállítása;
5. gyöngysorok és méretek szerkesztése.

A katalógusok kártyákat és színmintákat használnak. A gyöngysor hossza léptetővezérlővel állítható. Egy már felvett gyöngyre kattintva színválasztó jelenik meg. A megosztási panel a kódot, a másolási lehetőségeket és a konfiguráció JSON-előnézetét tartalmazza.

A felület reszponzív CSS-szabályokat tartalmaz. A bemutatóoldal mobilnézetben egymás alá rendezi a fő tartalmi blokkokat, és elrejti a navigáció kevésbé fontos elemeit.

### 4.4 Projektmenedzsment – GitHub és Kanban

A repository README-je GitHub-issue-khoz kapcsolódó munkafolyamatot dokumentál. Az ágak elnevezése követheti az issue típusát, területét és számát; a pull request címei Conventional Commits formátumhoz igazodnak. A projekt gyökérkönyvtárában található `justfile` automatizálja többek között a fejlesztői indítást, a buildet és az ellenőrzéseket.

A konkrét Kanban-tábla állapota és a feladatok aktuális oszlopai a forráskódból nem állapíthatók meg. Ezeket a dokumentáció véglegesítése előtt az aktuális GitHub-projekt alapján kell kiegészíteni.

### 4.5 Schematic

A projektben nincs külön hardveres kapcsolási rajz vagy elektronikai egység. A rendszer webalkalmazásból és a hozzá tartozó fejlesztői eszközökből áll.


## 5. Az alkalmazás működése

### 5.1 A felület konkrét megvalósítása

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

### 5.2 Hardver- és futtatási környezet

A futtatáshoz nincs szükség külön hardverre. A fejlesztői környezet fő elemei:

- Node.js 22.12 vagy újabb és npm;
- Rust és Cargo;
- a projektfeladatokat futtató `just`;
- a Rust-változások automatikus figyeléséhez opcionálisan `cargo-watch`.

Fejlesztés közben a frontend helyi címe alapértelmezés szerint `http://localhost:4321`. A projekt build- és ellenőrző parancsai a repository gyökérkönyvtárában lévő `justfile`-ban találhatók.


## 6. Összegzés

A projekt egy márkaarculatot bemutató Astro weboldalt és egy kliensoldali nyaklánc-testreszabót valósít meg. A felhasználó összeállíthatja a nyaklánc fő elemeit, módosíthatja a gyöngysorokat, majd URL vagy kód segítségével megoszthatja a tervet. A Rust-modellekből generált TypeScript-típusok alapot adnak a frontend és az adatmodell összekapcsolásához.

A rendszer jelenleg prototípus: a megosztás nem szerveroldali mentés, és nem része a működésnek a rendelés, a fizetés, az adminisztráció vagy a felhasználókezelés.

### 6.1 További fejlesztési lehetőségek

- API és adatbázis kialakítása a tervek tartós tárolásához;
- felhasználói fiókok és a tervek hozzáférésének kezelése;
- a katalógusok adatainak külső konfigurációból vagy adatbázisból történő betöltése;
- a terv nyomtatható vagy PDF-formátumú specifikációjának elkészítése;
- rendelési és fizetési folyamat megvalósítása;
- automatizált tesztek és böngésző-kompatibilitási ellenőrzések bővítése;
- mérhető teljesítmény-, akadálymentességi és biztonsági célértékek meghatározása;
- a GitHub Kanban-tábla tényleges állapotának és a csapatszerepeknek a dokumentálása.
