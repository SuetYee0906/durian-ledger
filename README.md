# 🍈 小榴莲记账 · Durian Stall Ledger

A mobile-first bookkeeping app for a real durian stall in Malaysia — built for **ILMUcode: Jom Bina** hackathon.

**Live demo**: https://suetyee0906.github.io/durian-ledger/

---

## 😩 The problem (what life was like before)

We built this for a real durian stall owner — a friend's boss — whose daily business ran entirely on **WhatsApp hand-typing**:

- **Every sale typed by hand** into WhatsApp messages: "MSW A 4.2kg RM68…", with prices changing daily and no record anyone can trust
- **Prices everywhere**: retail price vs orchard purchase price (收果价) vs staff-only prices — all kept in the owner's head, so staff had to keep asking, and customers sometimes got quoted yesterday's price
- **Unpaid purchases forgotten**: orchard owners (园主) deliver fruit on credit; the "unpaid" tally lived in scattered chats and memory — money leaked every month
- **Chop commissions (导游佣金) never tracked**: tour guides bring busloads of customers and are owed commission per sale — no one remembered who got paid and who's still owed
- **Staff attendance on paper**: seasonal workers, night unloading shifts, OT hours, salary advances (预支) — all written on scraps, argued about at month-end
- **No idea if the stall actually made money**: sales were known, but costs, expenses and commissions were never in one place, so "profit" was a feeling, not a number

## ✅ What we built (and what it fixed)

| Before (WhatsApp + memory) | After (小榴莲记账) |
|---|---|
| Hand-type every sale in WhatsApp, prices get mistyped | Weigh page: tap grade, punch weight on a big keypad, e-receipt generated and sent to WhatsApp in 2 taps — **zero typing** |
| Staff must ask the boss for every price | Staff app shows a live **retail price board**; boss updates it once and every staff phone gets a notification banner |
| Unpaid orchard receipts forgotten | Every receipt has 未付/暂缓/已付 status; Ledger page shows **"unpaid receipts: RM X"** with one-tap mark-paid |
| Tour-guide Chop commissions lost in chats | Sales force a 散客/带客 choice; guides + commission back-filled later with a TNG-transferred toggle; auto-deducted from profit |
| Staff salaries argued about at month-end | GPS punch-in, OT logging, salary advances, **auto-computed payslips**, one-tap payout that books itself as an expense |
| "Profit is a feeling" | Ledger: net profit = Sales − purchase cost − business expenses − Chop commissions, computed live, with spending doughnut chart and unpaid reminders |
| Boss's data stuck on boss's phone | Supabase cloud sync — staff submits on their phone, boss sees it in seconds; works offline and syncs later |
| One phone for everyone = privacy leaks | Role-based PIN logins: staff sees retail prices + own payslip only; Manager sees attendance but no RM amounts; costs invisible below Boss level |

**One line**: For a durian stall owner drowning in WhatsApp hand-typed orders, 小榴莲记账 turns weighing, selling, staff pay and profit into three taps each — with proof, not memory.

---

## 🔑 Try it yourself (demo logins)

The app opens on a login page. Pick a role, enter its PIN:

