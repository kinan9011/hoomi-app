function StatusPill({ it }) {
  const f = HSTATUS[it.status];
  if (!f) return null;
  const p = f(it);
  return <Pill tone={p.tone} icon={p.icon}>{p.label}</Pill>;
}

function Fab({ icon = 'add', label, onClick }) {
  const { T, s, desk } = useH();
  return <div style={{ position: 'absolute', right: desk ? 40 : 16, bottom: desk ? 32 : s.barStyle === 'floating' ? 104 : 112, zIndex: 15 }}><Btn icon={icon} onClick={onClick} style={{ boxShadow: `0 10px 26px oklch(0.5 0.18 ${T.h} / 0.4)`, minHeight: 54 }}>{label}</Btn></div>;
}

function ItemsScreen() {
  const { T, nav, data } = useH();
  const [q, setQ] = useState('');
  const [f, setF] = useState('all');
  const [view, setView] = useState('list');
  const c2 = useCols(2, 4);
  let list = data.items.filter(i => i.name.toLowerCase().includes(q.toLowerCase()));
  if (f === 'lent') list = list.filter(i => i.status === 'lent');
  else if (f === 'attn') list = list.filter(i => i.status === 'service' || i.status === 'warranty');
  else if (f !== 'all') list = list.filter(i => i.room === f);
  const filters = [{ v: 'all', l: 'All' }, { v: 'attn', l: 'Needs attention', icon: 'priority_high' }, { v: 'lent', l: 'Lent out', icon: 'handshake' }, ...HROOMS.slice(0, 5).map(r => ({ v: r.id, l: r.name, icon: r.icon }))];
  return (
    <React.Fragment>
      <Screen top={<TopBar />}>
        <BigTitle title="Items" sub={`${data.items.length + 237} things in your home`} mod="items" />
        <Field value={q} onChange={setQ} icon="search" placeholder="Find an item" />
        <div className="hm-hscroll" style={{ display: 'flex', gap: 8, overflowX: 'auto', margin: '12px -16px 0', padding: '0 16px 4px' }}>
          {filters.map(x => <Chip key={x.v} on={f === x.v} icon={x.icon} onClick={() => setF(x.v)}>{x.l}</Chip>)}
        </div>
        <div style={{ display: 'flex', alignItems: 'center', margin: '16px 4px 10px' }}>
          <div style={{ flex: 1, fontSize: T.f(14), fontWeight: 700, color: T.inkSoft }}>{list.length} shown</div>
          <div style={{ width: 112 }}><Seg value={view} onChange={setView} options={[{ v: 'list', l: '', icon: 'view_list' }, { v: 'grid', l: '', icon: 'grid_view' }]} /></div>
        </div>
        {list.length === 0 && <Glass style={{ textAlign: 'center', padding: 28 }}><I n="inventory_2" s={40} c={T.accentText} /><div style={{ fontWeight: 800, fontSize: T.f(17), color: T.ink, marginTop: 8 }}>No items here</div><div style={{ color: T.inkSoft, fontSize: T.f(14.5), marginTop: 4 }}>Try another filter, or add something new.</div></Glass>}
        {view === 'list' && list.length > 0 && (
          <Glass pad={0} style={{ padding: '2px 14px' }}>
            {list.map((it, i) => (
              <Row key={it.id} divider={i > 0} onClick={() => nav.go('item', { id: it.id })} left={<Thumb icon={it.icon} hue={hroom(it.room).hue} size={50} />}
                title={it.name}
                sub={<span style={{ display: 'flex', flexDirection: 'column', gap: 6, alignItems: 'flex-start' }}><span>{hroom(it.room).name} · {it.spot}</span><StatusPill it={it} /></span>}
                right={<I n="chevron_right" c={T.inkMuted} />} />
            ))}
          </Glass>
        )}
        {view === 'grid' && (
          <div style={{ display: 'grid', gridTemplateColumns: `repeat(${c2}, minmax(0,1fr))`, gap: 10 }}>
            {list.map(it => (
              <Glass key={it.id} pad={10} onClick={() => nav.go('item', { id: it.id })}>
                <div style={{ height: 110, borderRadius: Math.max(T.r - 8, 6), background: T.modTone(hroom(it.room).hue).bg, display: 'grid', placeItems: 'center', color: T.modTone(hroom(it.room).hue).fg }}><I n={it.icon} s={44} fill /></div>
                <div style={{ fontWeight: 800, fontSize: T.f(15), color: T.ink, marginTop: 10 }}>{it.name}</div>
                <div style={{ fontSize: T.f(13), color: T.inkSoft, margin: '2px 0 6px' }}>{hroom(it.room).name}</div>
                <StatusPill it={it} />
              </Glass>
            ))}
          </div>
        )}
      </Screen>
      <Fab label="Add item" onClick={() => nav.go('itemNew')} />
    </React.Fragment>
  );
}

