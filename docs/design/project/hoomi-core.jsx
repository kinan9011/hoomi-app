const { useState, useEffect, useRef, useContext, createContext, useMemo } = React;
const HCtx = createContext(null);
const useH = () => useContext(HCtx);

const HMODULES = [
  { id: 'items', name: 'Items', icon: 'inventory_2', hue: 255, group: 'Home', core: true, desc: 'Everything you own, with photos and where it is' },
  { id: 'locations', name: 'Rooms', icon: 'meeting_room', hue: 175, group: 'Home', core: true, desc: 'Rooms, shelves and boxes in your home' },
  { id: 'tags', name: 'Tags', icon: 'sell', hue: 305, group: 'Home', core: true, desc: 'Labels to group things your way' },
  { id: 'maintenance', name: 'Maintenance', icon: 'build', hue: 45, group: 'Home', desc: 'Reminders to clean, service and repair' },
  { id: 'calendar', name: 'Calendar', icon: 'calendar_month', hue: 10, group: 'Home', desc: 'All due dates in one place' },
  { id: 'pantry', name: 'Pantry', icon: 'kitchen', hue: 135, group: 'Food & shopping', desc: 'Food you have and when it expires' },
  { id: 'shopping', name: 'Shopping', icon: 'shopping_cart', hue: 25, group: 'Food & shopping', desc: 'Shared lists for the store' },
  { id: 'recipes', name: 'Recipes', icon: 'menu_book', hue: 60, group: 'Food & shopping', desc: 'Your recipes, and what you can cook now' },
  { id: 'supplies', name: 'Supplies', icon: 'cleaning_services', hue: 205, group: 'Food & shopping', desc: 'Soap, batteries, paper towels and more' },
  { id: 'expenses', name: 'Money', icon: 'account_balance_wallet', hue: 155, group: 'Money', desc: 'Spending, wallets and monthly budgets' },
  { id: 'subscriptions', name: 'Subscriptions', icon: 'autorenew', hue: 285, group: 'Money', desc: 'Streaming, insurance and other regular payments' },
  { id: 'utilities', name: 'Utilities', icon: 'bolt', hue: 88, group: 'Money', desc: 'Meter readings and bills for power, water, gas' },
  { id: 'reports', name: 'Reports', icon: 'bar_chart', hue: 230, group: 'Money', desc: 'Summaries and printable lists' },
  { id: 'wardrobe', name: 'Wardrobe', icon: 'checkroom', hue: 335, group: 'Hobbies', desc: 'Clothes, outfits and packing lists' },
  { id: 'printing', name: '3D printing', icon: 'view_in_ar', hue: 270, group: 'Hobbies', desc: 'Filament spools and printers' },
  { id: 'templates', name: 'Templates', icon: 'content_copy', hue: 215, group: 'Hobbies', desc: 'Reusable starting points for new items' },
];
const hmod = id => HMODULES.find(m => m.id === id);

const HPRESETS = {
  frost: { mode: 'light', accentHue: 340, bgStyle: 'blobs', blur: 26, opacity: 0.55, glassTint: 'neutral', cardStyle: 'glass', radius: 26, textSize: 'standard', barStyle: 'floating' },
  aurora: { mode: 'dark', accentHue: 290, bgStyle: 'blobs', blur: 30, opacity: 0.42, glassTint: 'accent', cardStyle: 'glass', radius: 22, textSize: 'standard', barStyle: 'floating' },
  daylight: { mode: 'light', accentHue: 185, bgStyle: 'gradient', blur: 14, opacity: 0.78, glassTint: 'accent', cardStyle: 'glass', radius: 18, textSize: 'large', barStyle: 'docked' },
};
const HHOME_PRESETS = {
  icons: () => [{ id: 'today', kind: 'widget', size: 'w' }, ...['items', 'pantry', 'shopping', 'expenses', 'maintenance', 'calendar', 'subscriptions', 'utilities', 'recipes', 'supplies', 'wardrobe', 'reports', 'tags'].map(id => ({ id, kind: 'icon' }))],
  widgets: () => [['pantry', 'w'], ['items', 's'], ['shopping', 's'], ['expenses', 'w'], ['maintenance', 's'], ['calendar', 's'], ['subscriptions', 's'], ['utilities', 's']].map(([id, size]) => ({ id, kind: 'widget', size })).concat(['recipes', 'supplies', 'wardrobe', 'reports'].map(id => ({ id, kind: 'icon' }))),
  mix: () => [{ id: 'today', kind: 'widget', size: 'w' }, { id: 'expenses', kind: 'widget', size: 's' }, { id: 'items', kind: 'icon' }, { id: 'pantry', kind: 'icon' }, { id: 'shopping', kind: 'icon' }, { id: 'maintenance', kind: 'icon' }, ...['calendar', 'subscriptions', 'utilities', 'recipes', 'supplies', 'wardrobe', 'reports', 'tags'].map(id => ({ id, kind: 'icon' }))],
};
const HBAR_PRESETS = { frost: ['locations', 'pantry', 'shopping'], aurora: ['locations', 'expenses', 'items'], daylight: ['items', 'pantry'] };
const useCols = (n, dn) => useH().desk ? (dn || n * 2) : n;
const HDEFAULT_ENABLED = ['items', 'locations', 'pantry', 'shopping', 'expenses', 'maintenance', 'calendar', 'subscriptions', 'utilities', 'recipes', 'supplies', 'wardrobe', 'tags', 'reports'];

