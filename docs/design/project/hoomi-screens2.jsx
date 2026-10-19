function PantryScreen({ tab0 }) {
  const { T, nav, data, setData } = useH();
  const [tab, setTab] = useState(tab0 || 'food');
  const soon = data.pantry.filter(p => p.days <= 6).sort((a, b) => a.days - b.days);
  const daysTxt = d => d < 0 ? 'Expired' : d === 0 ? 'Today' : d === 1 ? 'Tomorrow' : d <= 14 ? `${d} days` : d < 60 ? `${Math.round(d / 7)} weeks` : `${Math.round(d / 30)} months`;
  const tone = d => d < 0 ? 'danger' : d <= 3 ? 'warn' : 'ok';
  const step = (p, delta) => {
    const q = p.qty + delta;
    if (q <= 0) {
      setData(d => ({ ...d, pantry: d.pantry.filter(x => x.id !== p.id), shop: [{ id: Date.now(), name: p.name, qty: '1', aisle: 'Pantry', done: false }, ...d.shop] }));
      return nav.toast(`${p.name} used up · added to shopping`);
    }
    setData(d => ({ ...d, pantry: d.pantry.map(x => x.id === p.id ? { ...x, qty: q } : x) }));
  };
  const supplies = [['Batteries AA', 'battery_full', 2, 12], ['Dish soap', 'soap', 1, 4], ['Paper towels', 'receipt_long', 6, 8], ['Laundry detergent', 'local_laundry_service', 3, 4], ['Light bulbs', 'lightbulb', 5, 6]];
  return (
    <React.Fragment>
      <Screen top={<TopBar />}>
        <BigTitle title="Pantry" sub={`${data.pantry.length} foods at home`} mod="pantry" />
        <Seg value={tab} onChange={setTab} options={[{ v: 'food', l: 'Food', icon: 'kitchen' }, { v: 'sup', l: 'Supplies', icon: 'cleaning_services' }]} />
        {tab === 'food' && <React.Fragment>
          <SecTitle>Use these soon</SecTitle>
          <div className="hm-hscroll" style={{ display: 'flex', gap: 10, overflowX: 'auto', margin: '0 -16px', padding: '0 16px 4px' }}>
            {soon.map(p => (
              <Glass key={p.id} pad={14} className="hm-press" onClick={() => nav.go('food', { id: p.id })} style={{ width: 138, flexShrink: 0 }}>
                <Thumb icon={p.icon} hue={135} size={44} />
                <div style={{ fontWeight: 800, fontSize: T.f(15.5), color: T.ink, margin: '12px 0 8px' }}>{p.name}</div>
                <Pill tone={tone(p.days)} icon={p.days < 0 ? 'error' : 'schedule'}>{daysTxt(p.days)}</Pill>
              </Glass>
            ))}
          </div>
          {['Fridge', 'Freezer', 'Cupboard'].map(st => {
            const rows = data.pantry.filter(p => p.store === st);
            if (!rows.length) return null;
            return (
              <div key={st}>
                <SecTitle>{st}</SecTitle>
                <Glass pad={0} style={{ padding: '2px 12px' }}>
                  {rows.map((p, i) => (
                    <Row key={p.id} divider={i > 0} onClick={() => nav.go('food', { id: p.id })} left={<Thumb icon={p.icon} hue={135} size={44} />} title={p.name}
                      sub={<span style={{ color: T[tone(p.days)].fg, fontWeight: 700, display: 'inline-flex', alignItems: 'center', gap: 4 }}>{p.days <= 3 && <I n={p.days < 0 ? 'error' : 'schedule'} s={16} fill />}{p.days < 0 ? 'Expired' : 'Good for ' + daysTxt(p.days).toLowerCase()}</span>}
                      right={<div onClick={e => e.stopPropagation()} style={{ display: 'flex', alignItems: 'center', gap: 4 }}>
                        <IconBtn n="remove" label={'Use one ' + p.name} size={38} onClick={() => step(p, -1)} />
                        <span style={{ minWidth: 34, textAlign: 'center', fontWeight: 800, fontSize: T.f(15), color: T.ink }}>{p.qty}<span style={{ display: 'block', fontSize: T.f(11), color: T.inkMuted, fontWeight: 600 }}>{p.unit}</span></span>
                        <IconBtn n="add" label={'Add one ' + p.name} size={38} onClick={() => step(p, 1)} />
                      </div>} />
                  ))}
                </Glass>
              </div>
            );
          })}
        </React.Fragment>}
        {tab === 'sup' && <React.Fragment>
          <SecTitle>Household supplies</SecTitle>
          <Glass pad={0} style={{ padding: '2px 14px' }}>
            {supplies.map(([n, ic, have, full], i) => (
              <Row key={n} divider={i > 0} left={<Thumb icon={ic} hue={205} size={44} />} title={n}
                sub={<span style={{ display: 'grid', gap: 6, marginTop: 4 }}><Bar v={have / full} hue={have / full < 0.3 ? 25 : 205} h={8} /><span style={{ fontWeight: 700, color: have / full < 0.3 ? T.danger.fg : T.inkSoft }}>{have / full < 0.3 ? `Running low · ${have} left` : `${have} left`}</span></span>}
                right={have / full < 0.3 ? <Btn kind="tonal" sm onClick={() => nav.toast(n + ' added to shopping')}>Buy</Btn> : null} />
            ))}
          </Glass>
        </React.Fragment>}
      </Screen>
      <Fab label="Add food" icon="add" onClick={() => nav.sheet('quickform', { kind: 'food' })} />
    </React.Fragment>
  );
}