function ItemDetail({ id }) {
  const { T, nav, data, setData } = useH();
  const it = data.items.find(i => i.id === id) || data.items[0];
  const room = hroom(it.room);
  const upd = patch => setData(d => ({ ...d, items: d.items.map(x => x.id === it.id ? { ...x, ...patch } : x) }));
  const fact = (l, v, icon) => (
    <Glass pad={14} style={{ boxShadow: 'none' }}>
      <div style={{ display: 'flex', alignItems: 'center', gap: 6, color: T.inkSoft, fontSize: T.f(13), fontWeight: 700 }}><I n={icon} s={18} />{l}</div>
      <div style={{ fontSize: T.f(18), fontWeight: 800, color: T.ink, marginTop: 6 }}>{v || '—'}</div>
    </Glass>
  );
  const banner = it.status === 'lent' ? { tone: 'info', icon: 'handshake', t: `Lent to ${it.lentTo}`, s: `Since ${it.lentSince} · 12 days`, a: 'Mark as returned', fn: () => { upd({ status: 'ok' }); nav.toast('Marked as returned'); } }
    : it.status === 'service' ? { tone: 'warn', icon: 'build', t: 'Descaling due in 5 days', s: 'Every 3 months', a: 'Mark as done', fn: () => { upd({ status: 'ok' }); nav.toast('Next one in 3 months'); } }
    : it.status === 'warranty' ? { tone: 'warn', icon: 'verified_user', t: 'Warranty ends in 3 weeks', s: 'Until ' + it.warranty, a: 'Save receipt', fn: () => nav.toast('Receipt saved') } : null;
  return (
    <Screen bar={false} top={<TopBar left="back" right={<React.Fragment><IconBtn n="share" label="Share" onClick={() => nav.toast('Share link copied')} /><IconBtn n="edit" label="Edit" onClick={() => nav.toast('Edit item')} /></React.Fragment>} />}>
      <div style={{ height: 230, borderRadius: T.r, background: T.modTone(room.hue).bg, display: 'grid', placeItems: 'center', color: T.modTone(room.hue).fg, position: 'relative', overflow: 'hidden', border: `1px solid ${T.hair}` }}>
        <I n={it.icon} s={96} fill />
        <span style={{ position: 'absolute', bottom: 12, right: 12, ...T.bar, borderRadius: 99, padding: '6px 12px', fontSize: T.f(12.5), fontWeight: 700, color: T.ink, display: 'flex', gap: 6, alignItems: 'center' }}><I n="photo_camera" s={16} />Add photo</span>
      </div>
      <h1 style={{ margin: '18px 4px 8px', fontSize: T.f(28), fontWeight: 800, color: T.ink, letterSpacing: -0.5 }}>{it.name}</h1>
      <button onClick={() => nav.go('room', { id: room.id })} style={{ ...T.card, boxShadow: 'none', display: 'inline-flex', alignItems: 'center', gap: 8, minHeight: 44, padding: '0 14px', borderRadius: 999, color: T.ink, fontFamily: 'inherit', fontWeight: 700, fontSize: T.f(14.5), cursor: 'pointer', marginLeft: 2 }}>
        <I n={room.icon} s={20} c={T.modTone(room.hue).fg} fill />{room.name}<I n="chevron_right" s={18} c={T.inkMuted} />{it.spot}
      </button>
      {banner && (
        <div style={{ marginTop: 16, borderRadius: T.r, padding: 14, background: T[banner.tone].bg, display: 'flex', alignItems: 'center', gap: 12 }}>
          <I n={banner.icon} s={28} fill c={T[banner.tone].fg} />
          <div style={{ flex: 1 }}>
            <div style={{ fontWeight: 800, fontSize: T.f(15.5), color: T.ink }}>{banner.t}</div>
            <div style={{ fontSize: T.f(13.5), color: T.inkSoft }}>{banner.s}</div>
          </div>
          <Btn kind="glass" sm onClick={banner.fn}>{banner.a}</Btn>
        </div>
      )}
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, minmax(0,1fr))', gap: 8, marginTop: 18 }}>
        {[['Move', 'move_item'], ['Lend', 'handshake'], ['Label', 'qr_code_2'], ['Copy', 'content_copy']].map(([l, n]) => (
          <button key={l} onClick={() => nav.toast(l)} className="hm-press" style={{ border: 'none', background: 'transparent', display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 6, cursor: 'pointer', fontFamily: 'inherit', color: T.ink, fontSize: T.f(13), fontWeight: 700 }}>
            <span style={{ width: 54, height: 54, borderRadius: 99, background: T.accentSoft, color: T.accentText, display: 'grid', placeItems: 'center' }}><I n={n} s={24} /></span>{l}
          </button>
        ))}
      </div>
      <SecTitle>Details</SecTitle>
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(2, minmax(0,1fr))', gap: 10 }}>
        {fact('Worth', eur(it.value), 'sell')}{fact('Bought', it.bought, 'event')}{fact('Warranty until', it.warranty, 'verified_user')}{fact('How many', it.qty, 'tag')}
      </div>
      <SecTitle>History</SecTitle>
      <Glass pad={0} style={{ padding: '2px 14px' }}>
        {[it.status === 'lent' && ['handshake', 'Lent to Sam', '7 Oct 2026'], ['move_item', 'Moved to ' + room.name, '2 Jun 2026'], ['add_circle', 'Added by Anna', it.bought || 'Jan 2025']].filter(Boolean).map((h, i) => <Row key={i} divider={i > 0} left={<span style={{ width: 36, display: 'grid', placeItems: 'center', color: T.inkSoft }}><I n={h[0]} /></span>} title={h[1]} sub={h[2]} />)}
      </Glass>
    </Screen>
  );
}