const HROOMS = [
  { id: 'kitchen', name: 'Kitchen', icon: 'countertops', hue: 40, extra: 58, spots: ['Fridge', 'Counter', 'Pantry cupboard', 'Drawer by the oven'] },
  { id: 'living', name: 'Living room', icon: 'chair', hue: 205, extra: 34, spots: ['TV cabinet', 'Bookshelf', 'Sideboard'] },
  { id: 'bedroom', name: 'Bedroom', icon: 'bed', hue: 290, extra: 41, spots: ['Wardrobe', 'Nightstand', 'Under the bed'] },
  { id: 'garage', name: 'Garage', icon: 'garage', hue: 70, extra: 27, spots: ['Tool wall', 'Shelf 2', 'Floor'] },
  { id: 'office', name: 'Office', icon: 'desk', hue: 250, extra: 19, spots: ['Desk', 'Cupboard'] },
  { id: 'bath', name: 'Bathroom', icon: 'bathtub', hue: 190, extra: 22, spots: ['Mirror cabinet', 'Drawer'] },
  { id: 'kids', name: "Kids' room", icon: 'toys', hue: 330, extra: 36, spots: ['Toy box', 'Shelf'] },
  { id: 'basement', name: 'Basement', icon: 'stairs', hue: 20, extra: 12, spots: ['Shelf 1', 'Boxes'] },
];
const hroom = id => HROOMS.find(r => r.id === id);

const HITEMS = [
  { id: 1, name: 'Cordless drill', room: 'garage', spot: 'Tool wall', cat: 'Tools', icon: 'construction', value: 129, bought: 'Mar 2024', warranty: 'Mar 2027', qty: 1, status: 'lent', lentTo: 'Sam', lentSince: '7 Oct' },
  { id: 2, name: 'Espresso machine', room: 'kitchen', spot: 'Counter', cat: 'Appliances', icon: 'coffee_maker', value: 449, bought: 'Dec 2023', warranty: 'Dec 2025', qty: 1, status: 'service' },
  { id: 3, name: 'Wi-Fi router', room: 'office', spot: 'Desk', cat: 'Electronics', icon: 'router', value: 89, bought: 'Nov 2024', warranty: 'Nov 2026', qty: 1, status: 'warranty' },
  { id: 4, name: 'Television', room: 'living', spot: 'TV cabinet', cat: 'Electronics', icon: 'tv', value: 799, bought: 'Jun 2023', warranty: 'Jun 2026', qty: 1, status: 'ok' },
  { id: 5, name: 'Robot vacuum', room: 'living', spot: 'Sideboard', cat: 'Appliances', icon: 'mop', value: 299, bought: 'Feb 2025', warranty: 'Feb 2027', qty: 1, status: 'ok' },
  { id: 6, name: 'Winter jacket', room: 'bedroom', spot: 'Wardrobe', cat: 'Clothing', icon: 'checkroom', value: 180, bought: 'Oct 2024', qty: 1, status: 'ok' },
  { id: 7, name: 'Camping tent', room: 'basement', spot: 'Shelf 1', cat: 'Outdoor', icon: 'camping', value: 220, bought: 'May 2022', qty: 1, status: 'ok' },
  { id: 8, name: 'Kids bike', room: 'garage', spot: 'Floor', cat: 'Outdoor', icon: 'pedal_bike', value: 150, bought: 'Apr 2025', qty: 1, status: 'ok' },
  { id: 9, name: 'Sewing machine', room: 'office', spot: 'Cupboard', cat: 'Hobby', icon: 'content_cut', value: 260, bought: 'Jan 2021', qty: 1, status: 'ok' },
  { id: 10, name: 'Board games', room: 'kids', spot: 'Shelf', cat: 'Toys', icon: 'extension', value: 60, bought: '', qty: 7, status: 'ok' },
  { id: 11, name: 'Hair dryer', room: 'bath', spot: 'Drawer', cat: 'Appliances', icon: 'air', value: 45, bought: 'Aug 2023', qty: 1, status: 'ok' },
];
const HSTATUS = {
  lent: it => ({ tone: 'info', icon: 'handshake', label: 'Lent to ' + it.lentTo }),
  service: () => ({ tone: 'warn', icon: 'build', label: 'Service due' }),
  warranty: () => ({ tone: 'warn', icon: 'verified_user', label: 'Warranty ends soon' }),
};

