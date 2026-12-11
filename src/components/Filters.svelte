<script>
  let { options, active, onSelect } = $props();
</script>

<div class="filters">
  {#each options as option (option)}
    <button
      type="button"
      class="filter"
      class:active={option === active}
      onclick={() => onSelect(option)}
    >
      {option}
    </button>
  {/each}
</div>

<style>
  .filters {
    display: flex;
    gap: 8px;
    flex-wrap: wrap;
    margin-bottom: 23px;
  }
  .filter {
    cursor: pointer;
    text-transform: uppercase;
    letter-spacing: 0.1em;
    font-size: 10px;
    border: 1px solid var(--line);
    background: transparent;
    color: var(--muted);
    padding: 9px 13px;
  }
  .filter.active,
  .filter:hover {
    background: var(--ink);
    color: white;
  }
</style>
