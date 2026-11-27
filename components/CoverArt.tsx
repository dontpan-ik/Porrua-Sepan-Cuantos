import type { CSSProperties } from "react";
import type { Book } from "@/lib/types";

const PALETTE = ["#a52a21", "#b85c14", "#2e5f8a", "#2f7f7a", "#6b4a8f", "#7a1f1f", "#5f7031", "#7b4b2a", "#8f6b14", "#44586e"];

export const PRINTED_COVERS: Record<number, string> = {
  6: "/covers/no-6.jpg",
  116: "/covers/no-116.jpg",
  186: "/covers/no-186.jpg",
};

export function numberLabel(n: number): string {
  return n === 13 ? "13A–B" : String(n);
}

function coverAuthor(author: string): string {
  return author.split(" (")[0];
}

function Emblem() {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.7" aria-hidden="true">
      <circle cx="12" cy="13" r="3.1" fill="currentColor" stroke="none" />
      <path d="M8.6 10.8 L2.6 8 M8.9 13.4 L3.2 12.8 M15.4 10.8 L21.4 8 M15.1 13.4 L20.8 12.8" />
    </svg>
  );
}

export function CoverArt({ book, large = false }: { book: Book; large?: boolean }) {
  const band = PALETTE[(book.number - 1) % PALETTE.length];
  return (
    <span className={large ? "cv cv-lg" : "cv"} style={{ "--band": band } as CSSProperties} aria-hidden="true">
      <span className="cv-top">
        <span className="cv-author">{coverAuthor(book.author)}</span>
        <span className="cv-title">{book.title}</span>
        <span className="cv-emblem"><Emblem /></span>
      </span>
      <span className="cv-bottom">
        <span className="cv-pub">EDITORIAL PORRÚA, S. A.</span>
        <span className="cv-addr">Av. República Argentina 15 · México</span>
        <span className="cv-row">
          <span>“Sepan Cuantos…”</span>
          <b>Núm. {numberLabel(book.number)}</b>
        </span>
      </span>
    </span>
  );
}
