<script>
  import { iso, todayStart } from "../../lib/date.js";

  let { bookings } = $props();

  let view = $state(startOfMonth(new Date()));
  let selected = $state(iso(todayStart()));
  let viewStyle = $state("dots"); // "dots" | "inline"
  let typeFilter = $state("all"); // "all" | "delivery" | "return"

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
      // Inline style only ever shows booking/delivery entries (never returns),
      // per the compact "Name — Dress" calendar layout.
      const inlineEntries = events
        .filter((e) => e.kind === "delivery")
        .map((e) => `${e.booking.name} — ${e.booking.dress}`);
      cells.push({
        day,
        key,
        isToday: key === iso(today),
        hasDelivery: typeFilter !== "return" && events.some((e) => e.kind === "delivery"),
        hasReturn: typeFilter !== "delivery" && events.some((e) => e.kind === "return"),
        hasFitting: typeFilter === "all" && events.some((e) => e.kind === "fitting"),
        inlineEntries,
      });
    }
    return cells;
  });

  let selectedEvents = $derived.by(() => {
    const events = eventsByDay.get(selected) || [];
    if (typeFilter === "delivery") return events.filter((e) => e.kind === "delivery");
    if (typeFilter === "return") return events.filter((e) => e.kind === "return");
    return events;
  });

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

  <div class="cal-controls">
    <div class="style-toggle">
      <button type="button" class:active={viewStyle === "dots"} onclick={() => (viewStyle = "dots")}>
        Dots + details
      </button>
      <button type="button" class:active={viewStyle === "inline"} onclick={() => (viewStyle = "inline")}>
        Names in calendar
      </button>
    </div>
    <label class="filter-field">
      <span>Show</span>
      <select bind:value={typeFilter}>
        <option value="all">All</option>
        <option value="delivery">Bookings only</option>
        <option value="return">Returns only</option>
      </select>
    </label>
  </div>

  <div class="cal-grid" class:inline-mode={viewStyle === "inline"}>
    {#each ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"] as name (name)}
      <div class="cal-weekday">{name}</div>
    {/each}
    {#each weeks as cell, i (i)}
      {#if cell}
        {#if viewStyle === "inline"}
          <button
            type="button"
            class="cal-day inline"
            class:today={cell.isToday}
            class:selected={selected === cell.key}
            onclick={() => select(cell)}
          >
            <span class="day-num">{cell.day}</span>
            {#if cell.inlineEntries.length}
              <span class="inline-list">
                {#each cell.inlineEntries as line, j (j)}
                  <span class="inline-entry">{line}</span>
                {/each}
              </span>
            {/if}
          </button>
        {:else}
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
        {/if}
      {:else}
        <div class="cal-day empty"></div>
      {/if}
    {/each}
  </div>

  {#if viewStyle === "dots"}
    <div class="legend">
      {#if typeFilter !== "return"}<span><i class="dot delivery"></i> Delivery</span>{/if}
      {#if typeFilter !== "delivery"}<span><i class="dot return"></i> Return</span>{/if}
      {#if typeFilter === "all"}<span><i class="dot fitting"></i> Fitting</span>{/if}
    </div>
  {/if}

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
  .cal-controls {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    flex-wrap: wrap;
    margin-bottom: 14px;
  }
  .style-toggle {
    display: flex;
    border: 1px solid var(--line);
    border-radius: 8px;
    overflow: hidden;
  }
  .style-toggle button {
    border: 0;
    background: #fff;
    color: var(--muted);
    padding: 8px 12px;
    font-size: 12px;
    cursor: pointer;
  }
  .style-toggle button.active {
    background: var(--ink);
    color: #fff;
  }
  .filter-field {
    display: flex;
    align-items: center;
    gap: 7px;
    font-size: 11px;
    color: var(--muted);
  }
  .filter-field select {
    border: 1px solid var(--line);
    border-radius: 7px;
    padding: 7px 9px;
    background: #fff;
    color: var(--ink);
    font-size: 12px;
  }
  .cal-grid {
    display: grid;
    grid-template-columns: repeat(7, minmax(0, 1fr));
    gap: 5px;
    text-align: center;
  }
  .cal-grid.inline-mode {
    text-align: left;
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
  .cal-day.inline {
    align-items: stretch;
    justify-content: flex-start;
    text-align: left;
    height: 100%;
    min-height: 60px;
  }
  .cal-day.inline .day-num {
    align-self: flex-start;
  }
  .inline-list {
    display: flex;
    flex-direction: column;
    gap: 2px;
    width: 100%;
    margin-top: 2px;
  }
  .inline-entry {
    font-size: 9px;
    line-height: 1.35;
    color: var(--ink);
    white-space: normal;
    word-break: break-word;
  }
  .cal-day.inline.selected .inline-entry {
    color: #fff;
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
    .cal-day.inline {
      min-height: 48px;
    }
    .inline-entry {
      font-size: 8px;
    }
    .cal-head strong {
      font-size: 15px;
    }
    .cal-controls {
      flex-direction: column;
      align-items: stretch;
    }
    .style-toggle {
      width: 100%;
    }
    .style-toggle button {
      flex: 1;
    }
  }
</style>