| Role | PIN | What they see |
|---|---|---|
| **老板 (Boss)** | `8888` | Everything — costs, profits, salaries, expenses |
| **老板娘 (Boss's Wife)** | `6666` | Same financial access as Boss |
| **Manager** | `1111` | Weighing, receipts, prices, staff attendance — **no RM amounts, no expenses** |
| **员工 (Staff)** | pick your name from the list, then personal PIN | Retail prices only + own attendance/OT/payslip + sales calculator |

Bosses can change any PIN and add new staff anytime in **设置 (Settings)** page (Boss-only).

Demo staff accounts (name → PIN):

| Staff | PIN |
|---|---|
| Ah Boy (月薪 salaried) | `1234` |
| Ali (日薪 daily) | `2345` |
| Xiao Ming (日薪 daily) | `3456` |

> On first load, the app seeds sample data (2 purchase receipts, 2 sales, 3 expenses, 2 attendance records) so the Ledger page shows charts immediately. Bosses can reset it at the bottom of the Ledger page.

---

## 🎬 2-minute demo script

1. **Landing page** → login as Staff → lands on the **Sales Calculator** tab
2. Add 2 lines (e.g. MSW·A 4.2kg × RM68), pick 带客·要Chop, payment = **TNG** → snap a photo of the transfer receipt → **确认收款** — it books straight into the company ledger
3. Switch to Boss → the sale appears in **流水 → 卖出**, tagged "recorded by Ah Boy" with a TNG badge and viewable photo proof
4. **总账 (Ledger)**: net profit auto-computed = Sales − purchase cost − business expenses − Chop commissions; doughnut chart of spending; private expenses shown separately (never deducted)
5. **Attendance flow**: staff clocks in (GPS distance to stall recorded) → clocks out → boss logs OT (+1h, reasons like "night durian unloading") → one-tap **发薪** → salary auto-booked as business expense → staff sees "salary paid" banner
6. Boss edits a retail price → staff's phone pops a notification banner "今日卖价已更新"

---

## ✨ Feature highlights

- **Weighing page**: orchard owner codes (add new), 5 local varieties (BT/MSW/D24/IOI/RED — no Musang King clone names), 8 grades (A–ZZ) with live RM/kg, big number keypad, same-grade re-weigh auto-merges batches (10.7 + 2.4 = 13.1 kg), live receipt card, e-receipt with print/save-PDF and one-tap WhatsApp send (wa.me deep link)
- **Sales & Chop**: must choose 散客·无Chop or 带客·要Chop before saving; back-fill tour guide + commission later; TNG-transferred toggle; filter by source (staff-submitted vs boss)
- **Staff calculator**: uses **retail** prices (never exposes cost), payment method Cash/TNG/未收, TNG requires photo proof — submitted sales go straight into the company ledger
- **Attendance → OT → Payroll loop**: GPS punch-in with stall geofence (auto-anchors on first punch, >300 m warning), OT reasons, salary advances (预支), monthly auto-calculation (monthly or daily rate), one-tap payout auto-books a 员工薪资 business expense
- **Permission wall**: staff sees only price board + own attendance; manager sees attendance but no RM figures; expenses page locked for Manager; Ledger locked for staff
- **Notifications**: boss publishes price updates / custom notices → staff phones show a banner
- **Privacy mask (打码)**: blurs owner codes and bank details for screenshots
- **Cloud sync (Supabase)**: offline-first (localStorage fallback), debounced push, pull on launch, delete sync
- **QR scan-to-open**: login page QR card + printable poster (like FoodPanda table QR) — staff/evaluators scan and land directly on the app; PNG download & print built in
- **Boss settings page**: change any role/staff PIN, add new staff (name, job, daily rate, OT rate, PIN) — no code needed
- **Trilingual UI (中文/English/BM)** with one-tap switch on every screen
- **Data export, unpaid-debt tracker, daily closing report** — contributed features

## 🏗 Tech

Single-file React app (no build step) + Tailwind CDN + Supabase REST (plain `fetch`, JSONB storage). Hosted free on GitHub Pages.

- **Frontend**: React 18 UMD + Babel standalone in one `index.html`
- **Cloud**: Supabase project — 8 tables, JSONB rows, RLS enabled with anon policies (publishable key only; production would use Supabase Auth phone-OTP per staff)
- **Offline-first**: writes go to localStorage first, sync when online — important for stalls with poor signal

### Setup (cloud sync)

1. Create a free Supabase project (region: Singapore)
2. In **SQL Editor**, run [`supabase-setup.sql`](./supabase-setup.sql), then also run:
   ```sql
   grant select, insert, update, delete on all tables in schema public to anon;
   ```
   (RLS policies alone are not enough — tables also need the GRANT, otherwise the app shows "Offline")
3. Set `SB_URL` and `SB_KEY` at the top of the `<script type="text/babel">` block in `index.html` to your project URL + publishable key
4. Deploy: any static host (we use GitHub Pages)

Without steps 1–3 the app still works fully offline on each device.

## 👥 Team

Built by [@SuetYee0906](https://github.com/SuetYee0906) & [@SuetYee03](https://github.com/SuetYee03) — for a real durian stall owner who used to hand-type every sale into WhatsApp.

## 🏆 ILMUcode: Jom Bina

Built 1–7 Dec · YTL AI Labs · Malaysia
