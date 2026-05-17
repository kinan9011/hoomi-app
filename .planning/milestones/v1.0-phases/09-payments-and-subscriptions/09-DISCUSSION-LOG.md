# Phase 9: Payments and Subscriptions - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-05-14
**Phase:** 9-Payments and Subscriptions
**Areas discussed:** Tier structure, Guard behavior, Desktop Stripe return, Self-host purchase model

---

## Tier Structure

### How many subscription tiers does Hoomi have?

| Option | Description | Selected |
|--------|-------------|----------|
| Free + Premium (2 tiers) | Free tier with limits, Premium unlocks full cloud-hosted features. Self-hosting handled differently — not a separate purchasable tier. | |
| Free + Premium + Self-Host (3 tiers) | Free baseline, Premium for cloud features, Self-Host as a separate purchase that unlocks the server URL field and removes cloud dependency. | ✓ |
| Free + Self-Host only (2 tiers) | No cloud Premium tier — users either use the free cloud tier or pay once to self-host. | |

**User's choice:** Free + Premium + Self-Host (3 tiers)

---

### What does the Free tier allow vs Premium?

| Option | Description | Selected |
|--------|-------------|----------|
| Item count limit | Free users hit a cap and are prompted to upgrade when they try to add more. | |
| Feature gating | Free users get core inventory but specific features are locked behind Premium. | |
| You decide — define in models, leave gate logic for later | Capture the tier concept now; exact limits/features are data-driven from the backend. | |

**User's choice (free text):** "The limits decided on server(backend)"
**Notes:** Tier limits and feature gates are entirely server-defined. The client reads tier/status only; no hardcoded caps in Flutter code.

---

### How does the client learn the current subscription status?

| Option | Description | Selected |
|--------|-------------|----------|
| Backend endpoint — fetch current user's subscription status | The payment repository calls an API endpoint and returns the tier + expiry. | ✓ |
| In-app purchase receipt verification — validate locally then confirm | After each purchase the receipt is verified against the store. | |
| Both — fetch from backend on session start, verify receipt on purchase | Hybrid: backend is source of truth; receipt validation happens inline during purchase. | |

**User's choice:** Backend endpoint

---

### How is subscription status cached between sessions?

| Option | Description | Selected |
|--------|-------------|----------|
| In-memory only — fresh fetch on every app start | Simplest. If offline, status is unknown (defaults to Free). | ✓ |
| SharedPreferences — persist last known tier/expiry | Cache last fetched status. App shows last-known tier when offline. | |
| Secure storage — encrypt the cached tier | Higher security, prevents tampering. More complex. | |

**User's choice:** In-memory only

---

## Guard Behavior

### When a gated feature is accessed without the required tier, what does SubscriptionGuard show?

| Option | Description | Selected |
|--------|-------------|----------|
| Hard block — replaces content with full upgrade prompt | Widget renders an upgrade card in place of the gated content. Clean, explicit. | ✓ |
| Inline lock overlay — shows content behind blur/dim with lock icon + CTA | Teaser: user can see the shape of the content but can't interact. | |
| Navigation redirect — routes to paywall screen on access attempt | Guard intercepts navigation. Works for screen-level gates but not widget-level. | |

**User's choice:** Hard block

---

### What does the SubscriptionGuard upgrade prompt contain?

| Option | Description | Selected |
|--------|-------------|----------|
| Simple CTA — lock icon + feature name + 'Upgrade' button | Minimal, fast to implement, reusable across any gated area. | ✓ |
| Feature teaser — brief description of what unlocks + 'Upgrade' button | Shows the user what they're missing, adding motivation. | |
| Inline paywall — shows tier comparison table directly inside the guard | Eliminates the separate paywall screen for inline gates. | |

**User's choice:** Simple CTA

---

### Where in the app does SubscriptionGuard need to be applied?

| Option | Description | Selected |
|--------|-------------|----------|
| Only those 3 INTG-04 locations for now | Server URL field, module drawer entries, profile subscription status badge. | ✓ |
| Also gate premium features in items/dashboard if backend returns limits | More thorough integration. | |
| You decide — implement the guard and apply to INTG-04; planner identifies others | Build the guard, wire the 3 required spots. | |

**User's choice:** Only INTG-04 locations

---

### What tier does each gated location require?

