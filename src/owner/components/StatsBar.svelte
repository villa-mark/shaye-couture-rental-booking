<script>
  let { bookings } = $props();

  let rentals = $derived(bookings.filter((x) => x.type !== "Fitting"));
  let fits = $derived(bookings.filter((x) => x.type === "Fitting" || x.fittingRequested));
  let pending = $derived(
    rentals.filter((x) => !["Confirmed", "Completed", "Declined"].includes(x.status)),
  );
  let confirmed = $derived(rentals.filter((x) => x.status === "Confirmed"));
</script>

<section class="stats">
  <div class="stat"><span class="stat-label">All requests</span><strong>{bookings.length}</strong></div>
  <div class="stat"><span class="stat-label">Pending rentals</span><strong>{pending.length}</strong></div>
  <div class="stat"><span class="stat-label">Confirmed rentals</span><strong>{confirmed.length}</strong></div>
  <div class="stat"><span class="stat-label">Fitting requests</span><strong>{fits.length}</strong></div>
</section>

<style>
  .stats {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 14px;
    margin-bottom: 22px;
  }
  .stat {
    background: white;
    border: 1px solid var(--line);
    border-radius: 14px;
    padding: 17px;
  }
  .stat-label {
    color: var(--muted);
    font-size: 12px;
  }
  .stat strong {
    display: block;
    font: 30px Georgia, serif;
    margin-top: 6px;
  }

  @media (max-width: 850px) {
    .stats {
      grid-template-columns: repeat(2, 1fr);
    }
  }
  @media (max-width: 560px) {
    .stats {
      gap: 8px;
    }
    .stat {
      padding: 13px;
    }
    .stat strong {
      font-size: 25px;
    }
  }
</style>
