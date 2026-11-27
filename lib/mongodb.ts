import mongoose from "mongoose";

/**
 * MongoDB is intentionally not connected.
 *
 * The catalogue is read from sepan-cuantos-first-250-books.json.
 * When a database is ready:
 *   1. Set MONGODB_URI (see .env.example).
 *   2. Replace the throw below with mongoose.connect.
 */
export async function connectDB(): Promise<typeof mongoose> {
  const uri = process.env.MONGODB_URI;
  if (!uri) {
    throw new Error("MongoDB connection is pending: MONGODB_URI is not set.");
  }

  // Pending on purpose:
  // if (mongoose.connection.readyState === 1) return mongoose;
  // await mongoose.connect(uri);
  // return mongoose;

  throw new Error("MongoDB connection is pending: mongoose.connect is not enabled.");
}

export const mongoStatus = {
  connected: false,
  pending: true,
} as const;
