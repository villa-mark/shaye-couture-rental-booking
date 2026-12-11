<script>
  import { iso, parseIso, todayStart, plusDays, formatLong } from "../../lib/date.js";
  import { api } from "../../lib/api.js";

  let { value = $bindable(""), duration = 2, dressName = "" } = $props();

  let view = $state(startOfMonth(new Date()));
  let confirmedBookings = $state([]);

  function startOfMonth(d) {
    const x = new Date(d);
    x.setDate(1);
    return x;
  }

  $effect(() => {
    api("/api/availability")
      .then((d) => {
        confirmedBookings = d.bookings || [];
      })
      .catch(() => {});
  });

  function unavailable(date) {
    const key = iso(date);
    const end = plusDays(date, duration - 1);
    const endKey = iso(end);
    return confirmedBookings.some(
      (x) =>
        x.type !== "Fitting" &&
        x.status === "Confirmed" &&
        x.dress === dressName &&
        x.pickupDate &&
        x.returnDate &&
        key <= x.returnDate &&
        endKey >= x.pickupDate,
    );
  }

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
      cells.push({
        day,
        key: iso(d),
        past: d < today,
        busy: unavailable(d),
      });
    }
    return cells;
  });

  function select(cell) {
    if (!cell || cell.past || cell.busy) return;
    value = cell.key;
  }

  function prevMonth() {
    view = new Date(view.getFullYear(), view.getMonth() - 1, 1);
  }
  function nextMonth() {
    view = new Date(view.getFullYear(), view.getMonth() + 1, 1);
  }

  let breakdown = $derived.by(() => {
    if (!value) {
      return duration === 3
        ? "Day 1: Pickup date<br>Day 2: Event date<br>Day 3: Return date"
        : "Day 1: Pickup date<br>Day 2: Return date";
    }
    const d = parseIso(value);
    const fmt = (x) => x.toLocaleDateString("en", { month: "short", day: "numeric", year: "numeric" });
    const line2 = `Day 2 · ${duration === 3 ? "Event" : "Return"} date: ${fmt(plusDays(d, 1))}`;
    const line3 = duration === 3 ? `<br>Day 3 · Return date: ${fmt(plusDays(d, 2))}` : "";
    return `Day 1 · Pickup date: ${fmt(d)}<br>${line2}${line3}`;
  });
</script>

<div class="sc-calendar">
  <div class="sc-cal-head">
    <button class="sc-cal-nav" type="button" onclick={prevMonth} aria-label="Previous month">‹</button>
    <strong>{view.toLocaleDateString("en", { month: "long", year: "numeric" })}</strong>
    <button class="sc-cal-nav" type="button" onclick={nextMonth} aria-label="Next month">›</button>
  </div>
  <div class="sc-cal-grid">
    {#each ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"] as name (name)}
      <div class="sc-cal-week">{name}</div>
    {/each}
    {#each weeks as cell, i (i)}
      {#if cell}
        <button
          type="button"
          class="sc-cal-day"
          class:selected={value === cell.key}
          disabled={cell.past || cell.busy}
          aria-label={cell.key + (cell.busy ? ", unavailable" : "")}
          onclick={() => select(cell)}
        >
          {cell.day}
        </button>
      {:else}
        <button type="button" class="sc-cal-day empty" disabled aria-hidden="true"></button>
      {/if}
    {/each}
  </div>
  <div class="sc-cal-legend">
    <span><i class="sc-cal-dot open"></i>Available to request</span>
    <span><i class="sc-cal-dot"></i>Unavailable</span>
  </div>
  <div class="sc-cal-note">
    Grey dates cannot be selected. Dates shown as unavailable in this preview are examples; confirmed
    rentals are blocked for the selected dress.
  </div>
</div>
<div class="sc-date-summary">
  {value ? `Selected pickup date: ${formatLong(value)}` : "Choose your pickup date below."}
</div>
<div class="sc-date-summary">{@html breakdown}</div>

<style>
  .sc-calendar {
    border: 1px solid #ded7cc;
    padding: 14px;
    background: #fffefa;
    margin-top: 8px;
  }
  .sc-cal-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 10px;
    margin-bottom: 12px;
  }
  .sc-cal-head strong {
    font: 17px Georgia, serif;
    color: #29251f;
  }
  .sc-cal-nav {
    border: 1px solid #ded7cc;
    background: #fff;
    padding: 6px 11px;
    cursor: pointer;
    color: #29251f;
  }
  .sc-cal-grid {
    display: grid;
    grid-template-columns: repeat(7, minmax(0, 1fr));
    gap: 5px;
    text-align: center;
  }
  .sc-cal-week {
    font-size: 10px;
    color: #827b70;
    padding: 5px 0;
  }
  .sc-cal-day {
    border: 1px solid #e9e3da;
    background: #fff;
    color: #29251f;
    min-height: 38px;
    cursor: pointer;
    font-size: 12px;
  }
  .sc-cal-day:hover:not(:disabled) {
    border-color: #29251f;
  }
  .sc-cal-day.selected {
    background: #29251f;
    color: #fff;
    border-color: #29251f;
  }
  .sc-cal-day:disabled {
    background: #eeeae4;
    color: #b8b1a7;
    border-color: #eeeae4;
    cursor: not-allowed;
    text-decoration: line-through;
  }
  .sc-cal-day.empty {
    visibility: hidden;
  }
  .sc-cal-legend {
    display: flex;
    gap: 15px;
    flex-wrap: wrap;
    margin-top: 12px;
    font-size: 10px;
    color: #77736c;
  }
  .sc-cal-dot {
    display: inline-block;
    width: 10px;
    height: 10px;
    background: #eeeae4;
    border: 1px solid #ddd6cb;
    margin-right: 5px;
    vertical-align: middle;
  }
  .sc-cal-dot.open {
    background: #fff;
    border-color: #cfc7bc;
  }
  .sc-cal-note {
    font-size: 11px;
    color: #77736c;
    line-height: 1.5;
    margin-top: 9px;
  }
  .sc-date-summary {
    font-size: 12px;
    color: #514b43;
    margin-top: 8px;
    min-height: 17px;
  }

  @media (max-width: 520px) {
    .sc-cal-day {
      min-height: 35px;
    }
    .sc-calendar {
      padding: 10px;
    }
  }
</style>
