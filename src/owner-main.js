import "./app.css";
import { mount } from "svelte";
import OwnerApp from "./owner/OwnerApp.svelte";

const app = mount(OwnerApp, {
  target: document.getElementById("app"),
});

export default app;
