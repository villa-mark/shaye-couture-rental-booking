<script>
  import { openFitting } from "../lib/stores/booking.svelte.js";
  import Ornament from "./Ornament.svelte";

  let menuOpen = $state(false);
  let solid = $state(false);
  let headerEl = $state(null);

  function close() {
    menuOpen = false;
  }

  function handleKeydown(event) {
    if (event.key === "Escape") close();
  }

  function handleScroll() {
    const hero = document.querySelector(".hero");
    const heroBottom = hero ? hero.getBoundingClientRect().bottom : 0;
    solid = heroBottom <= 72;
  }

  function measureHeight() {
    if (headerEl) {
      document.documentElement.style.setProperty("--nav-height", `${headerEl.offsetHeight}px`);
    }
  }

  $effect(() => {
    document.body.style.overflow = menuOpen ? "hidden" : "";
  });

  $effect(() => {
    if (!headerEl) return;
    measureHeight();
    const ro = new ResizeObserver(measureHeight);
    ro.observe(headerEl);
    document.fonts?.ready.then(measureHeight);
    return () => ro.disconnect();
  });
</script>

<svelte:window onkeydown={handleKeydown} onscroll={handleScroll} />

<header bind:this={headerEl} class:solid>
  <div class="nav">
    <nav class="links side" aria-label="Primary">
      <a href="#top">Home</a>
      <a href="#collection">Collection</a>
      <a href="#collection">Campaign</a>
    </nav>

    <a class="brand" href="#top" onclick={close}>
      <span class="rule"></span>
      <span class="brand-text">Shaye Couture</span>
      <span class="rule"></span>
    </a>

    <nav class="links side right" aria-label="Secondary">
      <a href="#renting">How to Rent</a>
      <a href="#contact">Contact</a>
      <a class="message-pill" href="/owner/">Login</a>
    </nav>

    <button
      type="button"
      class="hamburger"
      aria-label="Open menu"
      aria-expanded={menuOpen}
      aria-controls="mobile-menu"
      onclick={() => (menuOpen = true)}
    >
      <span class="bar"></span>
      <span class="bar"></span>
      <span class="bar"></span>
    </button>
  </div>
  <div class="brand-ornament"><Ornament size={12} /></div>
</header>

<div class="backdrop" class:open={menuOpen} onclick={close} aria-hidden="true"></div>

<nav id="mobile-menu" class="mobile-menu" class:open={menuOpen} aria-label="Primary" aria-hidden={!menuOpen}>
  <div class="mobile-menu-head">
    <span class="brand-text mobile-brand">Shaye Couture</span>
    <button type="button" class="close-btn" aria-label="Close menu" onclick={close}>×</button>
  </div>
  <a href="#top" onclick={close}>Home</a>
  <a href="#collection" onclick={close}>Collection</a>
  <a href="#renting" onclick={close}>How to Rent</a>
  <a href="#contact" onclick={close}>Contact</a>
  <button
    type="button"
    class="mobile-fitting"
    onclick={() => {
      close();
      openFitting();
    }}
  >
    Book a Fitting
  </button>
  <a class="message-link" href="/owner/" onclick={close}>Login</a>
</nav>

