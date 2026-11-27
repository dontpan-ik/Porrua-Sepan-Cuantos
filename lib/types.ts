export interface Book {
  number: number;
  code: string;
  title: string;
  author: string;
  note: string;
  flagged: boolean;
}

export interface CatalogRange {
  from: number;
  to: number;
  count: number;
}

export interface CatalogNotes {
  completeness: string;
  split_number: string;
  flagged: string;
  sin_autor: string;
  covers: string;
}

export interface PrimarySource {
  name: string;
  publisher: string;
  date: string;
  url: string;
}

export interface Catalog {
  collection: string;
  publisher: string;
  publisher_full: string;
  country: string;
  range: CatalogRange;
  description: string;
  notes: CatalogNotes;
  primary_source: PrimarySource;
  sources_note: string;
  books: Book[];
}
