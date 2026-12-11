<script>
  import TopBar from "./components/TopBar.svelte";
  import Nav from "./components/Nav.svelte";
  import Hero from "./components/Hero.svelte";
  import CollectionSection from "./components/CollectionSection.svelte";
  import RentingGuide from "./components/RentingGuide.svelte";
  import ContactSection from "./components/ContactSection.svelte";
  import Footer from "./components/Footer.svelte";
  import BookingModal from "./components/booking/BookingModal.svelte";
  import BookingSuccessModal from "./components/booking/BookingSuccessModal.svelte";
  import TermsModal from "./components/booking/TermsModal.svelte";
  import OwnerPreviewModal from "./components/booking/OwnerPreviewModal.svelte";
  import AiChatWidget from "./components/AiChatWidget.svelte";
</script>

<TopBar />
<Nav />
<Hero />
<CollectionSection />
<RentingGuide />
<ContactSection />
<Footer />

<BookingModal />
<BookingSuccessModal />
<TermsModal />
<OwnerPreviewModal />
<AiChatWidget />
