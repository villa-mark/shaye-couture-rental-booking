<script>
  let { pickupTime, returnTime, slots, saving, onSave } = $props();

  let localPickupTime = $state(pickupTime || "");
  let localReturnTime = $state(returnTime || "");

  // Only resync from props when the booking's saved value actually changes
  // (e.g. after a save round-trips through load()) — not on every parent
  // re-render, or the owner's in-progress edit would get clobbered.
  let lastPickupTime = $state(pickupTime);
  let lastReturnTime = $state(returnTime);
  $effect(() => {
    if (pickupTime !== lastPickupTime) {
      localPickupTime = pickupTime || "";
      lastPickupTime = pickupTime;
    }
    if (returnTime !== lastReturnTime) {
      localReturnTime = returnTime || "";
      lastReturnTime = returnTime;
    }
  });

  let dirty = $derived(localPickupTime !== (pickupTime || "") || localReturnTime !== (returnTime || ""));
</script>

<div class="time-editor">
  <label>
    Pickup time
    <select bind:value={localPickupTime} disabled={saving}>
      <option value="">Not recorded</option>
      {#each slots as t (t.value)}
        <option value={t.value}>{t.label}</option>
      {/each}
    </select>
  </label>
  <label>
    Return time
    <select bind:value={localReturnTime} disabled={saving}>
      <option value="">Not recorded</option>
      {#each slots as t (t.value)}
        <option value={t.value}>{t.label}</option>
      {/each}
    </select>
  </label>
  {#if dirty}
    <button
      type="button"
      class="save-times"
      disabled={saving}
      onclick={() => onSave(localPickupTime, localReturnTime)}
    >
      {saving ? "Saving…" : "Save times"}
    </button>
  {/if}
</div>

<style>
  .time-editor {
    display: flex;
    flex-wrap: wrap;
    gap: 8px;
    align-items: flex-end;
    margin-top: 6px;
  }
  .time-editor label {
    display: flex;
    flex-direction: column;
    gap: 3px;
    font-size: 10px;
    text-transform: uppercase;
    letter-spacing: 0.06em;
    color: var(--muted);
  }
  .time-editor select {
    border: 1px solid var(--line);
    border-radius: 7px;
    padding: 6px 7px;
    background: #fff;
    font-size: 12px;
    color: var(--ink);
    text-transform: none;
    letter-spacing: normal;
  }
  .save-times {
    border: 0;
    background: var(--ink);
    color: white;
    padding: 7px 10px;
    border-radius: 7px;
    font-size: 11px;
    cursor: pointer;
  }
  .save-times:disabled {
    opacity: 0.6;
    cursor: wait;
  }
</style>