const HPANTRY = [
  { id: 1, name: 'Spinach', icon: 'eco', store: 'Fridge', qty: 1, unit: 'bag', days: -1 },
  { id: 2, name: 'Milk', icon: 'local_drink', store: 'Fridge', qty: 2, unit: 'L', days: 1 },
  { id: 3, name: 'Bread', icon: 'bakery_dining', store: 'Cupboard', qty: 1, unit: 'loaf', days: 2 },
  { id: 4, name: 'Eggs', icon: 'egg', store: 'Fridge', qty: 6, unit: '', days: 3 },
  { id: 5, name: 'Greek yogurt', icon: 'icecream', store: 'Fridge', qty: 4, unit: 'cups', days: 6 },
  { id: 6, name: 'Cheddar', icon: 'lunch_dining', store: 'Fridge', qty: 1, unit: 'block', days: 12 },
  { id: 7, name: 'Chicken breast', icon: 'set_meal', store: 'Freezer', qty: 2, unit: 'packs', days: 40 },
  { id: 8, name: 'Frozen peas', icon: 'grain', store: 'Freezer', qty: 1, unit: 'bag', days: 120 },
  { id: 9, name: 'Rice', icon: 'rice_bowl', store: 'Cupboard', qty: 1, unit: 'kg', days: 220 },
  { id: 10, name: 'Pasta', icon: 'ramen_dining', store: 'Cupboard', qty: 3, unit: 'packs', days: 300 },
  { id: 11, name: 'Olive oil', icon: 'water_full', store: 'Cupboard', qty: 1, unit: 'bottle', days: 360 },
];
const HSHOP = [
  { id: 1, name: 'Bananas', qty: '6', aisle: 'Fruit & veg', done: false },
  { id: 2, name: 'Spinach', qty: '1 bag', aisle: 'Fruit & veg', done: false },
  { id: 3, name: 'Apples', qty: '1 kg', aisle: 'Fruit & veg', done: true },
  { id: 4, name: 'Milk', qty: '2 L', aisle: 'Dairy', done: false },
  { id: 5, name: 'Butter', qty: '1', aisle: 'Dairy', done: false },
  { id: 6, name: 'Bread', qty: '1 loaf', aisle: 'Bakery', done: false },
  { id: 7, name: 'Coffee beans', qty: '500 g', aisle: 'Pantry', done: false },
  { id: 8, name: 'Dish soap', qty: '1', aisle: 'Household', done: true },
  { id: 9, name: 'Toilet paper', qty: '12 rolls', aisle: 'Household', done: false },
];
const HWALLETS = [
  { id: 'joint', name: 'Joint account', icon: 'account_balance', bal: 2340.5 },
  { id: 'cash', name: 'Cash', icon: 'payments', bal: 120 },
  { id: 'card', name: 'Credit card', icon: 'credit_card', bal: -310.2 },
];
const HBUDGETS = [
  { name: 'Groceries', icon: 'shopping_basket', spent: 432, limit: 600 },
  { name: 'Home & utilities', icon: 'bolt', spent: 210, limit: 400 },
  { name: 'Eating out', icon: 'restaurant', spent: 255, limit: 240 },
  { name: 'Kids', icon: 'child_care', spent: 140, limit: 300 },
];
const HTX = [
  { id: 1, payee: 'Supermarket', cat: 'Groceries', icon: 'shopping_basket', amt: -64.2, date: 'Today' },
  { id: 2, payee: 'Electricity bill', cat: 'Home & utilities', icon: 'bolt', amt: -82, date: 'Yesterday' },
  { id: 3, payee: 'Salary', cat: 'Income', icon: 'payments', amt: 3200, date: '15 Oct' },
  { id: 4, payee: 'Pizza place', cat: 'Eating out', icon: 'restaurant', amt: -38.5, date: '14 Oct' },
  { id: 5, payee: 'Pharmacy', cat: 'Health', icon: 'medication', amt: -12.9, date: '13 Oct' },
];
const HATTENTION = [
  { id: 'a1', mod: 'pantry', title: '3 foods expire soon', sub: 'Milk, Bread, Eggs', action: 'See', go: { n: 'pantry' } },
  { id: 'a2', mod: 'maintenance', title: 'Descale the espresso machine', sub: 'Due in 5 days', action: 'Done' },
  { id: 'a3', mod: 'subscriptions', title: 'Streaming renews tomorrow', sub: '€12.99 from Joint account', action: 'OK' },
  { id: 'a4', mod: 'items', title: 'Drill is still with Sam', sub: 'Lent 12 days ago', action: 'Open', go: { n: 'item', p: { id: 1 } } },
];

const eur = (n, sign) => (sign && n > 0 ? '+' : n < 0 ? '−' : '') + '€' + Math.abs(n).toLocaleString('en-GB', { minimumFractionDigits: n % 1 ? 2 : 0, maximumFractionDigits: 2 });

function makeT(s) {
  const h = s.accentHue, d = s.mode === 'dark';
  const sc = { standard: 1, large: 1.12, xl: 1.25 }[s.textSize] || 1;
  const gb = s.glassTint === 'accent' ? (d ? `0.3 0.06 ${h}` : `0.975 0.03 ${h}`) : (d ? `0.25 0.012 ${h}` : `0.995 0.004 ${h}`);
  const rim = d ? 'oklch(1 0 0 / 0.13)' : 'oklch(1 0 0 / 0.75)';
  const hair = d ? 'oklch(1 0 0 / 0.12)' : `oklch(0.3 0.03 ${h} / 0.12)`;
  const shadow = d ? '0 10px 30px oklch(0 0 0 / 0.35)' : `0 10px 30px oklch(0.35 0.08 ${h} / 0.10)`;
  const bf = `blur(${s.blur}px) saturate(170%)`;
  const glassOf = (a, blur) => ({ background: `oklch(${gb} / ${a})`, backdropFilter: `blur(${blur}px) saturate(170%)`, WebkitBackdropFilter: `blur(${blur}px) saturate(170%)`, border: `1px solid ${rim}`, boxShadow: shadow });
  const card = s.cardStyle === 'glass' ? glassOf(s.opacity, s.blur)
    : s.cardStyle === 'solid' ? { background: d ? `oklch(0.23 0.015 ${h})` : `oklch(0.995 0.003 ${h})`, border: `1px solid ${hair}`, boxShadow: d ? 'none' : `0 2px 10px oklch(0.35 0.05 ${h} / 0.07)` }
    : { background: `oklch(${gb} / 0.14)`, border: `1.5px solid ${d ? 'oklch(1 0 0 / 0.3)' : `oklch(0.3 0.03 ${h} / 0.24)`}` };
  const tone = (hue, c = 0.14) => ({ fg: d ? `oklch(0.82 ${c} ${hue})` : `oklch(0.47 ${c} ${hue})`, bg: d ? `oklch(0.36 0.08 ${hue} / 0.6)` : `oklch(0.93 0.05 ${hue} / 0.9)` });
  return {
    d, h, r: s.radius, f: n => Math.round(n * sc * 10) / 10, sc,
    ink: d ? `oklch(0.97 0.005 ${h})` : `oklch(0.2 0.02 ${h})`,
    inkSoft: d ? `oklch(0.84 0.01 ${h})` : `oklch(0.38 0.02 ${h})`,
    inkMuted: d ? `oklch(0.72 0.015 ${h})` : `oklch(0.48 0.02 ${h})`,
    hair, rim, card, bf,
    sheet: glassOf(Math.max(s.opacity, 0.84), Math.max(s.blur, 24)),
    bar: glassOf(Math.max(s.opacity, 0.72), Math.max(s.blur, 20)),
    accent: d ? `oklch(0.76 0.15 ${h})` : `oklch(0.56 0.18 ${h})`,
    accentInk: d ? `oklch(0.2 0.04 ${h})` : '#fff',
    accentSoft: d ? `oklch(0.4 0.1 ${h} / 0.6)` : `oklch(0.91 0.06 ${h} / 0.9)`,
    accentText: d ? `oklch(0.9 0.08 ${h})` : `oklch(0.42 0.16 ${h})`,
    field: d ? 'oklch(1 0 0 / 0.08)' : 'oklch(1 0 0 / 0.65)',
    ok: tone(150), warn: tone(70, 0.13), danger: tone(25, 0.17), info: tone(240, 0.12),
    modTone: hue => tone(hue, 0.13),
  };
}

