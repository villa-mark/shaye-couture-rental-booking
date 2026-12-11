export const bookingUi = $state({
  modalOpen: false,
  flow: "rental", // "rental" | "fitting"
  selectedDressId: "",
  termsOpen: false,
  ownerPreviewOpen: false,
});

export const bookingSuccessUi = $state({
  open: false,
  message: "",
});

export function openBookingSuccess(message) {
  bookingSuccessUi.message = message;
  bookingSuccessUi.open = true;
}

export function closeBookingSuccess() {
  bookingSuccessUi.open = false;
}

export function openBooking(dressId = "") {
  bookingUi.flow = "rental";
  bookingUi.selectedDressId = dressId;
  bookingUi.modalOpen = true;
}

export function openFitting() {
  bookingUi.flow = "fitting";
  bookingUi.selectedDressId = "";
  bookingUi.modalOpen = true;
}

export function closeBooking() {
  bookingUi.modalOpen = false;
}

export function openTerms() {
  bookingUi.termsOpen = true;
}

export function closeTerms() {
  bookingUi.termsOpen = false;
}

export function openOwnerPreview() {
  bookingUi.ownerPreviewOpen = true;
}

export function closeOwnerPreview() {
  bookingUi.ownerPreviewOpen = false;
}