function ShoppingScreen({ list }) {
  const { T, nav, data, setData } = useH();
  const [v, setV] = useState('');
  const [showDone, setShowDone] = useState(true);
  const L = list || 'weekly', meta = HLISTS.find(x => x.id === L) || HLISTS[0];
  const mine = data.shop.filter(x => (x.list || 'weekly') === L);
  const todo = mine.filter(x => !x.done), done = mine.filter(x => x.done);
  const toggle = id => setData(d => ({ ...d, shop: d.shop.map(x => x.id === id ? { ...x, done: !x.done } : x) }));
  const add = () => { if (!v.trim()) return; setData(d => ({ ...d, shop: [{ id: Date.now(), list: L, name: v, qty: '1', aisle: 'Other', done: false }, ...d.shop] })); setV(''); };
  const aisles = [...new Set(todo.map(x => x.aisle))];
  const Check = ({ x }) => (
    <button onClick={() => toggle(x.id)} role="checkbox" aria-checked={x.done} className="hm-row" style={{ display: 'flex', alignItems: 'center', gap: 14, width: '100%', minHeight: 58, padding: '8px 4px', border: 'none', background: 'transparent', cursor: 'pointer', fontFamily: 'inherit', textAlign: 'left' }}>
      <span style={{ width: 30, height: 30, borderRadius: 10, border: x.done ? 'none' : `2.5px solid ${T.inkMuted}`, background: x.done ? T.accent : 'transparent', color: T.accentInk, display: 'grid', placeItems: 'center', flexShrink: 0 }}>{x.done && <I n="check" s={22} />}</span>
      <span style={{ flex: 1, fontSize: T.f(16.5), fontWeight: 700, color: x.done ? T.inkMuted : T.ink, textDecoration: x.done ? 'line-through' : 'none' }}>{x.name}</span>
      <span style={{ fontSize: T.f(14), color: T.inkSoft, fontWeight: 600 }}>{x.qty}</span>
    </button>
  );
  return (
    <Screen bar={false} top={<TopBar left="back" right={<IconBtn n="person_add" label="Share list" onClick={() => nav.toast('Invite someone to this list')} />} />}>
      <BigTitle title={meta.name} sub={meta.who + ' · ' + meta.when} mod="shopping" />
      <Glass pad={14}>
        <div style={{ display: 'flex', justifyContent: 'space-between', fontWeight: 800, fontSize: T.f(15), color: T.ink, marginBottom: 10 }}><span>{done.length} of {mine.length} in the cart</span><span style={{ color: T.inkSoft }}>{todo.length} to go</span></div>
        <Bar v={done.length / Math.max(1, mine.length)} hue={25} />
      </Glass>
      <div style={{ display: 'flex', gap: 8, marginTop: 12 }}>
        <div style={{ flex: 1 }}><Field value={v} onChange={setV} icon="add" placeholder="Add to the list" onEnter={add} /></div>
        <Btn onClick={add}>Add</Btn>
      </div>
      {todo.length === 0 && <Glass style={{ textAlign: 'center', marginTop: 16 }}><I n="celebration" s={40} c={T.accentText} /><div style={{ fontWeight: 800, fontSize: T.f(17), color: T.ink, marginTop: 6 }}>Everything is in the cart</div></Glass>}
      {aisles.map(a => (
        <div key={a}>
          <SecTitle>{a}</SecTitle>
          <Glass pad={0} style={{ padding: '2px 12px' }}>{todo.filter(x => x.aisle === a).map(x => <Check key={x.id} x={x} />)}</Glass>
        </div>
      ))}
      {done.length > 0 && <React.Fragment>
        <SecTitle action={showDone ? 'Hide' : 'Show'} onAction={() => setShowDone(!showDone)}>In the cart ({done.length})</SecTitle>
        {showDone && <Glass pad={0} style={{ padding: '2px 12px', opacity: 0.85 }}>{done.map(x => <Check key={x.id} x={x} />)}</Glass>}
        <div style={{ marginTop: 12 }}><Btn kind="glass" full icon="done_all" onClick={() => { setData(d => ({ ...d, shop: d.shop.filter(x => !(x.done && (x.list || 'weekly') === L)) })); nav.toast('Trip finished'); }}>Finish shopping trip</Btn></div>
      </React.Fragment>}
    </Screen>
  );
}

