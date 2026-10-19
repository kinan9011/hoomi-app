function Tabs({ value, onChange, options }) {
  return <div style={{ marginBottom: 4 }}><Seg value={value} onChange={onChange} options={options} /></div>;
}

function MaintenanceScreen() {
  const { T, nav } = useH();
  const [tasks, setTasks] = useState(HTASKS);
  const done = t => { setTasks(ts => ts.filter(x => x.id !== t.id)); nav.toast('Done. Next one: ' + t.every.toLowerCase().replace('every ', 'in ')); };
  const when = d => d < 0 ? `${-d} days late` : d === 0 ? 'Today' : d === 1 ? 'Tomorrow' : `In ${d} days`;
  const groups = [['Late', t => t.due < 0, 'danger', 'error'], ['This week', t => t.due >= 0 && t.due <= 7, 'warn', 'schedule'], ['Later', t => t.due > 7, 'ok', 'event']];
  return (
    <React.Fragment>
      <Screen top={<TopBar />}>
        <BigTitle title="Maintenance" sub={`${tasks.filter(t => t.due <= 7).length} things to do this week`} mod="maintenance" />
        {tasks.length === 0 && <Glass style={{ textAlign: 'center' }}><I n="task_alt" s={40} c={T.ok.fg} /><div style={{ fontWeight: 800, fontSize: T.f(17), color: T.ink, marginTop: 6 }}>Nothing to do</div></Glass>}
        {groups.map(([g, f, tone, icon]) => {
          const rows = tasks.filter(f);
          if (!rows.length) return null;
          return (
            <div key={g}>
              <SecTitle>{g}</SecTitle>
              <Glass pad={0} style={{ padding: '2px 14px' }}>
                {rows.map((t, i) => <Row key={t.id} divider={i > 0} onClick={() => nav.go('task', { id: t.id })} left={<Thumb icon={t.icon} hue={45} size={46} />} title={t.name}
                  sub={<span style={{ display: 'flex', flexWrap: 'wrap', gap: 6, alignItems: 'center', marginTop: 4 }}><Pill tone={tone} icon={icon}>{when(t.due)}</Pill><span>{t.item} · {t.every}</span></span>}
                  right={<Btn kind="tonal" sm icon="check" onClick={e => { e.stopPropagation(); done(t); }}>Done</Btn>} />)}
              </Glass>
            </div>
          );
        })}
      </Screen>
      <Fab label="Add reminder" onClick={() => nav.sheet('quickform', { kind: 'reminder' })} />
    </React.Fragment>
  );
}

const HEVENTS = [
  { d: 17, mod: 'maintenance', t: 'Smoke alarm batteries', late: true }, { d: 19, mod: 'maintenance', t: 'Clean the dryer filter' },
  { d: 20, mod: 'subscriptions', t: 'Video streaming renews · €12.99' }, { d: 20, mod: 'pantry', t: 'Milk expires' }, { d: 21, mod: 'pantry', t: 'Bread expires' },
  { d: 24, mod: 'maintenance', t: 'Descale espresso machine' }, { d: 25, mod: 'utilities', t: 'Read the electricity meter' }, { d: 30, mod: 'expenses', t: 'Rent · €1,150' },
  { d: 1, mod: 'subscriptions', t: 'Phone plan · €25' }, { d: 8, mod: 'recipes', t: 'Meal plan: pasta night' }, { d: 12, mod: 'expenses', t: 'Car tax · €140' },
];