function I({ n, s = 22, fill, c, style }) {
  return <span className="material-symbols-rounded" aria-hidden="true" style={{ fontSize: s, lineHeight: 1, color: c, fontVariationSettings: `'FILL' ${fill ? 1 : 0}, 'wght' 500, 'GRAD' 0, 'opsz' 24`, flexShrink: 0, display: 'inline-block', width: s, height: s, overflow: 'hidden', ...style }}>{n}</span>;
}

function HBg() {
  const { T, s } = useH();
  const h = s.accentHue, d = T.d;
  const base = d ? `oklch(0.17 0.03 ${h})` : `oklch(0.965 0.014 ${h})`;
  if (s.bgStyle === 'plain') return <div style={{ position: 'absolute', inset: 0, background: base }}></div>;
  if (s.bgStyle === 'gradient') return <div style={{ position: 'absolute', inset: 0, background: `linear-gradient(170deg, ${d ? `oklch(0.27 0.08 ${h})` : `oklch(0.9 0.06 ${h})`} 0%, ${base} 48%, ${d ? `oklch(0.24 0.07 ${h + 70})` : `oklch(0.92 0.05 ${h + 70})`} 100%)` }}></div>;
  const { desk } = useH();
  const blobs = desk ? [['-8%', '-20%', 760, h], ['58%', '-5%', 640, h + 55], ['18%', '48%', 720, h - 65], ['72%', '55%', 620, h + 140]] : [[-110, -70, 380, h], [190, 150, 320, h + 55], [-90, 470, 360, h - 65], [170, 640, 320, h + 140]];
  return (
    <div style={{ position: 'absolute', inset: 0, background: base, overflow: 'hidden' }}>
      {blobs.map(([x, y, z, hue], i) => (
        <div key={i} className="hm-drift" style={{ position: 'absolute', left: x, top: y, width: z, height: z, borderRadius: '50%', animationDelay: `${-i * 4}s`, background: `radial-gradient(circle at 50% 50%, ${d ? `oklch(0.5 0.2 ${hue} / 0.75)` : `oklch(0.83 0.13 ${hue} / 0.9)`} 0%, transparent 68%)` }}></div>
      ))}
    </div>
  );
}

function Glass({ children, style, onClick, pad = 16, r, ...rest }) {
  const { T } = useH();
  return <div onClick={onClick} {...rest} style={{ ...T.card, borderRadius: r ?? T.r, padding: pad, cursor: onClick ? 'pointer' : undefined, ...style }}>{children}</div>;
}

function Btn({ kind = 'primary', icon, children, onClick, full, sm, style }) {
  const { T } = useH();
  const k = {
    primary: { background: T.accent, color: T.accentInk, border: 'none' },
    tonal: { background: T.accentSoft, color: T.accentText, border: 'none' },
    glass: { ...T.card, color: T.ink },
    ghost: { background: 'transparent', color: T.accentText, border: 'none' },
    danger: { background: T.danger.bg, color: T.danger.fg, border: 'none' },
  }[kind];
  return (
    <button onClick={onClick} className="hm-press" style={{ ...k, minHeight: sm ? 40 : 50, padding: sm ? '0 14px' : '0 20px', borderRadius: 999, display: 'inline-flex', alignItems: 'center', justifyContent: 'center', gap: 8, fontFamily: 'inherit', fontWeight: 700, fontSize: T.f(sm ? 14 : 15.5), width: full ? '100%' : undefined, cursor: 'pointer', whiteSpace: 'nowrap', ...style }}>
      {icon && <I n={icon} s={sm ? 18 : 20} />}{children != null && children !== '' && <span>{children}</span>}
    </button>
  );
}

function IconBtn({ n, onClick, label, badge, accent, size = 44 }) {
  const { T } = useH();
  return (
    <button aria-label={label} title={label} onClick={onClick} className="hm-press" style={{ ...(accent ? { background: T.accent, border: 'none', boxShadow: `0 6px 18px oklch(0.55 0.18 ${T.h} / 0.35)` } : T.bar), width: size, height: size, borderRadius: 999, display: 'grid', placeItems: 'center', color: accent ? T.accentInk : T.ink, cursor: 'pointer', position: 'relative', padding: 0, flexShrink: 0 }}>
      <I n={n} s={22} />
      {badge ? <span style={{ position: 'absolute', top: 6, right: 7, width: 9, height: 9, borderRadius: 9, background: T.danger.fg, border: `2px solid ${T.d ? '#222' : '#fff'}` }}></span> : null}
    </button>
  );
}