function ExpensesScreen() {
  const { T, nav, data } = useH();
  const spent = 1284 + data.tx.filter(t => t.added).reduce((a, t) => a - t.amt, 0);
  return (
    <React.Fragment>
      <Screen top={<TopBar />}>
        <BigTitle title="Money" sub="October 2026" mod="expenses" />
        <Glass pad={18}>
          <div style={{ fontSize: T.f(14.5), fontWeight: 700, color: T.inkSoft }}>Spent this month</div>
          <div style={{ fontSize: T.f(40), fontWeight: 800, color: T.ink, letterSpacing: -1, margin: '2px 0 12px' }}>{eur(spent)}</div>
          <Bar v={spent / 1800} hue={155} h={12} />
          <div style={{ display: 'flex', justifyContent: 'space-between', marginTop: 10, fontSize: T.f(14), fontWeight: 700 }}>
            <span style={{ color: spent > 1800 ? T.danger.fg : T.ok.fg }}>{spent > 1800 ? `${eur(spent - 1800)} over budget` : `${eur(1800 - spent)} left`}</span>
            <span style={{ color: T.inkSoft }}>Budget {eur(1800)} · 12 days to go</span>
          </div>
        </Glass>
        <SecTitle action="Manage" onAction={() => nav.toast('Wallets')}>Wallets</SecTitle>
        <div className="hm-hscroll" style={{ display: 'flex', gap: 10, overflowX: 'auto', margin: '0 -16px', padding: '0 16px 4px' }}>
          {HWALLETS.map(w => (
            <Glass key={w.id} pad={14} style={{ width: 150, flexShrink: 0 }}>
              <Thumb icon={w.icon} hue={155} size={40} />
              <div style={{ fontSize: T.f(14), color: T.inkSoft, fontWeight: 700, marginTop: 12 }}>{w.name}</div>
              <div style={{ fontSize: T.f(20), fontWeight: 800, color: w.bal < 0 ? T.danger.fg : T.ink }}>{eur(w.bal)}</div>
            </Glass>
          ))}
        </div>
        <SecTitle>Budgets</SecTitle>
        <Glass pad={0} style={{ padding: '4px 14px' }}>
          {HBUDGETS.map((b, i) => {
            const over = b.spent > b.limit;
            return (
              <div key={b.name} className="hm-row" onClick={() => nav.go('budget', { name: b.name })} style={{ padding: '12px 2px', borderTop: i ? `1px solid ${T.hair}` : 'none', cursor: 'pointer' }}>
                <div style={{ display: 'flex', alignItems: 'center', gap: 10, marginBottom: 8 }}>
                  <I n={b.icon} c={T.inkSoft} />
                  <span style={{ flex: 1, fontWeight: 800, fontSize: T.f(15.5), color: T.ink }}>{b.name}</span>
                  {over ? <Pill tone="danger" icon="warning">Over by {eur(b.spent - b.limit)}</Pill> : <span style={{ fontSize: T.f(14), color: T.inkSoft, fontWeight: 700 }}>{eur(b.spent)} of {eur(b.limit)}</span>}
                </div>
                <Bar v={b.spent / b.limit} hue={155} />
              </div>
            );
          })}
        </Glass>
        <SecTitle action="See all" onAction={() => nav.toast('All transactions')}>Recent</SecTitle>
        <Glass pad={0} style={{ padding: '2px 14px' }}>
          {data.tx.slice(0, 6).map((t, i) => <Row key={t.id} divider={i > 0} onClick={() => nav.go('tx', { id: t.id })} left={<Thumb icon={t.icon} hue={t.amt > 0 ? 150 : 155} size={44} />} title={t.payee} sub={t.cat + ' · ' + t.date} right={<span style={{ fontWeight: 800, fontSize: T.f(16), color: t.amt > 0 ? T.ok.fg : T.ink }}>{eur(t.amt, true)}</span>} />)}
        </Glass>
      </Screen>
      <Fab label="Add expense" onClick={() => nav.sheet('expense')} />
    </React.Fragment>
  );
}

