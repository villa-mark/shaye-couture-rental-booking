import { defineConfig } from "vite";
import { svelte } from "@sveltejs/vite-plugin-svelte";
import { resolve } from "path";

export default defineConfig({
  plugins: [svelte()],
  build: {
    outDir: "dist",
    rollupOptions: {
      input: {
        main: resolve(__dirname, "index.html"),
        owner: resolve(__dirname, "owner/index.html"),
      },
    },
  },
  server: {
    proxy: {
      // Run `npx wrangler pages dev -- npm run dev` (or `wrangler pages dev dist`
      // after a build) to exercise functions/api/[[path]].js — including the D1
      // and R2 bindings — locally alongside this Vite dev server.
      "/api": "http://127.0.0.1:8788",
    },
  },
});
