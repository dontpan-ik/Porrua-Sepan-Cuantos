import { CatalogApp } from "@/components/CatalogApp";
import { getCatalog } from "@/lib/catalog";

export default function Page() {
  return <CatalogApp catalog={getCatalog()} />;
}