function Chip({ on, children, icon, onClick }) {
  const { T } = useH();
  return (
    <button onClick={onClick} className="hm-press" style={{ ...(on ? { background: T.accent, color: T.accentInk, border: '1px solid transparent' } : { ...T.card, boxShadow: 'none', color: T.ink }), height: 40, padding: '0 15px', borderRadius: 999, display: 'inline-flex', alignItems: 'center', gap: 6, fontFamily: 'inherit', fontWeight: 600, fontSize: T.f(14), cursor: 'pointer', whiteSpace: 'nowrap', flexShrink: 0 }}>
      {icon && <I n={icon} s={18} fill={on} />}<span>{children}</span>
    </button>
  );
}

function Pill({ tone = 'info', icon, children }) {
  const { T } = useH();
  const t = T[tone];
  return <span style={{ display: 'inline-flex', alignItems: 'center', gap: 5, background: t.bg, color: t.fg, borderRadius: 999, padding: '4px 10px 4px 8px', fontSize: T.f(12.5), fontWeight: 700, whiteSpace: 'nowrap' }}>{icon && <I n={icon} s={15} fill />}<span>{children}</span></span>;
}

function ModIcon({ m, size = 52, icon }) {
  const { T } = useH();
  const mm = typeof m === 'string' ? hmod(m) : m;
  const hue = mm ? mm.hue : 0;
  return (
    <div style={{ width: size, height: size, borderRadius: Math.min(size * 0.34, T.r * size / 52), background: `linear-gradient(150deg, oklch(0.8 0.13 ${hue}), oklch(0.6 0.17 ${hue}))`, display: 'grid', placeItems: 'center', color: '#fff', flexShrink: 0, boxShadow: `inset 0 1px 0 oklch(1 0 0 / 0.35), 0 4px 12px oklch(0.5 0.15 ${hue} / 0.28)` }}>
      <I n={icon || mm.icon} s={Math.round(size * 0.5)} fill />
    </div>
  );
}

function Toggle({ on, onChange, label }) {
  const { T } = useH();
  return (
    <button role="switch" aria-checked={on} aria-label={label} onClick={e => { e.stopPropagation(); onChange(!on); }} style={{ width: 54, height: 32, borderRadius: 99, border: 'none', padding: 3, background: on ? T.accent : (T.d ? 'oklch(1 0 0 / 0.18)' : 'oklch(0.3 0.02 0 / 0.16)'), cursor: 'pointer', display: 'flex', justifyContent: on ? 'flex-end' : 'flex-start', transition: 'background .2s', flexShrink: 0 }}>
      <span style={{ width: 26, height: 26, borderRadius: 99, background: '#fff', boxShadow: '0 1px 4px oklch(0 0 0 / 0.25)', display: 'grid', placeItems: 'center', color: T.accent }}>{on && <I n="check" s={16} />}</span>
    </button>
  );
}

function Seg({ options, value, onChange }) {
  const { T } = useH();
  return (
    <div style={{ display: 'flex', gap: 4, padding: 4, borderRadius: 999, background: T.field, border: `1px solid ${T.hair}` }}>
      {options.map(o => (
        <button key={o.v} onClick={() => onChange(o.v)} style={{ flex: 1, minHeight: 42, border: 'none', borderRadius: 999, background: value === o.v ? T.accent : 'transparent', color: value === o.v ? T.accentInk : T.ink, fontFamily: 'inherit', fontWeight: 700, fontSize: T.f(13.5), display: 'flex', alignItems: 'center', justifyContent: 'center', gap: 6, cursor: 'pointer', padding: '0 6px' }}>
          {o.icon && <I n={o.icon} s={18} fill={value === o.v} />}{o.l}
        </button>
      ))}
    </div>
  );
}

function Field({ value, onChange, placeholder, icon, autoFocus, onEnter, type }) {
  const { T } = useH();
  return (
    <label style={{ display: 'flex', alignItems: 'center', gap: 10, minHeight: 52, padding: '0 16px', borderRadius: 999, background: T.field, border: `1px solid ${T.hair}`, color: T.inkMuted }}>
      {icon && <I n={icon} s={22} />}
      <input autoFocus={autoFocus} type={type || 'text'} value={value} onChange={e => onChange(e.target.value)} onKeyDown={e => e.key === 'Enter' && onEnter && onEnter()} placeholder={placeholder} style={{ flex: 1, minWidth: 0, border: 'none', outline: 'none', background: 'transparent', color: T.ink, fontFamily: 'inherit', fontSize: T.f(16), fontWeight: 500 }} />
      {value && <button aria-label="Clear" onClick={e => { e.preventDefault(); onChange(''); }} style={{ border: 'none', background: 'transparent', color: T.inkMuted, cursor: 'pointer', padding: 0, display: 'grid' }}><I n="cancel" s={20} fill /></button>}
    </label>
  );
}

function SecTitle({ children, action, onAction, style }) {
  const { T } = useH();
  return (
    <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', margin: '26px 4px 12px', ...style }}>
      <h3 style={{ margin: 0, fontSize: T.f(18), fontWeight: 800, color: T.ink, letterSpacing: -0.2 }}>{children}</h3>
      {action && <button onClick={onAction} style={{ border: 'none', background: 'transparent', color: T.accentText, fontFamily: 'inherit', fontWeight: 700, fontSize: T.f(14), cursor: 'pointer', padding: '6px 2px' }}>{action}</button>}
    </div>
  );
}