function CalendarScreen() {
  const { T, nav, desk } = useH();
  const [sel, setSel] = useState(19);
  const cells = [...Array(3).fill(null), ...Array.from({ length: 31 }, (_, i) => i + 1)];
  const evs = HEVENTS.filter(e => e.d === sel);
  const cal = (
    <Glass pad={14}>
      <div style={{ display: 'flex', alignItems: 'center', marginBottom: 10 }}>
        <IconBtn n="chevron_left" label="Previous month" size={40} onClick={() => nav.toast('September')} />
        <div style={{ flex: 1, textAlign: 'center', fontWeight: 800, fontSize: T.f(17), color: T.ink }}>October 2026</div>
        <IconBtn n="chevron_right" label="Next month" size={40} onClick={() => nav.toast('November')} />
      </div>
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(7, minmax(0,1fr))', gap: 4 }}>
        {['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'].map(d => <div key={d} style={{ textAlign: 'center', fontSize: T.f(12.5), fontWeight: 700, color: T.inkMuted, padding: '4px 0' }}>{d}</div>)}
        {cells.map((d, i) => {
          if (!d) return <div key={i}></div>;
          const de = HEVENTS.filter(e => e.d === d);
          const on = d === sel, today = d === 19;
          return (
            <button key={i} onClick={() => setSel(d)} aria-label={`${d} October, ${de.length} events`} style={{ height: desk ? 64 : 46, border: today && !on ? `2px solid ${T.accent}` : 'none', borderRadius: Math.min(T.r * 0.6, 14), background: on ? T.accent : 'transparent', color: on ? T.accentInk : T.ink, fontFamily: 'inherit', fontWeight: 700, fontSize: T.f(15), cursor: 'pointer', display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center', gap: 3, padding: 0 }}>
              {d}
              <span style={{ display: 'flex', gap: 3, height: 6 }}>{de.slice(0, 3).map((e, j) => <span key={j} style={{ width: 6, height: 6, borderRadius: 6, background: on ? T.accentInk : `oklch(0.65 0.16 ${hmod(e.mod).hue})` }}></span>)}</span>
            </button>
          );
        })}
      </div>
    </Glass>
  );
  const list = (
    <div>
      <SecTitle style={desk ? { marginTop: 0 } : undefined}>{sel === 19 ? 'Today' : sel === 20 ? 'Tomorrow' : `${sel} October`}</SecTitle>
      {evs.length === 0 ? <Glass style={{ color: T.inkSoft, fontSize: T.f(15), textAlign: 'center' }}>Nothing planned on this day.</Glass> :
        <Glass pad={0} style={{ padding: '2px 14px' }}>{evs.map((e, i) => <Row key={i} divider={i > 0} onClick={() => nav.tab(e.mod)} left={<ModIcon m={e.mod} size={42} />} title={e.t} sub={e.late ? <span style={{ color: T.danger.fg, fontWeight: 700 }}>Late</span> : hmod(e.mod).name} right={<I n="chevron_right" c={T.inkMuted} />} />)}</Glass>}
    </div>
  );
  return (
    <Screen top={<TopBar />}>
      <BigTitle title="Calendar" sub="Everything that's due, from every app" mod="calendar" />
      {desk ? <div style={{ display: 'grid', gridTemplateColumns: '1.5fr 1fr', gap: 20, alignItems: 'start' }}>{cal}{list}</div> : <React.Fragment>{cal}{list}</React.Fragment>}
    </Screen>
  );
}

function RecipesScreen() {
  const { T, nav, setData } = useH();
  const [f, setF] = useState('all');
  const c = useCols(2, 4);
  const recipes = HRECIPES;
  const shown = recipes.filter(r => f === 'all' || (f === 'ready' ? !r.missing.length : r.missing.length));
  const addMissing = r => { setData(d => ({ ...d, shop: [...r.missing.map((m, i) => ({ id: Date.now() + i, name: m, qty: '1', aisle: 'Pantry', done: false })), ...d.shop] })); nav.toast(`${r.missing.length} added to shopping`); };
  return (
    <Screen top={<TopBar />}>
      <BigTitle title="Recipes" sub="Based on what's in your pantry" mod="recipes" />
      <div style={{ display: 'flex', gap: 8, marginBottom: 16, flexWrap: 'wrap' }}>
        {[['all', 'All'], ['ready', 'Ready to cook'], ['miss', 'Missing a few things']].map(([v, l]) => <Chip key={v} on={f === v} onClick={() => setF(v)}>{l}</Chip>)}
      </div>
      <div style={{ display: 'grid', gridTemplateColumns: `repeat(${c}, minmax(0,1fr))`, gap: 12 }}>
        {shown.map(r => (
          <Glass key={r.name} pad={10} onClick={() => nav.go('recipe', { name: r.name })} className="hm-press" style={{ display: 'flex', flexDirection: 'column' }}>
            <Placeholder label="food photo" h={104} r={Math.max(T.r - 8, 6)} />
            <div style={{ fontWeight: 800, fontSize: T.f(15.5), color: T.ink, margin: '10px 2px 2px', lineHeight: 1.25 }}>{r.name}</div>
            <div style={{ fontSize: T.f(13), color: T.inkSoft, margin: '0 2px 8px', display: 'flex', alignItems: 'center', gap: 4 }}><I n="schedule" s={16} />{r.time} min</div>
            <div style={{ marginTop: 'auto' }}>{r.missing.length ? <div style={{ display: 'grid', gap: 8 }}><Pill tone="warn" icon="shopping_basket">Missing {r.missing.length}</Pill><Btn kind="tonal" sm full onClick={e => { e.stopPropagation(); addMissing(r); }}>Add to list</Btn></div> : <Pill tone="ok" icon="check_circle">Ready to cook</Pill>}</div>
          </Glass>
        ))}
      </div>
    </Screen>
  );
}

const HSUBS = [
  { name: 'Video streaming', icon: 'movie', price: 12.99, cycle: 'month', next: 'Tomorrow', soon: true },
  { name: 'Phone plan', icon: 'smartphone', price: 25, cycle: 'month', next: '1 Nov', soon: true },
  { name: 'Music', icon: 'headphones', price: 10.99, cycle: 'month', next: '3 Nov' },
  { name: 'Kids learning app', icon: 'child_care', price: 4.99, cycle: 'month', next: '5 Nov' },
  { name: 'Cloud storage', icon: 'cloud', price: 2.99, cycle: 'month', next: '8 Nov' },
  { name: 'Newspaper', icon: 'newspaper', price: 9.99, cycle: 'month', next: '12 Nov' },
  { name: 'Home insurance', icon: 'shield', price: 222, cycle: 'year', next: 'Mar 2027' },
];

function SubscriptionsScreen() {
  const { T, nav } = useH();
  const monthly = HSUBS.reduce((a, x) => a + (x.cycle === 'year' ? x.price / 12 : x.price), 0);
  const row = (x, i) => <Row key={x.name} divider={i > 0} onClick={() => nav.go('sub', { name: x.name })} left={<Thumb icon={x.icon} hue={285} size={44} />} title={x.name}
    sub={<span style={{ display: 'flex', gap: 6, alignItems: 'center', flexWrap: 'wrap', marginTop: 2 }}>{x.soon ? <Pill tone="warn" icon="event">{x.next}</Pill> : <span>Next: {x.next}</span>}</span>}
    right={<div style={{ textAlign: 'right' }}><div style={{ fontWeight: 800, fontSize: T.f(16), color: T.ink }}>{eur(x.price)}</div><div style={{ fontSize: T.f(12.5), color: T.inkSoft }}>a {x.cycle}</div></div>} />;
  return (
    <React.Fragment>
      <Screen top={<TopBar />}>
        <BigTitle title="Subscriptions" sub={`${HSUBS.length} regular payments`} mod="subscriptions" />
        <Glass pad={18}>
          <div style={{ fontSize: T.f(14.5), fontWeight: 700, color: T.inkSoft }}>You pay about</div>
          <div style={{ fontSize: T.f(38), fontWeight: 800, color: T.ink, letterSpacing: -1 }}>{eur(Math.round(monthly * 100) / 100)}<span style={{ fontSize: T.f(17), color: T.inkSoft, fontWeight: 700 }}> a month</span></div>
          <div style={{ fontSize: T.f(14.5), color: T.inkSoft, marginTop: 4 }}>That's about {eur(Math.round(monthly * 12))} a year.</div>
        </Glass>
        <SecTitle>Renewing soon</SecTitle>
        <Glass pad={0} style={{ padding: '2px 14px' }}>{HSUBS.filter(x => x.soon).map(row)}</Glass>
        <SecTitle>All subscriptions</SecTitle>
        <Glass pad={0} style={{ padding: '2px 14px' }}>{HSUBS.filter(x => !x.soon).map(row)}</Glass>
      </Screen>
      <Fab label="Add subscription" onClick={() => nav.sheet('quickform', { kind: 'sub' })} />
    </React.Fragment>
  );
}

const HMETERS = [
  { id: 'power', name: 'Electricity', icon: 'bolt', unit: 'kWh', now: 312, cost: 94, change: -8, hist: [340, 365, 330, 298, 320, 312], hue: 88 },
  { id: 'water', name: 'Water', icon: 'water_drop', unit: 'm³', now: 9.4, cost: 28, change: 3, hist: [8.9, 9.1, 9.5, 9.0, 9.2, 9.4], hue: 220 },
  { id: 'gas', name: 'Heating gas', icon: 'local_fire_department', unit: 'kWh', now: 640, cost: 71, change: 23, hist: [210, 180, 160, 260, 520, 640], hue: 30 },
];

function UtilitiesScreen() {
  const { T, nav } = useH();
  const c = useCols(1, 3);
  return (
    <Screen top={<TopBar />}>
      <BigTitle title="Utilities" sub="Power, water and heating this month" mod="utilities" />
      <div style={{ display: 'grid', gridTemplateColumns: `repeat(${c}, minmax(0,1fr))`, gap: 12 }}>
        {HMETERS.map(m => {
          const max = Math.max(...m.hist);
          return (
            <Glass key={m.id} pad={16} onClick={() => nav.go('meter', { id: m.id })} className="hm-press">
              <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
                <Thumb icon={m.icon} hue={m.hue} size={44} />
                <div style={{ flex: 1, fontWeight: 800, fontSize: T.f(17), color: T.ink }}>{m.name}</div>
                <Btn kind="tonal" sm icon="add" onClick={e => { e.stopPropagation(); nav.sheet('reading', { meter: m.id }); }}>Reading</Btn>
              </div>
              <div style={{ fontSize: T.f(28), fontWeight: 800, color: T.ink, marginTop: 14, letterSpacing: -0.5 }}>{m.now} {m.unit}</div>
              <div style={{ fontSize: T.f(14.5), color: T.inkSoft, marginTop: 2 }}>About {eur(m.cost)} so far · <span style={{ color: m.change < 0 ? T.ok.fg : T.warn.fg, fontWeight: 700 }}>{Math.abs(m.change)}% {m.change < 0 ? 'less' : 'more'} than September</span></div>
              <div style={{ display: 'flex', alignItems: 'flex-end', gap: 8, height: 80, marginTop: 14 }} aria-label="Last 6 months">
                {m.hist.map((v, i) => (
                  <div key={i} style={{ flex: 1, display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 4, height: '100%', justifyContent: 'flex-end' }}>
                    <div style={{ width: '100%', height: `${(v / max) * 60}px`, borderRadius: 6, background: i === 5 ? `oklch(0.66 0.16 ${m.hue})` : (T.d ? 'oklch(1 0 0 / 0.16)' : `oklch(0.5 0.05 ${m.hue} / 0.18)`) }}></div>
                    <span style={{ fontSize: 11, color: T.inkMuted, fontWeight: 700 }}>{['May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct'][i]}</span>
                  </div>
                ))}
              </div>
            </Glass>
          );
        })}
      </div>
    </Screen>
  );
}

function ReadingSheet({ meter = 'power' }) {
  const { T, nav } = useH();
  const [m, setM] = useState(meter);
  const [v, setV] = useState('');
  return (
    <SheetFrame title="Add a meter reading" onClose={nav.closeSheet}>
      <Seg value={m} onChange={setM} options={HMETERS.map(x => ({ v: x.id, l: x.name.split(' ')[0], icon: x.icon }))} />
      <div style={{ marginTop: 16 }}><Btn kind="glass" full icon="photo_camera" onClick={() => { setV('48213'); nav.toast('Found 48213 in the photo'); }}>Take a photo of the meter</Btn></div>
      <div style={{ fontSize: T.f(14), fontWeight: 700, color: T.inkSoft, margin: '16px 4px 8px' }}>Or type the number</div>
      <Field value={v} onChange={setV} placeholder="e.g. 48213" type="number" icon="speed" />
      <div style={{ marginTop: 18 }}><Btn full icon="check" onClick={() => { if (!v) return; nav.closeSheet(); nav.toast('Reading saved'); }}>Save reading</Btn></div>
    </SheetFrame>
  );
}

function ReportsScreen() {
  const { T, nav, data, desk } = useH();
  const byRoom = HROOMS.map(r => ({ r, v: data.items.filter(i => i.room === r.id).reduce((a, i) => a + i.value, 0) })).filter(x => x.v > 0).sort((a, b) => b.v - a.v);
  const total = byRoom.reduce((a, x) => a + x.v, 0), max = byRoom[0]?.v || 1;
  const card = (title, sub, children) => <Glass pad={16}><div style={{ fontWeight: 800, fontSize: T.f(17), color: T.ink }}>{title}</div>{sub && <div style={{ fontSize: T.f(14), color: T.inkSoft, margin: '2px 0 12px' }}>{sub}</div>}{children}</Glass>;
  return (
    <Screen top={<TopBar />}>
      <BigTitle title="Reports" sub="Simple summaries you can share or print" mod="reports" />
      <div style={{ display: 'grid', gridTemplateColumns: desk ? '1fr 1fr' : '1fr', gap: 12 }}>
        {card('What your things are worth', `${eur(total)} in total, by room`, byRoom.map(x => (
          <div key={x.r.id} style={{ display: 'grid', gridTemplateColumns: '110px 1fr 64px', alignItems: 'center', gap: 10, padding: '6px 0' }}>
            <span style={{ fontSize: T.f(14), fontWeight: 700, color: T.ink }}>{x.r.name}</span>
            <div style={{ height: 12, borderRadius: 9, background: `oklch(0.66 0.14 ${x.r.hue})`, width: `${(x.v / max) * 100}%` }}></div>
            <span style={{ fontSize: T.f(13.5), color: T.inkSoft, textAlign: 'right', fontWeight: 700 }}>{eur(x.v)}</span>
          </div>
        )))}
        {card('Spending this month', 'By budget', HBUDGETS.map(b => (
          <div key={b.name} style={{ padding: '6px 0' }}>
            <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: T.f(14), fontWeight: 700, color: T.ink, marginBottom: 6 }}><span>{b.name}</span><span style={{ color: b.spent > b.limit ? T.danger.fg : T.inkSoft }}>{eur(b.spent)}</span></div>
            <Bar v={b.spent / b.limit} hue={155} h={8} />
          </div>
        )))}
        {card('Warranties ending soon', null, <div style={{ marginTop: 6 }}>{data.items.filter(i => i.status === 'warranty' || i.warranty === 'Dec 2025').map((it, i) => <Row key={it.id} divider={i > 0} onClick={() => nav.go('item', { id: it.id })} left={<Thumb icon={it.icon} hue={255} size={40} />} title={it.name} sub={'Until ' + it.warranty} right={<I n="chevron_right" c={T.inkMuted} />} />)}</div>)}
        {card('Print or share', 'For insurance, moving or labelling boxes', <div style={{ display: 'grid', gap: 8 }}><Btn kind="tonal" full icon="picture_as_pdf" onClick={() => nav.toast('PDF ready')}>Download list as PDF</Btn><Btn kind="glass" full icon="qr_code_2" onClick={() => nav.toast('Label sheet ready')}>Print QR labels</Btn></div>)}
      </div>
    </Screen>
  );
}

