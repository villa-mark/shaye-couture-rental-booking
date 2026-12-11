<script>
  import { iso, todayStart } from "../../lib/date.js";

  let { bookings } = $props();

  let view = $state(startOfMonth(new Date()));
  let selected = $state(iso(todayStart()));

  function startOfMonth(d) {
    const x = new Date(d);
    x.setDate(1);
    return x;
  }

  let eventsByDay = $derived.by(() => {
    const map = new Map();
    function add(key, kind, booking) {
      if (!key) return;
      if (!map.has(key)) map.set(key, []);
      map.get(key).push({ kind, booking });
    }
    for (const b of bookings) {
      if (b.type === "Fitting") {
        add(b.fittingDate, "fitting", b);
      } else {
        add(b.pickupDate, "delivery", b);
        add(b.returnDate, "return", b);
        if (b.fittingRequested) add(b.fittingDate, "fitting", b);
      }
    }
    return map;
  });

  let today = todayStart();

  let weeks = $derived.by(() => {
    const y = view.getFullYear();
    const m = view.getMonth();
    const first = new Date(y, m, 1);
    const startDow = first.getDay();
    const daysInMonth = new Date(y, m + 1, 0).getDate();
    const cells = [];
    for (let i = 0; i < startDow; i++) cells.push(null);
    for (let day = 1; day <= daysInMonth; day++) {
      const d = new Date(y, m, day);
      const key = iso(d);
      const events = eventsByDay.get(key) || [];
      cells.push({
        day,
        key,
        isToday: key === iso(today),
        hasDelivery: events.some((e) => e.kind === "delivery"),
        hasReturn: events.some((e) => e.kind === "return"),
        hasFitting: events.some((e) => e.kind === "fitting"),
      });
    }
    return cells;
  });

  let selectedEvents = $derived(eventsByDay.get(selected) || []);

  function prevMonth() {
    view = new Date(view.getFullYear(), view.getMonth() - 1, 1);
  }
  function nextMonth() {
    view = new Date(view.getFullYear(), view.getMonth() + 1, 1);
  }
  function select(cell) {
    if (!cell) return;
    selected = cell.key;
  }

  const KIND_LABEL = { delivery: "Delivery", return: "Return", fitting: "Fitting" };
</script>

<section class="panel">
  <div class="cal-head">
    <button class="cal-nav" type="button" onclick={prevMonth} aria-label="Previous month">‹</button>
    <strong>{view.toLocaleDateString("en", { month: "long", year: "numeric" })}</strong>
    <button class="cal-nav" type="button" onclick={nextMonth} aria-label="Next month">›</button>
  </div>

  <div class="cal-grid">
    {#each ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"] as name (name)}
      <div class="cal-weekday">{name}</div>
    {/each}
    {#each weeks as cell, i (i)}
      {#if cell}
        <button
          type="button"
          class="cal-day"
          class:today={cell.isToday}
          class:selected={selected === cell.key}
          onclick={() => select(cell)}
        >
          <span class="day-num">{cell.day}</span>
          <span class="dots">
            {#if cell.hasDelivery}<i class="dot delivery" title="Delivery"></i>{/if}
            {#if cell.hasReturn}<i class="dot return" title="Return"></i>{/if}
            {#if cell.hasFitting}<i class="dot fitting" title="Fitting"></i>{/if}
          </span>
        </button>
      {:else}
        <div class="cal-day empty"></div>
      {/if}
    {/each}
  </div>

  <div class="legend">
    <span><i class="dot delivery"></i> Delivery</span>
    <span><i class="dot return"></i> Return</span>
    <span><i class="dot fitting"></i> Fitting</span>
  </div>

  <div class="day-detail">
    <h3>{new Date(`${selected}T00:00:00`).toLocaleDateString(undefined, { weekday: "long", month: "long", day: "numeric", year: "numeric" })}</h3>
    {#if selectedEvents.length}
      {#each selectedEvents as e, i (i)}
        <div class="event">
          <span class="tag" data-kind={e.kind}>{KIND_LABEL[e.kind]}</span>
          <b>{e.booking.name} · {e.kind === "fitting" ? e.booking.fittingDresses || e.booking.dress : e.booking.dress}</b>
          <small>{e.booking.phone} · {e.booking.status}</small>
        </div>
      {/each}
    {:else}
      <p class="sub">No deliveries, returns, or fittings on this day.</p>
    {/if}
  </div>
</section>

<style>
  .panel {
    background: white;
    border: 1px solid var(--line);
    border-radius: 14px;
    padding: 19px;
    margin-bottom: 18px;
  }
  .cal-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 10px;
    margin-bottom: 14px;
  }
  .cal-head strong {
    font: 18px Georgia, serif;
    color: var(--ink);
  }
  .cal-nav {
    border: 1px solid var(--line);
    background: #fff;
    padding: 6px 13px;
    cursor: pointer;
    color: var(--ink);
    border-radius: 6px;
  }
  .cal-grid {
    display: grid;
    grid-template-columns: repeat(7, minmax(0, 1fr));
    gap: 5px;
    text-align: center;
  }
  .cal-weekday {
    font-size: 10px;
    color: var(--muted);
    padding: 5px 0;
  }
  .cal-day {
    border: 1px solid var(--line);
    background: #fff;
    color: var(--ink);
    min-height: 54px;
    cursor: pointer;
    font-size: 12px;
    border-radius: 6px;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 4px;
    padding: 4px;
  }
  .cal-day.empty {
    visibility: hidden;
    cursor: default;
  }
  .cal-day.today {
    border-color: var(--ink);
    font-weight: bold;
  }
  .cal-day.selected {
    background: var(--ink);
    color: #fff;
    border-color: var(--ink);
  }
  .dots {
    display: flex;
    gap: 3px;
    min-height: 6px;
  }
  .dot {
    display: inline-block;
    width: 6px;
    height: 6px;
    border-radius: 50%;
  }
  .dot.delivery {
    background: #c9a35f;
  }
  .dot.return {
    background: #7a93a8;
  }
  .dot.fitting {
    background: #9a6f8f;
  }
  .legend {
    display: flex;
    gap: 14px;
    flex-wrap: wrap;
    margin-top: 12px;
    font-size: 11px;
    color: var(--muted);
  }
  .legend span {
    display: inline-flex;
    align-items: center;
    gap: 5px;
  }
  .day-detail {
    margin-top: 18px;
    border-top: 1px solid var(--line);
    padding-top: 14px;
  }
  .day-detail h3 {
    font: 17px Georgia, serif;
    font-weight: 400;
    margin: 0 0 10px;
  }
  .sub {
    color: var(--muted);
    margin: 0;
  }
  .event {
    padding: 10px 0;
    border-bottom: 1px solid #f1ece7;
  }
  .event:last-child {
    border: 0;
  }
  .event b {
    display: block;
    margin-top: 3px;
  }
  .event small {
    color: var(--muted);
    display: block;
  }
  .tag {
    display: inline-block;
    font-size: 10px;
    text-transform: uppercase;
    letter-spacing: 0.06em;
    padding: 3px 8px;
    border-radius: 999px;
    color: #fff;
  }
  .tag[data-kind="delivery"] {
    background: #c9a35f;
  }
  .tag[data-kind="return"] {
    background: #7a93a8;
  }
  .tag[data-kind="fitting"] {
    background: #9a6f8f;
  }

  @media (max-width: 560px) {
    .panel {
      padding: 14px;
    }
    .cal-day {
      min-height: 44px;
      font-size: 11px;
    }
    .cal-head strong {
      font-size: 15px;
    }
  }
</style>