function BigTitle({ title, sub, mod }) {
  const { T } = useH();
  return (
    <div style={{ display: 'flex', alignItems: 'center', gap: 14, margin: '4px 4px 18px' }}>
      {mod && <ModIcon m={mod} size={48} />}
      <div style={{ minWidth: 0 }}>
        <h1 style={{ margin: 0, fontSize: T.f(30), lineHeight: 1.1, fontWeight: 800, color: T.ink, letterSpacing: -0.6, textWrap: 'pretty' }}>{title}</h1>
        {sub && <div style={{ marginTop: 4, fontSize: T.f(15), color: T.inkSoft, fontWeight: 500 }}>{sub}</div>}
      </div>
    </div>
  );
}

function Row({ left, title, sub, right, onClick, divider }) {
  const { T } = useH();
  return (
    <div onClick={onClick} className={onClick ? 'hm-row' : undefined} style={{ display: 'flex', alignItems: 'center', gap: 14, padding: '12px 4px', minHeight: 56, cursor: onClick ? 'pointer' : undefined, borderTop: divider ? `1px solid ${T.hair}` : 'none' }}>
      {left}
      <div style={{ flex: 1, minWidth: 0 }}>
        <div style={{ fontSize: T.f(16), fontWeight: 700, color: T.ink, overflow: 'hidden', textOverflow: 'ellipsis' }}>{title}</div>
        {sub && <div style={{ fontSize: T.f(14), color: T.inkSoft, marginTop: 2 }}>{sub}</div>}
      </div>
      {right}
    </div>
  );
}

function Thumb({ icon, hue, size = 52 }) {
  const { T } = useH();
  const t = T.modTone(hue);
  return <div style={{ width: size, height: size, borderRadius: Math.min(size * 0.3, T.r * 0.7), background: t.bg, color: t.fg, display: 'grid', placeItems: 'center', flexShrink: 0 }}><I n={icon} s={size * 0.48} fill /></div>;
}

function Placeholder({ label, h = 200, r }) {
  const { T } = useH();
  const a = T.d ? 'oklch(1 0 0 / 0.06)' : `oklch(0.5 0.05 ${T.h} / 0.08)`;
  const b = T.d ? 'oklch(1 0 0 / 0.02)' : `oklch(0.5 0.05 ${T.h} / 0.03)`;
  return <div style={{ height: h, borderRadius: r ?? T.r, background: `repeating-linear-gradient(135deg, ${a} 0 10px, ${b} 10px 20px)`, border: `1px solid ${T.hair}`, display: 'grid', placeItems: 'center', color: T.inkMuted, fontFamily: 'ui-monospace, Menlo, monospace', fontSize: 12 }}>{label}</div>;
}

function Bar({ v, hue, h = 10 }) {
  const { T } = useH();
  const over = v > 1;
  return <div style={{ height: h, borderRadius: 99, background: T.d ? 'oklch(1 0 0 / 0.12)' : `oklch(0.3 0.02 ${T.h} / 0.1)`, overflow: 'hidden' }}><div style={{ width: `${Math.min(v, 1) * 100}%`, height: '100%', borderRadius: 99, background: over ? T.danger.fg : hue != null ? `oklch(0.65 0.16 ${hue})` : T.accent, transition: 'width .4s' }}></div></div>;
}

function TopBar({ left = 'menu', title, right }) {
  const { T, nav, desk } = useH();
  if (desk) return (
    <div style={{ display: 'flex', alignItems: 'center', gap: 10, padding: '22px 32px 14px', position: 'relative', zIndex: 3 }}>
      {(left === 'back' || left === 'close') && <Btn kind="glass" sm icon={left === 'back' ? 'arrow_back' : 'close'} onClick={nav.back}>{left === 'back' ? 'Back' : 'Cancel'}</Btn>}
      <div style={{ flex: 1, fontWeight: 700, fontSize: T.f(16), color: T.ink }}>{title}</div>
      {right && <div style={{ display: 'flex', gap: 8 }}>{right}</div>}
      <button onClick={nav.openSearch} style={{ ...T.bar, display: 'flex', alignItems: 'center', gap: 10, height: 44, width: 280, padding: '0 8px 0 14px', borderRadius: 999, color: T.inkMuted, fontFamily: 'inherit', fontSize: T.f(14.5), cursor: 'pointer' }}><I n="search" s={20} /><span style={{ flex: 1, textAlign: 'left' }}>Search anything</span><kbd style={{ fontFamily: 'inherit', fontSize: 12, fontWeight: 700, padding: '3px 8px', borderRadius: 8, background: T.field, border: `1px solid ${T.hair}`, color: T.inkSoft }}>⌘K</kbd></button>
      <IconBtn n="notifications" label="Notifications" badge onClick={() => nav.tab('notifications')} />
      <Btn icon="add" onClick={() => nav.sheet('quickadd')}>Add</Btn>
    </div>
  );
  return (
    <div style={{ display: 'flex', alignItems: 'center', gap: 10, padding: '56px 16px 10px', position: 'relative', zIndex: 3 }}>
      {left === 'menu' && <IconBtn n="menu" label="Open menu" onClick={nav.openDrawer} />}
      {left === 'back' && <IconBtn n="arrow_back" label="Back" onClick={nav.back} />}
      {left === 'close' && <IconBtn n="close" label="Close" onClick={nav.back} />}
      <div style={{ flex: 1, textAlign: 'center', fontWeight: 700, fontSize: T.f(16), color: T.ink, overflow: 'hidden', textOverflow: 'ellipsis', whiteSpace: 'nowrap' }}>{title}</div>
      <div style={{ display: 'flex', gap: 8 }}>{right || <IconBtn n="search" label="Search" onClick={nav.openSearch} />}</div>
    </div>
  );
}

