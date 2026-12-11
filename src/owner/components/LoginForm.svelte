<script>
  let { onLogin } = $props();

  let password = $state("");
  let error = $state("");
  let submitting = $state(false);

  async function submit(event) {
    event.preventDefault();
    submitting = true;
    error = "";
    try {
      await onLogin(password);
      password = "";
    } catch (err) {
      error = err.message;
    } finally {
      submitting = false;
    }
  }
</script>

<div class="login-wrap">
  <div class="brand">SHAYE COUTURE<small>PRIVATE OWNER WORKSPACE</small></div>
  <h1>Welcome back.</h1>
  <p class="sub">Sign in to view booking and fitting requests.</p>
  <form onsubmit={submit}>
    <label for="password">Owner password</label>
    <input
      id="password"
      class="field"
      type="password"
      autocomplete="current-password"
      required
      placeholder="Enter your owner password"
      bind:value={password}
    />
    <button class="btn" style="width:100%" disabled={submitting}>Sign in</button>
  </form>
  <p class="error">{error}</p>
  <a class="home-link" href="/">← Back to homepage</a>
</div>

<style>
  .login-wrap {
    max-width: 440px;
    margin: 8vh auto;
    background: white;
    border: 1px solid var(--line);
    border-radius: 16px;
    padding: 30px;
  }
  .brand {
    font: 24px Georgia, serif;
    letter-spacing: 0.08em;
  }
  .brand small {
    display: block;
    font: 10px Arial, sans-serif;
    color: var(--muted);
    letter-spacing: 0.16em;
    margin-top: 5px;
  }
  h1 {
    font: 30px Georgia, serif;
    font-weight: 400;
    margin: 30px 0 5px;
  }
  .sub {
    color: var(--muted);
    margin: 0 0 25px;
  }
  .field {
    border: 1px solid var(--line);
    background: #fff;
    border-radius: 8px;
    padding: 9px 11px;
    color: var(--ink);
    min-width: 130px;
  }
  input {
    width: 100%;
    margin: 12px 0;
  }
  .btn {
    border: 0;
    background: var(--ink);
    color: white;
    padding: 10px 15px;
    border-radius: 8px;
    cursor: pointer;
  }
  .btn:disabled {
    opacity: 0.5;
    cursor: wait;
  }
  .error {
    color: #9a3e3e;
    min-height: 20px;
  }
  .home-link {
    display: inline-block;
    color: var(--muted);
    font-size: 12px;
    text-decoration: underline;
  }
</style>