function ExpenseSheet() {
  const { T, nav, setData } = useH();
  const [amt, setAmt] = useState('');
  const [cat, setCat] = useState('Groceries');
  const [w, setW] = useState('joint');
  const cats = [['Groceries', 'shopping_basket'], ['Eating out', 'restaurant'], ['Home & utilities', 'bolt'], ['Kids', 'child_care'], ['Health', 'medication'], ['Other', 'more_horiz']];
  const save = () => {
    const n = parseFloat(amt.replace(',', '.'));
    if (!n) return;
    setData(d => ({ ...d, tx: [{ id: Date.now(), payee: cat, cat, icon: cats.find(c => c[0] === cat)[1], amt: -n, date: 'Just now', added: true }, ...d.tx] }));
    nav.closeSheet(); nav.toast(`${eur(n)} saved`);
  };
  return (
    <SheetFrame title="Add an expense" onClose={nav.closeSheet}>
      <div style={{ textAlign: 'center', margin: '4px 0 18px' }}>
        <div style={{ fontSize: T.f(14), color: T.inkSoft, fontWeight: 700 }}>How much?</div>
        <div style={{ display: 'flex', alignItems: 'baseline', justifyContent: 'center', gap: 4, color: T.ink }}>
          <span style={{ fontSize: 40, fontWeight: 800 }}>€</span>
          <input autoFocus inputMode="decimal" value={amt} onChange={e => setAmt(e.target.value)} onKeyDown={e => e.key === 'Enter' && save()} placeholder="0" aria-label="Amount" style={{ width: 180, fontSize: 52, fontWeight: 800, border: 'none', outline: 'none', background: 'transparent', color: T.ink, fontFamily: 'inherit', textAlign: 'center' }} />
        </div>
      </div>
      <div style={{ fontSize: T.f(14), fontWeight: 700, color: T.inkSoft, margin: '0 4px 8px' }}>What for?</div>
      <div style={{ display: 'flex', flexWrap: 'wrap', gap: 8 }}>{cats.map(([c, ic]) => <Chip key={c} on={cat === c} icon={ic} onClick={() => setCat(c)}>{c}</Chip>)}</div>
      <div style={{ fontSize: T.f(14), fontWeight: 700, color: T.inkSoft, margin: '18px 4px 8px' }}>Paid from</div>
      <Seg value={w} onChange={setW} options={HWALLETS.map(x => ({ v: x.id, l: x.name.split(' ')[0] }))} />
      <div style={{ marginTop: 20 }}><Btn full icon="check" onClick={save}>Save expense</Btn></div>
    </SheetFrame>
  );
}

function ModulesScreen() {
  const { T, s, set, nav } = useH();
  const toggle = (id, on) => {
    set({ enabled: on ? [...s.enabled, id] : s.enabled.filter(x => x !== id), home: on ? [...s.home.filter(x => x.id !== id), { id, kind: 'icon' }] : s.home.filter(x => x.id !== id), barSlots: on ? s.barSlots : s.barSlots.filter(x => x !== id) });
    nav.toast(hmod(id).name + (on ? ' turned on' : ' turned off'));
  };
  const groups = [...new Set(HMODULES.map(m => m.group))];
  return (
    <Screen top={<TopBar />}>
      <BigTitle title="Your apps" sub="Turn on only what you need. You can change this any time." />
      {groups.map(g => (
        <div key={g}>
          <SecTitle>{g}</SecTitle>
          <Glass pad={0} style={{ padding: '2px 14px' }}>
            {HMODULES.filter(m => m.group === g).map((m, i) => {
              const on = s.enabled.includes(m.id);
              return <Row key={m.id} divider={i > 0} left={<div style={{ filter: on ? 'none' : 'grayscale(0.7)', opacity: on ? 1 : 0.75 }}><ModIcon m={m} size={44} /></div>} title={m.name} sub={m.desc}
                right={m.core ? <span style={{ fontSize: T.f(12.5), color: T.inkMuted, fontWeight: 700, whiteSpace: 'nowrap' }}>Always on</span> : <Toggle on={on} label={m.name} onChange={v => toggle(m.id, v)} />} />;
            })}
          </Glass>
        </div>
      ))}
    </Screen>
  );
}

function HSlider({ label, value, min, max, step = 1, onChange, fmt }) {
  const { T } = useH();
  return (
    <div style={{ padding: '10px 2px' }}>
      <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: T.f(15), fontWeight: 700, color: T.ink, marginBottom: 6 }}><span>{label}</span><span style={{ color: T.inkSoft }}>{fmt ? fmt(value) : value}</span></div>
      <input type="range" min={min} max={max} step={step} value={value} onChange={e => onChange(+e.target.value)} style={{ width: '100%', accentColor: T.accent, height: 28, cursor: 'pointer' }} aria-label={label} />
    </div>
  );
}

const HHUES = [[340, 'Pink'], [25, 'Coral'], [60, 'Amber'], [150, 'Green'], [185, 'Teal'], [250, 'Blue'], [290, 'Violet']];