function WardrobeScreen() {
  const { T, nav } = useH();
  const [tab, setTab] = useState('clothes');
  const [cat, setCat] = useState('All');
  const c = useCols(3, 6);
  const sw = (hue, ch = 0.12, l = 0.6) => `oklch(${l} ${ch} ${hue})`;
  const clothes = HCLOTHES;
  const shown = clothes.filter(x => cat === 'All' || x[1] === cat);
  const look = [clothes[4], clothes[2], clothes[7]];
  const tile = (x, big) => <div style={{ height: big ? 96 : 84, borderRadius: Math.max(T.r - 8, 6), background: `linear-gradient(160deg, ${sw(x[2], x[3], x[4])}, ${sw(x[2], x[3], Math.max(x[4] - 0.12, 0.15))})`, border: `1px solid ${T.hair}` }}></div>;
  return (
    <Screen top={<TopBar />}>
      <BigTitle title="Wardrobe" sub="64 pieces · 12 outfits" mod="wardrobe" />
      <Tabs value={tab} onChange={setTab} options={[{ v: 'clothes', l: 'Clothes', icon: 'checkroom' }, { v: 'looks', l: 'Outfits', icon: 'style' }]} />
      {tab === 'clothes' && <React.Fragment>
        <SecTitle>Today's outfit</SecTitle>
        <Glass pad={14}>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(3, minmax(0,1fr))', gap: 8 }}>{look.map(x => <div key={x[0]}>{tile(x, true)}<div style={{ fontSize: T.f(13), fontWeight: 700, color: T.ink, marginTop: 6 }}>{x[0]}</div></div>)}</div>
          <div style={{ display: 'flex', gap: 8, marginTop: 12 }}><Btn kind="glass" sm icon="shuffle" style={{ flex: 1 }} onClick={() => nav.toast('New suggestion')}>Another idea</Btn><Btn sm icon="check" style={{ flex: 1 }} onClick={() => nav.toast('Saved as worn today')}>Wear this</Btn></div>
        </Glass>
        <div className="hm-hscroll" style={{ display: 'flex', gap: 8, overflowX: 'auto', margin: '20px -16px 12px', padding: '0 16px 4px' }}>{['All', 'Tops', 'Bottoms', 'Jackets', 'Shoes'].map(x => <Chip key={x} on={cat === x} onClick={() => setCat(x)}>{x}</Chip>)}</div>
        <div style={{ display: 'grid', gridTemplateColumns: `repeat(${c}, minmax(0,1fr))`, gap: 10 }}>
          {shown.map(x => <Glass key={x[0]} pad={8} className="hm-press" onClick={() => nav.go('cloth', { name: x[0] })}>{tile(x)}<div style={{ fontSize: T.f(13.5), fontWeight: 800, color: T.ink, marginTop: 8, lineHeight: 1.2 }}>{x[0]}</div><div style={{ fontSize: T.f(12), color: T.inkSoft }}>Worn {x[5]}×</div></Glass>)}
        </div>
      </React.Fragment>}
      {tab === 'looks' && <div style={{ display: 'grid', gap: 10, marginTop: 16 }}>
        {HLOOKS.map(([n, ids, w]) => (
          <Glass key={n} pad={12} style={{ display: 'flex', alignItems: 'center', gap: 12 }} onClick={() => nav.go('outfit', { name: n })}>
            <div style={{ display: 'flex', gap: 4 }}>{ids.map(i => <div key={i} style={{ width: 40 }}>{tile(clothes[i])}</div>)}</div>
            <div style={{ flex: 1 }}><div style={{ fontWeight: 800, fontSize: T.f(16), color: T.ink }}>{n}</div><div style={{ fontSize: T.f(13.5), color: T.inkSoft }}>{w}</div></div>
            <I n="chevron_right" c={T.inkMuted} />
          </Glass>
        ))}
      </div>}
    </Screen>
  );
}

