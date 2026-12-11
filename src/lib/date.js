const pad = (n) => String(n).padStart(2, "0");

export function iso(date) {
  return `${date.getFullYear()}-${pad(date.getMonth() + 1)}-${pad(date.getDate())}`;
}

export function parseIso(s) {
  const [y, m, d] = s.split("-").map(Number);
  return new Date(y, m - 1, d);
}

export function todayStart() {
  const d = new Date();
  d.setHours(0, 0, 0, 0);
  return d;
}

export function plusDays(date, n) {
  const d = new Date(date);
  d.setDate(d.getDate() + n);
  return d;
}

export function isoPlusDays(isoStr, n) {
  if (!isoStr) return "";
  return iso(plusDays(parseIso(isoStr), n));
}

export function formatLong(isoStr) {
  if (!isoStr) return "";
  return parseIso(isoStr).toLocaleDateString(undefined, {
    month: "long",
    day: "numeric",
    year: "numeric",
  });
}

export function formatShort(isoStr) {
  if (!isoStr) return "";
  return parseIso(isoStr).toLocaleDateString(undefined, {
    month: "short",
    day: "numeric",
    year: "numeric",
  });
}