function PresetCards() {
  const { T, s, set } = useH();
  const keys = { frost: 'Frost', aurora: 'Aurora', daylight: 'Daylight' };
  return (
    <div style={{ display: 'grid', gridTemplateColumns: 'repeat(3, minmax(0,1fr))', gap: 10 }}>
      {Object.entries(keys).map(([k, l]) => {
        const p = HPRESETS[k]; const d = p.mode === 'dark';
        const on = s.accentHue === p.accentHue && s.mode === p.mode && s.radius === p.radius;
        return (
          <button key={k} onClick={() => set({ ...p })} className="hm-press" style={{ border: on ? `2.5px solid ${T.accent}` : `1px solid ${T.hair}`, borderRadius: T.r, padding: 0, overflow: 'hidden', cursor: 'pointer', background: 'transparent', fontFamily: 'inherit' }}>
            <div style={{ height: 78, background: `radial-gradient(circle at 20% 25%, oklch(${d ? 0.5 : 0.83} 0.16 ${p.accentHue}) 0, transparent 55%), radial-gradient(circle at 85% 70%, oklch(${d ? 0.45 : 0.85} 0.14 ${p.accentHue + 60}) 0, transparent 55%), oklch(${d ? 0.18 : 0.96} 0.03 ${p.accentHue})`, display: 'grid', placeItems: 'center' }}>
              <div style={{ width: 44, height: 28, borderRadius: Math.min(p.radius / 2, 12), background: `oklch(${d ? 0.3 : 0.99} 0.02 ${p.accentHue} / ${p.opacity + 0.15})`, border: '1px solid oklch(1 0 0 / 0.5)' }}></div>
            </div>
            <div style={{ padding: '8px 4px', fontWeight: 800, fontSize: T.f(13.5), color: T.ink, ...T.card, border: 'none', borderRadius: 0, boxShadow: 'none' }}>{l}</div>
          </button>
        );
      })}
    </div>
  );
}

