<script>
  import { bookingUi, closeOwnerPreview } from "../../lib/stores/booking.svelte.js";
  import { sampleEvents } from "../../data/sampleSchedule.js";
  import { iso, plusDays, todayStart } from "../../lib/date.js";

  const today = todayStart();
  const todayKey = iso(today);
  const tomorrowKey = iso(plusDays(today, 1));

  const events = sampleEvents.map((e) => ({
    ...e,
    date: iso(plusDays(today, e.dayOffset)),
  }));

  let deliveries = $derived(events.filter((x) => x.type === "Delivery" && x.date === todayKey));
  let returns = $derived(events.filter((x) => x.type === "Return" && x.date === todayKey));
  let fittings = $derived(events.filter((x) => x.type === "Fitting" && x.date === todayKey));
  let tomorrow = $derived(events.filter((x) => x.type === "Fitting" && x.date === tomorrowKey));

  let todayLabel = today.toLocaleDateString(undefined, {
    weekday: "long",
    month: "long",
    day: "numeric",
    year: "numeric",
  });
</script>

<div class="sc-owner" class:open={bookingUi.ownerPreviewOpen} aria-hidden={!bookingUi.ownerPreviewOpen}>
  <div class="sc-owner-inner">
    <div class="sc-owner-head">
      <div>
        <div class="eyebrow">PRIVATE OWNER VIEW · SAMPLE DATA</div>
        <h2>Daily schedule</h2>
        <p class="sc-muted">{todayLabel}</p>
      </div>
      <button class="sc-close-owner" onclick={closeOwnerPreview}>Back to website</button>
    </div>

    <div class="sc-stats">
      <div><strong>{deliveries.length}</strong><span>Deliveries today</span></div>
      <div><strong>{returns.length}</strong><span>Returns today</span></div>
      <div><strong>{fittings.length}</strong><span>Fittings today</span></div>
    </div>

    <div class="sc-reminder">
      <strong>Tomorrow's reminder</strong>
      <p>
        {tomorrow.length
          ? `You have ${tomorrow.length} fitting(s) tomorrow: ${tomorrow.map((x) => x.name).join(", ")}.`
          : "No fittings scheduled for tomorrow."}
      </p>
    </div>

    <div class="sc-owner-grid">
      <section>
        <h3>Today's deliveries</h3>
        {#if deliveries.length}
          {#each deliveries as x (x.name)}
            <div class="sc-event">
              <strong>{x.name}</strong><small>{x.time} · {x.dress}</small><br />{x.phone}<br />{x.address}<br />
              <span class="sc-tag">{x.status}</span>
            </div>
          {/each}
        {:else}
          <p class="sc-muted">No deliveries scheduled.</p>
        {/if}
      </section>
      <section>
        <h3>Today's returns</h3>
        {#if returns.length}
          {#each returns as x (x.name)}
            <div class="sc-event">
              <strong>{x.name}</strong><small>{x.time} · {x.dress}</small><br />{x.phone}<br />{x.address}<br />
              <span class="sc-tag">{x.status}</span>
            </div>
          {/each}
        {:else}
          <p class="sc-muted">No returns scheduled.</p>
        {/if}
      </section>
      <section>
        <h3>Today's fittings</h3>
        {#if fittings.length}
          {#each fittings as x (x.name)}
            <div class="sc-event">
              <strong>{x.name}</strong><small>{x.time} · {x.dress}</small><br />{x.phone}<br />{x.address}<br />
              <span class="sc-tag">{x.status}</span>
            </div>
          {/each}
        {:else}
          <p class="sc-muted">No fittings scheduled.</p>
        {/if}
      </section>
      <section>
        <h3>New requests from this preview</h3>
        <p class="sc-muted">No requests submitted yet.</p>
      </section>
    </div>
    <p class="sc-footnote">
      Fitting requests are shown here for the owner only and are not intended for Google Calendar. This
      is a visual owner-page demo with sample records. Reservation notifications, Google Calendar events
      for confirmed rentals, shared availability, and Google Sheets syncing require a connected backend
      before publishing.
    </p>
  </div>
</div>

<style>
  .eyebrow {
    font-size: 10px;
    letter-spacing: 0.2em;
    text-transform: uppercase;
    color: var(--muted);
  }
  .sc-muted {
    color: #77736c;
    font-size: 13px;
    line-height: 1.6;
  }
  .sc-owner {
    display: none;
    position: fixed;
    inset: 0;
    background: #f7f5f1;
    z-index: 10002;
    overflow: auto;
    padding: 30px 20px;
  }
  .sc-owner.open {
    display: block;
  }
  .sc-owner-inner {
    max-width: 1100px;
    margin: auto;
  }
  .sc-owner h2 {
    font: 36px Georgia, serif;
    font-weight: 400;
    margin: 10px 0;
  }
  .sc-owner-head {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
  }
  .sc-close-owner {
    background: #28251f;
    color: white;
    border: 0;
    padding: 12px 16px;
    cursor: pointer;
  }
  .sc-stats {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 12px;
    margin: 24px 0;
  }
  .sc-stats > div {
    background: #fffefa;
    border: 1px solid #e8e3db;
    padding: 18px;
  }
  .sc-stats strong {
    display: block;
    font: 34px Georgia, serif;
  }
  .sc-stats span {
    font-size: 11px;
    color: #77736c;
  }
  .sc-reminder {
    background: #eee8de;
    padding: 16px;
    margin: 18px 0;
  }
  .sc-reminder p {
    margin: 7px 0 0;
    font-size: 13px;
  }
  .sc-owner-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 16px;
  }
  .sc-owner-grid section {
    background: #fffefa;
    border: 1px solid #e8e3db;
    padding: 18px;
    margin: 0;
    max-width: none;
  }
  .sc-owner-grid h3 {
    font: 23px Georgia, serif;
    font-weight: 400;
    margin: 0 0 14px;
  }
  .sc-event {
    border-top: 1px solid #e8e3db;
    padding: 12px 0;
    font-size: 12px;
    line-height: 1.6;
  }
  .sc-event strong {
    display: block;
    font-size: 13px;
  }
  .sc-event small {
    color: #77736c;
  }
  .sc-tag {
    display: inline-block;
    background: #f0ece5;
    padding: 4px 7px;
    margin-top: 5px;
    font-size: 9px;
    letter-spacing: 0.06em;
    text-transform: uppercase;
  }
  .sc-footnote {
    font-size: 10px;
    color: #888278;
    line-height: 1.5;
    margin-top: 20px;
  }

  @media (max-width: 650px) {
    .sc-owner-grid {
      grid-template-columns: 1fr;
    }
    .sc-stats {
      gap: 7px;
    }
    .sc-stats > div {
      padding: 12px;
    }
    .sc-stats strong {
      font-size: 27px;
    }
    .sc-owner-head {
      align-items: flex-start;
      flex-direction: column;
    }
  }
</style>
