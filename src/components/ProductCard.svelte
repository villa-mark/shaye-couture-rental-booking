<script>
  import Gallery from "./Gallery.svelte";
  import { openBooking } from "../lib/stores/booking.svelte.js";

  let { dress } = $props();
  let photos = $derived([dress.image, dress.image2].filter(Boolean));
</script>

<article>
  <Gallery {photos} name={dress.name} />
  <div class="details">
    <div>
      <div class="name">{dress.name}</div>
      <div class="meta">
        {dress.category} · {dress.style || "Regular Collection"} · {dress.size}<br />
        {dress.status}
      </div>
      <button class="inquire" type="button" onclick={() => openBooking(dress.id)}>
        Book this dress
      </button>
    </div>
    <div class="prices">
      2 DAYS — ₱{dress.price2}<br />
      3 DAYS — ₱{dress.price3}
    </div>
  </div>
</article>

<style>
  .details {
    display: flex;
    justify-content: space-between;
    gap: 10px;
    padding: 12px 2px;
  }
  .name {
    font: 20px var(--serif);
  }
  .meta {
    font-size: 11px;
    color: var(--muted);
    line-height: 1.7;
    margin-top: 5px;
  }
  .prices {
    text-align: right;
    font-size: 11px;
    line-height: 1.9;
    white-space: nowrap;
  }
  .inquire {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    margin-top: 12px;
    padding: 12px 20px;
    background: #29251f;
    color: #fff;
    border: 1px solid #29251f;
    text-transform: uppercase;
    letter-spacing: 0.12em;
    font-size: 10px;
    min-height: 42px;
    cursor: pointer;
  }
  .inquire:hover {
    background: #554c40;
  }

  @media (max-width: 700px) {
    .name {
      font-size: 17px;
    }
    .prices {
      font-size: 10px;
    }
  }
</style>
