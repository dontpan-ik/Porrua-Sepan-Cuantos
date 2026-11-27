import mongoose, { Schema, type InferSchemaType } from "mongoose";

const bookFields = {
  number: { type: Number, required: true, min: 1 },
  code: { type: String, required: true, trim: true },
  title: { type: String, required: true, trim: true },
  author: { type: String, required: true, trim: true },
  note: { type: String, default: "" },
  flagged: { type: Boolean, required: true, default: false },
};

export const bookSchema = new Schema(bookFields, { _id: false });

const bookModelSchema = new Schema(bookFields, {
  collection: "books",
  timestamps: true,
});

bookModelSchema.index({ number: 1 }, { unique: true });
bookModelSchema.index({ code: 1 }, { unique: true });
bookModelSchema.index({ author: 1 });
bookModelSchema.index({ title: 1 });

export type BookDocument = InferSchemaType<typeof bookModelSchema>;

export const Book = mongoose.models.Book || mongoose.model("Book", bookModelSchema);
