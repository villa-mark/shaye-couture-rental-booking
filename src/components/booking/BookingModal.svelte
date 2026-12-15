<script>
  import { bookingUi, closeBooking, openTerms, openBookingSuccess } from "../../lib/stores/booking.svelte.js";
  import { catalog } from "../../lib/stores/catalog.svelte.js";
  import { api, filePayload } from "../../lib/api.js";
  import { iso, isoPlusDays, todayStart } from "../../lib/date.js";
  import BookingCalendar from "./BookingCalendar.svelte";

  const BOOKING_SUBMISSIONS_ENABLED = true;
  const MIN_TURNAROUND_HOURS = 5;

  let name = $state("");
  let phone = $state("");
  let validIdInput = $state(null);
  let proofInput = $state(null);

  let selectedDressId = $state("");
  let eventDate = $state("");
  let pickupTime = $state("");
  let returnTime = $state("");
  let availabilityBookings = $state([]);
  let duration = $state(2);
  let fulfillment = $state("Pickup");
  let address = $state("");
  let deliverySlot = $state("");
  let fitChoice = $state("No fitting");
  let fitDate = $state("");
  let fitTime = $state("");
  let fitDresses = $state("");
  let notes = $state("");
  let termsAccepted = $state(false);

  let submitting = $state(false);
  let success = $state(false);
  let successMessage = $state("");

  const minDate = iso(todayStart());

  let isFitting = $derived(bookingUi.flow === "fitting");
  let showFittingFields = $derived(isFitting || fitChoice === "Request fitting");
  let selectedDress = $derived(catalog.dresses.find((d) => d.id === selectedDressId));

  $effect(() => {
    if (!bookingUi.modalOpen) return;
    name = "";
    phone = "";
    notes = "";
    termsAccepted = false;
    success = false;
    successMessage = "";
    submitting = false;
    duration = 2;
    fulfillment = "Pickup";
    address = "";
    deliverySlot = "";
    fitChoice = "No fitting";
    fitDate = "";
    fitTime = "";
    fitDresses = "";
    eventDate = "";
    pickupTime = "";
    returnTime = "";
    if (validIdInput) validIdInput.value = "";
    if (proofInput) proofInput.value = "";

    if (bookingUi.flow === "rental") {
      selectedDressId = bookingUi.selectedDressId || catalog.dresses[0]?.id || "";
    }
  });

  // Independent source of truth for the time-gap check — fetched directly
  // here rather than relying on a value passed up from BookingCalendar, so
  // the pickup-time restriction can never be stale or out of sync with what
  // the calendar itself is showing.
  $effect(() => {
    if (!bookingUi.modalOpen) return;
    api("/api/availability")
      .then((d) => {
        availabilityBookings = d.bookings || [];
      })
      .catch(() => {});
  });

  // There can be more than one non-declined booking of the same dress
  // returning on the selected day (e.g. overlapping test/legacy data), so
  // pick the strictest one — the one with the latest return time governs
  // the real cutoff, same as the backend's findDressConflict, which checks
  // every conflicting row rather than just the first match. A conflict with
  // no recorded return time at all is treated as the strictest possible
  // (fully blocks that day), since no safe gap can be verified for it.
  let returnConflict = $derived.by(() => {
    if (isFitting || !eventDate || !selectedDress) return null;
    const conflicts = availabilityBookings.filter(
      (x) =>
        x.type !== "Fitting" &&
        x.status !== "Declined" &&
        x.dress === selectedDress.name &&
        x.returnDate === eventDate,
    );
    return conflicts.reduce((strictest, x) => {
      if (!strictest) return x;
      if (!strictest.returnTime) return strictest;
      if (!x.returnTime) return x;
      return x.returnTime > strictest.returnTime ? x : strictest;
    }, null);
  });

  function close() {
    closeBooking();
  }

  function handlePhoneInput(event) {
    phone = event.target.value.replace(/\D/g, "").slice(0, 11);
  }

  function addHoursToTime(time, hours) {
    const m = /^(\d{1,2}):(\d{2})/.exec(time || "");
    if (!m) return null;
    const total = Number(m[1]) * 60 + Number(m[2]) + hours * 60;
    if (total >= 24 * 60) return null; // would roll past midnight
    const hh = String(Math.floor(total / 60)).padStart(2, "0");
    const mm = String(total % 60).padStart(2, "0");
    return `${hh}:${mm}`;
  }

  let minPickupTime = $derived(
    returnConflict?.returnTime ? addHoursToTime(returnConflict.returnTime, MIN_TURNAROUND_HOURS) : null,
  );
  let returnDateLabel = $derived(eventDate ? isoPlusDays(eventDate, duration - 1) : "");

  function formatTimeLabel(value) {
    const [h, m] = value.split(":").map(Number);
    const period = h < 12 ? "AM" : "PM";
    const displayHour = h % 12 === 0 ? 12 : h % 12;
    return `${displayHour}:${String(m).padStart(2, "0")} ${period}`;
  }

  const ALL_TIME_SLOTS = Array.from({ length: 48 }, (_, i) => {
    const h = Math.floor(i / 2);
    const m = i % 2 === 0 ? "00" : "30";
    const value = `${String(h).padStart(2, "0")}:${m}`;
    return { value, label: formatTimeLabel(value) };
  });

  // Every slot is always shown (so the customer can see what's blocked and
  // why), but any time that doesn't satisfy the 5-hour turnaround is marked
  // disabled on the <option> itself — a real, reliably-enforced browser
  // constraint, unlike <input type="time" min>. The customer is stopped the
  // moment they try to pick an invalid time, not after clicking submit.
  function isPickupTimeDisabled(value) {
    if (!returnConflict) return false;
    if (!minPickupTime) return true; // no valid same-day slot exists at all
    return value < minPickupTime;
  }

  $effect(() => {
    if (pickupTime && isPickupTimeDisabled(pickupTime)) {
      pickupTime = "";
    }
  });

  async function handleSubmit(event) {
    event.preventDefault();
    const flow = bookingUi.flow;

    if (!BOOKING_SUBMISSIONS_ENABLED) {
      success = true;
      successMessage =
        "Booking submissions are not available right now. Please message us directly on Facebook and we'll help you with availability and booking.";
      return;
    }

    if (!/^\d{7,11}$/.test(phone)) {
      alert("Please enter a valid mobile number using numbers only (7-11 digits).");
      return;
    }
    if (flow !== "fitting" && !validIdInput?.files?.length) {
      alert("Please upload a valid ID before submitting your dress reservation.");
      return;
    }
    if (!termsAccepted) {
      alert("Please read and agree to the terms and conditions.");
      return;
    }
    if (flow === "rental" && !eventDate) {
      alert("Please choose an available rental start date. Grey dates are unavailable.");
      return;
    }
    if (flow === "rental" && !pickupTime) {
      alert("Please choose a pickup time.");
      return;
    }
    if (flow === "rental" && !returnTime) {
      alert("Please choose a return time.");
      return;
    }
    if (flow === "rental" && returnConflict) {
      if (!minPickupTime) {
        alert(
          "This dress is returned too late in the day on your selected date for a same-day rebooking. Please choose a different date.",
        );
        return;
      }
      if (pickupTime < minPickupTime) {
        alert(
          `This dress is being returned on your selected date. Please choose a pickup time of ${minPickupTime} or later (at least ${MIN_TURNAROUND_HOURS} hours after the return).`,
        );
        return;
      }
    }

    submitting = true;
    try {
      const pickupDate = flow === "fitting" ? "" : eventDate;
      const dressLabel = selectedDress?.name || "";

      const body = {
        type: flow === "fitting" ? "Fitting" : "Rental",
        name: name.trim(),
        phone: phone.trim(),
        address:
          flow === "fitting"
            ? "Fitting appointment — address to be confirmed"
            : fulfillment === "Delivery"
              ? address.trim()
              : "Customer pickup",
        dress: flow === "fitting" ? fitDresses.trim() || "To be confirmed" : dressLabel,
        pickupDate,
        pickupTime: flow === "fitting" ? "" : pickupTime,
        returnTime: flow === "fitting" ? "" : returnTime,
        duration,
        eventDate: flow === "fitting" ? "" : duration === 3 ? isoPlusDays(pickupDate, 1) : pickupDate,
        returnDate: flow === "fitting" ? "" : isoPlusDays(pickupDate, duration - 1),
        fulfillment: flow === "fitting" ? "Fitting" : fulfillment,
        deliveryTime: flow === "fitting" ? "" : fulfillment === "Delivery" ? deliverySlot : "Customer pickup",
        fittingRequested: flow === "rental" && fitChoice === "Request fitting",
        fittingDate: flow === "fitting" ? fitDate : fitChoice === "Request fitting" ? fitDate : "",
        fittingTime: flow === "fitting" ? fitTime : fitChoice === "Request fitting" ? fitTime : "",
        fittingDresses: flow === "fitting" ? fitDresses : dressLabel,
        notes: notes.trim(),
      };
      if (flow !== "fitting") body.validId = await filePayload(validIdInput);
      body.paymentProof = await filePayload(proofInput);

      await api("/api/bookings", { method: "POST", body: JSON.stringify(body) });

      const confirmMessage = `Thank you, ${body.name}! Your ${
        flow === "fitting" ? "fitting request" : "rental request"
      } has been sent to Shaye Couture. Status: ${
        flow === "fitting" ? "Awaiting fitting confirmation" : "Pending owner review"
      }. Your request is not confirmed until Shaye Couture contacts you. Please wait for confirmation before making arrangements.`;
      closeBooking();
      openBookingSuccess(confirmMessage);
    } catch (err) {
      alert(err.message || "Something went wrong. Please try again.");
    } finally {
      submitting = false;
    }
  }
