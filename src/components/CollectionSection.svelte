<script>
  import Filters from "./Filters.svelte";
  import ProductCard from "./ProductCard.svelte";
  import { catalog } from "../lib/stores/catalog.svelte.js";

  let activeColor = $state("All");
  let activeStyle = $state("All");

  let colorOptions = $derived(["All", ...catalog.colors]);
  let styleOptions = $derived(["All", ...catalog.styles]);

  let filtered = $derived(
    catalog.dresses.filter(
      (d) =>
        (activeColor === "All" || d.category === activeColor) &&
        (activeStyle === "All" || (d.style || "Regular Collection") === activeStyle),
    ),
  );
</script>

<section id="collection">
  <div class="head">
    <div><h2>Shop by color</h2></div>
    <div class="muted">Find your perfect shade.</div>
  </div>
  <Filters options={colorOptions} active={activeColor} onSelect={(c) => (activeColor = c)} />

  <div class="eyebrow category-label">Shop by outfit category</div>
  <Filters options={styleOptions} active={activeStyle} onSelect={(s) => (activeStyle = s)} />

  <div class="grid">
    {#if filtered.length}
      {#each filtered as dress (dress.id)}
        <ProductCard {dress} />
      {/each}
    {:else}
      <div class="muted">No dresses match these filters yet.</div>
    {/if}
  </div>
</section>

<style>
  section {
    max-width: 1100px;
    margin: auto;
    padding: 50px 22px;
  }
  .head {
    display: flex;
    justify-content: space-between;
    align-items: end;
    margin-bottom: 25px;
    gap: 20px;
  }
  h2 {
    font: 38px var(--serif);
    font-weight: 400;
    margin: 9px 0;
  }
  .eyebrow {
    font-size: 10px;
    letter-spacing: 0.2em;
    text-transform: uppercase;
    color: var(--muted);
  }
  .category-label {
    margin: 24px 0 12px;
  }
  .muted {
    color: var(--muted);
    font-size: 13px;
    line-height: 1.8;
  }
  .grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 28px 17px;
  }

  @media (max-width: 700px) {
    section {
      padding-top: 30px;
    }
    .grid {
      grid-template-columns: 1fr 1fr;
      gap: 20px 11px;
    }
    .head {
      align-items: start;
      flex-direction: column;
    }
    h2 {
      font-size: 33px;
    }
  }
</style>
