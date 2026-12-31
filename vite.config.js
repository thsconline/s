import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";

export default defineConfig({
    plugins: [react()],

    build: {
        outDir: "dist",
        emptyOutDir: true,

        rollupOptions: {
            input: {
                web: "app_web.jsx",
                router: "app_router.jsx"
            },

            output: {
                entryFileNames: "[name].js",
                chunkFileNames: "assets/[name]-[hash].js",
                assetFileNames: "assets/[name]-[hash][extname]"
            }
        }
    }
});