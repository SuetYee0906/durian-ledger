# AI features (ILMU) — setup

Durian Ledger uses **ILMU** (YTL AI Labs) for two features:

| Feature | Where | What it does |
|---|---|---|
| Snap receipt → auto-fill | Expenses page, Weigh page | Reads a bill/receipt photo (amount, category, date) or a grower's handwritten slip (owner, variety, grade, kg, price) and fills the form. The user checks and saves. |
| Clearance advice | Stock page | For stock 2+ days old, suggests a lower price per batch (one tap to apply, which also notifies staff phones) and writes a WhatsApp promo for regular customers. If AI is unreachable it falls back to rule-based tips. |

The ILMU API key never goes into the web page. The page calls a Supabase Edge Function (`supabase/functions/ai/index.ts`), which holds the key and calls `https://api.ilmu.ai/v1/chat/completions`.

## Setup (about 5 minutes, all in the browser)

1. **Get an ILMU API key**: ILMU Console → Dashboard → Keys → Create New Key (starts with `sk-`).
2. **Create the function**: Supabase Dashboard → Edge Functions → Deploy a new function → Via Editor. Name it `ai`, paste `supabase/functions/ai/index.ts`, Deploy.
3. **Add secrets**: Edge Functions → Secrets:
   - `ILMU_API_KEY` = your key
   - `ILMU_MODEL` (optional) = model ID. Comma-separated, tried in order. If unset, the function tries `nemo-super`, `ilmu-glm-5.3-flash`, `ilmu-glm-5.3`, `ilmu-mini-v3.3`, … and keeps the first one your plan allows (ours: `nemo-super`).
4. **Allow the app to call it**: the app uses the new `sb_publishable_…` key, which is not a JWT. In the function's settings, turn **off** "Enforce JWT verification" (or deploy with `--no-verify-jwt`).
5. **Test**: Stock page → "Get tips + WhatsApp promo". Tips without the "AI not connected" warning mean ILMU answered.

## Notes
- Only two fixed tasks are accepted (`receipt`, `clearance`); the prompts live on the server, so the function can't be used as a general chatbot.
- Photos are shrunk to max 1600px JPEG in the browser before upload.
- Model: `ilmu-mini-v3.3` at `temperature: 0` with `response_format: {type: "json_object"}`.
