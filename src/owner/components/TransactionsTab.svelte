<script>
  import { api } from "../../lib/api.js";

  const STATUS_OPTIONS = ["all", "Completed", "Reserved", "Cancelled"];

  let status = $state("all");
  let from = $state("");
  let to = $state("");

  let transactions = $state(null); // null = not generated yet
  let loading = $state(false);
  let error = $state("");
  let isMobile = $state(false);
  let generatingPdf = $state(false);
  let pdfPreviewUrl = $state(null);
  let pdfFilename = $state("");

  $effect(() => {
    const mq = window.matchMedia("(max-width: 768px)");
    isMobile = mq.matches;
    const handler = (e) => (isMobile = e.matches);
    mq.addEventListener("change", handler);
    return () => mq.removeEventListener("change", handler);
  });

  function money(v) {
    if (v === null || v === undefined || v === "") return "—";
    const n = Number(v);
    return Number.isFinite(n) ? `₱${n.toLocaleString()}` : v;
  }

  async function generate(event) {
    event.preventDefault();
    loading = true;
    error = "";
    try {
      const params = new URLSearchParams();
      if (status !== "all") params.set("status", status);
      if (from) params.set("from", from);
      if (to) params.set("to", to);
      const data = await api(`/api/transactions?${params.toString()}`);
      transactions = data.transactions || [];
    } catch (err) {
      error = err.message;
      transactions = null;
    } finally {
      loading = false;
    }
  }

  async function generatePdf() {
    if (!transactions?.length) return;
    generatingPdf = true;
    try {
      const { jsPDF } = await import("jspdf");
      const autoTable = (await import("jspdf-autotable")).default;

      const doc = new jsPDF({ orientation: "landscape" });
      const filterLine = [
        `Status: ${status === "all" ? "All" : status}`,
        from && `From: ${from}`,
        to && `To: ${to}`,
      ]
        .filter(Boolean)
        .join("  ·  ");

      doc.setFontSize(16);
      doc.text("Shaye Couture — Transactions Report", 14, 15);
      doc.setFontSize(10);
      doc.text(filterLine, 14, 22);
      doc.text(`Generated: ${new Date().toLocaleString()}`, 14, 27);

      autoTable(doc, {
        startY: 32,
        head: [
          [
            "Start Date",
            "Dress",
            "Code",
            "Customer",
            "Rate Type",
            "Subtotal",
            "Deposit",
            "Grand Total",
            "Status",
            "Payment Status",
          ],
        ],
        body: transactions.map((t) => [
          t.startDate || "",
          t.dressName || "",
          t.code || "",
          t.customerName || "",
          t.rateType || "",
          money(t.subtotal),
          money(t.deposit),
          money(t.grandTotal),
          t.status || "",
          t.paymentStatus || "",
        ]),
        styles: { fontSize: 8 },
        headStyles: { fillColor: [40, 37, 31] },
      });

      if (pdfPreviewUrl) URL.revokeObjectURL(pdfPreviewUrl);
      pdfFilename = `shaye-couture-transactions-${new Date().toISOString().slice(0, 10)}.pdf`;
      pdfPreviewUrl = URL.createObjectURL(doc.output("blob"));
    } finally {
      generatingPdf = false;
    }
  }

  function downloadPreviewedPdf() {
    if (!pdfPreviewUrl) return;
    const a = document.createElement("a");
    a.href = pdfPreviewUrl;
    a.download = pdfFilename;
    a.click();
  }

  function closePdfPreview() {
    if (pdfPreviewUrl) URL.revokeObjectURL(pdfPreviewUrl);
    pdfPreviewUrl = null;
    pdfFilename = "";
  }
</script>

