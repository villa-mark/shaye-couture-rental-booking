<script>
  import { rentingSteps } from "../data/terms.js";
</script>

<div class="guide" id="renting">
  <div class="guidein">
    <div class="eyebrow">The details</div>
    <h2>How to rent</h2>
    <div class="steps">
      {#each rentingSteps as step (step.title)}
        <article>
          <b>{step.title}</b>
          <p>{step.body}</p>
        </article>
      {/each}
    </div>
  </div>
</div>

<style>
  .guide {
    background: var(--paper);
    max-width: none;
    scroll-margin-top: var(--nav-height);
  }
  .guidein {
    max-width: 1100px;
    margin: auto;
    padding: 52px 22px;
  }
  .eyebrow {
    font-size: 10px;
    letter-spacing: 0.2em;
    text-transform: uppercase;
    color: var(--muted);
  }
  h2 {
    font: 38px var(--serif);
    font-weight: 400;
    margin: 9px 0;
  }
  .steps {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 25px;
    margin-top: 25px;
  }
  .steps article {
    border-top: 1px solid var(--line);
    padding-top: 15px;
  }
  .steps b {
    font: 21px var(--serif);
  }
  .steps p {
    font-size: 12px;
    color: var(--muted);
    line-height: 1.8;
  }

  @media (max-width: 700px) {
    .steps {
      grid-template-columns: 1fr;
    }
  }
</style>
