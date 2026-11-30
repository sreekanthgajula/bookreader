# Book Reader (YouTube Ambient Video Line-by-Line Reader)

An immersive ambient reading web application that plays calming background YouTube videos while displaying books and documents line-by-line with smart pacing, transparent aesthetics, and progress tracking.

## Features

- **Ambient Video Background:** Full-bleed YouTube video backdrop with audio controls (mute/unmute).
- **Line-by-Line Reading:** Tap screen, press `Space`, or use `Arrow` keys (`←` / `→`) to advance thoughts one sentence at a time.
- **Smart Auto-Pacer:** Dynamically calculates reading delays based on word count, punctuation, and reading speed preferences (Relaxed, Normal, Fast).
- **Format Support:** Supports uploading both `.txt` and `.pdf` files client-side via PDF.js.
- **Progress Tracking & Go to Line:**
  - Auto-saves reading position to `localStorage` per book.
  - Automatically restores book and line number across browser sessions.
  - Quick jump to any line number directly via input or clicking the progress indicator.
  - Manual bookmarking with on-screen confirmation toast.
- **Dynamic Responsive Layout:** Transparent line card with responsive auto-fitting Comic Sans font in light neon pink with drop shadows for maximum legibility.
- **One-Click Server Scripts:** Includes `start_server.bat` and `stop_server.bat` for Windows.

## Quick Start

1. Double-click **`start_server.bat`** to start the local server and automatically launch the reader in your default browser at `http://localhost:8080`.
2. To stop the server, double-click **`stop_server.bat`**.