function Screen({ children, top, bar = true, pad = 16 }) {
  const { desk } = useH();
  return (
    <div style={{ position: 'absolute', inset: 0, display: 'flex', flexDirection: 'column' }}>
      {top}
      <div className="hm-scroll" style={{ flex: 1, overflowY: 'auto', overflowX: 'hidden', padding: desk ? '0 32px 56px' : `0 ${pad}px ${bar ? 130 : 40}px` }}>{desk ? <div style={{ maxWidth: 1120, margin: '0 auto' }}>{children}</div> : children}</div>
    </div>
  );
}

function BottomBar({ active }) {
  const { T, s, nav } = useH();
  const tabs = [{ id: 'home', l: 'Home', icon: 'home' }, ...s.barSlots.filter(p => s.enabled.includes(p)).slice(0, 3).map(p => ({ id: p, l: hmod(p).name, icon: hmod(p).icon })), { id: 'more', l: 'More', icon: 'more_horiz' }];
  const floating = s.barStyle === 'floating';
  const tabEls = tabs.map(t => {
    const on = active === t.id;
    return (
      <button key={t.id} onClick={() => nav.tab(t.id)} aria-current={on ? 'page' : undefined} style={{ flex: 1, minWidth: 0, border: 'none', background: 'transparent', display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 3, padding: '7px 0 6px', cursor: 'pointer', color: on ? T.accentText : T.inkSoft, fontFamily: 'inherit' }}>
        <span style={{ width: 52, height: 30, borderRadius: 99, display: 'grid', placeItems: 'center', background: on ? T.accentSoft : 'transparent', transition: 'background .2s' }}><I n={t.icon} s={23} fill={on} /></span>
        <span style={{ fontSize: Math.min(T.f(11.5), 13), fontWeight: on ? 800 : 600, whiteSpace: 'nowrap', overflow: 'hidden', textOverflow: 'ellipsis', maxWidth: '100%' }}>{t.l}</span>
      </button>
    );
  });
  const scan = (
    <button onClick={() => nav.go('scan')} aria-label="Scan a code" className="hm-press" style={{ width: 62, height: 62, borderRadius: 999, border: 'none', background: `linear-gradient(160deg, ${T.accent}, oklch(${T.d ? 0.6 : 0.46} 0.18 ${T.h}))`, color: T.accentInk, display: 'grid', placeItems: 'center', cursor: 'pointer', boxShadow: `0 8px 22px oklch(0.55 0.18 ${T.h} / 0.45), inset 0 1px 0 oklch(1 0 0 / 0.35)`, flexShrink: 0 }}>
      <I n="qr_code_scanner" s={28} />
    </button>
  );
  if (floating) return (
    <div style={{ position: 'absolute', left: 12, right: 12, bottom: 26, display: 'flex', alignItems: 'center', gap: 10, zIndex: 20 }}>
      <nav style={{ ...T.bar, flex: 1, borderRadius: 999, display: 'flex', padding: '2px 6px' }}>{tabEls}</nav>
      {scan}
    </div>
  );
  return (
    <div style={{ position: 'absolute', left: 0, right: 0, bottom: 0, zIndex: 20 }}>
      <nav style={{ ...T.bar, borderRadius: `${Math.min(T.r, 24)}px ${Math.min(T.r, 24)}px 0 0`, borderBottom: 'none', borderLeft: 'none', borderRight: 'none', display: 'flex', alignItems: 'center', padding: '6px 10px 30px', gap: 4 }}>
        {tabEls}
        <div style={{ marginTop: -26 }}>{scan}</div>
      </nav>
    </div>
  );
}

function SheetFrame({ title, onClose, children, tall }) {
  const { T, desk } = useH();
  if (desk) return (
    <div style={{ position: 'absolute', inset: 0, zIndex: 60, display: 'grid', placeItems: 'center' }}>
      <div className="hm-fade" onClick={onClose} style={{ position: 'absolute', inset: 0, background: 'oklch(0.1 0.02 0 / 0.38)' }}></div>
      <div className="hm-up" role="dialog" aria-label={title} style={{ ...T.sheet, position: 'relative', width: 560, maxHeight: '82%', borderRadius: T.r + 6, padding: '20px 24px 26px', display: 'flex', flexDirection: 'column' }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: 10, marginBottom: 16, flexShrink: 0 }}>
          <h2 style={{ flex: 1, margin: 0, fontSize: T.f(21), fontWeight: 800, color: T.ink }}>{title}</h2>
          <IconBtn n="close" label="Close" onClick={onClose} size={40} />
        </div>
        <div className="hm-scroll" style={{ overflowY: 'auto', margin: '0 -24px', padding: '0 24px' }}>{children}</div>
      </div>
    </div>
  );
  return (
    <div style={{ position: 'absolute', inset: 0, zIndex: 60, display: 'flex', flexDirection: 'column', justifyContent: 'flex-end' }}>
      <div className="hm-fade" onClick={onClose} style={{ position: 'absolute', inset: 0, background: 'oklch(0.1 0.02 0 / 0.38)' }}></div>
      <div className="hm-up" role="dialog" aria-label={title} style={{ ...T.sheet, position: 'relative', borderRadius: `${T.r + 8}px ${T.r + 8}px 0 0`, padding: '10px 18px 36px', maxHeight: tall ? '90%' : '84%', minHeight: tall ? '70%' : undefined, display: 'flex', flexDirection: 'column' }}>
        <div style={{ width: 40, height: 5, borderRadius: 9, background: T.hair, margin: '0 auto 10px', flexShrink: 0 }}></div>
        <div style={{ display: 'flex', alignItems: 'center', gap: 10, marginBottom: 14, flexShrink: 0 }}>
          <h2 style={{ flex: 1, margin: 0, fontSize: T.f(21), fontWeight: 800, color: T.ink }}>{title}</h2>
          <IconBtn n="close" label="Close" onClick={onClose} size={40} />
        </div>
        <div className="hm-scroll" style={{ overflowY: 'auto', margin: '0 -18px', padding: '0 18px' }}>{children}</div>
      </div>
    </div>
  );
}