function ItemNew() {
  const { T, nav, setData } = useH();
  const [name, setName] = useState('');
  const [room, setRoom] = useState('kitchen');
  const [spot, setSpot] = useState(hroom('kitchen').spots[0]);
  const [qty, setQty] = useState(1);
  const [value, setValue] = useState('');
  const [err, setErr] = useState(false);
  const save = () => {
    if (!name.trim()) return setErr(true);
    const id = Date.now();
    setData(d => ({ ...d, items: [{ id, name, room, spot, cat: 'Other', icon: 'category', value: +value || 0, bought: 'Oct 2026', qty, status: 'ok' }, ...d.items] }));
    nav.replace('item', { id }); nav.toast('Item saved');
  };
  const lbl = t => <div style={{ fontSize: T.f(14.5), fontWeight: 800, color: T.ink, margin: '22px 4px 8px' }}>{t}</div>;
  return (
    <Screen bar={false} top={<TopBar left="close" title="New item" right={<Btn sm onClick={save}>Save</Btn>} />}>
      <Placeholder label="tap to add a photo" h={150} />
      <div style={{ display: 'flex', gap: 8, marginTop: 10 }}>
        <Btn kind="glass" sm icon="photo_camera" style={{ flex: 1 }} onClick={() => nav.toast('Camera')}>Take photo</Btn>
        <Btn kind="glass" sm icon="qr_code_scanner" style={{ flex: 1 }} onClick={() => nav.go('scan')}>Scan barcode</Btn>
      </div>
      {lbl('What is it?')}
      <Field value={name} onChange={v => { setName(v); setErr(false); }} placeholder="e.g. Toolbox" autoFocus />
      {err && <div style={{ color: T.danger.fg, fontWeight: 700, fontSize: T.f(14), margin: '8px 6px 0', display: 'flex', gap: 6, alignItems: 'center' }}><I n="error" s={18} fill />Please give it a name</div>}
      {lbl('Which room?')}
      <div className="hm-hscroll" style={{ display: 'flex', gap: 8, overflowX: 'auto', margin: '0 -16px', padding: '0 16px 4px' }}>
        {HROOMS.map(r => <Chip key={r.id} on={room === r.id} icon={r.icon} onClick={() => { setRoom(r.id); setSpot(r.spots[0]); }}>{r.name}</Chip>)}
      </div>
      {lbl('Where in the ' + hroom(room).name.toLowerCase() + '?')}
      <div style={{ display: 'flex', flexWrap: 'wrap', gap: 8 }}>{hroom(room).spots.map(sp => <Chip key={sp} on={spot === sp} onClick={() => setSpot(sp)}>{sp}</Chip>)}<Chip icon="add" onClick={() => nav.toast('New spot')}>New spot</Chip></div>
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(2, minmax(0,1fr))', gap: 12 }}>
        <div>{lbl('How many?')}
          <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', minHeight: 52, borderRadius: 999, background: T.field, border: `1px solid ${T.hair}`, padding: '0 4px' }}>
            <IconBtn n="remove" label="Fewer" size={42} onClick={() => setQty(Math.max(1, qty - 1))} />
            <span style={{ fontWeight: 800, fontSize: T.f(18), color: T.ink }}>{qty}</span>
            <IconBtn n="add" label="More" size={42} onClick={() => setQty(qty + 1)} />
          </div>
        </div>
        <div>{lbl('Worth (optional)')}<Field value={value} onChange={setValue} placeholder="€" type="number" /></div>
      </div>
      <div style={{ marginTop: 28 }}><Btn full icon="check" onClick={save}>Save item</Btn></div>
    </Screen>
  );
}

