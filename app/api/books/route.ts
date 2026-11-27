import { getCatalog } from "@/lib/catalog";
import { filterBooks } from "@/lib/filter";
import { mongoStatus } from "@/lib/mongodb";
import "@/models/book";

export async function GET(request: Request) {
  const url = new URL(request.url);
  const books = filterBooks(getCatalog().books, {
    q: url.searchParams.get("q") ?? "",
    range: url.searchParams.get("range") ?? "all",
    flagged: url.searchParams.get("flagged") === "1",
  });

  return Response.json({
    books,
    database: mongoStatus,
  });
}
