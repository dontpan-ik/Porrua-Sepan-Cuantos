import { getCatalog } from "@/lib/catalog";
import { mongoStatus } from "@/lib/mongodb";
import "@/models/catalog";

export async function GET() {
  const { books, ...catalog } = getCatalog();
  return Response.json({
    ...catalog,
    bookCount: books.length,
    database: mongoStatus,
  });
}
