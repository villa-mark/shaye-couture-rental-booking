<script>
  let { photos, name } = $props();
</script>

<div class="gallery">
  <div class="gallery-track">
    {#if photos.length}
      {#each photos as src, i (src)}
        <img
          class="gallery-slide"
          {src}
          alt="{name} — {i === 0 ? 'catalog photo' : 'actual dress photo'}"
          loading="lazy"
        />
      {/each}
    {:else}
      <div class="gallery-placeholder">{name}</div>
    {/if}
  </div>
  {#if photos.length > 1}
    <span class="gallery-count">1 / {photos.length} · SWIPE</span>
  {/if}
</div>

<style>
  .gallery {
    position: relative;
    aspect-ratio: 3 / 4;
    background: #e9e5df;
    overflow: hidden;
  }
  .gallery-track {
    display: flex;
    width: 100%;
    height: 100%;
    overflow-x: auto;
    scroll-snap-type: x mandatory;
    scrollbar-width: none;
    overscroll-behavior-x: contain;
  }
  .gallery-track::-webkit-scrollbar {
    display: none;
  }
  .gallery-slide {
    flex: 0 0 100%;
    width: 100%;
    height: 100%;
    scroll-snap-align: start;
    object-fit: cover;
  }
  .gallery-placeholder {
    flex: 0 0 100%;
    display: grid;
    place-items: center;
    padding: 15px;
    text-align: center;
    font: 20px var(--serif);
    color: var(--muted);
    scroll-snap-align: start;
  }
  .gallery-count {
    position: absolute;
    right: 10px;
    bottom: 10px;
    background: #25231fcc;
    color: white;
    padding: 6px 9px;
    font-size: 10px;
    letter-spacing: 0.08em;
  }
</style>
