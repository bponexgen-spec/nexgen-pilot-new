NexGen Synthflow-style Investor Demo — Final Deployable Package

What's included:
- React frontend (client/) with landing, pricing, booking, EN/NL auto-detect, simulated Chat assistant
- Node/Express backend (server/) with booking API, health, ElevenLabs voice proxy (demo)
- Simulated inbound/outbound call UI (no Twilio)
- Render-ready Dockerfile + Procfile + package.json
- .env contains the ElevenLabs key you provided (demo)

How to deploy:
- Unzip and push to GitHub, or upload ZIP to Render and choose Docker (Dockerfile provided).
- In Render, set Docker Build Context Directory to '.' and Dockerfile Path to './Dockerfile'.
- Add environment variable ELEVENLABS_API_KEY if you prefer not to use .env in repo.
