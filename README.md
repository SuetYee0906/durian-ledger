# 🍈 小榴莲记账 · Durian Ledger

A mobile-first bookkeeping app for a **real durian stall in Malaysia**: weighing, selling, stock, staff pay and profit, with **ILMU AI** reading receipts and suggesting how to clear old stock.

Built by team **CtrlAltBina** for **ILMUcode: Jom Bina** (YTL AI Labs).

| | |
|---|---|
| 🔗 **Live app** | https://suetyee0906.github.io/durian-ledger/ |
| 🎬 **2-min demo video** | ⚠️ TODO: add link |
| 👤 **Who it's for** | ⚠️ TODO: one line, e.g. "Mr. X, who runs a durian stall in ___ with N staff" |
| ✅ **Proof they used it** | ⚠️ TODO: photo/screenshot + quote + real numbers (see below) |

> **Judges, quickest way in:** open the live app → tap **老板 Boss** → PIN `8888`. Everything is unlocked.

---

## ✅ Proof of real use

⚠️ TODO: replace this block with real evidence from the stall.

- 📸 Photo: _staff weighing durian with the app at the stall_
- 💬 Owner quote: _"…"_ (original language + English)
- 📊 In N days of real use: __ purchase slips, __ sales, __ kg weighed, RM __ recorded, __ unpaid grower slips caught
- ⏱ Before vs after: writing one receipt by hand in WhatsApp took ~__ min → now ~__ s

---

## 😩 The problem

The stall ran entirely on **WhatsApp hand-typing and memory**:

- **Every sale typed by hand** ("MSW A 4.2kg RM68…"), prices change daily, typos everywhere
- **Prices only in the boss's head**: grower purchase price (收果价) vs retail price, so staff kept asking and customers sometimes got yesterday's price
- **Unpaid grower slips forgotten**: orchard owners (园主) deliver on credit; the tally lived in scattered chats
- **Tour-guide Chop commissions (导游佣金) untracked**: nobody remembered who was paid
- **Stock is a guess**: durian softens after 2–3 days, but nobody knew how much of each grade was left or how old it was
- **Staff attendance on paper**: OT, salary advances (预支), month-end arguments
- **"Profit" was a feeling**: sales, costs, expenses and commissions were never in one place

## ✨ What we built

| Before (WhatsApp + memory) | After (小榴莲记账) |
|---|---|
| Hand-type every purchase slip | **Weigh page**: tap variety + grade, key in kg on a big keypad, e-receipt sent to WhatsApp in 2 taps. Or **📸 snap the grower's slip and ILMU AI fills it in** |
| Staff ask the boss for every price | **Editable buy & sell price tables** per variety × grade; boss changes a price once and every staff phone shows a "今日卖价已更新" banner |
| Stock is a guess | **Stock page**: bought − sold − exported − loss, per variety and grade, with the **age of the oldest batch** colour-coded |
| Old stock goes soft and is thrown away | **✨ AI clearance advice**: ILMU suggests a lower price for each old batch (one tap applies it) and writes a WhatsApp promo for regular customers |
| Receipts piled in a drawer | **📸 Snap a bill**: ILMU reads amount, category and date into the Expenses form |
| Unpaid grower slips forgotten | Every slip is 未付 / 暂缓 / 已付; Ledger shows **unpaid total** with one-tap mark-paid |
| Chop commissions lost | Every sale must be 散客·无Chop or 带客·要Chop; back-fill guide + commission, TNG-sent toggle, auto-deducted from profit |
| Month-end salary arguments | Staff clock in/out themselves (GPS recorded), OT and advances logged, **payslip auto-computed**, one-tap payout books itself as an expense |
| "Profit is a feeling" | **Ledger**: net profit = sales − purchase cost − business expenses − Chop, live, with spending chart; **daily closing report** copyable to WhatsApp |
| One phone, no privacy | **Role-based PIN logins**: staff never see cost prices or other staff's pay |

---

## 🤖 AI features (ILMU by YTL AI Labs)

| Feature | Where | What ILMU does |
|---|---|---|
| **Snap a bill** | Expenses page | Reads a receipt photo (TNB, Petronas, packaging…) → amount, category, merchant, date. Saved under the receipt's own date. |
| **Snap a grower slip** | Weigh page | Reads a handwritten/printed purchase slip → grower, variety, grade, kg, price → straight into the live receipt |
| **Clearance advice** | Stock page | For batches 2+ days old: a realistic discounted price per batch (one tap to apply + notify staff) and a WhatsApp promo message for regulars |

- **The human stays in charge**: AI only fills the form and shows what it read with a confidence level. Nothing is saved until the user taps Save.
- **The demo can't break**: if AI is unreachable, clearance advice falls back to rule-based tips (older = bigger discount).
- **Data stays in Malaysia**: inference runs on ILMU's Malaysian infrastructure.
- **Key stays secret**: the browser calls a Supabase Edge Function ([`supabase/functions/ai/index.ts`](./supabase/functions/ai/index.ts)) that holds the ILMU key, builds the prompt and returns clean JSON. It picks the first ILMU model the plan allows (currently `nemo-super`), uses JSON mode at temperature 0, and clamps suggested prices to 65–98% of the current price.

---

## 🔑 Demo logins

