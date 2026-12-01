import { defineConfig } from "@lovable.dev/vite-tanstack-config";

const base = process.env.PAGES_BASE_PATH ?? "";

export default defineConfig({
  nitro: false,
  vite: { base: `${base}/` },
  tanstackStart: {
    server: { entry: "server" },
    router: { basepath: base },
    prerender: { enabled: true, crawlLinks: true, failOnError: true },
  },
});
