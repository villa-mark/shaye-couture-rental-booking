const KEYS = [
  "id",
  "createdAt",
  "type",
  "name",
  "phone",
  "address",
  "dress",
  "pickupDate",
  "eventDate",
  "returnDate",
  "duration",
  "fulfillment",
  "deliveryTime",
  "fittingDate",
  "fittingTime",
  "notes",
  "status",
];

export function downloadBookingsCsv(bookings, filename = "shaye-couture-bookings.csv") {
  const rows = [KEYS, ...bookings.map((b) => KEYS.map((k) => b[k] ?? ""))];
  const csv = rows
    .map((row) => row.map((v) => `"${String(v).replace(/"/g, '""')}"`).join(","))
    .join("\r\n");
  const a = document.createElement("a");
  a.href = URL.createObjectURL(new Blob([csv], { type: "text/csv" }));
  a.download = filename;
  a.click();
  URL.revokeObjectURL(a.href);
}
