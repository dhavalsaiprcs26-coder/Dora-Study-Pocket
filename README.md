# Dora-Study Pocket 🚀

> **"Open Your Pocket. Unlock Your Potential!"**

An AI-powered, futuristic gadget-inspired full-stack student learning platform built for school and college exam preparation. Inspired by Doraemon's 4D pocket gadgets using 100% original SVG illustrations, responsive layouts, smooth transitions, persistent data storage, PDF parsing, and secure backend Google Gemini AI integration.

---

## ✨ Features & Modules

| Module | What It Does |
| --- | --- |
| **Home Dashboard** | Personalized welcome hero, streak, study hours, completed lessons, quiz average, upcoming exam countdowns, daily goals checklist, continue learning, recommended weak topics, and quick-access gadget cards. |
| **Anywhere Door (Learning Reels)** | Vertical 30–90s educational reel feed with subject filters, topic search, captions toggle, like, bookmark, mark complete, watched history, and custom video reel upload. |
| **Memory Bread (AI Flashcards)** | Interactive 3D flip flashcards, SM-2 spaced repetition scheduling (`Easy` / `Medium` / `Difficult`), due-today reminders, full CRUD, and AI generation from pasted notes or uploaded PDFs/TXT. |
| **Mini-Dora (Smart Quiz)** | Timed MCQ quiz engine with difficulty & subject filters, instant feedback, detailed explanations, leaderboard, quiz history, and AI-generated questions from uploaded notes/PDFs. |
| **Time Machine (PYQ Analyser)** | Upload previous year PDF/TXT question papers to extract individual questions, detect repeated concepts across years, visualize chapter weightage, marks distribution, and multi-year comparisons with Recharts, and export a text report. |
| **AI Exam Predictor** | Statistical **estimates** (clearly labeled as estimates, never guarantees) based on historical paper evidence, revision priority list, and printable balanced practice examination papers. |
| **Shizuka's Notes (AI Summariser)** | Upload PDF/TXT or paste notes to generate short summaries, detailed notes, important definitions, highlighted formulas, key points, exam-eve recaps, downloadable `.md` summaries, and 1-click conversion to Memory Bread flashcards. |
| **Take-Copter (AI Doubt Solver)** | Chat-based tutor accepting text, question images, and PDFs with step-by-step explanations, Simple Language (ELI5) toggle, follow-ups, and persistent chat history. |
| **Study Planner** | Manage subjects, chapters, exam dates, daily study targets, auto-generated weak-topic-aware revision timetables, daily checklist, and a built-in Pomodoro timer that logs study hours. |
| **Progress Centre** | Recharts dashboards for weekly study hours, quiz performance trends, subject-wise mastery, flashcards mastered, topics needing revision, and improvement tips. |
| **Profile & Settings** | Student profile editor (name, emoji/color or uploaded photo, course, semester, institution), Light/Dark mode, notification preferences, JSON backup export/import, sample data reset, and live AI/Database status. |

---

## 🛠️ Tech Stack

- **Frontend:** React 18, Vite, Tailwind CSS, React Router, Recharts, Lucide Icons
- **Backend:** Node.js, Express.js, Multer (file uploads), REST APIs
- **AI:** Google Gemini REST API (called securely from the backend only — never exposed to frontend) + built-in Smart Offline Fallback engine when no key is configured
- **PDF Processing:** `pdf-parse` on the backend for real PDF text extraction
- **Persistence:** Works immediately out of the box with persistent JSON storage (`server/data/db.json`) mirrored to browser cache, plus optional **Supabase** Postgres integration (`supabase-schema.sql`)

---

## 🚀 Quick Start (Local Development)

### 1. Install dependencies
```bash
npm run install:all
```

> **Windows PowerShell tip:** If `npm` gives an execution policy warning, run `npm.cmd run install:all` (or `npm.cmd run dev`).

### 2. Configure Environment Variables (Optional for AI & Supabase)
Copy `.env.example` to `server/.env`:
```bash
cp .env.example server/.env
```
Add your `GEMINI_API_KEY` inside `server/.env` to enable live Google Gemini responses (and multimodal image doubt solving). Without a key, the app runs seamlessly using its transparent **Smart Offline Engine** fallback.

To enable **Supabase** cloud persistence:
1. Run `supabase-schema.sql` in your Supabase SQL Editor.
2. Fill in `SUPABASE_URL` and `SUPABASE_SERVICE_ROLE_KEY` in `server/.env`.

### 3. Run Both Frontend & Backend
```bash
npm run dev
```
- Frontend: `http://localhost:5173`
- Backend API: `http://localhost:5000` (health check: `http://localhost:5000/api/health`)

### 4. Production Build
```bash
npm run build
npm start
```

---

## 🌐 Deployment

- **Frontend (Vercel):** Deploy the `client/` directory (`client/vercel.json` handles SPA routing). Set `VITE_API_URL` to your deployed backend URL (e.g., `https://your-api.onrender.com`).
- **Backend (Render / Railway / Fly.io):** Deploy the `server/` directory with start command `npm start`. Set `GEMINI_API_KEY`, `CLIENT_ORIGIN`, and optionally `SUPABASE_URL` / `SUPABASE_SERVICE_ROLE_KEY`.

---

## 🔒 Security Notes

- API credentials (`GEMINI_API_KEY`, `SUPABASE_SERVICE_ROLE_KEY`) live **only** in `server/.env` and are never bundled into frontend code.
- `.env` files, `node_modules/`, uploaded files, and `server/data/db.json` are excluded via `.gitignore`.
- **Academic Integrity:** The AI Exam Predictor explicitly labels all topic likelihoods and practice papers as statistical estimates from historical patterns — never guarantees of future exam papers.
