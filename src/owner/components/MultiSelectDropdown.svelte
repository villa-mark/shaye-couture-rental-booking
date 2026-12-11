<script>
  let { options, selected = [], onChange, placeholder = "Select…" } = $props();

  let open = $state(false);
  let rootEl = $state(null);

  function toggleOption(option) {
    if (selected.includes(option)) {
      onChange(selected.filter((s) => s !== option));
    } else {
      onChange([...selected, option]);
    }
  }

  function handleWindowClick(event) {
    if (open && rootEl && !rootEl.contains(event.target)) {
      open = false;
    }
  }
</script>

<svelte:window onclick={handleWindowClick} />

<div class="multiselect" bind:this={rootEl}>
  <button type="button" class="trigger" onclick={() => (open = !open)} aria-expanded={open}>
    <span class="trigger-label">{selected.length ? selected.join(", ") : placeholder}</span>
    <span class="chevron" class:open>▾</span>
  </button>

  {#if open}
    <div class="panel" role="listbox" aria-multiselectable="true">
      {#each options as option (option)}
        <label class="option">
          <input type="checkbox" checked={selected.includes(option)} onchange={() => toggleOption(option)} />
          {option}
        </label>
      {/each}
    </div>
  {/if}
</div>

<style>
  .multiselect {
    position: relative;
  }
  .trigger {
    width: 100%;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 8px;
    border: 1px solid var(--line);
    border-radius: 8px;
    padding: 9px 11px;
    font: 13px Arial, sans-serif;
    color: var(--ink);
    background: #fff;
    cursor: pointer;
  }
  .trigger-label {
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
    text-align: left;
  }
  .chevron {
    flex-shrink: 0;
    transition: transform 0.15s ease;
    color: var(--muted);
  }
  .chevron.open {
    transform: rotate(180deg);
  }
  .panel {
    position: absolute;
    top: calc(100% + 4px);
    left: 0;
    right: 0;
    background: white;
    border: 1px solid var(--line);
    border-radius: 8px;
    box-shadow: 0 10px 24px rgba(0, 0, 0, 0.12);
    z-index: 10;
    max-height: 220px;
    overflow-y: auto;
    padding: 6px;
  }
  .option {
    display: flex;
    align-items: center;
    gap: 8px;
    padding: 7px 8px;
    font-size: 13px;
    color: var(--ink);
    cursor: pointer;
    border-radius: 6px;
  }
  .option:hover {
    background: #f5f1eb;
  }
</style>
