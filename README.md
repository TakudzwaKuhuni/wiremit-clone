# Wiremit — Send Money Home (Flutter Test)

A clean, modern money-transfer app UI built with Flutter. Send money to Zimbabwe & South Africa, top up your balance, manage cards, and track activity — all in a demo app with no real money moving.

Built as a take home interview practical test.

## ✨ Features

### Dashboard
- Total balance with show / hide toggle
- Send Money + Add Money quick actions
- Wallet card preview
- Recent activity (last 3)

### Send Money — 3-Step Flow
1. **Recipient & Amount** — Search recipients, live fee + FX calculation (USD → ZAR)
2. **Review & Confirm** — Breakdown: you send, fee (3%), recipient gets, delivery method
3. **Success** — Confirmation with reference number
- Balance updates automatically
- New transaction appears at the top of Activity

### Add Money
- Enter amount + choose card
- Confirm (fee: Free)
- Success — Balance increases instantly + Activity updates

### Add Card
- Card number, expiry, CVV with basic validation
- OTP verification screen (Demo OTP: `123456`)
- Card appears in Wallet

### Activity
- Bottom navigation: Home / Wallet / Activity / Profile
- Full transaction history, newest first
- Send, Receive, and Top-up types

### Profile
- User card with verification status
- Settings: Personal info, Security, Language
- Toggles: Push notifications, Hide balance
- Support + Log out (demo dialog)




## 🛠 Tech Stack

- **Flutter** + **Dart**
- **Material 3** + Custom design tokens (`AppTokens`)
- **StatefulWidget** state management (no external packages for this demo)
- **Navigator 1.0** — `push` / `pop` with returned data to update balance + activity



<<<<<<< Updated upstream
=======

>>>>>>> Stashed changes
