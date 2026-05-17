import type { Config } from "tailwindcss";

export default {
  content: ["./index.html", "./src/**/*.{ts,tsx}"],
  theme: {
    extend: {
      colors: {
        ink: "#17212b",
        "soft-gray": "#eef2f5",
        success: "#1f8a5b",
        warning: "#ba6b13",
        danger: "#bd2d2d"
      }
    }
  },
  plugins: []
} satisfies Config;
