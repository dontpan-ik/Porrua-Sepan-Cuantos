import mongoose, { Schema, type InferSchemaType } from "mongoose";
import { bookSchema } from "@/models/book";

const rangeSchema = new Schema(
  {
    from: { type: Number, required: true },
    to: { type: Number, required: true },
    count: { type: Number, required: true },
  },
  { _id: false }
);

const notesSchema = new Schema(
  {
    completeness: { type: String, required: true },
    split_number: { type: String, required: true },
    flagged: { type: String, required: true },
    sin_autor: { type: String, required: true },
    covers: { type: String, required: true },
  },
  { _id: false }
);

const primarySourceSchema = new Schema(
  {
    name: { type: String, required: true },
    publisher: { type: String, required: true },
    date: { type: String, required: true },
    url: { type: String, required: true },
  },
  { _id: false }
);

const catalogSchema = new Schema(
  {
    collection: { type: String, required: true },
    publisher: { type: String, required: true },
    publisher_full: { type: String, required: true },
    country: { type: String, required: true },
    range: { type: rangeSchema, required: true },
    description: { type: String, required: true },
    notes: { type: notesSchema, required: true },
    primary_source: { type: primarySourceSchema, required: true },
    sources_note: { type: String, required: true },
    books: { type: [bookSchema], required: true },
  },
  { collection: "catalogs", timestamps: true, suppressReservedKeysWarning: true }
);

export type CatalogDocument = InferSchemaType<typeof catalogSchema>;

export const CatalogModel =
  mongoose.models.Catalog || mongoose.model("Catalog", catalogSchema);
