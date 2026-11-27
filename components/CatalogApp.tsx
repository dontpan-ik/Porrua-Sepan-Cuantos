"use client";

import { useEffect, useMemo, useRef, useState } from "react";
import { CoverArt, numberLabel, PRINTED_COVERS } from "@/components/CoverArt";
import { filterBooks } from "@/lib/filter";
import type { Book, Catalog } from "@/lib/types";

const STORE_KEY = "sepan-cuantos-cover-photos";
const RANGES = ["all", "1-50", "51-100", "101-150", "151-200", "201-250"] as const;

type PhotoMap = Record<string, string>;

function photoSrc(number: number, custom: PhotoMap): string {
  if (Object.prototype.hasOwnProperty.call(custom, String(number))) {
    const value = custom[String(number)];
    return value && value !== "none" ? value : "";
  }
  return PRINTED_COVERS[number] ?? "";
}

function fileToCover(file: File): Promise<string> {
  return new Promise((resolve, reject) => {
    const reader = new FileReader();
    reader.onerror = () => reject(new Error("read"));
    reader.onload = () => {
      const img = new Image();
      img.onload = () => {
        const maxEdge = 720;
        const w = img.naturalWidth || img.width;
        const h = img.naturalHeight || img.height;
        if (!w || !h) {
          reject(new Error("size"));
          return;
        }
        const scale = Math.min(1, maxEdge / Math.max(w, h));
        const canvas = document.createElement("canvas");
        canvas.width = Math.max(1, Math.round(w * scale));
        canvas.height = Math.max(1, Math.round(h * scale));
        const ctx = canvas.getContext("2d");
        if (!ctx) {
          reject(new Error("canvas"));
          return;
        }
        ctx.fillStyle = "#f7efdb";
        ctx.fillRect(0, 0, canvas.width, canvas.height);
        ctx.drawImage(img, 0, 0, canvas.width, canvas.height);
        resolve(canvas.toDataURL("image/jpeg", 0.82));
      };
      img.onerror = () => reject(new Error("image"));
      img.src = String(reader.result);
    };
    reader.readAsDataURL(file);
  });
}

