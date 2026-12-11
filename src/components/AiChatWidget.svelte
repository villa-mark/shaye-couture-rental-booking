<script>
  import { api } from "../lib/api.js";
  import { openBooking } from "../lib/stores/booking.svelte.js";

  let open = $state(false);
  let mode = $state("chat"); // "chat" | "find"

  // --- Chat ---
  let messages = $state([
    { role: "assistant", content: "Hi! Ask me about dress availability, prices, or how booking works." },
  ]);
  let input = $state("");
  let sending = $state(false);

  async function sendMessage(event) {
    event.preventDefault();
    const text = input.trim();
    if (!text || sending) return;
    messages = [...messages, { role: "user", content: text }];
    input = "";
    sending = true;
    try {
      const history = messages.slice(0, -1).map((m) => ({ role: m.role, content: m.content }));
      const data = await api("/api/chat", { method: "POST", body: JSON.stringify({ message: text, history }) });
      messages = [...messages, { role: "assistant", content: data.reply }];
    } catch (err) {
      messages = [...messages, { role: "assistant", content: err.message || "Something went wrong. Please try again." }];
    } finally {
      sending = false;
    }
  }

  // --- Find my dress (recommendations) ---
  let occasion = $state("");
  let color = $state("");
  let style = $state("");
  let budget = $state("");
  let notes = $state("");
  let finding = $state(false);
  let findError = $state("");
  let recommendations = $state(null);

  async function findDresses(event) {
    event.preventDefault();
    finding = true;
    findError = "";
    recommendations = null;
    try {
      const data = await api("/api/recommend", {
        method: "POST",
        body: JSON.stringify({ occasion, color, style, budget, notes }),
      });
      recommendations = data.recommendations || [];
      if (!recommendations.length && data.note) findError = data.note;
    } catch (err) {
      findError = err.message || "Something went wrong. Please try again.";
    } finally {
      finding = false;
    }
  }

  function pickDress(id) {
    open = false;
    openBooking(id);
  }
</script>