function AppearanceScreen() {
  const { T, s, set, nav, desk } = useH();
  const grp = (title, children) => <React.Fragment><SecTitle>{title}</SecTitle><Glass pad={14}>{children}</Glass></React.Fragment>;
  const sub = t => <div style={{ fontSize: T.f(14), fontWeight: 700, color: T.inkSoft, margin: '14px 2px 8px' }}>{t}</div>;
  return (
    <Screen top={<TopBar />}>
      <BigTitle title="Look & feel" sub="Changes show up right away." />
      <SecTitle style={{ marginTop: 6 }}>Start from a style</SecTitle>
      <PresetCards />
      {grp('Colours', <React.Fragment>
        <Seg value={s.mode} onChange={v => set({ mode: v })} options={[{ v: 'light', l: 'Light', icon: 'light_mode' }, { v: 'dark', l: 'Dark', icon: 'dark_mode' }]} />
        {sub('Main colour')}
        <div style={{ display: 'flex', justifyContent: 'space-between', gap: 4 }}>
          {HHUES.map(([h, l]) => (
            <button key={h} aria-label={l} title={l} onClick={() => set({ accentHue: h })} style={{ width: 40, height: 40, borderRadius: 99, border: 'none', cursor: 'pointer', background: `oklch(0.64 0.17 ${h})`, boxShadow: s.accentHue === h ? `0 0 0 3px ${T.d ? '#222' : '#fff'}, 0 0 0 5.5px oklch(0.64 0.17 ${h})` : 'none', display: 'grid', placeItems: 'center', color: '#fff', padding: 0 }}>{s.accentHue === h && <I n="check" s={20} />}</button>
          ))}
        </div>
        <HSlider label="Fine-tune colour" value={s.accentHue} min={0} max={359} onChange={v => set({ accentHue: v })} fmt={v => v + '°'} />
        {sub('Background')}
        <Seg value={s.bgStyle} onChange={v => set({ bgStyle: v })} options={[{ v: 'blobs', l: 'Blobs', icon: 'bubble_chart' }, { v: 'gradient', l: 'Gradient', icon: 'gradient' }, { v: 'plain', l: 'Plain', icon: 'crop_square' }]} />
      </React.Fragment>)}
      {grp('Glass & cards', <React.Fragment>
        <Seg value={s.cardStyle} onChange={v => set({ cardStyle: v })} options={[{ v: 'glass', l: 'Glass' }, { v: 'solid', l: 'Solid' }, { v: 'outline', l: 'Outline' }]} />
        <HSlider label="Blur" value={s.blur} min={0} max={40} onChange={v => set({ blur: v })} fmt={v => v === 0 ? 'Off' : v} />
        <HSlider label="Card cover" value={Math.round(s.opacity * 100)} min={15} max={95} onChange={v => set({ opacity: v / 100 })} fmt={v => v + '%'} />
        {sub('Glass colour')}
        <Seg value={s.glassTint} onChange={v => set({ glassTint: v })} options={[{ v: 'neutral', l: 'Neutral' }, { v: 'accent', l: 'Tinted' }]} />
        <HSlider label="Corner roundness" value={s.radius} min={6} max={32} onChange={v => set({ radius: v })} fmt={v => v <= 10 ? 'Sharp' : v >= 26 ? 'Round' : 'Soft'} />
      </React.Fragment>)}
      {grp('Text size', <React.Fragment>
        <Seg value={s.textSize} onChange={v => set({ textSize: v })} options={[{ v: 'standard', l: 'Standard' }, { v: 'large', l: 'Large' }, { v: 'xl', l: 'Largest' }]} />
        <div style={{ fontSize: T.f(16), color: T.inkSoft, marginTop: 12, lineHeight: 1.45 }}>This is how text will look across Hoomi.</div>
      </React.Fragment>)}
      {grp('Home screen', <React.Fragment>
        <div style={{ fontSize: T.f(14), color: T.inkSoft, margin: '0 2px 10px', lineHeight: 1.4 }}>Mix app icons and widgets any way you like. Start from a layout, then edit.</div>
        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(3, minmax(0,1fr))', gap: 8 }}>
          <OptionCard icon="apps" title="Icons" onClick={() => { set({ home: HHOME_PRESETS.icons() }); nav.toast('Home set to icons'); }} />
          <OptionCard icon="dashboard" title="Widgets" onClick={() => { set({ home: HHOME_PRESETS.widgets() }); nav.toast('Home set to widgets'); }} />
          <OptionCard icon="view_quilt" title="Mix" onClick={() => { set({ home: HHOME_PRESETS.mix() }); nav.toast('Home set to mix'); }} />
        </div>
        <div style={{ marginTop: 12 }}><Btn kind="tonal" full icon="edit" onClick={() => nav.tab('home')}>Go to Home and tap Edit</Btn></div>
      </React.Fragment>)}
      {!desk && grp('Bottom bar', <React.Fragment>
        <Seg value={s.barStyle} onChange={v => set({ barStyle: v })} options={[{ v: 'floating', l: 'Floating' }, { v: 'docked', l: 'Docked' }]} />
        {sub('Shortcuts (up to 3)')}
        <div style={{ fontSize: T.f(13.5), color: T.inkSoft, margin: '-2px 2px 10px' }}>Home, Scan and More are always in the bar.</div>
        <div style={{ display: 'grid', gap: 8 }}>
          {s.barSlots.map((p, i) => (
            <div key={p} style={{ display: 'flex', alignItems: 'center', gap: 10, padding: '6px 6px 6px 8px', borderRadius: Math.min(T.r, 20), background: T.field, border: `1px solid ${T.hair}` }}>
              <ModIcon m={p} size={34} />
              <span style={{ flex: 1, fontWeight: 700, fontSize: T.f(15), color: T.ink }}>{hmod(p).name}</span>
              <IconBtn n="arrow_upward" size={36} label="Move left" onClick={() => { if (!i) return; const o = [...s.barSlots]; [o[i - 1], o[i]] = [o[i], o[i - 1]]; set({ barSlots: o }); }} />
              <IconBtn n="close" size={36} label={'Remove ' + hmod(p).name} onClick={() => set({ barSlots: s.barSlots.filter(x => x !== p) })} />
            </div>
          ))}
          {s.barSlots.length < 3 && <Btn kind="ghost" icon="add" onClick={() => nav.sheet('apps')}>Add a shortcut</Btn>}
        </div>
      </React.Fragment>)}
      <div style={{ marginTop: 18 }}><Btn kind="glass" full icon="restart_alt" onClick={() => { set({ ...HPRESETS.frost, barSlots: HBAR_PRESETS.frost, home: HHOME_PRESETS.icons() }); nav.toast('Back to default look'); }}>Reset to default</Btn></div>
    </Screen>
  );
}

