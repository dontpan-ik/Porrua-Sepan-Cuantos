import type { Book } from "@/lib/types";

export function normalize(value: string): string {
  return value.toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "");
}

export function filterBooks(
  books: Book[],
  options: { q?: string; range?: string; flagged?: boolean }
): Book[] {
  const query = normalize((options.q ?? "").trim());
  const range = options.range && options.range !== "all" ? options.range : "";
  let lo = 0;
  let hi = 0;
  if (range) {
    const [from, to] = range.split("-");
    lo = Number(from);
    hi = Number(to);
  }

  return books.filter((book) => {
    if (range && (book.number < lo || book.number > hi)) return false;
    if (options.flagged && !book.flagged) return false;
    if (!query) return true;
    const haystack = normalize(`${book.number} ${book.code} ${book.title} ${book.author} ${book.note}`);
    return haystack.includes(query);
  });
}