<style>
  header {
    position: sticky;
    top: 0;
    z-index: 100;
    background: linear-gradient(to bottom, rgba(23, 21, 17, 0.45) 0%, rgba(23, 21, 17, 0.08) 100%);
    border-bottom: 1px solid transparent;
    color: #fffefa;
    transition: background 0.3s ease, border-color 0.3s ease, color 0.3s ease;
  }
  header.solid {
    background: #f7f5f1f2;
    backdrop-filter: blur(6px);
    border-bottom-color: var(--line);
    color: var(--ink);
  }
  .nav {
    max-width: 1280px;
    margin: auto;
    padding: 30px 32px 10px;
    display: grid;
    grid-template-columns: 1fr auto 1fr;
    align-items: center;
    gap: 20px;
  }
  .links {
    display: flex;
    align-items: center;
    gap: 30px;
    font-size: 14px;
    letter-spacing: 0.12em;
    text-transform: uppercase;
    font-family: var(--serif);
    white-space: nowrap;
  }
  .links.right {
    justify-content: flex-end;
  }
  .links a {
    transition: color 0.2s ease;
  }
  .links a:hover {
    color: var(--gold);
  }
  .message-pill {
    border: 1px solid currentColor;
    padding: 11px 20px;
    border-radius: 999px;
  }
  .message-pill:hover {
    color: var(--gold);
    border-color: var(--gold);
  }

  .brand {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 16px;
    transition: color 0.2s ease;
  }
  .brand:hover {
    color: var(--gold);
  }
  .rule {
    width: 44px;
    height: 1px;
    background: currentColor;
    opacity: 0.6;
  }
  .brand-text {
    font-family: var(--script);
    font-size: 48px;
    line-height: 1;
    white-space: nowrap;
  }
  .brand-ornament {
    display: flex;
    justify-content: center;
    padding-bottom: 10px;
    opacity: 0.85;
  }

  .hamburger {
    display: none;
    flex-direction: column;
    justify-content: center;
    gap: 5px;
    width: 40px;
    height: 40px;
    border: 0;
    background: transparent;
    cursor: pointer;
    padding: 0;
    flex-shrink: 0;
  }
  .hamburger .bar {
    display: block;
    width: 20px;
    height: 2px;
    margin: 0 auto;
    background: currentColor;
  }

  .backdrop {
    position: fixed;
    inset: 0;
    background: #171511a8;
    z-index: 199;
    opacity: 0;
    pointer-events: none;
    transition: opacity 0.25s ease;
  }
  .backdrop.open {
    opacity: 1;
    pointer-events: auto;
  }

  .mobile-menu {
    position: fixed;
    top: 0;
    right: 0;
    height: 100%;
    width: min(320px, 82vw);
    background: var(--paper, #fffefa);
    box-shadow: -8px 0 24px rgba(0, 0, 0, 0.15);
    z-index: 200;
    display: flex;
    flex-direction: column;
    padding: 6px 22px 18px;
    transform: translateX(100%);
    transition: transform 0.28s ease;
    overflow-y: auto;
    color: var(--ink);
  }
  .mobile-menu.open {
    transform: translateX(0);
  }
  .mobile-menu-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 16px 0 10px;
    border-bottom: 1px solid var(--line);
    margin-bottom: 4px;
  }
  .mobile-menu-head .mobile-brand {
    font-size: 26px;
  }
  .close-btn {
    border: 0;
    background: none;
    font-size: 28px;
    line-height: 1;
    cursor: pointer;
    color: var(--ink);
    padding: 0;
  }
  .mobile-menu a,
  .mobile-menu button:not(.close-btn) {
    padding: 14px 0;
    border-bottom: 1px solid var(--line);
    font-size: 11px;
    letter-spacing: 0.1em;
    text-transform: uppercase;
    text-align: left;
    background: none;
    border-left: 0;
    border-right: 0;
    border-top: 0;
    color: var(--ink);
    cursor: pointer;
    font-family: var(--serif);
  }
  .mobile-menu .message-link {
    border: 1px solid var(--ink);
    border-radius: 999px;
    text-align: center;
    margin-top: 10px;
  }
  .mobile-menu .mobile-fitting {
    color: var(--muted);
  }

  @media (max-width: 860px) {
    header,
    header.solid {
      background: #f7f5f1f2;
      backdrop-filter: blur(6px);
      border-bottom-color: var(--line);
      color: var(--ink);
    }
    .brand-ornament {
      display: none;
    }
    .side {
      display: none;
    }
    .nav {
      grid-template-columns: 1fr auto;
      padding: 12px 16px;
    }
    .brand-text {
      font-size: 24px;
    }
    .hamburger {
      display: flex;
    }
  }
</style>
