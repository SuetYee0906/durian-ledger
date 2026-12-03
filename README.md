# 🍈 小榴莲记账 · Durian Stall Ledger

A mobile-first bookkeeping app for a real durian stall in Malaysia — built for **ILMUcode: Jom Bina** hackathon.

Built for someone real: the stall owner currently tracks everything by hand-typing orders into WhatsApp — orchard purchases, retail prices, staff salaries, spending. Nothing adds up, things get lost, and month-end is chaos. This app replaces all of it with one phone app.

**Live demo**: https://suetyee0906.github.io/durian-ledger/

---

## 🔑 Try it yourself (demo logins)

The app opens on a login page. Pick a role, enter its PIN:

| Role | PIN | What they see |
|---|---|---|
| **老板 (Boss)** | `8888` | Everything — costs, profits, salaries, expenses |
| **老板娘 (Boss's Wife)** | `6666` | Same financial access as Boss |
| **Manager** | `1111` | Weighing, receipts, prices, staff attendance — **no RM amounts, no expenses** |
| **员工 (Staff)** | pick a name, then personal PIN | Retail prices only + own attendance/OT/payslip |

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
- **Data export, trilingual UI (EN/BM/中文), unpaid-debt tracker, daily closing report** — contributed features

## 🏗 Tech

Single-file React app (no build step) + Tailwind CDN + Supabase REST (plain `fetch`, JSONB storage). Hosted free on GitHub Pages.

- **Frontend**: React 18 UMD + Babel standalone in one `index.html`
- **Cloud**: Supabase project — 8 tables, JSONB rows, RLS enabled with anon policies (publishable key only; production would use Supabase Auth phone-OTP per staff)
- **Offline-first**: writes go to localStorage first, sync when online — important for stalls with poor signal

### Setup (cloud sync)

1. Create a free Supabase project (region: Singapore)
2. In **SQL Editor**, run [`supabase-setup.sql`](./supabase-setup.sql)
3. Set `SB_URL` and `SB_KEY` at the top of the `<script type="text/babel">` block in `index.html` to your project URL + publishable key
4. Deploy: any static host (we use GitHub Pages)

Without steps 1–3 the app still works fully offline on each device.

## 👥 Team

Built by [@SuetYee0906](https://github.com/SuetYee0906) & [@SuetYee03](https://github.com/SuetYee03) — for a real durian stall owner who used to hand-type every sale into WhatsApp.

## 🏆 ILMUcode: Jom Bina

Built 1–7 Dec · YTL AI Labs · Malaysia
