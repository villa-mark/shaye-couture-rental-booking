<script>
  import {
    catalog,
    addColor,
    addStyle,
    removeColor,
    removeStyle,
    countDressesByColor,
    countDressesByStyle,
  } from "../../lib/stores/catalog.svelte.js";

  let { kind, onClose } = $props();

  let value = $state("");
  let error = $state("");

  let isColor = $derived(kind === "color");
  let title = $derived(isColor ? "Add a color" : "Add an outfit category");
  let placeholder = $derived(isColor ? "e.g. Lavender" : "e.g. Garden Party");
  let list = $derived(isColor ? catalog.colors : catalog.styles);

  async function submit(event) {
    event.preventDefault();
    const name = value.trim();
    if (!name) {
      error = "Please enter a name.";
      return;
    }
    if (list.includes(name)) {
      error = "That already exists.";
      return;
    }
    error = "";
    try {
      if (isColor) await addColor(name);
      else await addStyle(name);
      value = "";
    } catch (err) {
      error = err.message;
    }
  }

  async function remove(item) {
    const usage = isColor ? countDressesByColor(item) : countDressesByStyle(item);
    if (usage > 0) {
      const noun = isColor ? "color" : "outfit category";
      const confirmed = confirm(
        `"${item}" is currently used by ${usage} dress${usage === 1 ? "" : "es"}. ` +
          `Those dresses will keep showing "${item}" as their ${noun}, but you won't be able to pick it for new dresses anymore. Remove it anyway?`,
      );
      if (!confirmed) return;
    }
    try {
      if (isColor) await removeColor(item);
      else await removeStyle(item);
    } catch (err) {
      error = err.message;
    }
  }
</script>

<div class="admin-modal-backdrop" onclick={onClose} aria-hidden="true"></div>

<div class="admin-modal" role="dialog" aria-modal="true" aria-label={title}>
  <div class="sheet-handle"></div>
  <div class="modal-head">
    <h3>{title}</h3>
    <button type="button" class="close-btn" aria-label="Close" onclick={onClose}>×</button>
  </div>

  <form onsubmit={submit}>
    <label class="field">
      <span>{isColor ? "Color name" : "Outfit category name"}</span>
      <input bind:value required {placeholder} />
    </label>
    {#if error}<p class="error">{error}</p>{/if}
    <div class="actions">
      <button class="btn" type="submit">Add</button>
      <button class="btn secondary" type="button" onclick={onClose}>Done</button>
    </div>
  </form>

  <div class="existing">
    <span class="existing-label">Existing {isColor ? "colors" : "categories"}</span>
    <div class="chips">
      {#each list as item (item)}
        <span class="chip">
          {item}
          <button type="button" class="chip-remove" aria-label="Remove {item}" onclick={() => remove(item)}>
            ×
          </button>
        </span>
      {/each}
    </div>
  </div>
</div>

<style>
  .admin-modal-backdrop {
    position: fixed;
    inset: 0;
    background: #171511a8;
    z-index: 299;
  }
  .admin-modal {
    position: fixed;
    z-index: 300;
    background: white;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    width: min(420px, 92vw);
    max-height: 86vh;
    overflow-y: auto;
    border-radius: 14px;
    padding: 20px 24px 24px;
    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.25);
  }
  .sheet-handle {
    display: none;
  }
  .modal-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 14px;
  }
  h3 {
    font: 22px Georgia, serif;
    font-weight: 400;
    margin: 0;
  }
  .close-btn {
    border: 0;
    background: none;
    font-size: 26px;
    line-height: 1;
    cursor: pointer;
    color: var(--muted);
    padding: 0 4px;
  }
  .field {
    display: flex;
    flex-direction: column;
    gap: 6px;
    font-size: 12px;
    color: var(--muted);
    margin-bottom: 10px;
  }
  .field input {
    border: 1px solid var(--line);
    border-radius: 8px;
    padding: 9px 11px;
    font: 13px Arial, sans-serif;
    color: var(--ink);
    background: #fff;
  }
  .error {
    color: #9a3e3e;
    font-size: 13px;
    margin: 0 0 10px;
  }
  .actions {
    display: flex;
    gap: 10px;
  }
  .btn {
    border: 0;
    background: var(--ink);
    color: white;
    padding: 11px 18px;
    border-radius: 8px;
    cursor: pointer;
    font-size: 13px;
  }
  .btn.secondary {
    background: #eee8e2;
    color: var(--ink);
  }
  .existing {
    margin-top: 20px;
    padding-top: 14px;
    border-top: 1px solid var(--line);
  }
  .existing-label {
    display: block;
    font-size: 11px;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    color: var(--muted);
    margin-bottom: 8px;
  }
  .chips {
    display: flex;
    flex-wrap: wrap;
    gap: 6px;
  }
  .chip {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    background: #f0ece5;
    color: var(--ink);
    border-radius: 999px;
    padding: 5px 8px 5px 11px;
    font-size: 11px;
  }
  .chip-remove {
    border: 0;
    background: none;
    color: var(--muted);
    cursor: pointer;
    font-size: 13px;
    line-height: 1;
    padding: 0 2px;
  }
  .chip-remove:hover {
    color: #9a3e3e;
  }

  @media (max-width: 700px) {
    .admin-modal {
      top: auto;
      left: 0;
      right: 0;
      bottom: 0;
      transform: none;
      width: 100%;
      max-height: 90vh;
      border-radius: 18px 18px 0 0;
      padding: 10px 18px 24px;
    }
    .sheet-handle {
      display: block;
      width: 40px;
      height: 4px;
      border-radius: 999px;
      background: var(--line);
      margin: 6px auto 14px;
    }
  }
</style>