<div class="ai-widget">
  {#if open}
    <div class="ai-panel">
      <div class="ai-head">
        <div class="ai-tabs">
          <button class="ai-tab" class:active={mode === "chat"} onclick={() => (mode = "chat")}>Ask a question</button>
          <button class="ai-tab" class:active={mode === "find"} onclick={() => (mode = "find")}>Find my dress</button>
        </div>
        <button class="ai-close" aria-label="Close" onclick={() => (open = false)}>×</button>
      </div>

      {#if mode === "chat"}
        <div class="ai-messages">
          {#each messages as m, i (i)}
            <div class="ai-msg" class:user={m.role === "user"}>{m.content}</div>
          {/each}
          {#if sending}<div class="ai-msg">…</div>{/if}
        </div>
        <form class="ai-input-row" onsubmit={sendMessage}>
          <input
            class="ai-input"
            placeholder="Ask about prices, availability, booking…"
            bind:value={input}
            disabled={sending}
          />
          <button class="ai-send" type="submit" disabled={sending || !input.trim()}>Send</button>
        </form>
      {:else}
        <form class="ai-find-form" onsubmit={findDresses}>
          <div class="ai-find-row">
            <input placeholder="Occasion (e.g. wedding)" bind:value={occasion} />
            <input placeholder="Preferred color" bind:value={color} />
          </div>
          <div class="ai-find-row">
            <input placeholder="Style (e.g. Cowgirl Outfit)" bind:value={style} />
            <input placeholder="Budget (₱)" inputmode="numeric" bind:value={budget} />
          </div>
          <textarea placeholder="Anything else? (optional)" rows="2" bind:value={notes}></textarea>
          <button class="ai-send wide" type="submit" disabled={finding}>
            {finding ? "Finding dresses…" : "Find my dress"}
          </button>
        </form>

        {#if findError}<p class="ai-find-error">{findError}</p>{/if}

        {#if recommendations?.length}
          <div class="ai-results">
            {#each recommendations as d (d.id)}
              <button class="ai-result" onclick={() => pickDress(d.id)}>
                <img src={d.image || d.image2 || ""} alt="" />
                <div class="ai-result-info">
                  <b>{d.name}</b>
                  <small>{d.category} · {d.style} · ₱{d.price2}/₱{d.price3}</small>
                  <small class="ai-reason">{d.reason}</small>
                </div>
              </button>
            {/each}
          </div>
        {/if}
      {/if}
    </div>
  {/if}

  <button class="ai-bubble" onclick={() => (open = !open)} aria-label="Open dress assistant">
    {open ? "×" : "💬"}
  </button>
</div>

<style>
  .ai-widget {
    position: fixed;
    right: 18px;
    bottom: 18px;
    z-index: 9000;
  }
  .ai-bubble {
    width: 56px;
    height: 56px;
    border-radius: 50%;
    border: 0;
    background: #28251f;
    color: #fff;
    font-size: 24px;
    cursor: pointer;
    box-shadow: 0 10px 24px rgba(0, 0, 0, 0.25);
  }
  .ai-panel {
    position: absolute;
    right: 0;
    bottom: 68px;
    width: min(360px, 90vw);
    max-height: min(560px, 75vh);
    background: #fffefa;
    color: #25231f;
    border-radius: 14px;
    box-shadow: 0 20px 50px rgba(0, 0, 0, 0.25);
    display: flex;
    flex-direction: column;
    overflow: hidden;
  }
  .ai-head {
    display: flex;
    align-items: center;
    justify-content: space-between;
    border-bottom: 1px solid #e8e3db;
    padding: 6px 6px 6px 10px;
  }
  .ai-tabs {
    display: flex;
    gap: 4px;
    overflow-x: auto;
  }
  .ai-tab {
    border: 0;
    background: none;
    padding: 10px 10px;
    font-size: 12px;
    color: #77736c;
    cursor: pointer;
    white-space: nowrap;
    border-bottom: 2px solid transparent;
  }
  .ai-tab.active {
    color: #25231f;
    font-weight: bold;
    border-bottom-color: #25231f;
  }
  .ai-close {
    border: 0;
    background: none;
    font-size: 22px;
    line-height: 1;
    cursor: pointer;
    color: #77736c;
    padding: 0 8px;
    flex-shrink: 0;
  }
  .ai-messages {
    flex: 1;
    overflow-y: auto;
    padding: 12px;
    display: flex;
    flex-direction: column;
    gap: 8px;
    min-height: 180px;
  }
  .ai-msg {
    background: #f2eee7;
    padding: 9px 12px;
    border-radius: 12px;
    font-size: 13px;
    line-height: 1.5;
    max-width: 85%;
    align-self: flex-start;
  }
  .ai-msg.user {
    background: #28251f;
    color: #fff;
    align-self: flex-end;
  }
  .ai-input-row {
    display: flex;
    gap: 6px;
    padding: 10px;
    border-top: 1px solid #e8e3db;
  }
  .ai-input {
    flex: 1;
    border: 1px solid #ddd6cb;
    border-radius: 8px;
    padding: 9px 11px;
    font: 13px Arial;
  }
  .ai-send {
    border: 0;
    background: #28251f;
    color: #fff;
    padding: 9px 14px;
    border-radius: 8px;
    cursor: pointer;
    font-size: 13px;
  }
  .ai-send:disabled {
    opacity: 0.5;
    cursor: wait;
  }
  .ai-send.wide {
    width: 100%;
  }
  .ai-find-form {
    padding: 12px;
    display: flex;
    flex-direction: column;
    gap: 8px;
  }
  .ai-find-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 8px;
  }
  .ai-find-form input,
  .ai-find-form textarea {
    border: 1px solid #ddd6cb;
    border-radius: 8px;
    padding: 9px 11px;
    font: 13px Arial;
    width: 100%;
  }
  .ai-find-error {
    padding: 0 12px 12px;
    font-size: 12px;
    color: #9a3e3e;
  }
  .ai-results {
    overflow-y: auto;
    padding: 0 12px 12px;
    display: flex;
    flex-direction: column;
    gap: 8px;
  }
  .ai-result {
    display: grid;
    grid-template-columns: 48px 1fr;
    gap: 10px;
    text-align: left;
    border: 1px solid #e8e3db;
    border-radius: 10px;
    padding: 8px;
    background: #fff;
    cursor: pointer;
  }
  .ai-result img {
    width: 48px;
    height: 60px;
    object-fit: cover;
    border-radius: 6px;
    background: #e9e5df;
  }
  .ai-result-info b {
    display: block;
    font-size: 13px;
  }
  .ai-result-info small {
    display: block;
    color: #77736c;
    font-size: 11px;
  }
  .ai-reason {
    color: #8a615f !important;
  }

  @media (max-width: 480px) {
    .ai-widget {
      right: 12px;
      bottom: 12px;
    }
    .ai-panel {
      width: calc(100vw - 24px);
    }
  }
</style>