<section class="panel">
  <div class="panel-head">
    <h2>Past transactions</h2>
    <span class="pill">Historical rental ledger</span>
  </div>

  <form class="filters" onsubmit={generate}>
    <label class="field">
      <span>Status</span>
      <select bind:value={status}>
        {#each STATUS_OPTIONS as s (s)}
          <option value={s}>{s === "all" ? "All" : s}</option>
        {/each}
      </select>
    </label>
    <label class="field">
      <span>From</span>
      <input type="date" bind:value={from} />
    </label>
    <label class="field">
      <span>To</span>
      <input type="date" bind:value={to} />
    </label>
    <button class="btn" type="submit" disabled={loading}>
      {loading ? "Generating…" : "Generate"}
    </button>
  </form>

  {#if error}
    <p class="error">{error}</p>
  {/if}

  {#if transactions !== null}
    <div class="results-head">
      <span class="pill">{transactions.length} {transactions.length === 1 ? "record" : "records"}</span>
      <button class="btn secondary" onclick={generatePdf} disabled={!transactions.length || generatingPdf}>
        {generatingPdf ? "Preparing PDF…" : "Generate PDF"}
      </button>
    </div>

    {#if !transactions.length}
      <div class="empty">No transactions match these filters.</div>
    {:else if !isMobile}
      <div class="table-wrap">
        <table>
          <thead>
            <tr>
              <th>Start date</th>
              <th>Dress</th>
              <th>Customer</th>
              <th>Rate type</th>
              <th>Subtotal</th>
              <th>Deposit</th>
              <th>Grand total</th>
              <th>Status</th>
              <th>Payment</th>
            </tr>
          </thead>
          <tbody>
            {#each transactions as t (t.id)}
              <tr>
                <td>{t.startDate || "—"}<br /><small>{t.endDate ? `→ ${t.endDate}` : ""}</small></td>
                <td><b>{t.dressName}</b><br /><small>{t.code}</small></td>
                <td>{t.customerName}</td>
                <td>{t.rateType || "—"}</td>
                <td>{money(t.subtotal)}</td>
                <td>{money(t.deposit)}</td>
                <td>{money(t.grandTotal)}</td>
                <td>{t.status || "—"}</td>
                <td>{t.paymentStatus || "—"}</td>
              </tr>
            {/each}
          </tbody>
        </table>
      </div>
    {:else}
      <div class="card-list">
        {#each transactions as t (t.id)}
          <div class="txn-card">
            <div class="card-top">
              <b>{t.dressName}</b>
              <span class="pill">{t.status || "—"}</span>
            </div>
            <div class="card-row"><span class="label">Customer</span><span>{t.customerName}</span></div>
            <div class="card-row">
              <span class="label">Dates</span>
              <span>{t.startDate || "—"}{t.endDate ? ` → ${t.endDate}` : ""}</span>
            </div>
            <div class="card-row"><span class="label">Rate</span><span>{t.rateType || "—"}</span></div>
            <div class="card-row">
              <span class="label">Amounts</span>
              <span>Subtotal {money(t.subtotal)} · Deposit {money(t.deposit)} · Total {money(t.grandTotal)}</span>
            </div>
            <div class="card-row"><span class="label">Payment</span><span>{t.paymentStatus || "—"}</span></div>
          </div>
        {/each}
      </div>
    {/if}
  {/if}
</section>

{#if pdfPreviewUrl}
  <div class="pdf-modal" role="dialog" aria-modal="true" aria-label="PDF preview">
    <div class="pdf-modal-card">
      <div class="pdf-modal-head">
        <span>{pdfFilename}</span>
        <button type="button" class="close-btn" aria-label="Close" onclick={closePdfPreview}>×</button>
      </div>
      <iframe class="pdf-frame" src={pdfPreviewUrl} title="Transactions PDF preview"></iframe>
      <div class="pdf-modal-actions">
        <button class="btn" type="button" onclick={downloadPreviewedPdf}>Download PDF</button>
        <button class="btn secondary" type="button" onclick={closePdfPreview}>Close</button>
      </div>
    </div>
  </div>
{/if}

<style>
  .panel {
    background: white;
    border: 1px solid var(--line);
    border-radius: 14px;
    padding: 19px;
    margin-bottom: 18px;
  }
  .panel-head {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    margin-bottom: 14px;
    flex-wrap: wrap;
  }
  .panel h2 {
    font: 22px Georgia, serif;
    font-weight: 400;
    margin: 0;
  }
  .pill {
    border: 1px solid var(--line);
    border-radius: 30px;
    padding: 7px 11px;
    color: var(--muted);
    font-size: 11px;
    white-space: nowrap;
  }
  .filters {
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
    align-items: end;
    margin-bottom: 16px;
    padding-bottom: 16px;
    border-bottom: 1px solid var(--line);
  }
  .field {
    display: flex;
    flex-direction: column;
    gap: 5px;
    font-size: 11px;
    color: var(--muted);
  }
  .field select,
  .field input {
    border: 1px solid var(--line);
    border-radius: 8px;
    padding: 9px 11px;
    color: var(--ink);
    background: #fff;
    font-size: 13px;
  }
  .btn {
    border: 0;
    background: var(--ink);
    color: white;
    padding: 10px 16px;
    border-radius: 8px;
    cursor: pointer;
  }
  .btn.secondary {
    background: #eee8e2;
    color: var(--ink);
  }
  .btn:disabled {
    opacity: 0.6;
    cursor: wait;
  }
  .error {
    color: #9a3e3e;
    background: #fbeceb;
    border: 1px solid #e8c9c6;
    border-radius: 10px;
    padding: 10px 13px;
    margin-bottom: 14px;
    font-size: 13px;
  }
  .results-head {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 10px;
    flex-wrap: wrap;
    margin-bottom: 14px;
  }
  .empty {
    padding: 28px;
    text-align: center;
    color: var(--muted);
  }

  /* desktop table */
  .table-wrap {
    overflow-x: auto;
    overflow-y: hidden;
    -webkit-overflow-scrolling: touch;
    overscroll-behavior-x: contain;
  }
  table {
    width: 100%;
    border-collapse: collapse;
    min-width: 900px;
  }
  th {
    text-align: left;
    color: var(--muted);
    font-size: 10px;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    padding: 10px;
    border-bottom: 1px solid var(--line);
  }
  td {
    padding: 10px;
    border-bottom: 1px solid #f1ece7;
    vertical-align: top;
    font-size: 13px;
  }
  td small {
    color: var(--muted);
    font-size: 11px;
  }

  /* mobile cards */
  .card-list {
    display: flex;
    flex-direction: column;
    gap: 12px;
  }
  .txn-card {
    border: 1px solid var(--line);
    border-radius: 12px;
    padding: 14px;
  }
  .card-top {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 8px;
  }
  .card-row {
    display: flex;
    flex-direction: column;
    gap: 2px;
    font-size: 13px;
    padding: 6px 0;
    border-top: 1px solid #f1ece7;
  }
  .card-row .label {
    font-size: 10px;
    text-transform: uppercase;
    letter-spacing: 0.06em;
    color: var(--muted);
  }

  @media (max-width: 560px) {
    .panel {
      padding: 14px;
    }
    .filters {
      flex-direction: column;
      align-items: stretch;
    }
  }

  .pdf-modal {
    position: fixed;
    inset: 0;
    background: #171511a8;
    z-index: 10003;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
  }
  .pdf-modal-card {
    background: #fff;
    width: min(900px, 100%);
    height: min(90vh, 900px);
    border-radius: 10px;
    display: flex;
    flex-direction: column;
    overflow: hidden;
  }
  .pdf-modal-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 12px 16px;
    border-bottom: 1px solid var(--line);
    font-size: 13px;
    color: var(--ink);
  }
  .close-btn {
    border: 0;
    background: none;
    font-size: 24px;
    line-height: 1;
    cursor: pointer;
    color: var(--muted);
  }
  .pdf-frame {
    flex: 1;
    border: 0;
    width: 100%;
  }
  .pdf-modal-actions {
    display: flex;
    gap: 10px;
    justify-content: flex-end;
    padding: 12px 16px;
    border-top: 1px solid var(--line);
  }

  @media (max-width: 560px) {
    .pdf-modal {
      padding: 10px;
    }
    .pdf-modal-card {
      height: 92vh;
    }
  }
</style>
