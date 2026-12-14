<script>
  import { catalog } from "../../lib/stores/catalog.svelte.js";
  import { sizeOptions } from "../../data/filters.js";
  import { fileToCompressedDataUrl } from "../../lib/image.js";
  import MultiSelectDropdown from "./MultiSelectDropdown.svelte";

  let { editing = null, onSave, onCancel } = $props();

  function parseSizes(value) {
    return (value || "")
      .split(",")
      .map((s) => s.trim())
      .filter(Boolean);
  }

  let name = $state("");
  let code = $state("");
  let category = $state("");
  let style = $state("Regular Collection");
  let sizes = $state([]);
  let status = $state("Available");
  let price2 = $state("399");
  let price3 = $state("499");
  let image = $state("");
  let image2 = $state("");
  let saving = $state(false);
  let error = $state("");

  $effect(() => {
    if (editing) {
      name = editing.name || "";
      code = editing.code || "";
      category = editing.category || catalog.colors[0];
      style = editing.style || "Regular Collection";
      sizes = parseSizes(editing.size);
      status = editing.status || "Available";
      price2 = editing.price2 || "399";
      price3 = editing.price3 || "499";
      image = editing.image || "";
      image2 = editing.image2 || "";
    } else {
      name = "";
      code = "";
      category = catalog.colors[0];
      style = "Regular Collection";
      sizes = [];
      status = "Available";
      price2 = "399";
      price3 = "499";
      image = "";
      image2 = "";
    }
    error = "";
  });

  async function handleImage(event, which) {
    const file = event.target.files?.[0];
    if (!file) return;
    try {
      const dataUrl = await fileToCompressedDataUrl(file);
      if (which === 1) image = dataUrl;
      else image2 = dataUrl;
    } catch (err) {
      error = err.message;
    }
  }

  async function submit(event) {
    event.preventDefault();
    if (!name.trim()) {
      error = "Please enter a dress name.";
      return;
    }
    saving = true;
    await onSave({
      name: name.trim(),
      code: code.trim(),
      category,
      style,
      size: sizes.join(", "),
      status,
      price2: String(price2).trim(),
      price3: String(price3).trim(),
      image,
      image2,
    });
    saving = false;
  }
</script>

<div class="admin-modal-backdrop" onclick={onCancel} aria-hidden="true"></div>

<div class="admin-modal" role="dialog" aria-modal="true" aria-label={editing ? "Edit dress" : "Add a new dress"}>
  <div class="sheet-handle"></div>
  <div class="modal-head">
    <h3>{editing ? "Edit dress" : "Add a new dress"}</h3>
    <button type="button" class="close-btn" aria-label="Close" onclick={onCancel}>×</button>
  </div>

  <form onsubmit={submit}>
    <div class="grid">
      <label class="field">
        <span>Name</span>
        <input bind:value={name} required placeholder="Dress name" />
      </label>
      <label class="field">
        <span>SKU / code</span>
        <input bind:value={code} placeholder="e.g. SC001" />
      </label>
      <label class="field">
        <span>Color / category</span>
        <select bind:value={category}>
          {#each catalog.colors as c (c)}
            <option value={c}>{c}</option>
          {/each}
        </select>
      </label>
      <label class="field">
        <span>Style / outfit category</span>
        <select bind:value={style}>
          {#each catalog.styles as s (s)}
            <option value={s}>{s}</option>
          {/each}
        </select>
      </label>
      <label class="field">
        <span>Size</span>
        <MultiSelectDropdown
          options={sizeOptions}
          selected={sizes}
          onChange={(next) => (sizes = next)}
          placeholder="Select sizes…"
        />
      </label>
      <label class="field">
        <span>Status</span>
        <select bind:value={status}>
          <option value="Available">Available</option>
          <option value="Reserved">Reserved</option>
          <option value="Unavailable">Unavailable</option>
        </select>
      </label>
      <label class="field">
        <span>2-day price (₱)</span>
        <input bind:value={price2} inputmode="numeric" />
      </label>
      <label class="field">
        <span>3-day price (₱)</span>
        <input bind:value={price3} inputmode="numeric" />
      </label>
    </div>

    <div class="grid">
      <label class="field">
        <span>Catalog photo</span>
        <input type="file" accept="image/*" onchange={(e) => handleImage(e, 1)} />
        {#if image}<img class="preview" src={image} alt="Catalog preview" />{/if}
      </label>
      <label class="field">
        <span>Actual dress photo</span>
        <input type="file" accept="image/*" onchange={(e) => handleImage(e, 2)} />
        {#if image2}<img class="preview" src={image2} alt="Actual dress preview" />{/if}
      </label>
    </div>

    {#if error}<p class="error">{error}</p>{/if}

    <div class="actions">
      <button class="btn" type="submit" disabled={saving}>{editing ? "Save changes" : "Add dress"}</button>
      <button class="btn secondary" type="button" onclick={onCancel}>Cancel</button>
    </div>
  </form>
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
    width: min(680px, 92vw);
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
  .grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 14px;
    margin-bottom: 14px;
  }
  .field {
    display: flex;
    flex-direction: column;
    gap: 6px;
    font-size: 12px;
    color: var(--muted);
  }
  .field input,
  .field select {
    border: 1px solid var(--line);
    border-radius: 8px;
    padding: 9px 11px;
    font: 13px Arial, sans-serif;
    color: var(--ink);
    background: #fff;
  }
  .preview {
    width: 80px;
    height: 100px;
    object-fit: cover;
    border-radius: 6px;
    margin-top: 6px;
    border: 1px solid var(--line);
  }
  .error {
    color: #9a3e3e;
    font-size: 13px;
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
  .btn:disabled {
    opacity: 0.6;
    cursor: wait;
  }

  @media (max-width: 700px) {
    .grid {
      grid-template-columns: 1fr;
    }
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
