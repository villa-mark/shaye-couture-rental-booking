<script>
  import { openFitting } from "../lib/stores/booking.svelte.js";
  import Ornament from "./Ornament.svelte";
</script>

<section aria-label="Shaye Couture premium dress rental" class="hero">
  <img alt="Shaye Couture dress rental boutique" class="hero-image" src="/images/home.jpeg" />
  <div class="hero-scrim"></div>
  <div class="hero-content">
    <h1>Shaye Couture</h1>
    <div class="eyebrow">Premium Dress Rental</div>
    <div class="divider">
      <span class="rule"></span>
      <Ornament size={13} />
      <span class="rule"></span>
    </div>
    <p class="tagline">Dress up. Stand out.</p>
    <a
      class="hero-message-pill"
      href="https://www.facebook.com/profile.php?id=61593914266095"
      rel="noopener"
      target="_blank"
    >
      <svg viewBox="0 0 24 24" width="16" height="16" fill="currentColor" aria-hidden="true">
        <path
          d="M12 2C6.48 2 2 6.15 2 11.25c0 2.9 1.44 5.48 3.7 7.17V22l3.38-1.86c.9.25 1.87.38 2.92.38 5.52 0 10-4.15 10-9.27S17.52 2 12 2Zm1.02 12.47-2.55-2.72-4.98 2.72 5.48-5.82 2.6 2.72 4.93-2.72-5.48 5.82Z"
        />
      </svg>
      Message Shaye Couture
    </a>
  </div>
</section>
<div class="hero-book-actions">
  <a href="#collection" class="hero-book-btn">BOOK A DRESS</a>
  <button type="button" class="hero-book-btn secondary" onclick={openFitting}>
    BOOK A FITTING
  </button>
</div>

<style>
  .hero {
    position: relative;
    width: 100%;
    aspect-ratio: 1365 / 768;
    overflow: hidden;
    background: #efe3d7;
  }

  @media (min-width: 861px) {
    .hero {
      margin-top: calc(-1 * var(--nav-height));
    }
  }
  .hero-image {
    display: block;
    width: 100%;
    height: 100%;
    object-fit: cover;
  }
  .hero-scrim {
    position: absolute;
    inset: 0;
    background: radial-gradient(45% 70% at 25% 48%, rgba(23, 21, 17, 0.6) 0%, rgba(23, 21, 17, 0.4) 55%, rgba(23, 21, 17, 0.15) 100%);
  }
  .hero-content {
    position: absolute;
    inset: 0;
    left: 0;
    width: 50%;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    text-align: center;
    padding: 0 4%;
    color: #fffefa;
  }
  h1 {
    font-family: var(--script);
    font-weight: 400;
    font-size: clamp(72px, 10vw, 140px);
    line-height: 1;
    margin: 0 0 18px;
  }
  .eyebrow {
    font-family: var(--serif);
    font-size: 16px;
    letter-spacing: 0.34em;
    text-transform: uppercase;
  }
  .divider {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 14px;
    margin: 16px 0;
  }
  .rule {
    width: 48px;
    height: 1px;
    background: currentColor;
    opacity: 0.7;
  }
  .tagline {
    font-family: var(--serif);
    font-style: italic;
    font-size: 20px;
    opacity: 0.95;
    margin: 0 0 26px;
  }
  .hero-message-pill {
    display: inline-flex;
    align-items: center;
    gap: 10px;
    padding: 14px 22px;
    border: 1px solid #fffefa;
    border-radius: 999px;
    font-family: var(--serif);
    font-size: 13px;
    letter-spacing: 0.04em;
  }

  .hero-book-actions {
    display: flex;
    justify-content: center;
    gap: 12px;
    padding: 22px 16px 30px;
    background: #fffefa;
  }
  .hero-book-btn {
    display: inline-block;
    padding: 13px 24px;
    background: #28251f;
    color: #fff;
    text-decoration: none;
    border: 1px solid #28251f;
    font-size: 10px;
    letter-spacing: 0.13em;
    text-transform: uppercase;
    cursor: pointer;
  }
  .hero-book-btn.secondary {
    background: transparent;
    color: #28251f;
  }

  @media (max-width: 700px) {
    .hero {
      aspect-ratio: 3 / 4;
    }
    .hero-scrim {
      background: linear-gradient(180deg, rgba(37, 35, 31, 0.1) 0%, rgba(37, 35, 31, 0.7) 78%);
    }
    .hero-content {
      width: 100%;
      justify-content: flex-end;
      padding: 0 6% 28px;
    }
    h1 {
      font-size: clamp(44px, 16vw, 64px);
    }
    .eyebrow {
      font-size: 11px;
      letter-spacing: 0.22em;
    }
    .tagline {
      font-size: 16px;
    }
    .hero-book-actions {
      flex-direction: column;
      padding: 18px;
    }
    .hero-book-btn {
      text-align: center;
    }
  }
</style>
