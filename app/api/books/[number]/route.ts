import { getBook } from "@/lib/catalog";
import { mongoStatus } from "@/lib/mongodb";
import "@/models/book";

export async function GET(
  _request: Request,
  context: { params: Promise<{ number: string }> }
) {
  const { number } = await context.params;
  const book = getBook(Number(number));
  if (!book) {
    return Response.json({ error: "Book not found", database: mongoStatus }, { status: 404 });
  }
  return Response.json({ book, database: mongoStatus });
}