function MoreScreen() {
  const { T, nav, set } = useH();
  const rows = (list) => <Glass pad={0} style={{ padding: '2px 14px' }}>{list.map(([icon, t, sub, fn], i) => <Row key={t} divider={i > 0} onClick={fn || (() => nav.toast(t))} left={<span style={{ width: 40, height: 40, borderRadius: 12, background: T.accentSoft, color: T.accentText, display: 'grid', placeItems: 'center' }}><I n={icon} /></span>} title={t} sub={sub} right={<I n="chevron_right" c={T.inkMuted} />} />)}</Glass>;
  return (
    <Screen top={<TopBar />}>
      <BigTitle title="More" />
      <Glass pad={16} style={{ display: 'flex', alignItems: 'center', gap: 14 }}>
        <div style={{ width: 58, height: 58, borderRadius: 99, background: T.accent, color: T.accentInk, display: 'grid', placeItems: 'center', fontWeight: 800, fontSize: 22 }}>AB</div>
        <div style={{ flex: 1 }}><div style={{ fontWeight: 800, fontSize: T.f(18), color: T.ink }}>Anna Becker</div><div style={{ fontSize: T.f(14), color: T.inkSoft }}>Becker home · Owner</div></div>
        <Btn kind="tonal" sm onClick={() => nav.toast('Profile')}>Profile</Btn>
      </Glass>
      <SecTitle>Household</SecTitle>
      {rows([['group', 'Members', 'Anna, Tom, Mia, Leo'], ['person_add', 'Invite someone', 'Send a link or code'], ['swap_horiz', 'Switch household', 'Becker home']])}
      <SecTitle>Make it yours</SecTitle>
      {rows([['palette', 'Look & feel', 'Colours, glass, text size', () => nav.tab('appearance')], ['apps', 'Your apps', 'Turn apps on or off', () => nav.tab('modules')], ['translate', 'Language', 'English']])}
      <SecTitle>Account</SecTitle>
      {rows([['notifications', 'Notifications', '3 new', () => nav.go('notifications')], ['lock', 'Security & sign-in', 'Face ID is on'], ['cloud_done', 'Sync & backup', 'Everything is up to date']])}
      <SecTitle>Help</SecTitle>
      {rows([['help', 'Help & tips', 'Short guides for every app'], ['waving_hand', 'Show welcome again', 'Replay the first steps', () => set({ onboarded: false })]])}
      <div style={{ marginTop: 18 }}><Btn kind="danger" full icon="logout" onClick={() => nav.toast('Signed out')}>Sign out</Btn></div>
    </Screen>
  );
}

function GenericModule({ id }) {
  const { T, nav } = useH();
  const m = hmod(id);
  return (
    <Screen top={<TopBar />}>
      <BigTitle title={m.name} mod={m} />
      <Glass pad={28} style={{ textAlign: 'center', marginTop: 10 }}>
        <div style={{ display: 'grid', placeItems: 'center' }}><ModIcon m={m} size={84} /></div>
        <div style={{ fontWeight: 800, fontSize: T.f(21), color: T.ink, marginTop: 18 }}>Nothing here yet</div>
        <div style={{ color: T.inkSoft, fontSize: T.f(15.5), margin: '6px auto 20px', maxWidth: 260, lineHeight: 1.45 }}>{m.desc}. Add the first one to get started.</div>
        <Btn full icon="add" onClick={() => nav.toast('New ' + m.name.toLowerCase())}>Add the first one</Btn>
        <div style={{ marginTop: 8 }}><Btn kind="ghost" full icon="play_circle" onClick={() => nav.toast('30-second guide')}>See how it works</Btn></div>
      </Glass>
    </Screen>
  );
}

