// Seed data for the Smith family. Two datasets the user can swap via Tweaks.
const DATA = {
  smith: {
    home: { name: "Smith Home", currency: "€", members: 4 },
    user: { name: "Hannah Smith", email: "hannah@smithhome.io", role: "Owner" },
    pulse: {
      itemsTotal: 312, itemsValue: 14820, expiringFood: 3,
      lowStock: 2, upcomingMaint: 4, renewalsWeek: 2,
    },
    locations: [
      { name: "Kitchen",     items: 64,  emoji: "🥘" },
      { name: "Garage",      items: 48,  emoji: "🔧" },
      { name: "Living Room", items: 22,  emoji: "🛋️" },
      { name: "Office",      items: 31,  emoji: "📎" },
      { name: "Pantry",      items: 87,  emoji: "🥫" },
      { name: "Basement",    items: 42,  emoji: "📦" },
    ],
    inventory: [
      { name: "Yale Touchscreen Deadbolt", loc: "Entry",   tag: "Smart Home", value: 120.39, qty: 1, warranty: "Sep 2026", cond: "New" },
      { name: "Smart Rocker Light Dimmer", loc: "Office",  tag: "Smart Home", value: 65.98,  qty: 1, warranty: "Mar 2027", cond: "Good" },
      { name: "Zooz Universal Relay",      loc: "Garage",  tag: "Z-Wave",     value: 39.95,  qty: 1, warranty: "—",        cond: "Good" },
      { name: "Ecolink Z-Wave PIR",        loc: "Hallway", tag: "Z-Wave",     value: 35.58,  qty: 2, warranty: "Jun 2026", cond: "Good" },
      { name: "Bosch 18V Drill Kit",       loc: "Garage",  tag: "Tools",      value: 189.00, qty: 1, warranty: "Jan 2028", cond: "Good" },
      { name: "Vitamix 5200 Blender",      loc: "Kitchen", tag: "Appliance",  value: 449.00, qty: 1, warranty: "Jul 2030", cond: "Good" },
    ],
    pantry: [
      { name: "Ginseng 48h Gold Choc.", cat: "Snacks",   loc: "Pantry",  qty: "1 pc",  expIn: 2,   tone: "danger"  },
      { name: "Whole Milk",             cat: "Dairy",    loc: "Fridge",  qty: "1 L",   expIn: 4,   tone: "warning" },
      { name: "Sourdough Loaf",         cat: "Bakery",   loc: "Counter", qty: "1 pc",  expIn: 1,   tone: "danger"  },
      { name: "San Marzano Tomatoes",   cat: "Canned",   loc: "Pantry",  qty: "4 cans", expIn: 410, tone: "success" },
      { name: "Eggs (free range)",      cat: "Dairy",    loc: "Fridge",  qty: "8 pcs", expIn: 9,   tone: "success" },
      { name: "Pelati",                 cat: "Canned",   loc: "Pantry",  qty: "2 cans", expIn: 290, tone: "success" },
      { name: "Ricotta Salata",         cat: "Dairy",    loc: "Fridge",  qty: "120 g", expIn: 14,  tone: "warning" },
    ],
    shopping: [
      { name: "Weekly Run", store: "Migros", items: 11, due: "Sat" },
      { name: "Hardware",  store: "Hornbach", items: 4, due: "Sun" },
    ],
    shoppingItems: [
      { name: "Eggplants",   qty: "2",   cat: "Produce",  done: false },
      { name: "Spaghetti",   qty: "500g", cat: "Pasta",   done: true  },
      { name: "Ricotta Salata", qty: "150g", cat: "Dairy", done: false },
      { name: "Pelati",      qty: "2 cans", cat: "Canned", done: false },
      { name: "Basil",       qty: "1 bunch", cat: "Produce", done: false },
      { name: "Olive Oil",   qty: "1L", cat: "Pantry", done: true },
    ],
    recipes: [
      { name: "Spaghetti alla Norma", tags: ["Italian", "Vegetarian"], time: 35, servings: 4, ready: 0.6 },
      { name: "Sourdough Pizza",      tags: ["Italian"],               time: 90, servings: 6, ready: 0.85 },
      { name: "Ribollita",            tags: ["Tuscan", "Soup"],        time: 60, servings: 4, ready: 0.4 },
      { name: "Lemon Risotto",        tags: ["Italian"],               time: 30, servings: 3, ready: 0.7 },
    ],
    filaments: [
      { brand: "eSun", color: "White",   mat: "PLA",  pct: 100, weight: "1.0kg" },
      { brand: "Prusament", color: "Galaxy Black", mat: "PETG", pct: 62, weight: "0.62kg" },
      { brand: "Polymaker", color: "Sunset",      mat: "PLA+", pct: 12, weight: "0.12kg" },
    ],
    subscriptions: [
      { name: "Strato Hosting",  cat: "Hosting",   amt: 30.00, freq: "monthly", in: 3 },
      { name: "Spotify Family",  cat: "Streaming", amt: 19.99, freq: "monthly", in: 12 },
      { name: "iCloud+ 2TB",     cat: "Storage",   amt: 9.99,  freq: "monthly", in: 18 },
      { name: "Backblaze",       cat: "Backup",    amt: 99.00, freq: "yearly",  in: 142 },
    ],
    chores: [
      { name: "Take out compost",      who: "Liam",   due: "Today",    done: false, repeat: "Daily" },
      { name: "Clean coffee machine",  who: "Hannah", due: "Tomorrow", done: false, repeat: "Weekly" },
      { name: "Vacuum living room",    who: "Mara",   due: "Today",    done: true,  repeat: "Weekly" },
      { name: "Filter change (HVAC)",  who: "Tom",    due: "Sat",      done: false, repeat: "Monthly" },
      { name: "Water plants",          who: "Mara",   due: "Today",    done: false, repeat: "2 days" },
    ],
    notifications: [
      { kind: "danger",  title: "Sourdough loaf expires tomorrow",  meta: "Pantry · 12 min ago" },
      { kind: "warning", title: "PLA+ Sunset is at 12%",            meta: "3D Printing · 1 h ago" },
      { kind: "info",    title: "Strato hosting renews in 3 days",  meta: "Subscriptions · 2 h ago" },
      { kind: "success", title: "Liam completed “Take out compost”", meta: "Chores · 4 h ago" },
      { kind: "info",    title: "Vitamix warranty starts cooling off", meta: "Warranties · Yesterday" },
    ],
  },

  // Maker household — same shape, more printer-heavy data
  maker: {
    home: { name: "Print Lab", currency: "$", members: 2 },
    user: { name: "Devon Park", email: "devon@printlab.dev", role: "Owner" },
    pulse: { itemsTotal: 178, itemsValue: 6240, expiringFood: 1, lowStock: 4, upcomingMaint: 2, renewalsWeek: 3 },
    locations: [
      { name: "Workshop",  items: 52, emoji: "🔧" },
      { name: "Print Rack", items: 24, emoji: "🖨️" },
      { name: "Office",    items: 22, emoji: "💻" },
      { name: "Kitchen",   items: 18, emoji: "🥘" },
    ],
    inventory: [
      { name: "Bambu X1 Carbon",    loc: "Print Rack", tag: "Printer", value: 1450, qty: 1, warranty: "Aug 2027", cond: "New" },
      { name: "Voron 2.4 (DIY)",    loc: "Print Rack", tag: "Printer", value: 950, qty: 1, warranty: "—",          cond: "Good" },
      { name: "Festool TS 55",      loc: "Workshop",   tag: "Tools",   value: 720, qty: 1, warranty: "Mar 2030",   cond: "Good" },
    ],
    pantry: [
      { name: "Cold brew concentrate", cat: "Drinks", loc: "Fridge", qty: "500ml", expIn: 5, tone: "warning" },
      { name: "Energy bars",            cat: "Snacks", loc: "Desk",   qty: "12 pcs", expIn: 60, tone: "success" },
    ],
    shopping: [{ name: "Workshop Run", store: "McMaster", items: 6, due: "Mon" }],
    shoppingItems: [
      { name: "M3×8 BHCS", qty: "100", cat: "Hardware", done: false },
      { name: "GT2 belt 6mm", qty: "5m", cat: "Hardware", done: false },
      { name: "PEI sheet", qty: "1", cat: "Print", done: true },
    ],
    recipes: [
      { name: "Quick Ramen", tags: ["15 min"], time: 12, servings: 1, ready: 0.9 },
      { name: "Sheet-pan Tofu", tags: ["Vegan"], time: 35, servings: 2, ready: 0.55 },
    ],
    filaments: [
      { brand: "Polymaker", color: "Galaxy Black", mat: "PLA", pct: 78, weight: "780g" },
      { brand: "Prusament", color: "Mystic Brown", mat: "PETG", pct: 30, weight: "300g" },
      { brand: "eSun",      color: "Cool White",   mat: "PLA+", pct: 100, weight: "1.0kg" },
      { brand: "Bambu",     color: "Sakura Pink",  mat: "PLA",  pct: 6,   weight: "60g" },
      { brand: "ColorFabb",  color: "Forest",       mat: "PETG", pct: 55,  weight: "550g" },
    ],
    subscriptions: [
      { name: "Onshape Pro",   cat: "CAD",     amt: 25.00, freq: "monthly", in: 2 },
      { name: "Bambu Studio+", cat: "Slicer",  amt: 4.99,  freq: "monthly", in: 6 },
      { name: "Github Copilot", cat: "Dev",    amt: 10.00, freq: "monthly", in: 19 },
    ],
    chores: [
      { name: "Lubricate X axis",    who: "Devon", due: "Today",   done: false, repeat: "Monthly" },
      { name: "Clean print bed",     who: "Devon", due: "Today",   done: true,  repeat: "Daily" },
      { name: "Order PEI sheet",     who: "Sam",   due: "Tomorrow", done: false, repeat: "—" },
    ],
    notifications: [
      { kind: "warning", title: "Sakura Pink is at 6%", meta: "Filament · 8 min ago" },
      { kind: "info",    title: "Onshape Pro renews in 2 days", meta: "Subscriptions · 1 h ago" },
      { kind: "success", title: "Print job “mount-v3.gcode” finished", meta: "Print log · 3 h ago" },
    ],
  },
};

window.HOOMI_DATA = DATA;
