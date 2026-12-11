<script>
  import { api } from "../../lib/api.js";

  let { onClose } = $props();

  let currentPassword = $state("");
  let newPassword = $state("");
  let confirmPassword = $state("");
  let submitting = $state(false);
  let error = $state("");
  let success = $state(false);

  async function submit(event) {
    event.preventDefault();
    error = "";

    if (newPassword.length < 12) {
      error = "New password must be at least 12 characters.";
      return;
    }
    if (newPassword !== confirmPassword) {
      error = "New password and confirmation do not match.";
      return;
    }

    submitting = true;
    try {
      await api("/api/owner-change-password", {
        method: "POST",
        body: JSON.stringify({ currentPassword, newPassword }),
      });
      success = true;
      currentPassword = "";
      newPassword = "";
      confirmPassword = "";
    } catch (err) {
      error = err.message;
    } finally {
      submitting = false;
    }
  }
</script>

<div class="modal-backdrop" onclick={onClose} aria-hidden="true"></div>

<div class="modal" role="dialog" aria-modal="true" aria-label="Change owner password">
  <div class="modal-head">
    <h3>Change password</h3>
    <button type="button" class="close-btn" aria-label="Close" onclick={onClose}>×</button>
  </div>

  {#if success}
    <p class="success">Password changed. Use your new password next time you log in.</p>
    <button class="btn" type="button" onclick={onClose}>Done</button>
  {:else}
    <form onsubmit={submit}>
      <label class="field">
        <span>Current password</span>
        <input type="password" autocomplete="current-password" bind:value={currentPassword} required />
      </label>
      <label class="field">
        <span>New password</span>
        <input type="password" autocomplete="new-password" bind:value={newPassword} required minlength="12" />
      </label>
      <label class="field">
        <span>Confirm new password</span>
        <input type="password" autocomplete="new-password" bind:value={confirmPassword} required minlength="12" />
      </label>
      <small class="hint">Must be at least 12 characters.</small>

      {#if error}<p class="error">{error}</p>{/if}

      <div class="actions">
        <button class="btn" type="submit" disabled={submitting}>
          {submitting ? "Saving…" : "Save new password"}
        </button>
        <button class="btn secondary" type="button" onclick={onClose}>Cancel</button>
      </div>
    </form>
  {/if}
</div>

<style>
  .modal-backdrop {
    position: fixed;
    inset: 0;
    background: #171511a8;
    z-index: 499;
  }
  .modal {
    position: fixed;
    z-index: 500;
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
    color: var(--ink);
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
    margin-bottom: 14px;
  }
  .field input {
    border: 1px solid var(--line);
    border-radius: 8px;
    padding: 9px 11px;
    font: 13px Arial, sans-serif;
    color: var(--ink);
    background: #fff;
  }
  .hint {
    display: block;
    color: var(--muted);
    margin: -8px 0 14px;
  }
  .error {
    color: #9a3e3e;
    font-size: 13px;
  }
  .success {
    color: #2f6b3f;
    background: #ecf5ee;
    border: 1px solid #c9e3cd;
    border-radius: 10px;
    padding: 12px 14px;
    font-size: 13px;
    margin-bottom: 14px;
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

  @media (max-width: 560px) {
    .modal {
      top: auto;
      left: 0;
      right: 0;
      bottom: 0;
      transform: none;
      width: 100%;
      max-height: 90vh;
      border-radius: 18px 18px 0 0;
    }
  }
</style>