function Drawer() {
  const { T, s, nav, route } = useH();
  const mods = s.enabled.filter(id => id !== 'items' && id !== 'locations').map(hmod);
  const item = (id, l, icon, onClick, m) => {
    const on = route.n === id;
    return (
      <button key={id} onClick={onClick} className="hm-row" style={{ display: 'flex', alignItems: 'center', gap: 12, width: '100%', minHeight: 50, padding: '6px 10px', border: 'none', borderRadius: 14, background: on ? T.accentSoft : 'transparent', color: on ? T.accentText : T.ink, fontFamily: 'inherit', fontSize: T.f(15.5), fontWeight: 700, cursor: 'pointer', textAlign: 'left' }}>
        {m ? <ModIcon m={m} size={34} /> : <span style={{ width: 34, display: 'grid', placeItems: 'center' }}><I n={icon} s={24} fill={on} /></span>}{l}
      </button>
    );
  };
  return (
    <div style={{ position: 'absolute', inset: 0, zIndex: 70 }}>
      <div className="hm-fade" onClick={nav.closeDrawer} style={{ position: 'absolute', inset: 0, background: 'oklch(0.1 0.02 0 / 0.38)' }}></div>
      <aside className="hm-left" style={{ ...T.sheet, position: 'absolute', top: 0, bottom: 0, left: 0, width: 318, borderRadius: `0 ${T.r + 6}px ${T.r + 6}px 0`, padding: '58px 14px 20px', display: 'flex', flexDirection: 'column' }}>
        <button onClick={() => nav.toast('Switch household')} style={{ display: 'flex', alignItems: 'center', gap: 12, border: 'none', background: 'transparent', padding: '4px 6px 14px', cursor: 'pointer', fontFamily: 'inherit', textAlign: 'left' }}>
          <img src="assets/hoomi-logo.png" alt="" style={{ width: 44, height: 44, borderRadius: 14, background: T.d ? 'oklch(1 0 0 / 0.08)' : '#fff', padding: 4 }} />
          <div style={{ flex: 1 }}>
            <div style={{ fontWeight: 800, fontSize: T.f(17), color: T.ink }}>Becker home</div>
            <div style={{ fontSize: T.f(13), color: T.inkSoft }}>4 members · Switch</div>
          </div>
          <I n="unfold_more" c={T.inkMuted} />
        </button>
        <button onClick={() => { nav.closeDrawer(); nav.openSearch(); }} style={{ display: 'flex', alignItems: 'center', gap: 10, minHeight: 48, padding: '0 14px', borderRadius: 999, background: T.field, border: `1px solid ${T.hair}`, color: T.inkMuted, fontFamily: 'inherit', fontSize: T.f(15), cursor: 'pointer', marginBottom: 10 }}><I n="search" />Search anything</button>
        <div className="hm-scroll" style={{ flex: 1, overflowY: 'auto', margin: '0 -4px', padding: '0 4px' }}>
          {item('home', 'Home', 'home', () => nav.tab('home'))}
          {item('items', 'Items', 'inventory_2', () => nav.tab('items'))}
          {item('locations', 'Rooms', 'meeting_room', () => nav.tab('locations'))}
          <div style={{ fontSize: T.f(13), fontWeight: 700, color: T.inkMuted, margin: '16px 10px 6px' }}>Your apps</div>
          {mods.map(m => item(m.id, m.name, null, () => nav.tab(m.id), m))}
          <div style={{ height: 1, background: T.hair, margin: '12px 8px' }}></div>
          {item('modules', 'Add or remove apps', 'apps', () => nav.tab('modules'))}
          {item('appearance', 'Look & feel', 'palette', () => nav.tab('appearance'))}
          {item('more', 'Settings', 'settings', () => nav.tab('more'))}
        </div>
      </aside>
    </div>
  );
}

function Toast({ msg }) {
  const { T, desk } = useH();
  return <div className="hm-up" style={{ position: 'absolute', left: '50%', bottom: desk ? 32 : 110, transform: 'translateX(-50%)', zIndex: 90, background: T.d ? 'oklch(0.95 0.01 0)' : 'oklch(0.22 0.02 0)', color: T.d ? '#111' : '#fff', padding: '12px 18px', borderRadius: 999, fontWeight: 700, fontSize: T.f(14.5), display: 'flex', alignItems: 'center', gap: 8, whiteSpace: 'nowrap', boxShadow: '0 10px 30px oklch(0 0 0 / 0.25)' }}><I n="check_circle" s={20} fill />{msg}</div>;
}

Object.assign(window, { useState, useEffect, useRef, useMemo, HCtx, useH, HMODULES, hmod, HPRESETS, HHOME_PRESETS, HBAR_PRESETS, useCols, HDEFAULT_ENABLED, HROOMS, hroom, HITEMS, HSTATUS, HPANTRY, HSHOP, HWALLETS, HBUDGETS, HTX, HATTENTION, eur, makeT, I, HBg, Glass, Btn, IconBtn, Chip, Pill, ModIcon, Toggle, Seg, Field, SecTitle, BigTitle, Row, Thumb, Placeholder, Bar, TopBar, Screen, BottomBar, SheetFrame, Drawer, Toast });