export function CatalogApp({ catalog }: { catalog: Catalog }) {
  const [query, setQuery] = useState("");
  const [range, setRange] = useState<string>("all");
  const [flaggedOnly, setFlaggedOnly] = useState(false);
  const [customPhotos, setCustomPhotos] = useState<PhotoMap>({});
  const [openBook, setOpenBook] = useState<Book | null>(null);
  const [hint, setHint] = useState("Saved in this browser only. The catalogue text stays as published.");
  const dialogRef = useRef<HTMLDialogElement>(null);
  const openNumber = useRef<number | null>(null);
  const photosRef = useRef<PhotoMap>({});
  photosRef.current = customPhotos;

  useEffect(() => {
    try {
      const stored = JSON.parse(localStorage.getItem(STORE_KEY) || "{}") as PhotoMap;
      if (stored && typeof stored === "object") setCustomPhotos(stored);
    } catch {
      setCustomPhotos({});
    }
  }, []);

  useEffect(() => {
    openNumber.current = openBook?.number ?? null;
    const dialog = dialogRef.current;
    if (!dialog) return;
    if (openBook && !dialog.open) dialog.showModal();
    if (!openBook && dialog.open) dialog.close();
  }, [openBook]);

  const shown = useMemo(
    () => filterBooks(catalog.books, { q: query, range, flagged: flaggedOnly }),
    [catalog.books, query, range, flaggedOnly]
  );

  function persist(next: PhotoMap) {
    try {
      localStorage.setItem(STORE_KEY, JSON.stringify(next));
      setCustomPhotos(next);
      setHint("Saved in this browser only. The catalogue text stays as published.");
      return true;
    } catch {
      setHint("Could not save — browser storage is full. Try a smaller image.");
      return false;
    }
  }

  function coverNote(book: Book): string {
    const key = String(book.number);
    const override = Object.prototype.hasOwnProperty.call(customPhotos, key);
    const src = photoSrc(book.number, customPhotos);
    if (override && customPhotos[key] !== "none") {
      return "Your photograph for this number. It is saved in this browser.";
    }
    if (src && PRINTED_COVERS[book.number]) {
      return "Photograph of a printed copy. A replacement stays in this browser; Restore original brings this photograph back.";
    }
    if (override && customPhotos[key] === "none") {
      return "Redrawn cover. The printed photograph stays hidden until you restore the original.";
    }
    return "Redrawn in Porrúa's original «Sepan Cuantos…» design. Choose a photograph to use it as this cover; it stays in this browser.";
  }

  async function onFile(file: File | undefined) {
    const number = openNumber.current;
    if (!file || number == null) return;
    if (file.type && !file.type.startsWith("image/")) {
      setHint("Choose an image file.");
      return;
    }
    try {
      const url = await fileToCover(file);
      persist({ ...photosRef.current, [String(number)]: url });
    } catch {
      setHint("That file could not be read as an image.");
    }
  }

  function removePhoto() {
    const number = openNumber.current;
    if (number == null) return;
    const next = { ...photosRef.current };
    if (PRINTED_COVERS[number]) next[String(number)] = "none";
    else delete next[String(number)];
    persist(next);
  }

  function restorePhoto() {
    const number = openNumber.current;
    if (number == null) return;
    const next = { ...photosRef.current };
    delete next[String(number)];
    persist(next);
  }

  const openSrc = openBook ? photoSrc(openBook.number, customPhotos) : "";
  const openOverride = openBook ? Object.prototype.hasOwnProperty.call(customPhotos, String(openBook.number)) : false;

  return (
    <div className="wrap">
      <header className="hero">
        <p className="kicker">Editorial Porrúa · México · Colección «Sepan Cuantos…»</p>
        <h1>The first 250 books of <em>Sepan Cuantos…</em></h1>
        <p className="sub">Complete numbered list, 1–250 — title and author for every number, with source notes and flags where sources disagree.</p>
        <p className="lede">
          Every number from 1 to 250 is accounted for — none is missing in the primary source. The backbone is Porrúa&apos;s own price list for the whole collection, dated 18 May 2012, read in full for nos. 1–250, and spot-checked against the Enciclopedia de la Literatura en México (ELEM), Porrúa&apos;s own site, CiNii Books and university library catalogues. Confidence is high for the short (cover) title and author of each number, and medium for the expanded contents of multi-work volumes — those expansions are flagged in the notes. Every number also carries its cover, redrawn in Porrúa&apos;s original «Sepan Cuantos…» design — tap a cover to see it full size or replace it with a photograph (saved in this browser), and see “The original covers” below for the photographed printed copies the design is taken from.
        </p>
        <div className="stats">
          <div className="stat"><b>{catalog.range.count}</b><span>numbers, 1–250 — none missing</span></div>
          <div className="stat"><b>1959</b><span>No. 1 published 2 July 1959</span></div>
          <div className="stat"><b>13A–B</b><span>the only split number in 1–250</span></div>
          <div className="stat"><b>14</b><span>numbers listed as “Sin autor” by Porrúa</span></div>
        </div>
        <div className="source-note">
          <strong>How to read the notes.</strong> “Scribd SC…” refers to Porrúa&apos;s 2012 price list (Librería de Porrúa Hermanos y Cía., 18 May 2012) — the primary source for all 250 rows. Titles are Porrúa&apos;s, normalised to standard Spanish spelling and accents (Scribd renders Ñ as “#”). Where ELEM or a library catalogue gives the fuller contents of a multi-work volume, the fuller title is used and the Scribd short title is noted. A Flag marks a disagreement, an attribution caveat, or contents that could not be verified.
        </div>
      </header>

      <div className="controls" role="region" aria-label="Search and filter the list">
        <div className="controls-row">
          <label className="search">
            <span aria-hidden="true">🔍</span>
            <input
              type="search"
              value={query}
              onChange={(event) => setQuery(event.target.value)}
              placeholder="Search by title, author, or number — e.g. Galdós, Quijote, 107…"
              aria-label="Search by title, author, or number"
            />
          </label>
        </div>
        <div className="pills" role="group" aria-label="Filter by number range">
          {RANGES.map((value) => (
            <button
              key={value}
              type="button"
              className="pill"
              aria-pressed={range === value}
              onClick={() => setRange(value)}
            >
              {value === "all" ? "All 1–250" : value.replace("-", "–")}
            </button>
          ))}
          <button type="button" className="pill flag" aria-pressed={flaggedOnly} onClick={() => setFlaggedOnly((value) => !value)}>
            ⚑ Flagged only
          </button>
        </div>
        <p className="countline" aria-live="polite">
          Showing {shown.length} of {catalog.range.count} numbers
          {flaggedOnly ? " · flagged only" : ""}
          {query.trim() ? ` · matching “${query.trim()}”` : ""}
        </p>
      </div>

      <div className="tablewrap">
        <table aria-label="Sepan Cuantos numbers 1 to 250">
          <thead>
            <tr>
              <th scope="col">No.</th>
              <th scope="col">Cover</th>
              <th scope="col">Title</th>
              <th scope="col">Author(s)</th>
              <th scope="col">Notes / source</th>
            </tr>
          </thead>
          <tbody>
            {shown.map((book) => {
              const src = photoSrc(book.number, customPhotos);
              return (
                <tr key={book.number}>
                  <td className="num">{book.number}</td>
                  <td className="cover">
                    <button
                      type="button"
                      className="coverbtn"
                      title="View or change cover"
                      aria-label={`View or change cover of No. ${book.number}: ${book.title}`}
                      onClick={() => setOpenBook(book)}
                    >
                      {src ? <img className="cv-photo" alt="" src={src} /> : <CoverArt book={book} />}
                    </button>
                  </td>
                  <td className="title">
                    {book.title}
                    {book.flagged ? <span className="badge">Flag</span> : null}
                  </td>
                  <td className="author">{book.author}</td>
                  <td className="notes">{book.note}</td>
                </tr>
              );
            })}
          </tbody>
        </table>
        {shown.length === 0 ? (
          <div className="empty">
            <p><strong>No matches.</strong></p>
            <p>Try a different spelling — titles use standard Spanish accents (e.g. “Ilíada”, “Gógol”) — or clear the range and flagged filters.</p>
          </div>
        ) : null}
      </div>

      <section className="block" id="covers">
        <h2>The original covers</h2>
        <p>The classic «Sepan Cuantos…» cover is a single two-part design used across the collection: a coloured upper band carrying the author in small capitals and the title in large serif type, Porrúa&apos;s winged-head emblem straddling the join, and a cream lower panel with the prologue credit, the imprint “Editorial Porrúa, S. A. — Av. República Argentina 15, México”, and at the foot “Sepan Cuantos…” on the left and the collection number — “Núm. 116”, “Núm. 186” — on the right. That layout, imprint and numbering are what every cover in the list above follows.</p>
        <p><strong>What the covers in the list are — and are not.</strong> No complete set of cover scans for nos. 1–250 exists in the sources for this page, so each row&apos;s cover is the original design <em>redrawn</em> for that number — same layout, imprint and numbering, with the book&apos;s own title and author — rather than a photograph of a printed copy. Two things varied from printing to printing and are not recorded per book: the band colour (red, orange, blue, green, purple and more were all used, and the redrawings rotate through those original colours), and the illustration many printings carry inside the band. Where a verifiable photograph of a printed cover was found, it is shown below and in that number&apos;s enlarged cover view.</p>
        <figure className="widefig">
          <img src="/covers/no-8.jpg" alt="Porrúa graphic of the printed cover of No. 8, Ocho siglos de poesía" />
          <figcaption>Porrúa&apos;s own «Sepan Cuantos…» graphic (<a href="https://porrua.mx/libros/nuestros-sellos/sepan-cuantos.html" target="_blank" rel="noopener">porrua.mx</a>), showing the printed cover of No. 8, <em>Ocho siglos de poesía</em> — blue band, winged-head emblem, cream imprint panel.</figcaption>
        </figure>
        <div className="gallery">
          <figure>
            <img src="/covers/no-6.jpg" alt="Printed cover of No. 6, Don Quijote de la Mancha" />
            <figcaption><strong>No. 6 — <em>Don Quijote de la Mancha</em>.</strong> A printed copy on a shelf: pale-green band, “Prólogo y esquema biográfico por Américo Castro”, “Núm. 6” at the foot. Photo: Mercado Libre listing.</figcaption>
          </figure>
          <figure>
            <img src="/covers/no-116.jpg" alt="Printed cover of No. 116, Viaje al centro de la Tierra" />
            <figcaption><strong>No. 116 — <em>Viaje al centro de la Tierra</em>.</strong> Printed copy (México, 1986): the cover gives the volume&apos;s full contents — <em>Viaje al centro de la Tierra; El doctor Ox; Maese Zacarías; Un drama en los aires</em> — with “Nota de María Elvira Bermúdez” and “Núm. 116”. Photo: <a href="https://librotopo.com/categorias/8/LITERATURA_UNIVERSAL/?next=4" target="_blank" rel="noopener">LibroTopo</a>.</figcaption>
          </figure>
          <figure>
            <img src="/covers/no-186.jpg" alt="Printed cover of No. 186, Un capitán de quince años" />
            <figcaption><strong>No. 186 — <em>Un capitán de quince años</em>.</strong> The printed cover: an illustrated red band (the boat scene), “Prólogo de María Elvira Bermúdez”, “Núm. 186”. Photo: Mercado Libre listing via <a href="https://www.ocompra.com/mexico/item/un-capitan-de-quince-anos-no-de-verne-julio-vol-1-editorial-porrua-tapa-pasta-blanda-edicion-13-en-espanol-2004-2020049315/" target="_blank" rel="noopener">OC compra</a>.</figcaption>
          </figure>
        </div>
      </section>

      <section className="block" id="gaps">
        <h2>Gaps, splits &amp; disagreements</h2>
        <h3>No missing numbers</h3>
        <p>No number in 1–250 is missing or skipped in the Scribd 2012 list: it runs consecutively 0001–0250, each number appearing at least once (most in several editions), and no number was found to be “never assigned”. This is a statement about the 2012 Porrúa price list, not about first-publication chronology — a number could in principle have been assigned later than its neighbours, but no gap is visible in that list.</p>
        <h3>Split and shared numbers</h3>
        <ul>
          <li><strong>13A–B</strong> — Platón, <em>Diálogos</em> (2 tomos), listed alongside a single-volume <em>Diálogos</em> (SC013) in the same 2012 list. No other A/B split was found in 1–250.</li>
          <li><strong>144 and 149</strong> are both short-titled “Comedias” (Molière) but are different volumes with different contents — see rows 144 and 149. One Ibero catalogue record for no. 149 erroneously repeats the no. 144 contents; it was not followed (UJED and La Salle agree on the distinct 149 contents).</li>
          <li><strong>38 and 65</strong> are both Raimundo Lazo histories of Hispanic-American literature but different books: no. 38 is the general history; no. 65 covers 1780–1914.</li>
          <li><strong>107</strong> is one volume containing two novels: <em>Doña perfecta</em> and <em>Misericordia</em>.</li>
        </ul>
        <h3>Short titles vs. fuller catalogue titles</h3>
        <p>The 2012 list abbreviates multi-work volumes to the first work (nos. 107, 144, 145, 147, 149, 171, 173, 175, 177, 223, 236, 242, 249, and probably 35, 42, 200, 220, 224). Where ELEM or a university MARC record gave the fuller contents, the fuller title is used in the list and the Scribd short title is noted. Where no such source was checked, the Scribd short title stands.</p>
        <h3>Disagreements — what was followed</h3>
        <ul>
          <li><strong>Nos. 27 and 51:</strong> Scribd says “Sin autor” — <em>not followed</em>. ELEM attributes both to Ángel María Garibay (translator / selector).</li>
          <li><strong>No. 107:</strong> Scribd gives the short title only — <em>expanded</em> following Porrúa&apos;s own site and three MARC catalogues.</li>
          <li><strong>No. 65:</strong> editions in the same Scribd list disagree on the date range — 1780–1914 (2000 ed.) vs. 1708–1914 (1997 ed.). The later edition&apos;s 1780 was followed.</li>
          <li><strong>No. 121:</strong> Scribd names only “Guillermo Carlos Grimm” (Wilhelm) — flagged; the tales are the Brothers Grimm&apos;s.</li>
          <li><strong>No. 226:</strong> the author is Raimundo Lazo; Gertrudis Gómez de Avellaneda is the subject of the study, not the volume&apos;s author — flagged, not re-attributed.</li>
          <li><strong>No. 219:</strong> Luis Cardoza y Aragón is the modern version/editor of the Maya-Quiché <em>Rabinal Achí</em>, not its original author — flagged as attribution.</li>
          <li><strong>No. 244:</strong> Scribd names Serafín Álvarez Quintero only — flagged; <em>Malvaloca</em> is by the Hermanos Álvarez Quintero (Serafín y Joaquín).</li>
        </ul>
        <h3>“Sin autor” numbers</h3>
        <p>In the Scribd list: 18 (selector Salvador Novo, per ELEM), 27 (Garibay, per ELEM), 34, 36, 43, 48, 51 (Garibay, per ELEM), 54, 81, 85, 131, 136, 137, 163. For no. 81 (<em>El sitio de Querétaro</em>) and no. 137 (<em>Cien mejores poesías…</em>) no compiler or selector was identified in the sources checked — authorship remains unverified, not invented.</p>
        <h3>Name normalisations (not disagreements)</h3>
        <p>Scribd hispanicises foreign first names (Carlos Dickens, Alejandro Dumas / Manzoni, Enrique Sienkiewicz, Manuel Kant, Guillermo Grimm). The list gives the standard Spanish form used by Porrúa / ELEM, with the original-language name in parentheses where it aids identification.</p>
      </section>

      <section className="block" id="unverified">
        <h2>What could not be verified</h2>
        <div className="warn">
          <p><strong>Full contents of every multi-work volume.</strong> Only the volumes named in the notes were expanded from ELEM or MARC records. For other volumes whose Scribd short title may conceal further works — e.g. no. 135 <em>Sonatas de primavera</em>, no. 168 <em>La vuelta al mundo en ochenta días</em> (a UJED shelf note hints at a second work, unverified), no. 212, no. 41, no. 62, no. 220 — the fuller contents were not adopted and are flagged in the notes rather than invented.</p>
          <p><strong>Authorship of nos. 81 and 137</strong> beyond “Sin autor” in Scribd, and the selector of no. 137.</p>
          <p><strong>Reassignment.</strong> Whether any number 1–250 was ever reassigned to a different title in an earlier or later Porrúa list could not be verified: the 2012 list is a single snapshot (18 May 2012) and no second complete Porrúa list was found to compare against. ELEM / catalogue spot-checks spanning 1959–2017 editions agreed with the 2012 list on every number checked, which argues against reassignment in 1–250, but it is not a proof for unchecked numbers.</p>
          <p><strong>Live-browser verification.</strong> The Scribd document was read via the web index / text fetch, not in a live browser (Scribd is paywalled/interactive there). Porrúa&apos;s own site was used only via indexed pages (nos. 107, 159, 167); porrua.mx does not publish a single numbered 1–250 list.</p>
        </div>
      </section>

      <section className="block" id="sources">
        <h2>Sources</h2>
        <table className="srctable">
          <thead><tr><th>Block</th><th>Main source</th><th>Cross-checks</th></tr></thead>
          <tbody>
            <tr><td>1–57</td><td>Scribd 2012 list, lines 8–299</td><td>ELEM nos. 1, 2, 4, 6, 15, 18, 20, 27, 42, 43, 44, 51; Libelli history (no. 1, 1959)</td></tr>
            <tr><td>58–130</td><td>Scribd 2012 list, lines 300–601</td><td>ELEM nos. 60, 69, 73, 75, 99, 102, 107 (Porrúa + MARC + CiNii), 117, 122</td></tr>
            <tr><td>131–210</td><td>Scribd 2012 list, lines 601–901</td><td>ELEM nos. 130, 144/149 (UJED/La Salle MARC), 151, 153, 158, 159/167 (porrua.mx), 166, 171 (ELEM/MARC), 173/175/177 (ELEM/UJED), 176, 185, 190, 194, 200 (Open Library)</td></tr>
            <tr><td>211–250</td><td>Scribd 2012 list, lines 901–1054</td><td>ELEM nos. 209, 221, 223, 228, 236, 242, 249 (ELEM + UAM/UJED MARC)</td></tr>
          </tbody>
        </table>
        <ol className="sources">
          <li>Scribd — “Lista de Precios: Colección Sepan Cuantos”, 18-MAYO-2012, Librería de Porrúa Hermanos y Cía. S.A. de C.V. — <a href={catalog.primary_source.url} target="_blank" rel="noopener">es.scribd.com/document/732266555</a> — read 2026-11-26, lines 0–1206 of 2,681 (nos. 1–282). <strong>Primary source for all 250 rows.</strong></li>
          <li>Enciclopedia de la Literatura en México (ELEM), “Sepan Cuantos…” collection page — <a href="http://elem.mx/obra/coleccionAllSet/7170" target="_blank" rel="noopener">elem.mx/obra/coleccionAllSet/7170</a> — read 2026-11-26; and individual work pages, incl. <a href="https://www.elem.mx/obra/datos/230805" target="_blank" rel="noopener">no. 27</a>, <a href="http://www.elem.mx/obra/datos/230921" target="_blank" rel="noopener">no. 171</a>, <a href="https://www.elem.mx/obra/datos/231007" target="_blank" rel="noopener">no. 249</a>, <a href="https://www.elem.mx/obra/datos/230295" target="_blank" rel="noopener">no. 209</a>.</li>
          <li>Editorial Porrúa — <a href="https://porrua.mx/dona-perfecta-misericordia-9789700701066.html" target="_blank" rel="noopener">Doña Perfecta · Misericordia (no. 107)</a>; <a href="https://porrua.mx/canto-del-cisne-9789700703671.html" target="_blank" rel="noopener">Canto del cisne page</a> (cites nos. 159, 167, 286, 308).</li>
          <li>CiNii Books — “Sepan cuantos”, Editorial Porrúa — <a href="https://ci.nii.ac.jp/ncid/BA14404409" target="_blank" rel="noopener">ci.nii.ac.jp/ncid/BA14404409</a> — 513 records; sampled nos. 107, 366, 481, 631, 636, 646, 674, 675–679, 716, 719, 730.</li>
          <li>University library MARC catalogues (Koha) — UJED, UABCS, La Salle Bajío, Ibero, UAM Iztapalapa — for nos. 107, 144, 149, 171, 173, 177, 249.</li>
          <li>Librería Libelli — “COLECCION SEPAN CUANTOS 1-743” — <a href="https://www.libelli.com.mx/libro/coleccion-sepan-cuantos-1-743_231098" target="_blank" rel="noopener">libelli.com.mx</a> — history only (first book 2 July 1959; name suggested by Alfonso Reyes; &gt;750 books); no numbered list on the page.</li>
          <li>Open Library (WorldCat-linked MARC) — e.g. <a href="https://openlibrary.org/books/OL5124972M/La_grandeza_mexicana" target="_blank" rel="noopener">no. 200</a>, <a href="https://openlibrary.org/books/OL20069752M/Cuentos" target="_blank" rel="noopener">no. 97</a>, <a href="https://openlibrary.org/books/OL24931839M/Facundo_civilizaci%C3%B3n_y_barbarie" target="_blank" rel="noopener">no. 49</a>.</li>
          <li>Cover photographs (read 2026-11-26) — No. 6, printed copy (Mercado Libre listing photo); No. 116, 1986 printing (<a href="https://librotopo.com/categorias/8/LITERATURA_UNIVERSAL/?next=4" target="_blank" rel="noopener">LibroTopo</a>); No. 186 (Mercado Libre listing via <a href="https://www.ocompra.com/mexico/item/un-capitan-de-quince-anos-no-de-verne-julio-vol-1-editorial-porrua-tapa-pasta-blanda-edicion-13-en-espanol-2004-2020049315/" target="_blank" rel="noopener">OC compra</a>); Porrúa&apos;s «Sepan Cuantos…» collection graphic showing No. 8 (<a href="https://porrua.mx/libros/nuestros-sellos/sepan-cuantos.html" target="_blank" rel="noopener">porrua.mx</a>). The covers in the list itself are redrawings of this design, not photographs — see “The original covers”.</li>
        </ol>
      </section>

      <footer>
        <p>List compiled from the sources above; research read 2026-11-26. Titles and authors are as published by Editorial Porrúa in the collection «Sepan Cuantos…». This page is a fixed snapshot — it does not update when Porrúa&apos;s catalogue changes.</p>
      </footer>

      <dialog
        id="coverDialog"
        ref={dialogRef}
        aria-labelledby="dlgTitle"
        onClose={() => setOpenBook(null)}
        onClick={(event) => {
          if (event.target === dialogRef.current) setOpenBook(null);
        }}
      >
        <button type="button" className="dlg-close" aria-label="Close cover view" onClick={() => setOpenBook(null)}>×</button>
        {openBook ? (
          <div className="dlg-body">
            <div id="dlgCover">
              {openSrc ? (
                <img className="dlg-shot" src={openSrc} alt={`Cover of No. ${numberLabel(openBook.number)}, ${openBook.title}`} />
              ) : (
                <CoverArt book={openBook} large />
              )}
            </div>
            <div className="dlg-info">
              <h3 id="dlgTitle">No. {numberLabel(openBook.number)} — {openBook.title}</h3>
              <p className="dlg-author">{openBook.author}</p>
              <p className="dlg-note">{coverNote(openBook)}</p>
              <div className="dlg-edit">
                <label className="pill filelbl">
                  Change photo
                  <input
                    type="file"
                    accept="image/*"
                    aria-label="Choose a new cover photo"
                    onChange={(event) => {
                      const file = event.target.files?.[0];
                      event.target.value = "";
                      void onFile(file);
                    }}
                  />
                </label>
                {openSrc ? <button type="button" className="pill" onClick={removePhoto}>Remove photo</button> : null}
                {openOverride && PRINTED_COVERS[openBook.number] ? (
                  <button type="button" className="pill" onClick={restorePhoto}>Restore original</button>
                ) : null}
                <p className="dlg-hint">{hint}</p>
              </div>
            </div>
          </div>
        ) : null}
      </dialog>
    </div>
  );
}
