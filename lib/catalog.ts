import catalogJson from "@/sepan-cuantos-first-250-books.json";
import type { Book, Catalog } from "@/lib/types";

export function getCatalog(): Catalog {
  return catalogJson as Catalog;
}

export function getBook(number: number): Book | undefined {
  return getCatalog().books.find((book) => book.number === number);
}
