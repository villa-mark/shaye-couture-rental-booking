<script>
  import { iso, todayStart } from "../../lib/date.js";

  let { bookings, dateField, label, emptyText } = $props();

  const today = iso(todayStart());

  let matches = $derived(
    bookings.filter((x) => x.type !== "Fitting" && x[dateField] === today),
  );
</script>

<section class="panel">
  <div class="panel-head">
    <h2>{label}</h2>
    <span class="pill">{matches.length} {matches.length === 1 ? "booking" : "bookings"}</span>
  </div>
  {#if matches.length}
    {#each matches as x (x.id)}
      <div class="item">
        <b>{x.name} · {x.dress}</b>
        <small>{x.phone} · {x.fulfillment}</small>
        <small>{x.address}</small>
        {#if dateField === "pickupDate"}
          <small>Return due: {x.returnDate}</small>
        {:else}
          <small>Picked up: {x.pickupDate}</small>
        {/if}
        <small>Status: {x.status}</small>
      </div>
    {/each}
  {:else}
    <p class="sub">{emptyText}</p>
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
    margin: 0;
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
