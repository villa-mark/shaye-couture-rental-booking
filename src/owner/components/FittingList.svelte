<script>
  let { bookings } = $props();

  let fits = $derived(bookings.filter((x) => x.type === "Fitting" || x.fittingRequested));
</script>

<section class="panel">
  <div class="panel-head">
    <h2>Fitting arrangements</h2>
    <span class="pill">No calendar events</span>
  </div>
  {#if fits.length}
    {#each fits as x (x.id)}
      <div class="item">
        <b>{x.name} · {x.type === "Fitting" ? x.dress : x.fittingDresses || x.dress}</b>
        <small>{x.fittingDate} · {x.fittingTime} · {x.phone}</small>
        <small>
          {x.type === "Fitting" ? "Fitting-only request" : "Fitting requested with rental"} · {x.status}
        </small>
      </div>
    {/each}
  {:else}
    <p class="sub">No fitting requests yet.</p>
  {/if}
</section>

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
  }
  .sub {
    color: var(--muted);
    margin: 0 0 25px;
  }
  .item {
    padding: 12px 0;
    border-bottom: 1px solid #f1ece7;
  }
  .item:last-child {
    border: 0;
  }
  .item b {
    display: block;
  }
  .item small {
    color: var(--muted);
    display: block;
  }

  @media (max-width: 560px) {
    .panel {
      padding: 14px;
    }
  }
</style>
