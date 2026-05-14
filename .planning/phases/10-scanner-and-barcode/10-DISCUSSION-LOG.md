# Phase 10: Scanner and Barcode - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-05-14
**Phase:** 10-Scanner-and-Barcode
**Areas discussed:** QR code data format, Scan result UX, QR label generation surface, Subscription gating

---

## QR Code Data Format

### Q1: What data does a Hoomi-generated QR code embed?

| Option | Description | Selected |
|--------|-------------|----------|
| Item UUID only | QR encodes `hoomi://item/{UUID}`. Simple, short, unambiguous. | ✓ |
| Deep link URL | QR encodes `https://hoomi.app/items/{UUID}`. Works outside the app but needs app_links. | |
| JSON payload | Structured JSON with item metadata. Larger QR, harder to update. | |

**User's choice:** Item UUID only (`hoomi://item/{UUID}`)

---

### Q2: Does the scanner recognize external barcodes (UPC/EAN)?

| Option | Description | Selected |
|--------|-------------|----------|
| Hoomi QR codes only | Only recognizes own QR format. | |
| External barcodes too | Recognizes Hoomi QR + UPC/EAN. External → search by barcode field. | ✓ |
| You decide | Claude picks. | |

**User's choice:** External barcodes too

---

### Q3: Where is the item's barcode field stored?

| Option | Description | Selected |
|--------|-------------|----------|
| Already on backend | API already supports barcode field. | |
| Add barcode field in this phase | Item model gets nullable `barcode` string field. | ✓ |
| Use name/notes as fallback | No dedicated field — fuzzy search by name. | |

**User's choice:** Add barcode field to item model in this phase

---

## Scan Result UX

### Q1: What happens when a known item is scanned?

| Option | Description | Selected |
|--------|-------------|----------|
| Immediate navigation | Scanner navigates directly to item detail. Camera stops. | ✓ |
| Confirmation bottom sheet | Sheet shows item name + thumbnail; user confirms before nav. | |
| You decide | Claude picks. | |

**User's choice:** Immediate navigation

---

### Q2: What happens when a scan matches no item?

| Option | Description | Selected |
|--------|-------------|----------|
| Bottom sheet: 'Not found — Add item?' | Sheet with 'Add Item' button; barcode pre-filled in creation form. | ✓ |
| Auto-navigate to item creation | Immediately navigate to new item form. | |
| Snackbar error only | 'Item not found' snackbar; user navigates manually. | |

**User's choice:** Bottom sheet: 'Not found — Add item?'

---

### Q3: What happens for invalid/non-Hoomi codes?

| Option | Description | Selected |
|--------|-------------|----------|
| Snackbar: 'Unknown code — not a Hoomi item' | Short snackbar; scanner stays active. | ✓ |
| Bottom sheet with raw code | Sheet shows scanned value with dismiss. | |
| You decide | Claude picks. | |

**User's choice:** Snackbar: 'Unknown code — not a Hoomi item'

---

### Q4: Torch/flashlight toggle on scanner screen?

| Option | Description | Selected |
|--------|-------------|----------|
| Yes, torch toggle on scanner screen | Flash icon overlaid on camera preview. mobile_scanner native support. | ✓ |
| No torch control | Omit toggle; user uses system torch. | |
| You decide | Claude picks. | |

**User's choice:** Yes, torch toggle on scanner screen

---

## QR Label Generation Surface

### Q1: Where can a user generate a QR label?

| Option | Description | Selected |
|--------|-------------|----------|
| From item detail screen only | 'Generate QR Label' button on item detail. Most natural. | ✓ |
| From both scanner screen and item detail | More surface area but adds mode-switch UI to scanner. | |
| Dedicated route from scanner tab | Separate screen accessible from scanner. | |

**User's choice:** From item detail screen only

---

### Q2: How does the user export a QR label?

| Option | Description | Selected |
|--------|-------------|----------|
| Share sheet only | Native OS share sheet. No gallery permission needed. | |
| Save to gallery + share | Two buttons: 'Save to Photos' and 'Share'. Requires gallery permission. | ✓ |
| Share sheet + copy to clipboard | Share + Copy buttons. | |

**User's choice:** Save to gallery + share

---

### Q3: What does the QR label look like?

| Option | Description | Selected |
|--------|-------------|----------|
| QR + item name below | Simple: QR widget with item name text label underneath. White background. | ✓ |
| QR + item name + location | QR with name and location/room text. More context. | |
| QR only | Bare QR code, no text. | |

**User's choice:** QR + item name below

---

## Subscription Gating

### Q1: Is the scanner free or gated?

| Option | Description | Selected |
|--------|-------------|----------|
| Fully free for all users | No SubscriptionGuard applied. Core utility accessible to all. | ✓ |
| QR label generation is Premium only | Scanning free; label generation gated behind Premium. | |
| Entire scanner is Premium only | Full scanner tab gated. High conversion lever. | |

**User's choice:** Fully free for all users

---

### Q2: Is the scanner visible to unauthenticated users?

| Option | Description | Selected |
|--------|-------------|----------|
| No — scanner requires auth | Tab only shown after login. Consistent with full app auth pattern. | ✓ |
| Yes — visible but requires auth to scan | Tab visible; scanning triggers login prompt. | |
| You decide | Claude picks. | |

**User's choice:** No — scanner requires auth

---

## Claude's Discretion

None — all decision areas had clear user preferences. No "you decide" selections.

## Deferred Ideas

None — discussion stayed within phase scope.