| Role | PIN | Sees |
|---|---|---|
| **老板 Boss** | `8888` | Everything, including Settings |
| **会计 Accountant** | `6666` | All financial pages (no Settings) |
| **经理 Manager** | `1111` | Weighing, receipts, stock, prices, attendance. No Ledger figures, no Expenses |
| **员工 Staff** | pick a name, then PIN | Sell-price board, sales calculator, own attendance and payslip only |

Demo staff: **Ah Boy** `1234` (monthly) · **Ali** `2345` (daily) · **Xiao Ming** `3456` (daily). The Boss can change any PIN and add staff in **设置 Settings**.

> First load seeds a little sample data so the Ledger and Stock pages aren't empty.

---

## 🎬 2-minute demo script

1. **Weigh (Boss)**: pick grower + MSW · A, key in 4.2 kg → **📸 拍园主单**: snap a slip and the lines fill themselves → generate e-receipt → send to WhatsApp
2. **Stock**: see kg per grade and how old each batch is → **✨ AI 清货建议**: ILMU suggests prices + a promo → tap **卖价改成 RM__**
3. **Staff phone**: banner "今日卖价已更新" → sales calculator → 4.2 kg MSW A, 带客·要Chop, TNG + photo proof → submit
4. **Boss**: sale shows in 流水 tagged with the staff name; **📸 拍收据** on a petrol receipt → Expenses filled in
5. **Ledger**: net profit = sales − cost − expenses − Chop; unpaid grower slips; daily closing report copied to WhatsApp

---

## 🧩 All features

- **Weigh page**: grower codes, varieties (BT / MSW / D24 / IOI / RED + **custom varieties**), 8 grades (A–ZZ) with live RM/kg, keypad, re-weighs of the same grade merge (10.7 + 2.4 = 13.1 kg), live receipt, unpaid / DuitNow, e-receipt → WhatsApp, 📸 AI slip reading
- **Price tables**: editable **buy price** and **sell price** grids per variety × grade, custom items (gift boxes, family packs), choose which prices customers see on the price board
- **Stock**: computed from purchases, sales, exports and logged loss; per-cell history, loss and stocktake entries, batch age; ✨ AI clearance advice
- **Sales & Chop**: 散客 / 带客 required, guide + commission back-fill, TNG-sent toggle, filter staff-submitted vs boss-entered
- **Staff sales calculator**: retail prices only (never cost), only grades in stock, Cash / TNG (photo required) / unpaid → books straight into the ledger
- **Export to China**: customer, location, boxes, price, delivered status, search
- **Expenses**: business vs personal (personal is never deducted from profit), quick categories, `+` maths in the amount field, 📸 AI receipt reading
- **Attendance & payroll**: staff clock in/out on their own phone (GPS location saved), OT quick-add, salary advances, monthly or daily rate, auto payslip, one-tap payout → expense
- **Ledger & daily report**: live net profit, spending chart, unpaid grower slips, unpaid Chop, daily closing report copied as text
- **Roles & privacy**: PIN per role and per staff, permission wall per page, 👁 privacy mask blurs grower codes for screenshots
- **Price-change banner** on staff phones
- **QR poster** in Settings (print or PNG) to stick at the stall: scan → app opens
- **Trilingual** 中文 / English / BM, switch on every screen, saved per phone
- **Cloud sync + offline-first**: works with no signal, syncs when back online

## 🏗 Tech

- **Frontend**: single-file React 18 (UMD + Babel standalone) + Tailwind CDN in `index.html`, no build step, hosted on GitHub Pages
- **Database**: Supabase (9 tables, JSONB rows), plain `fetch` to the REST API; localStorage first, then batched upserts when online
- **AI**: Supabase Edge Function → ILMU API (OpenAI-compatible `chat/completions`, image input, JSON mode)

### Setup

1. Create a free Supabase project (region: Singapore)
2. **SQL Editor** → run [`supabase-setup.sql`](./supabase-setup.sql), then:
   ```sql
   grant select, insert, update, delete on all tables in schema public to anon;
   ```
   (Without the GRANT the app shows "Offline".)
3. Put your project URL and publishable key in `SB_URL` / `SB_KEY` at the top of the script in `index.html`
4. **AI**: deploy `supabase/functions/ai/index.ts` as an Edge Function named `ai` and add the `ILMU_API_KEY` secret. Full steps in [`AI-SETUP.md`](./AI-SETUP.md)
5. Deploy `index.html` to any static host

Without Supabase the app still works offline on one phone; without the Edge Function everything works except the ✨ AI buttons (clearance advice falls back to rule-based tips).

### Known limits (next steps)

- PINs are a demo-grade lock and the database uses a public publishable key with open RLS policies. Production would use Supabase Auth (phone OTP per staff) and role-based RLS.
- Staff only see a price-change banner when they next open the app (no push notifications yet).

---

## 👥 Team CtrlAltBina

⚠️ TODO: names of all 4 members

| Member | GitHub |
|---|---|
| Tan Suet Yee | [@SuetYee0906](https://github.com/SuetYee0906) |
| ⚠️ name | ⚠️ |
| Tai Cheng Zheng | [@zacktai8653]([https://github.com/zacktai8653]) |
| ⚠️ name | ⚠️ |

Built 1–7 Dec 2026 for **ILMUcode: Jom Bina** · YTL AI Labs · Malaysia
