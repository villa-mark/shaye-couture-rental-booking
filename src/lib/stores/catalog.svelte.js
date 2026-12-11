import seedDresses from "../../data/dresses.json";
import { defaultStyles, defaultColors } from "../../data/filters.js";
import { api } from "../api.js";

export const catalog = $state({
  dresses: seedDresses.map((d) => ({ ...d, style: d.style || "Regular Collection" })),
  styles: defaultStyles,
  colors: defaultColors,
  loaded: false,
  error: "",
});

export async function loadCatalog() {
  try {
    const data = await api("/api/catalog");
    catalog.dresses = (data.dresses && data.dresses.length ? data.dresses : seedDresses).map((d) => ({
      ...d,
      style: d.style || "Regular Collection",
    }));
    catalog.styles = [...new Set([...defaultStyles, ...(data.styles || [])])];
    catalog.colors = [...new Set([...defaultColors, ...(data.colors || [])])];
    catalog.error = "";
  } catch (err) {
    catalog.error = err.message;
  } finally {
    catalog.loaded = true;
  }
}

export async function addDress(dress) {
  const { id } = await api("/api/catalog/dresses", { method: "POST", body: JSON.stringify(dress) });
  catalog.dresses = [...catalog.dresses, { ...dress, id }];
  return id;
}

export async function updateDress(id, changes) {
  await api("/api/catalog/dresses", { method: "PATCH", body: JSON.stringify({ id, ...changes }) });
  catalog.dresses = catalog.dresses.map((d) => (d.id === id ? { ...d, ...changes } : d));
}

export async function removeDress(id) {
  await api("/api/catalog/dresses", { method: "DELETE", body: JSON.stringify({ id }) });
  catalog.dresses = catalog.dresses.filter((d) => d.id !== id);
}

export async function addStyle(style) {
  const name = style.trim();
  if (!name || catalog.styles.includes(name)) return;
  await api("/api/catalog/styles", { method: "POST", body: JSON.stringify({ name }) });
  catalog.styles = [...catalog.styles, name];
}

export async function addColor(color) {
  const name = color.trim();
  if (!name || catalog.colors.includes(name)) return;
  await api("/api/catalog/colors", { method: "POST", body: JSON.stringify({ name }) });
  catalog.colors = [...catalog.colors, name];
}

export async function removeStyle(style) {
  await api("/api/catalog/styles", { method: "DELETE", body: JSON.stringify({ name: style }) });
  catalog.styles = catalog.styles.filter((s) => s !== style);
}

export async function removeColor(color) {
  await api("/api/catalog/colors", { method: "DELETE", body: JSON.stringify({ name: color }) });
  catalog.colors = catalog.colors.filter((c) => c !== color);
}

export function countDressesByStyle(style) {
  return catalog.dresses.filter((d) => (d.style || "Regular Collection") === style).length;
}

export function countDressesByColor(color) {
  return catalog.dresses.filter((d) => d.category === color).length;
}

loadCatalog();