function TagsScreen() {
  const { T, nav } = useH();
  const tags = [['Electronics', 250, 34], ['Warranty', 150, 12], ['Gifts', 340, 7], ['Fragile', 25, 9], ['Seasonal', 60, 15], ['Borrowed', 200, 2]];
  return (
    <React.Fragment>
      <Screen top={<TopBar />}>
        <BigTitle title="Tags" sub="Group things your own way" mod="tags" />
        <Glass pad={0} style={{ padding: '2px 14px' }}>
          {tags.map(([n, h, c], i) => <Row key={n} divider={i > 0} onClick={() => nav.tab('items')} left={<span style={{ width: 44, height: 44, borderRadius: 14, background: T.modTone(h).bg, color: T.modTone(h).fg, display: 'grid', placeItems: 'center' }}><I n="sell" fill /></span>} title={n} sub={`${c} items`} right={<I n="chevron_right" c={T.inkMuted} />} />)}
        </Glass>
      </Screen>
      <Fab label="New tag" onClick={() => nav.sheet('quickform', { kind: 'tag' })} />
    </React.Fragment>
  );
}

function PrintingScreen() {
  const { T, nav } = useH();
  const c = useCols(2, 4);
  const spools = HSPOOLS;
  return (
    <Screen top={<TopBar />}>
      <BigTitle title="3D printing" sub={`${spools.length} spools · 2 running low`} mod="printing" />
      <div style={{ display: 'grid', gridTemplateColumns: `repeat(${c}, minmax(0,1fr))`, gap: 10 }}>
        {spools.map(([n, b, left, tot, h, ch, l]) => {
          const pct = left / tot, low = pct < 0.2;
          return (
            <Glass key={n} pad={14} className="hm-press" onClick={() => nav.go('spool', { name: n })}>
              <div style={{ width: 76, height: 76, borderRadius: 99, background: `conic-gradient(${low ? T.danger.fg : T.accent} ${pct * 360}deg, ${T.hair} 0)`, display: 'grid', placeItems: 'center' }}>
                <div style={{ width: 58, height: 58, borderRadius: 99, background: `oklch(${l} ${ch} ${h})`, border: `3px solid ${T.d ? '#222' : '#fff'}` }}></div>
              </div>
              <div style={{ fontWeight: 800, fontSize: T.f(15), color: T.ink, marginTop: 12 }}>{n}</div>
              <div style={{ fontSize: T.f(13), color: T.inkSoft, marginBottom: 8 }}>{b} · {left} g left</div>
              {low ? <Pill tone="danger" icon="warning">Running low</Pill> : <Pill tone="ok" icon="check_circle">{Math.round(pct * 100)}% left</Pill>}
            </Glass>
          );
        })}
      </div>
      <SecTitle>Printers</SecTitle>
      <Glass pad={0} style={{ padding: '2px 14px' }}>
        {HPRINTERS.map((p, i) => <Row key={p.name} divider={i > 0} onClick={() => nav.toast(p.name)} left={<Thumb icon={p.icon} hue={270} size={46} />} title={p.name}
          sub={p.job ? <span style={{ display: 'grid', gap: 6, marginTop: 4 }}><span>{p.job} · {p.eta}</span><Bar v={p.pct / 100} hue={270} h={8} /></span> : 'Loaded: ' + p.spool}
          right={<Pill tone={p.job ? 'info' : 'ok'} icon={p.job ? 'progress_activity' : 'check_circle'}>{p.status}</Pill>} />)}
      </Glass>
      <div style={{ marginTop: 14 }}><Btn kind="glass" full icon="qr_code_scanner" onClick={() => nav.go('scan')}>Scan a spool label</Btn></div>
    </Screen>
  );
}

