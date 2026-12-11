<script>
  import { api } from "../../lib/api.js";

  const SUGGESTIONS = [
    "Which dresses are most frequently booked?",
    "Summarize this month's bookings.",
    "How many bookings are pending vs confirmed?",
    "How does this month compare to last month?",
  ];

  let messages = $state([
    {
      role: "assistant",
      content: "Ask me about your bookings — e.g. most-booked dresses, monthly summaries, or status breakdowns.",
    },
  ]);
  let question = $state("");
  let asking = $state(false);

  async function ask(q) {
    const text = (q ?? question).trim();
    if (!text || asking) return;
    messages = [...messages, { role: "user", content: text }];
    question = "";
    asking = true;
    try {
      const data = await api("/api/admin-business-ai", { method: "POST", body: JSON.stringify({ question: text }) });
      messages = [...messages, { role: "assistant", content: data.reply }];
    } catch (err) {
      messages = [...messages, { role: "assistant", content: err.message || "Something went wrong." }];
    } finally {
      asking = false;
    }
  }

  function submit(event) {
    event.preventDefault();
    ask();
  }
</script>

<section class="panel">
  <div class="panel-head">
    <h2>AI business assistant</h2>
    <span class="pill">Answers from your booking data</span>
  </div>

  <div class="suggestions">
    {#each SUGGESTIONS as s (s)}
      <button class="chip" type="button" onclick={() => ask(s)} disabled={asking}>{s}</button>
    {/each}
  </div>

  <div class="messages">
    {#each messages as m, i (i)}
      <div class="msg" class:user={m.role === "user"}>{m.content}</div>
    {/each}
    {#if asking}<div class="msg">Thinking…</div>{/if}
  </div>

  <form class="input-row" onsubmit={submit}>
    <input
      class="field"
      placeholder="Ask a question about your bookings…"
      bind:value={question}
      disabled={asking}
    />
    <button class="btn" type="submit" disabled={asking || !question.trim()}>Ask</button>
  </form>
</section>

<style>
  .panel {
    background: white;
    border: 1px solid var(--line);
    border-radius: 14px;
    padding: 19px;
    margin-bottom: 18px;
  }
  .panel-head {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    margin-bottom: 14px;
    flex-wrap: wrap;
  }
  .panel h2 {
    font: 22px Georgia, serif;
    font-weight: 400;
    margin: 0;
  }
  .pill {
    border: 1px solid var(--line);
    border-radius: 30px;
    padding: 7px 11px;
    color: var(--muted);
    font-size: 11px;
  }
  .suggestions {
    display: flex;
    flex-wrap: wrap;
    gap: 8px;
    margin-bottom: 16px;
  }
  .chip {
    border: 1px solid var(--line);
    background: #f8f5f1;
    color: var(--ink);
    padding: 8px 12px;
    border-radius: 999px;
    font-size: 12px;
    cursor: pointer;
  }
  .chip:disabled {
    opacity: 0.5;
    cursor: wait;
  }
  .messages {
    display: flex;
    flex-direction: column;
    gap: 10px;
    margin-bottom: 14px;
    max-height: 420px;
    overflow-y: auto;
  }
  .msg {
    background: #f2eee7;
    padding: 10px 13px;
    border-radius: 10px;
    font-size: 13px;
    line-height: 1.6;
    max-width: 85%;
    align-self: flex-start;
    white-space: pre-wrap;
  }
  .msg.user {
    background: var(--ink);
    color: #fff;
    align-self: flex-end;
  }
  .input-row {
    display: flex;
    gap: 8px;
  }
  .field {
    flex: 1;
    border: 1px solid var(--line);
    background: #fff;
    border-radius: 8px;
    padding: 9px 11px;
    color: var(--ink);
  }
  .btn {
    border: 0;
    background: var(--ink);
    color: white;
    padding: 10px 16px;
    border-radius: 8px;
    cursor: pointer;
  }
  .btn:disabled {
    opacity: 0.5;
    cursor: wait;
  }

  @media (max-width: 560px) {
    .panel {
      padding: 14px;
    }
    .messages {
      max-height: 320px;
    }
  }
</style>
