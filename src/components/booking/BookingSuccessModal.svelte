<script>
  import { bookingSuccessUi, closeBookingSuccess } from "../../lib/stores/booking.svelte.js";
</script>

<div class="bs-modal" class:open={bookingSuccessUi.open} aria-hidden={!bookingSuccessUi.open}>
  <div class="bs-card" role="dialog" aria-modal="true" aria-label="Booking successful">
    <button class="bs-close" onclick={closeBookingSuccess} aria-label="Close">×</button>
    <div class="bs-icon">✓</div>
    <h2>Successfully booked!</h2>
    <p class="bs-text">{bookingSuccessUi.message}</p>
    <p class="bs-wait">
      Please wait for Shaye Couture to review and confirm your request. If you'd like to follow up
      or ask something in the meantime, feel free to reach out directly:
    </p>
    <div class="bs-actions">
      <a class="bs-btn" href="mailto:shamaye.2005@gmail.com">Email us</a>
      <a class="bs-btn secondary" href="https://m.me/61593914266095" target="_blank" rel="noopener">
        Message us on Messenger
      </a>
    </div>
    <button class="bs-done" type="button" onclick={closeBookingSuccess}>Done</button>
  </div>
</div>

<style>
  .bs-modal {
    display: none;
    position: fixed;
    inset: 0;
    background: #171511a8;
    z-index: 10002;
    padding: 20px;
    overflow: auto;
    align-items: center;
    justify-content: center;
  }
  .bs-modal.open {
    display: flex;
  }
  .bs-card {
    background: #fffefa;
    width: min(440px, 100%);
    padding: 34px 28px 28px;
    position: relative;
    color: #25231f;
    text-align: center;
    border-radius: 4px;
  }
  .bs-close {
    position: absolute;
    right: 14px;
    top: 10px;
    border: 0;
    background: none;
    font-size: 26px;
    cursor: pointer;
    color: #514b43;
  }
  .bs-icon {
    width: 60px;
    height: 60px;
    line-height: 60px;
    margin: 0 auto 16px;
    border-radius: 50%;
    background: #2f6b3f;
    color: #fff;
    font-size: 30px;
  }
  h2 {
    font: 28px Georgia, serif;
    font-weight: 400;
    margin: 0 0 14px;
  }
  .bs-text {
    font-size: 13px;
    line-height: 1.7;
    margin: 0 0 14px;
  }
  .bs-wait {
    font-size: 12px;
    line-height: 1.7;
    color: #77736c;
    margin: 0 0 20px;
  }
  .bs-actions {
    display: flex;
    flex-direction: column;
    gap: 10px;
    margin-bottom: 18px;
  }
  .bs-btn {
    display: block;
    padding: 13px;
    background: #28251f;
    color: #fff;
    text-transform: uppercase;
    letter-spacing: 0.1em;
    font-size: 11px;
    text-decoration: none;
  }
  .bs-btn.secondary {
    background: #fff;
    color: #28251f;
    border: 1px solid #28251f;
  }
  .bs-done {
    border: 0;
    background: none;
    text-decoration: underline;
    color: #77736c;
    font-size: 12px;
    cursor: pointer;
    padding: 0;
  }

  @media (max-width: 480px) {
    .bs-card {
      padding: 28px 20px 22px;
    }
  }
</style>