function TemplatesScreen() {
  const { T, nav } = useH();
  const list = [['Electronics', 'devices', 'Brand, model, serial number, warranty'], ['Furniture', 'chair', 'Size, material, room'], ['Kitchen appliance', 'blender', 'Brand, warranty, manual'], ['Tool', 'construction', 'Brand, battery type'], ['Book', 'menu_book', 'Author, year']];
  return (
    <Screen top={<TopBar />}>
      <BigTitle title="Templates" sub="Start new items with the right fields filled in" mod="templates" />
      <Glass pad={0} style={{ padding: '2px 14px' }}>
        {list.map(([n, ic, f], i) => <Row key={n} divider={i > 0} left={<Thumb icon={ic} hue={215} size={44} />} title={n} sub={f} right={<Btn kind="tonal" sm onClick={() => nav.go('itemNew')}>Use</Btn>} />)}
      </Glass>
    </Screen>
  );
}

function NotificationsScreen() {
  const { T, nav, s, desk } = useH();
  const [list, setList] = useState([
    { id: 1, mod: 'pantry', t: 'Milk expires tomorrow', s: 'Use it or freeze it', when: '8:02', day: 'Today', unread: true },
    { id: 2, mod: 'subscriptions', t: 'Video streaming renews tomorrow', s: '€12.99 from Joint account', when: '7:30', day: 'Today', unread: true },
    { id: 3, mod: 'maintenance', t: 'Smoke alarm batteries are late', s: 'Were due 2 days ago', when: 'Yesterday', day: 'Earlier', unread: true },
    { id: 4, mod: 'shopping', t: 'Tom added 3 things to Weekly groceries', s: 'Bananas, Butter, Coffee beans', when: 'Yesterday', day: 'Earlier' },
    { id: 5, mod: 'expenses', t: 'Eating out is over budget', s: '€15 over for October', when: 'Sat', day: 'Earlier' },
    { id: 6, mod: 'items', t: 'Sam has had the drill for 12 days', s: 'Send a friendly reminder?', when: 'Fri', day: 'Earlier' },
  ].filter(n => s.enabled.includes(n.mod)));
  const open = n => { setList(l => l.map(x => x.id === n.id ? { ...x, unread: false } : x)); nav.tab(n.mod); };
  return (
    <Screen bar={false} top={<TopBar left={desk ? 'none' : 'back'} right={<Btn kind="ghost" sm onClick={() => setList(l => l.map(x => ({ ...x, unread: false })))}>Mark all read</Btn>} />}>
      <BigTitle title="Notifications" sub={`${list.filter(n => n.unread).length} new`} />
      {['Today', 'Earlier'].map(d => {
        const rows = list.filter(n => n.day === d);
        if (!rows.length) return null;
        return (
          <div key={d}>
            <SecTitle>{d}</SecTitle>
            <Glass pad={0} style={{ padding: '2px 14px' }}>
              {rows.map((n, i) => <Row key={n.id} divider={i > 0} onClick={() => open(n)} left={<div style={{ position: 'relative' }}><ModIcon m={n.mod} size={42} />{n.unread && <span aria-label="New" style={{ position: 'absolute', top: -3, right: -3, width: 12, height: 12, borderRadius: 9, background: T.accent, border: `2px solid ${T.d ? '#222' : '#fff'}` }}></span>}</div>}
                title={<span style={{ fontWeight: n.unread ? 800 : 600 }}>{n.t}</span>} sub={n.s} right={<span style={{ fontSize: T.f(12.5), color: T.inkMuted, fontWeight: 700, whiteSpace: 'nowrap' }}>{n.when}</span>} />)}
            </Glass>
          </div>
        );
      })}
    </Screen>
  );
}

Object.assign(window, { MaintenanceScreen, CalendarScreen, RecipesScreen, SubscriptionsScreen, UtilitiesScreen, ReadingSheet, ReportsScreen, WardrobeScreen, TagsScreen, PrintingScreen, TemplatesScreen, NotificationsScreen, HSUBS, HMETERS });