function OnboardingScreen() {
  const { T, s, set } = useH();
  const [step, setStep] = useState(0);
  const [pick, setPick] = useState(s.enabled.filter(id => !hmod(id).core));
  const [home, setHome] = useState('Becker home');
  const optional = HMODULES.filter(m => !m.core);
  const finish = () => set({ onboarded: true, enabled: ['items', 'locations', 'tags', ...pick], home: [{ id: 'today', kind: 'widget', size: 'w' }, ...['items', ...pick].map(id => ({ id, kind: 'icon' }))], barSlots: ['locations', ...pick].slice(0, 3) });
  const dots = <div style={{ display: 'flex', gap: 6, justifyContent: 'center' }}>{[0, 1, 2, 3].map(i => <span key={i} style={{ width: i === step ? 22 : 8, height: 8, borderRadius: 9, background: i === step ? T.accent : T.hair, transition: 'width .25s' }}></span>)}</div>;
  const next = <Btn full onClick={() => step < 3 ? setStep(step + 1) : finish()} icon={step === 3 ? 'check' : undefined}>{['Get started', 'Continue', 'Continue', 'Open my home'][step]}</Btn>;
  return (
    <div style={{ position: 'absolute', inset: 0, display: 'flex', flexDirection: 'column', padding: '60px 20px 40px' }}>
      <div style={{ height: 44, display: 'flex', alignItems: 'center' }}>{step > 0 && <IconBtn n="arrow_back" label="Back" onClick={() => setStep(step - 1)} />}<div style={{ flex: 1 }}></div>{step > 0 && step < 3 && <Btn kind="ghost" sm onClick={() => setStep(3)}>Skip</Btn>}</div>
      <div key={step} className="hm-fade hm-scroll" style={{ flex: 1, overflowY: 'auto', display: 'flex', flexDirection: 'column', justifyContent: step === 0 ? 'center' : 'flex-start', margin: '0 -4px', padding: '0 4px' }}>
        {step === 0 && <div style={{ textAlign: 'center' }}>
          <div style={{ ...T.card, width: 132, height: 132, borderRadius: 40, margin: '0 auto', display: 'grid', placeItems: 'center' }}><img src="assets/hoomi-logo.png" alt="Hoomi" style={{ width: 100, height: 100 }} /></div>
          <h1 style={{ fontSize: T.f(34), fontWeight: 800, color: T.ink, letterSpacing: -0.8, margin: '28px 0 10px' }}>Welcome to Hoomi</h1>
          <p style={{ fontSize: T.f(17), color: T.inkSoft, lineHeight: 1.5, margin: '0 auto', maxWidth: 300 }}>Keep track of everything at home: your things, food, bills and more. All in one place, shared with your family.</p>
        </div>}
        {step === 1 && <div>
          <h1 style={{ fontSize: T.f(28), fontWeight: 800, color: T.ink, letterSpacing: -0.6, margin: '12px 0 6px' }}>What do you want to keep track of?</h1>
          <p style={{ fontSize: T.f(15.5), color: T.inkSoft, margin: '0 0 18px' }}>Pick as many as you like. Items and Rooms are always included.</p>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(2, minmax(0,1fr))', gap: 10 }}>
            {optional.map(m => {
              const on = pick.includes(m.id);
              return (
                <button key={m.id} onClick={() => setPick(on ? pick.filter(x => x !== m.id) : [...pick, m.id])} aria-pressed={on} className="hm-press" style={{ ...T.card, boxShadow: 'none', border: on ? `2.5px solid ${T.accent}` : T.card.border, borderRadius: T.r, padding: 12, display: 'flex', alignItems: 'center', gap: 10, cursor: 'pointer', fontFamily: 'inherit', textAlign: 'left', position: 'relative' }}>
                  <ModIcon m={m} size={38} />
                  <span style={{ flex: 1, fontWeight: 800, fontSize: T.f(14.5), color: T.ink }}>{m.name}</span>
                  {on && <I n="check_circle" fill c={T.accent} s={22} />}
                </button>
              );
            })}
          </div>
        </div>}
        {step === 2 && <div>
          <h1 style={{ fontSize: T.f(28), fontWeight: 800, color: T.ink, letterSpacing: -0.6, margin: '12px 0 6px' }}>Pick a look</h1>
          <p style={{ fontSize: T.f(15.5), color: T.inkSoft, margin: '0 0 18px' }}>You can change colours, glass and text size later in Look & feel.</p>
          <PresetCards />
          <div style={{ fontSize: T.f(14), fontWeight: 700, color: T.inkSoft, margin: '20px 4px 8px' }}>Text size</div>
          <Seg value={s.textSize} onChange={v => set({ textSize: v })} options={[{ v: 'standard', l: 'Standard' }, { v: 'large', l: 'Large' }, { v: 'xl', l: 'Largest' }]} />
          <div style={{ fontSize: T.f(14), fontWeight: 700, color: T.inkSoft, margin: '20px 4px 8px' }}>Main colour</div>
          <div style={{ display: 'flex', justifyContent: 'space-between' }}>{HHUES.map(([h, l]) => <button key={h} aria-label={l} onClick={() => set({ accentHue: h })} style={{ width: 40, height: 40, borderRadius: 99, border: 'none', cursor: 'pointer', background: `oklch(0.64 0.17 ${h})`, boxShadow: s.accentHue === h ? `0 0 0 3px ${T.d ? '#222' : '#fff'}, 0 0 0 5.5px oklch(0.64 0.17 ${h})` : 'none', padding: 0 }}></button>)}</div>
        </div>}
        {step === 3 && <div>
          <h1 style={{ fontSize: T.f(28), fontWeight: 800, color: T.ink, letterSpacing: -0.6, margin: '12px 0 6px' }}>Name your home</h1>
          <p style={{ fontSize: T.f(15.5), color: T.inkSoft, margin: '0 0 18px' }}>Family members you invite will see this name.</p>
          <Field value={home} onChange={setHome} placeholder="e.g. Our apartment" icon="home" />
          <Glass pad={14} style={{ marginTop: 18, display: 'flex', gap: 12, alignItems: 'center' }}><I n="group_add" c={T.accentText} s={26} /><div style={{ flex: 1, fontSize: T.f(14.5), color: T.inkSoft, lineHeight: 1.4 }}>Got an invite from someone? You can join their home instead.</div><Btn kind="tonal" sm>Join</Btn></Glass>
        </div>}
      </div>
      <div style={{ display: 'grid', gap: 16, paddingTop: 12 }}>{dots}{next}</div>
    </div>
  );
}

Object.assign(window, { PantryScreen, ShoppingScreen, ExpensesScreen, ExpenseSheet, ModulesScreen, AppearanceScreen, MoreScreen, GenericModule, OnboardingScreen, HSlider, PresetCards, HHUES });