function LocationsScreen() {
  const { T, nav, data, s } = useH();
  const count = r => r.extra + data.items.filter(i => i.room === r.id).length;
  const c2 = useCols(2, 4);
  return (
    <Screen top={<TopBar />}>
      <BigTitle title="Rooms" sub={`${HROOMS.length} rooms · ${HROOMS.reduce((a, r) => a + count(r), 0)} items`} mod="locations" />
      <div style={{ display: 'grid', gridTemplateColumns: `repeat(${c2}, minmax(0,1fr))`, gap: 12 }}>
        {HROOMS.map(r => (
          <Glass key={r.id} pad={16} onClick={() => nav.go('room', { id: r.id })} className="hm-press" style={s.cardStyle === 'glass' ? { background: `linear-gradient(155deg, oklch(${T.d ? 0.42 : 0.9} 0.09 ${r.hue} / ${Math.min(s.opacity + 0.15, 0.9)}), ${T.card.background} 70%)` } : undefined}>
            <Thumb icon={r.icon} hue={r.hue} size={48} />
            <div style={{ fontWeight: 800, fontSize: T.f(17), color: T.ink, marginTop: 16 }}>{r.name}</div>
            <div style={{ fontSize: T.f(14), color: T.inkSoft, marginTop: 2 }}>{count(r)} items · {r.spots.length} spots</div>
          </Glass>
        ))}
        <button onClick={() => nav.sheet('quickform', { kind: 'room' })} className="hm-press" style={{ borderRadius: T.r, border: `2px dashed ${T.hair}`, background: 'transparent', minHeight: 150, color: T.accentText, fontFamily: 'inherit', fontWeight: 800, fontSize: T.f(15), display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center', gap: 8, cursor: 'pointer' }}><I n="add_circle" s={32} />Add a room</button>
      </div>
    </Screen>
  );
}

function RoomScreen({ id }) {
  const { T, nav, data } = useH();
  const r = hroom(id) || HROOMS[0];
  const items = data.items.filter(i => i.room === r.id);
  const [spot, setSpot] = useState(null);
  const shown = spot ? items.filter(i => i.spot === spot) : items;
  return (
    <React.Fragment>
      <Screen bar={false} top={<TopBar left="back" right={<IconBtn n="more_horiz" label="Room options" onClick={() => nav.toast('Rename, floor plan, delete')} />} />}>
        <div style={{ display: 'flex', alignItems: 'center', gap: 16, margin: '4px 4px 20px' }}>
          <Thumb icon={r.icon} hue={r.hue} size={68} />
          <div><h1 style={{ margin: 0, fontSize: T.f(30), fontWeight: 800, color: T.ink, letterSpacing: -0.6 }}>{r.name}</h1><div style={{ fontSize: T.f(15), color: T.inkSoft, marginTop: 2 }}>{r.extra + items.length} items</div></div>
        </div>
        <div style={{ fontSize: T.f(14), fontWeight: 800, color: T.inkSoft, margin: '0 4px 8px' }}>Spots in this room</div>
        <div style={{ display: 'flex', flexWrap: 'wrap', gap: 8 }}>
          <Chip on={!spot} onClick={() => setSpot(null)}>Everywhere</Chip>
          {r.spots.map(sp => <Chip key={sp} on={spot === sp} icon="shelves" onClick={() => setSpot(sp)}>{sp}</Chip>)}
        </div>
        <SecTitle>Recently added here</SecTitle>
        {shown.length === 0 ? <Glass style={{ textAlign: 'center', color: T.inkSoft, fontSize: T.f(15) }}>Nothing tracked in this spot yet.</Glass> :
          <Glass pad={0} style={{ padding: '2px 14px' }}>{shown.map((it, i) => <Row key={it.id} divider={i > 0} onClick={() => nav.go('item', { id: it.id })} left={<Thumb icon={it.icon} hue={r.hue} size={46} />} title={it.name} sub={it.spot} right={<I n="chevron_right" c={T.inkMuted} />} />)}</Glass>}
        <div style={{ marginTop: 14 }}><Placeholder label="floor plan of this room" h={150} /></div>
      </Screen>
      <div style={{ position: 'absolute', right: 16, bottom: 34, zIndex: 15 }}><Btn icon="add" onClick={() => nav.go('itemNew')} style={{ minHeight: 54, boxShadow: `0 10px 26px oklch(0.5 0.18 ${T.h} / 0.4)` }}>Add item here</Btn></div>
    </React.Fragment>
  );
}

function DeskScanner() {
  const { T, nav, data } = useH();
  const [code, setCode] = useState('');
  const [res, setRes] = useState(null);
  const look = () => { if (!code.trim()) return; const it = data.items.find(i => i.name.toLowerCase().includes(code.toLowerCase())); setRes(it ? { it } : { none: true }); };
  return (
    <Screen bar={false} top={<TopBar left="back" />}>
      <BigTitle title="Scan or look up a code" sub="Cameras work best on your phone. On a computer, type the code." />
      <div style={{ display: 'grid', gridTemplateColumns: '1.3fr 1fr', gap: 16 }}>
        <Glass pad={22}>
          <div style={{ fontWeight: 800, fontSize: T.f(18), color: T.ink, marginBottom: 6 }}>Type the code</div>
          <div style={{ color: T.inkSoft, fontSize: T.f(14.5), marginBottom: 14 }}>The numbers under the barcode, or the code on a Hoomi label. Try “drill”.</div>
          <div style={{ display: 'flex', gap: 10 }}><div style={{ flex: 1 }}><Field autoFocus value={code} onChange={setCode} placeholder="e.g. 4006381333931" icon="barcode" onEnter={look} /></div><Btn icon="search" onClick={look}>Look up</Btn></div>
          {res && res.it && <Glass pad={14} style={{ marginTop: 16, display: 'flex', alignItems: 'center', gap: 14, boxShadow: 'none' }}><Thumb icon={res.it.icon} hue={hroom(res.it.room).hue} size={52} /><div style={{ flex: 1 }}><div style={{ color: T.ok.fg, fontWeight: 800, fontSize: T.f(13), display: 'flex', gap: 4, alignItems: 'center' }}><I n="check_circle" s={16} fill />Found it</div><div style={{ fontWeight: 800, fontSize: T.f(17), color: T.ink }}>{res.it.name}</div><div style={{ color: T.inkSoft, fontSize: T.f(14) }}>{hroom(res.it.room).name} · {res.it.spot}</div></div><Btn onClick={() => nav.replace('item', { id: res.it.id })}>Open</Btn></Glass>}
          {res && res.none && <Glass pad={14} style={{ marginTop: 16, display: 'flex', alignItems: 'center', gap: 14, boxShadow: 'none' }}><I n="help" s={30} fill c={T.warn.fg} /><div style={{ flex: 1 }}><div style={{ fontWeight: 800, fontSize: T.f(16), color: T.ink }}>This isn't in your home yet</div><div style={{ color: T.inkSoft, fontSize: T.f(14) }}>Add it now and it will be found next time.</div></div><Btn icon="add" onClick={() => nav.replace('itemNew')}>Add as new</Btn></Glass>}
        </Glass>
        <Glass pad={22}>
          <div style={{ fontWeight: 800, fontSize: T.f(18), color: T.ink, marginBottom: 6 }}>Scan with your phone</div>
          <div style={{ color: T.inkSoft, fontSize: T.f(14.5), marginBottom: 14 }}>Point your phone camera at this code to open the scanner there.</div>
          <Placeholder label="QR code" h={180} />
          <div style={{ marginTop: 12 }}><Btn kind="glass" full icon="videocam" onClick={() => nav.toast('Asking for camera access')}>Use this computer's camera</Btn></div>
        </Glass>
      </div>
    </Screen>
  );
}

function ScannerScreen() {
  if (useH().desk) return <DeskScanner />;
  return <PhoneScanner />;
}

function PhoneScanner() {
  const { T, nav, data } = useH();
  const [mode, setMode] = useState('item');
  const [flash, setFlash] = useState(false);
  const [result, setResult] = useState(null);
  const [typing, setTyping] = useState(false);
  const [code, setCode] = useState('');
  useEffect(() => {
    if (result || typing) return;
    const t = setTimeout(() => setResult(mode === 'item' ? { kind: 'found', it: data.items[0] } : { kind: 'food' }), 3200);
    return () => clearTimeout(t);
  }, [result, typing, mode]);
  const dark = { background: 'oklch(0.25 0.01 0 / 0.55)', backdropFilter: 'blur(16px)', WebkitBackdropFilter: 'blur(16px)', border: '1px solid oklch(1 0 0 / 0.18)', color: '#fff' };
  const corner = (pos) => <span style={{ position: 'absolute', width: 34, height: 34, borderColor: '#fff', borderStyle: 'solid', borderWidth: 0, ...pos }}></span>;
  const sheetBtn = { display: 'flex', gap: 10, marginTop: 16 };
  return (
    <div style={{ position: 'absolute', inset: 0, background: '#0d0d10', overflow: 'hidden', color: '#fff' }}>
      <div style={{ position: 'absolute', inset: 0, background: 'repeating-linear-gradient(135deg, oklch(1 0 0 / 0.04) 0 12px, transparent 12px 24px)', display: 'grid', placeItems: 'center' }}><span style={{ fontFamily: 'ui-monospace, Menlo, monospace', fontSize: 12, color: 'oklch(1 0 0 / 0.35)', marginTop: 360 }}>live camera view</span></div>
      <div style={{ position: 'absolute', top: 56, left: 16, right: 16, display: 'flex', alignItems: 'center', gap: 10, zIndex: 3 }}>
        <button onClick={nav.back} style={{ ...dark, height: 46, padding: '0 16px 0 12px', borderRadius: 99, display: 'flex', alignItems: 'center', gap: 6, fontFamily: 'inherit', fontWeight: 700, fontSize: T.f(15), cursor: 'pointer' }}><I n="close" />Close</button>
        <div style={{ flex: 1 }}></div>
        <button onClick={() => setFlash(!flash)} style={{ ...dark, background: flash ? 'oklch(0.95 0.1 95)' : dark.background, color: flash ? '#111' : '#fff', height: 46, padding: '0 16px 0 12px', borderRadius: 99, display: 'flex', alignItems: 'center', gap: 6, fontFamily: 'inherit', fontWeight: 700, fontSize: T.f(15), cursor: 'pointer' }}><I n={flash ? 'flashlight_on' : 'flashlight_off'} fill={flash} />Light</button>
      </div>
      <div style={{ position: 'absolute', top: 120, left: 0, right: 0, textAlign: 'center', zIndex: 2 }}>
        <div style={{ display: 'inline-flex', ...dark, borderRadius: 99, padding: 4, gap: 4 }}>
          {[['item', 'Things', 'inventory_2'], ['food', 'Food', 'kitchen']].map(([v, l, n]) => <button key={v} onClick={() => { setMode(v); setResult(null); }} style={{ border: 'none', borderRadius: 99, minHeight: 40, padding: '0 16px', display: 'flex', alignItems: 'center', gap: 6, background: mode === v ? '#fff' : 'transparent', color: mode === v ? '#111' : '#fff', fontFamily: 'inherit', fontWeight: 700, fontSize: T.f(14), cursor: 'pointer' }}><I n={n} s={18} fill={mode === v} />{l}</button>)}
        </div>
      </div>
      <div style={{ position: 'absolute', top: 230, left: '50%', width: 260, height: 260, marginLeft: -130 }}>
        <div style={{ position: 'absolute', inset: 0, borderRadius: 28, boxShadow: '0 0 0 2000px oklch(0 0 0 / 0.45)' }}></div>
        {corner({ top: 0, left: 0, borderTopWidth: 5, borderLeftWidth: 5, borderTopLeftRadius: 28 })}
        {corner({ top: 0, right: 0, borderTopWidth: 5, borderRightWidth: 5, borderTopRightRadius: 28 })}
        {corner({ bottom: 0, left: 0, borderBottomWidth: 5, borderLeftWidth: 5, borderBottomLeftRadius: 28 })}
        {corner({ bottom: 0, right: 0, borderBottomWidth: 5, borderRightWidth: 5, borderBottomRightRadius: 28 })}
        {!result && <div className="hm-scanline" style={{ position: 'absolute', left: 20, right: 20, height: 3, borderRadius: 3, background: T.accent, boxShadow: `0 0 18px ${T.accent}` }}></div>}
      </div>
      <div style={{ position: 'absolute', top: 512, left: 24, right: 24, textAlign: 'center', fontSize: T.f(17), fontWeight: 700, lineHeight: 1.4, textShadow: '0 1px 8px oklch(0 0 0 / 0.6)' }}>{mode === 'item' ? 'Point the camera at a Hoomi label or barcode' : 'Point the camera at the barcode on the package'}<div style={{ fontSize: T.f(14), fontWeight: 500, opacity: 0.85, marginTop: 4 }}>It scans by itself. No button needed.</div></div>
      {!result && !typing && <div style={{ position: 'absolute', left: 16, right: 16, bottom: 40, display: 'flex', justifyContent: 'center' }}><button onClick={() => setTyping(true)} style={{ ...dark, minHeight: 52, padding: '0 22px', borderRadius: 99, display: 'flex', alignItems: 'center', gap: 8, fontFamily: 'inherit', fontWeight: 700, fontSize: T.f(15.5), cursor: 'pointer' }}><I n="keyboard" />Type the code instead</button></div>}
      {typing && !result && (
        <div className="hm-up" style={{ position: 'absolute', left: 0, right: 0, top: 120, bottom: 0, ...T.sheet, borderRadius: `${T.r + 8}px ${T.r + 8}px 0 0`, padding: '22px 18px', color: T.ink, zIndex: 5 }}>
          <h2 style={{ margin: '0 0 6px', fontSize: T.f(21), fontWeight: 800 }}>Type the code</h2>
          <div style={{ color: T.inkSoft, fontSize: T.f(14.5), marginBottom: 14 }}>The numbers under the barcode, or the code on a Hoomi label.</div>
          <Field autoFocus value={code} onChange={setCode} placeholder="e.g. 4006381333931" onEnter={() => setResult({ kind: 'none', code })} />
          <div style={sheetBtn}><Btn kind="glass" style={{ flex: 1 }} onClick={() => setTyping(false)}>Back to camera</Btn><Btn style={{ flex: 1 }} icon="search" onClick={() => setResult({ kind: 'none', code })}>Look up</Btn></div>
        </div>
      )}
      {result && (
        <div className="hm-up" style={{ position: 'absolute', left: 10, right: 10, bottom: 26, ...T.sheet, borderRadius: T.r + 6, padding: 18, color: T.ink, zIndex: 6 }}>
          {result.kind === 'found' && <React.Fragment>
            <div style={{ display: 'flex', alignItems: 'center', gap: 8, color: T.ok.fg, fontWeight: 800, fontSize: T.f(14) }}><I n="check_circle" fill s={20} />Found it</div>
            <div style={{ display: 'flex', alignItems: 'center', gap: 14, marginTop: 12 }}><Thumb icon={result.it.icon} hue={hroom(result.it.room).hue} size={56} /><div><div style={{ fontWeight: 800, fontSize: T.f(19) }}>{result.it.name}</div><div style={{ color: T.inkSoft, fontSize: T.f(14.5) }}>{hroom(result.it.room).name} · {result.it.spot}</div></div></div>
            <div style={sheetBtn}><Btn kind="glass" style={{ flex: 1 }} icon="refresh" onClick={() => setResult(null)}>Scan again</Btn><Btn style={{ flex: 1 }} onClick={() => nav.replace('item', { id: result.it.id })}>Open</Btn></div>
          </React.Fragment>}
          {result.kind === 'food' && <React.Fragment>
            <div style={{ display: 'flex', alignItems: 'center', gap: 8, color: T.ok.fg, fontWeight: 800, fontSize: T.f(14) }}><I n="check_circle" fill s={20} />Product recognised</div>
            <div style={{ display: 'flex', alignItems: 'center', gap: 14, marginTop: 12 }}><Thumb icon="local_drink" hue={135} size={56} /><div><div style={{ fontWeight: 800, fontSize: T.f(19) }}>Organic whole milk, 1 L</div><div style={{ color: T.inkSoft, fontSize: T.f(14.5) }}>You already have 2 in the fridge</div></div></div>
            <div style={sheetBtn}><Btn kind="glass" style={{ flex: 1 }} onClick={() => setResult(null)}>Scan again</Btn><Btn style={{ flex: 1 }} icon="add" onClick={() => { nav.back(); nav.toast('Milk added to Pantry'); }}>Add to pantry</Btn></div>
          </React.Fragment>}
          {result.kind === 'none' && <React.Fragment>
            <div style={{ display: 'flex', alignItems: 'center', gap: 8, color: T.warn.fg, fontWeight: 800, fontSize: T.f(14) }}><I n="help" fill s={20} />New code</div>
            <div style={{ fontWeight: 800, fontSize: T.f(19), marginTop: 10 }}>This isn't in your home yet</div>
            <div style={{ color: T.inkSoft, fontSize: T.f(14.5), marginTop: 4 }}>Code {result.code || '—'}. Add it now and it will be found next time.</div>
            <div style={sheetBtn}><Btn kind="glass" style={{ flex: 1 }} onClick={() => { setResult(null); setTyping(false); }}>Try again</Btn><Btn style={{ flex: 1 }} icon="add" onClick={() => nav.replace('itemNew')}>Add as new</Btn></div>
          </React.Fragment>}
        </div>
      )}
    </div>
  );
}

Object.assign(window, { StatusPill, Fab, ItemsScreen, ItemDetail, ItemNew, LocationsScreen, RoomScreen, ScannerScreen, DeskScanner, PhoneScanner });