</script>

<div class="sc-modal" class:open={bookingUi.modalOpen} aria-hidden={!bookingUi.modalOpen}>
  <div class="sc-modal-card">
    <button class="sc-close" onclick={close} aria-label="Close">×</button>
    <div class="eyebrow">SHAYE COUTURE · BOOKING REQUEST</div>
    <h2>{isFitting ? "Book a fitting" : "Book your dress"}</h2>
    <p class="sc-muted">
      {isFitting
        ? "Please submit a fitting appointment before visiting, including walk-ins, so we can prepare your dresses. Your appointment is confirmed only after we approve it."
        : "Send your rental request and we will confirm availability."}
    </p>

    {#if !BOOKING_SUBMISSIONS_ENABLED}
      <div class="sc-unavailable">
        Booking submissions are not available right now. Please message us directly on Facebook and
        we'll help you with availability and booking.
      </div>
    {/if}

    {#if !success}
      <form onsubmit={handleSubmit}>
        {#if !isFitting}
          <div class="sc-field">
            <label for="scDress">Selected dress</label>
            <select id="scDress" bind:value={selectedDressId} required>
              {#each catalog.dresses as d (d.id)}
                <option value={d.id}>{d.name} · {d.size} · ₱{d.price2}/₱{d.price3}</option>
              {/each}
            </select>
          </div>
        {/if}

        <div class="sc-two">
          <div class="sc-field">
            <label for="scName">Full name</label>
            <input id="scName" bind:value={name} required placeholder="Your full name" />
          </div>
          <div class="sc-field">
            <label for="scPhone">Mobile number</label>
            <input
              id="scPhone"
              type="tel"
              inputmode="numeric"
              pattern="[0-9]*"
              value={phone}
              oninput={handlePhoneInput}
              required
              minlength="7"
              maxlength="11"
              placeholder="09XXXXXXXXX"
            />
            <small class="sc-muted">Numbers only, no spaces or dashes.</small>
          </div>
        </div>

        {#if !isFitting}
          <div class="sc-field">
            <label for="scValidId">Upload a valid ID <span class="required">(Required)</span></label>
            <input type="file" id="scValidId" bind:this={validIdInput} accept="image/*,.pdf" required />
            <small class="sc-muted">
              Upload a clear photo or PDF of one valid government-issued ID or student ID. The name
              should match the renter details. Your ID is used for renter verification.
            </small>
          </div>

          <label class="sc-field-label" for="scPickup">Choose your rental start / pickup date</label>
          <BookingCalendar bind:value={eventDate} {duration} dressName={selectedDress?.name || ""} />

          <div class="sc-two">
            <div class="sc-field">
              <label for="scDuration">Rental duration</label>
              <select id="scDuration" bind:value={duration}>
                <option value={2}>2 days</option>
                <option value={3}>3 days</option>
              </select>
            </div>
            <div class="sc-field">
              <label for="scFulfillment">How would you like to receive the dress?</label>
              <select id="scFulfillment" bind:value={fulfillment}>
                <option value="Pickup">Pickup</option>
                <option value="Delivery">Delivery</option>
              </select>
            </div>
          </div>

          <div class="sc-two">
            <div class="sc-field">
              <label for="scPickupTime">Pickup time</label>
              <select id="scPickupTime" bind:value={pickupTime} required>
                <option value="" disabled>Choose a pickup time</option>
                {#each ALL_TIME_SLOTS as t (t.value)}
                  <option value={t.value} disabled={isPickupTimeDisabled(t.value)}>
                    {t.label}{isPickupTimeDisabled(t.value) ? " — unavailable" : ""}
                  </option>
                {/each}
              </select>
              {#if returnConflict}
                <small class="sc-muted">
                  {minPickupTime
                    ? `Only ${formatTimeLabel(minPickupTime)} or later is available (dress returns that day).`
                    : "This dress returns too late that day for same-day pickup. Please pick another date."}
                </small>
              {/if}
            </div>
            <div class="sc-field">
              <label for="scReturnTime">Return time</label>
              <select id="scReturnTime" bind:value={returnTime} required>
                <option value="" disabled>Choose a return time</option>
                {#each ALL_TIME_SLOTS as t (t.value)}
                  <option value={t.value}>{t.label}</option>
                {/each}
              </select>
              <small class="sc-muted">
                What time will you return the dress on {returnDateLabel || "your return date"}?
              </small>
            </div>
          </div>

          {#if fulfillment === "Delivery"}
            <div class="sc-field">
              <label for="scAddress">Delivery address</label>
              <textarea
                id="scAddress"
                bind:value={address}
                rows="2"
                placeholder="Complete address, landmark, barangay"
              ></textarea>
              <label for="scDeliverySlot" class="sc-field-label">Preferred delivery time</label>
              <select id="scDeliverySlot" bind:value={deliverySlot} required>
                <option value="">Choose a delivery time</option>
                <option value="7:00–8:00 AM">7:00–8:00 AM</option>
                <option value="1:00–2:00 PM">1:00–2:00 PM</option>
                <option value="4:00–5:00 PM">4:00–5:00 PM</option>
              </select>
              <small class="sc-muted">
                Delivery time is subject to confirmation. Please select one preferred time slot.
              </small>
            </div>
          {/if}

          <div class="sc-field">
            <label for="scFitChoice">Would you like to book a fitting?</label>
            <select id="scFitChoice" bind:value={fitChoice}>
              <option value="No fitting">No, skip fitting</option>
              <option value="Request fitting">Yes, request a fitting</option>
            </select>
            <small class="sc-muted">
              Please schedule your fitting before visiting, including walk-ins, so we can prepare your
              selected dresses.
            </small>
          </div>
        {/if}

        {#if showFittingFields}
          <div class="sc-payment-note">
            <strong>Fitting appointment</strong><br />
            <span>
              Please book your fitting appointment before visiting, including walk-ins, so our team can
              prepare your selected dresses. Your preferred date and time are subject to confirmation by
              Shaye Couture.
            </span>
          </div>
          <div class="sc-two">
            <div class="sc-field">
              <label for="scFitDate">Preferred fitting date</label>
              <input type="date" id="scFitDate" bind:value={fitDate} min={minDate} required={showFittingFields} />
            </div>
            <div class="sc-field">
              <label for="scFitTime">Preferred time</label>
              <input type="time" id="scFitTime" bind:value={fitTime} required={showFittingFields} />
            </div>
          </div>
          <div class="sc-field">
            <label for="scFitDresses">Dresses you'd like to try</label>
            <input id="scFitDresses" bind:value={fitDresses} placeholder="Dress names or styles" />
          </div>
        {/if}

        <div class="sc-field">
          <label for="scNotes">Notes (optional)</label>
          <textarea id="scNotes" bind:value={notes} rows="2" placeholder="Anything we should know?"></textarea>
        </div>

        {#if !isFitting}
          <div class="sc-payment-note">
            <strong>Reservation deposit: ₱200</strong><br />
            <span>
              Payment instructions will be provided by Shaye Couture. Submit proof of the ₱200
              reservation deposit. Your booking is not confirmed until your details, availability, and
              payment are verified.
            </span>
          </div>
          <div class="sc-field">
            <label for="scProof">Payment proof (sample upload)</label>
            <input type="file" id="scProof" bind:this={proofInput} accept="image/*" />
          </div>
        {/if}

        <div class="sc-terms-link">
          <button type="button" onclick={openTerms}>Read Terms &amp; Conditions</button>
          <small>Please open and review the terms before submitting.</small>
        </div>
        <label class="sc-check">
          <input type="checkbox" bind:checked={termsAccepted} required />
          I have read and agree to the {isFitting ? "fitting" : "rental"} terms and conditions.
        </label>

        <button class="sc-submit" type="submit" disabled={submitting}>
          {submitting ? "Sending request…" : "Submit booking request"}
        </button>
        <p class="sc-footnote">
          Your ID and payment proof are sent securely to Shaye Couture for booking verification. Each
          upload must be 10 MB or smaller.
        </p>
      </form>
    {:else}
      <div class="sc-success">{successMessage}</div>
    {/if}
  </div>
</div>

<style>
  .eyebrow {
    font-size: 10px;
    letter-spacing: 0.2em;
    text-transform: uppercase;
    color: var(--muted);
  }
  .sc-modal {
    display: none;
    position: fixed;
    inset: 0;
    background: #171511a8;
    z-index: 10001;
    padding: 20px;
    overflow: auto;
    align-items: flex-start;
    justify-content: center;
  }
  .sc-modal.open {
    display: flex;
  }
  .sc-modal-card {
    background: #fffefa;
    width: min(680px, 100%);
    margin: 24px auto;
    padding: 30px;
    position: relative;
    color: #25231f;
  }
  .sc-modal-card h2 {
    font: 36px Georgia, serif;
    font-weight: 400;
    margin: 10px 0;
  }
  .sc-close {
    position: absolute;
    right: 18px;
    top: 12px;
    border: 0;
    background: none;
    font-size: 30px;
    cursor: pointer;
    color: #514b43;
  }
  .sc-muted {
    color: #77736c;
    font-size: 13px;
    line-height: 1.6;
  }
  .sc-field {
    display: flex;
    flex-direction: column;
    gap: 7px;
    margin: 14px 0;
  }
  .sc-field-label {
    display: block;
    margin-top: 12px;
    font-size: 10px;
    text-transform: uppercase;
    letter-spacing: 0.12em;
    color: #77736c;
  }
  .sc-field label {
    font-size: 10px;
    text-transform: uppercase;
    letter-spacing: 0.12em;
    color: #77736c;
  }
  .required {
    color: #9a4b4b;
  }
  .sc-field input,
  .sc-field select,
  .sc-field textarea,
  form select,
  form input,
  form textarea {
    width: 100%;
    border: 1px solid #ddd6cb;
    background: #fff;
    padding: 12px;
    font: 13px Arial;
    color: #25231f;
    border-radius: 0;
  }
  .sc-two {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 12px;
  }
  .sc-payment-note {
    background: #f5f1eb;
    padding: 14px;
    font-size: 13px;
    line-height: 1.6;
    margin: 15px 0;
  }
  .sc-payment-note span {
    color: #77736c;
  }
  .sc-terms-link {
    margin: 18px 0 6px;
    display: flex;
    flex-direction: column;
    gap: 5px;
  }
  .sc-terms-link button {
    border: 0;
    background: none;
    text-decoration: underline;
    text-align: left;
    padding: 0;
    color: #514b43;
    cursor: pointer;
    font: inherit;
    font-size: 13px;
  }
  .sc-terms-link small {
    color: #77736c;
    font-size: 11px;
  }
  .sc-check {
    display: flex;
    gap: 9px;
    align-items: flex-start;
    font-size: 12px;
    line-height: 1.5;
    margin: 18px 0;
  }
  .sc-submit {
    width: 100%;
    padding: 15px;
    background: #28251f;
    color: white;
    border: 0;
    text-transform: uppercase;
    letter-spacing: 0.13em;
    font-size: 11px;
    cursor: pointer;
  }
  .sc-submit:disabled {
    opacity: 0.6;
    cursor: wait;
  }
  .sc-footnote {
    font-size: 10px;
    color: #888278;
    line-height: 1.5;
  }
  .sc-success {
    padding: 18px;
    background: #f2eee7;
    margin-top: 20px;
    line-height: 1.7;
  }
  .sc-unavailable {
    background: #fff3e0;
    border: 1px solid #f0d8ad;
    color: #8a5a1f;
    padding: 14px 16px;
    font-size: 13px;
    line-height: 1.6;
    margin-top: 16px;
  }

  @media (max-width: 650px) {
    .sc-modal-card {
      padding: 25px 18px;
    }
    .sc-two {
      grid-template-columns: 1fr;
    }
  }
</style>
