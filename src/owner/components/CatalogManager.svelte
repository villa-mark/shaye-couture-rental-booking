<script>
  import { catalog, addDress, updateDress, removeDress } from "../../lib/stores/catalog.svelte.js";
  import DressForm from "./DressForm.svelte";
  import DressRow from "./DressRow.svelte";
  import AddTagModal from "./AddTagModal.svelte";

  let formOpen = $state(false);
  let editingDress = $state(null);
  let tagModalKind = $state(null);
  let mobileMenuOpen = $state(false);

  function openAdd() {
    editingDress = null;
    formOpen = true;
  }

  function openEdit(dress) {
    editingDress = dress;
    formOpen = true;
  }

  function closeForm() {
    formOpen = false;
    editingDress = null;
  }

  let catalogError = $state("");

  async function save(data) {
    try {
      if (editingDress) {
        await updateDress(editingDress.id, data);
      } else {
        await addDress(data);
      }
      catalogError = "";
      closeForm();
    } catch (err) {
      catalogError = err.message;
    }
  }

  async function handleDelete(id) {
    if (confirm("Delete this dress from the catalog?")) {
      try {
        await removeDress(id);
        catalogError = "";
      } catch (err) {
        catalogError = err.message;
      }
    }
  }
</script>

<div class="catalog-manager">
  <div class="quick-actions">
    <span class="pill">{catalog.dresses.length} dresses</span>
    <button class="btn add-btn" onclick={openAdd}>+ Add new dress</button>
    <button class="btn secondary" onclick={() => (tagModalKind = "color")}>+ Add color</button>
    <button class="btn secondary" onclick={() => (tagModalKind = "style")}>+ Add category</button>
  </div>

  {#if formOpen}
    <DressForm editing={editingDress} onSave={save} onCancel={closeForm} />
  {/if}

  {#if tagModalKind}
    <AddTagModal kind={tagModalKind} onClose={() => (tagModalKind = null)} />
  {/if}

  {#if catalogError}
    <p class="save-error">{catalogError}</p>
  {/if}

  <section class="panel">
    <h2>Catalog</h2>
    {#if catalog.dresses.length}
      {#each catalog.dresses as dress (dress.id)}
        <DressRow {dress} onEdit={openEdit} onDelete={handleDelete} />
      {/each}
    {:else}
      <p class="muted">No dresses yet. Add your first one above.</p>
    {/if}
  </section>
</div>

<style>
  .catalog-manager {
    --ink: #302a27;
    --muted: #81766e;
    --line: #e9e1da;
    color: var(--ink);
  }
  .pill {
    border: 1px solid var(--line);
    border-radius: 30px;
    padding: 7px 11px;
    color: var(--muted);
    font-size: 11px;
  }
  .btn {
    border: 0;
    background: var(--ink);
    color: white;
    padding: 10px 15px;
    border-radius: 8px;
    cursor: pointer;
  }
  .btn.secondary {
    background: #eee8e2;
    color: var(--ink);
  }
  .quick-actions {
    display: flex;
    align-items: center;
    gap: 9px;
    flex-wrap: wrap;
    margin-bottom: 20px;
  }
  .panel {
    background: white;
    border: 1px solid var(--line);
    border-radius: 14px;
    padding: 19px;
  }
  .panel h2 {
    font: 22px Georgia, serif;
    font-weight: 400;
    margin: 0 0 10px;
  }
  .muted {
    color: var(--muted);
  }
  .save-error {
    color: #9a3e3e;
    background: #fbeceb;
    border: 1px solid #e8c9c6;
    border-radius: 10px;
    padding: 10px 13px;
    margin-bottom: 14px;
    font-size: 13px;
  }
</style>
