= Tesztmenedzsment-terv
<appendix-test-management>

== Cél és hatókör

A terv a jelenlegi kliensoldali nyaklánc-testreszabó és a Rust-adatmodell ellenőrzését írja le. A fiókkezelés, fizetés, rendelés és szerveroldali mentés nem tesztelhető, mert ezek még nem részei a megvalósításnak.

== Tesztstratégia

Az ellenőrzést az érintett változtatás legszűkebb tesztjével kell kezdeni, majd a teljes builddel és dokumentumgenerálással folytatni. A Rust-modell változtatásait teszttel és Clippyval, a frontend változtatásait Astro checkkel, az átadásra szánt állapotot teljes frontend/backend builddel ellenőrizzük. Automatizált böngészőteszt-csomag jelenleg nincs, ezért a funkcionális elfogadási eseteket manuálisan kell futtatni.

Belépési feltétel: a változtatás elkészült, függőségek telepítve vannak, és az érintett követelmény vagy issue azonosítható.

Kilépési feltétel: az érintett automatizált ellenőrzések sikeresek, a manuális tesztek eredménye rögzített, a kritikus hibák javítva vannak, és a kiadásra szánt dokumentáció PDF-je újragenerálható.

Hiba esetén issue-t kell nyitni, követelményhez rendelni, a javítást pull requestben felülvizsgálni, majd az érintett tesztet újra lefuttatni.

== Automatizált ellenőrzések

#align(center)[#table(
  columns: 2,
  align: (col, row) => (auto, auto).at(col),
  inset: 6pt,
  [Parancs], [Ellenőrzés],
  [`cargo test --manifest-path apps/backend/Cargo.toml`],
  [Rust-tesztek; a modellábra mezőit, variánsait és kapcsolatait ellenőrző egységteszt is fut.],

  [`cargo clippy --manifest-path apps/backend/Cargo.toml -- -D warnings`],
  [Rust statikus ellenőrzése figyelmeztetések nélkül.],

  [`npm --prefix apps/frontend run check`], [Astro és TypeScript diagnosztikák.],
  [`just build`], [Frontend- és backend-build.],
  [`just docs-pdf`], [PlantUML-diagramok és az egyetlen Typst dokumentum-PDF generálása.],
)]

== Manuális elfogadási tesztek

#align(center)[#table(
  columns: 3,
  align: (col, row) => (auto, auto, auto).at(col),
  inset: 6pt,
  [Azonosító / követelmény], [Művelet], [Elvárt eredmény],
  [T-01 / F-01, F-02],
  [Nyisd meg a bemutatóoldalt, majd a `/create` útvonalat.],
  [Az oldalak betöltődnek; a szerkesztő kezdő konfigurációt mutat.],

  [T-02 / F-02, F-03],
  [Szűrd a szalag- és végdísz-katalógust színre, majd válassz elemet.],
  [A lista szűkül, a választás láthatóan frissül.],

  [T-03 / F-04, F-05],
  [Adj hozzá és távolíts el sort; adj hozzá, színezz át és üríts gyöngyöket; módosíts méreteket.],
  [A sorok, gyöngyök és mértékek a műveletnek megfelelően frissülnek.],

  [T-04 / F-06, F-07],
  [Módosítsd a tervet, másold ki az URL-t, majd nyisd meg új böngészőfülön.],
  [A JSON-előnézet és az URL frissül; a megosztott konfiguráció visszaáll.],

  [T-05 / F-07],
  [Nyiss meg hibás vagy érvénytelen azonosítót tartalmazó `design` paramétert.],
  [Az alkalmazás a kezdő konfigurációra áll vissza, és nem omlik össze.],

  [T-06 / F-08],
  [Tiltsd le vagy utasítsd el a vágólap-hozzáférést, majd próbálj másolni.],
  [A megosztási kód kézzel kijelölhetővé válik és a felület állapotüzenetet ad.],
)]

Ezek a tesztesetek végrehajtandó esetek; eredményük csak futtatás és rögzítés után tekinthető igazoltnak. A nem megvalósított rendelés-, fiók- és szerveroldali mentési funkciók nem tartoznak a jelenlegi kiadás teszthatókörébe.

== Tesztfutási napló

#align(center)[#table(
  columns: 6,
  align: (col, row) => (auto, auto, auto, auto, auto, auto).at(col),
  inset: 6pt,
  [Dátum], [Tesztelő], [Teszteset/parancs], [Környezet], [Eredmény], [Issue vagy megjegyzés],
  [Kitöltendő],
  [Kitöltendő],
  [Kitöltendő],
  [Böngésző, operációs rendszer, verzió],
  [Pass/Fail],
  [Hivatkozás vagy megjegyzés],
)]

Minden kiadás vagy bemutató előtti futáskor rögzíteni kell a dátumot, a tesztelő nevét, a böngészőt és annak verzióját, az operációs rendszert, az eredményt és az esetleges hibajegy hivatkozását.
