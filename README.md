# QuickNote — AI + Manual Starter

Premium dark glassmorphism Flutter notes app concept with optional AI actions.

## What's included
- Flutter app starter UI (dark, purple/silver glass cards)
- Manual note text entry UI
- On-demand AI actions: summarize, improve writing, extract tasks, suggest title
- Optional auto-suggestions switch placeholder (does not upload in background yet)
- Backend starter using Node.js + Express + OpenAI Responses API
- GitHub Actions workflow to build an Android release APK

## Architecture
Flutter app -> your HTTPS backend -> AI provider.
The provider API key stays on the backend and is never bundled in the APK.

## Backend setup
1. Deploy the `backend` folder to a trusted HTTPS Node.js host.
2. Set `OPENAI_API_KEY` as a server-side environment secret.
3. Optionally set `OPENAI_MODEL` and `PORT`.
4. Install dependencies with `npm install`, then run `npm start`.
5. Check `/health`, then set the GitHub Actions repository secret `QUICKNOTE_BACKEND_URL` to the backend base URL.

Do not put real API keys in source files, GitHub commits, Flutter assets, or APK build arguments.

## Build APK
GitHub Actions -> Build QuickNote APK -> Run workflow (or push to main).
Download the `QuickNote-APK` artifact from the completed workflow run.

## Important status
This is a starter, not a finished production notes app. Local SQLite CRUD, secure user authentication, rate limiting, user-controlled consent persistence, real background scheduling, backup/restore, and robust error handling still need implementation and testing before public release.

## Privacy defaults
- Notes are not sent to AI merely because the user types.
- AI calls happen only after tapping an AI action.
- Optional automatic processing is not active in this starter.
- Before enabling auto-processing, add a clear opt-in, a visible on/off control, and an explanation of which note content is sent.
