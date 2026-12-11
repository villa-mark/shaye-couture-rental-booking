<script>
  import { bookingUi, closeTerms } from "../../lib/stores/booking.svelte.js";
  import { rentalTerms, fittingTerms } from "../../data/terms.js";

  let terms = $derived(bookingUi.flow === "fitting" ? fittingTerms : rentalTerms);
</script>

<div class="sc-terms-modal" class:open={bookingUi.termsOpen} aria-hidden={!bookingUi.termsOpen}>
  <div class="sc-terms-card">
    <button type="button" class="sc-close" onclick={closeTerms} aria-label="Close">×</button>
    <div class="eyebrow">SHAYE COUTURE · POLICIES</div>
    <h2>{terms.title}</h2>
    <div class="sc-terms-body">
      {#each terms.sections as section (section.heading)}
        <h3>{section.heading}</h3>
        <p>{@html section.body}</p>
      {/each}
    </div>
    <button type="button" class="sc-submit" onclick={closeTerms}>I have read these terms</button>
  </div>
</div>

<style>
  .eyebrow {
    font-size: 10px;
    letter-spacing: 0.2em;
    text-transform: uppercase;
    color: var(--muted);
  }
  .sc-terms-modal {
    display: none;
    position: fixed;
    inset: 0;
    background: #171511b8;
    z-index: 10005;
    padding: 20px;
    overflow: auto;
    align-items: center;
    justify-content: center;
  }
  .sc-terms-modal.open {
    display: flex;
  }
  .sc-terms-card {
    background: #fffefa;
    max-width: 650px;
    width: 100%;
    max-height: 85vh;
    overflow: auto;
    padding: 30px;
    position: relative;
    color: #25231f;
  }
  .sc-terms-card h2 {
    font: 32px Georgia, serif;
    font-weight: 400;
  }
  .sc-close {
    position: absolute;
    right: 18px;
    top: 12px;
    border: 0;
    background: none;
    font-size: 30px;
    cursor: pointer;
    color: #514b43;
  }
  .sc-terms-body {
    font-size: 13px;
    line-height: 1.75;
    color: #514b43;
  }
  .sc-terms-body h3 {
    font: 19px Georgia, serif;
    font-weight: 400;
    margin: 20px 0 6px;
  }
  .sc-submit {
    width: 100%;
    padding: 15px;
    background: #28251f;
    color: white;
    border: 0;
    text-transform: uppercase;
    letter-spacing: 0.13em;
    font-size: 11px;
    cursor: pointer;
    margin-top: 16px;
  }

  @media (max-width: 600px) {
    .sc-terms-card {
      padding: 25px 18px;
    }
  }
</style>