| Option | Description | Selected |
|--------|-------------|----------|
| Server URL → Self-Host; drawer entries → Premium; profile status → display only | Granular per-location tier requirements. | ✓ |
| Server URL → Self-Host; everything else → display only | Only the server URL field is actually blocked. | |
| You decide — guard widget accepts required-tier param; planner applies right tier | Generic widget, planner sets tiers. | |

**User's choice:** Server URL → Self-Host; drawer entries → Premium; profile status → display only (no gate)

---

## Desktop Stripe Return

### How does Stripe checkout open on desktop?

| Option | Description | Selected |
|--------|-------------|----------|
| External browser via url_launcher | Launch Stripe checkout URL in system browser. Simplest, most reliable. | ✓ |
| In-app WebView | Show Stripe checkout inside the app. More controlled but complex. | |
| You decide | Leave launch mechanism to planner. | |

**User's choice:** External browser via url_launcher

---

### After user completes Stripe checkout, how does the app confirm the purchase?

| Option | Description | Selected |
|--------|-------------|----------|
| Manual restore — user taps 'Restore Purchases' | Simplest. No deep link infrastructure. | |
| Deep link return — Stripe redirects back to app URL scheme | Automatic: app intercepts, fetches updated status. Requires configuring URL schemes on all desktop platforms. | ✓ |
| Polling — app polls backend every few seconds while checkout is open | Background polling detects completion automatically. Fragile. | |

**User's choice:** Deep link return

---

### What happens in the app after the deep link returns from Stripe?

| Option | Description | Selected |
|--------|-------------|----------|
| Refresh subscription status — hit backend endpoint, update in-memory state, show success toast | App receives deep link, calls status endpoint, shows toast. | ✓ |
| Route to a dedicated 'Purchase Complete' screen first | Deep link routes to confirmation screen, then user navigates back. | |
| You decide | Leave post-return UX to planner. | |

**User's choice:** Refresh subscription status + success toast

---

### Is Stripe used on mobile too, or IAP only on mobile?

| Option | Description | Selected |
|--------|-------------|----------|
| IAP only on mobile — Stripe is desktop-only | Mobile uses in_app_purchase exclusively. Desktop uses Stripe exclusively. Clean platform split per PAY-02. | ✓ |
| Stripe on all platforms | Bypass IAP entirely. Violates App Store/Play Store policies for digital goods. | |
| IAP on mobile for Premium; Stripe on desktop + mobile for Self-Host | Hybrid for self-hosting specifically. | |

**User's choice:** IAP only on mobile, Stripe desktop-only

---

## Self-Host Purchase Model

### How is the Self-Host tier purchased?

| Option | Description | Selected |
|--------|-------------|----------|
| Stripe checkout (same as desktop Premium) | Self-Host purchased via Stripe on all platforms. | |
| IAP on mobile, Stripe on desktop (mirrors Premium) | Same platform split as Premium. | ✓ |
| Backend activation code — user enters a license key | No payment flow in-app; user buys from website, enters license in settings. | |

**User's choice:** IAP on mobile, Stripe on desktop (mirrors Premium)

---

### Is Self-Host a one-time purchase or a recurring subscription?

| Option | Description | Selected |
|--------|-------------|----------|
| One-time purchase | Pay once, unlock server URL permanently. No renewal logic. | ✓ |
| Annual subscription | Renews yearly. Adds expiry management and renewal reminders. | |
| You decide | Leave purchase type to planner based on backend capabilities. | |

**User's choice:** One-time purchase

---

### What does the health-check do?

| Option | Description | Selected |
|--------|-------------|----------|
| Verify the server URL is reachable before unlocking | Ping the URL to confirm it's a valid Hoomi instance. | ✓ |
| Verify server URL + authenticate against it | Ping AND attempt auth handshake. More thorough, more complex. | |
| You decide | Leave health-check mechanics to researcher/planner. | |

**User's choice:** Verify server URL is reachable (HTTP ping)

---

### What does the self-hosting purchase flow screen look like?

| Option | Description | Selected |
|--------|-------------|----------|
| Separate SelfHostPurchaseScreen with 3 steps: purchase → enter URL → health-check | Wizard-style flow. After purchase, user enters URL, app validates. | ✓ |
| Reuse the settings server URL field — purchase unlocks it in-place | No separate screen. Tapping gated field triggers purchase. | |
| You decide | Leave flow structure to planner. | |

**User's choice:** Dedicated SelfHostPurchaseScreen with 3-step wizard

---

## Claude's Discretion

None — all decisions were explicitly made by the user.

## Deferred Ideas

None — discussion stayed within phase scope.
