<script>
  let { dress, onEdit, onDelete } = $props();
</script>

<div class="row">
  <img class="thumb" src={dress.image || dress.image2 || ""} alt="" />
  <div class="info">
    <div class="name">{dress.name}{#if dress.code}<span class="code"> · {dress.code}</span>{/if}</div>
    <div class="meta">
      {dress.category} · {dress.style || "Regular Collection"} · {dress.size}<br />
      {dress.status} · 2d ₱{dress.price2} / 3d ₱{dress.price3}
    </div>
  </div>
  <div class="row-actions">
    <button class="btn secondary" onclick={() => onEdit(dress)}>Edit</button>
    <button class="btn danger" onclick={() => onDelete(dress.id)}>Delete</button>
  </div>
</div>

<style>
  .row {
    display: grid;
    grid-template-columns: 55px 1fr auto;
    gap: 14px;
    align-items: center;
    border-top: 1px solid var(--line);
    padding: 12px 0;
  }
  .thumb {
    width: 55px;
    height: 70px;
    object-fit: cover;
    background: #e9e5df;
    border-radius: 4px;
  }
  .name {
    font: 17px Georgia, serif;
  }
  .code {
    font: 11px Arial, sans-serif;
    color: var(--muted);
  }
  .meta {
    font-size: 11px;
    color: var(--muted);
    line-height: 1.6;
    margin-top: 4px;
  }
  .row-actions {
    display: flex;
    gap: 6px;
  }
  .btn {
    border: 0;
    padding: 8px 12px;
    border-radius: 6px;
    cursor: pointer;
    font-size: 11px;
  }
  .btn.secondary {
    background: #eee8e2;
    color: var(--ink);
  }
  .btn.danger {
    background: #f5e3e3;
    color: #9a3e3e;
  }

  @media (max-width: 560px) {
    .row {
      grid-template-columns: 45px 1fr;
    }
    .row-actions {
      grid-column: 1 / -1;
    }
  }
</style>
