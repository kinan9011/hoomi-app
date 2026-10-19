function useReorder(order, setOrder) {
  const [drag, setDrag] = useState(null);
  return id => ({
    draggable: true,
    onDragStart: e => { setDrag(id); e.dataTransfer.effectAllowed = 'move'; try { e.dataTransfer.setData('text/plain', id); } catch (x) {} },
    onDragOver: e => { e.preventDefault(); if (drag && drag !== id) { const o = [...order]; const a = o.indexOf(drag), b = o.indexOf(id); o.splice(a, 1); o.splice(b, 0, drag); setOrder(o); } },
    onDragEnd: () => setDrag(null),
    dragging: drag === id,
  });
}

function useAttention() {
  const { s, data, setData, nav } = useH();
  const list = data.attention.filter(a => s.enabled.includes(a.mod));
  const act = a => {
    if (a.go) return nav.go(a.go.n, a.go.p);
    setData(d => ({ ...d, attention: d.attention.filter(x => x.id !== a.id) }));
    nav.toast(a.action === 'Done' ? 'Marked as done' : 'Got it');
  };
  return [list, act];
}

const HTODAY = { id: 'today', name: 'Today list', icon: 'wb_sunny', hue: 50, desc: 'Things that need your attention' };
const hblockMod = id => id === 'today' ? HTODAY : hmod(id);

function EditBadge({ onClick }) {
  const { T } = useH();
  return <button aria-label="Remove from home" onClick={e => { e.stopPropagation(); onClick(); }} style={{ position: 'absolute', top: -6, left: -6, width: 26, height: 26, borderRadius: 99, border: 'none', background: T.d ? '#eee' : '#333', color: T.d ? '#111' : '#fff', display: 'grid', placeItems: 'center', cursor: 'pointer', zIndex: 2, padding: 0 }}><I n="remove" s={18} /></button>;
}

function WidgetBody({ id, size }) {
  const { T, data } = useH();
  const [att, act] = useAttention();
  const wide = size === 'w';
  const big = (v, l) => <React.Fragment><div style={{ fontSize: T.f(wide ? 28 : 25), fontWeight: 800, color: T.ink, letterSpacing: -0.5, lineHeight: 1.1 }}>{v}</div><div style={{ fontSize: T.f(13.5), color: T.inkSoft, marginTop: 4, lineHeight: 1.3 }}>{l}</div></React.Fragment>;
  if (id === 'today') {
    if (!att.length) return big('All done', 'Nothing needs you today');
    if (!wide) return big(att.length + ' things', att[0].title);
    return <div style={{ margin: '-6px -4px 0' }}>{att.slice(0, 2).map((a, i) => <Row key={a.id} divider={i > 0} onClick={e => { e.stopPropagation(); act(a); }} left={<ModIcon m={a.mod} size={34} />} title={a.title} sub={a.sub} right={<I n="chevron_right" c={T.inkMuted} />} />)}</div>;
  }
  if (id === 'pantry') {
    const soon = data.pantry.filter(p => p.days <= 3).sort((a, b) => a.days - b.days);
    return (
      <div>
        {big(`${soon.length} foods`, 'need to be used soon')}
        <div style={{ display: 'flex', gap: 6, flexWrap: 'wrap', marginTop: 10 }}>{soon.slice(0, wide ? 4 : 1).map(p => <Pill key={p.id} tone={p.days < 0 ? 'danger' : 'warn'} icon={p.days < 0 ? 'error' : 'schedule'}>{p.name} · {p.days < 0 ? 'expired' : p.days === 1 ? 'tomorrow' : p.days + ' days'}</Pill>)}</div>
      </div>
    );
  }
  if (id === 'expenses') return <div>{big('€1,284', wide ? 'spent of €1,800 this month' : 'spent this month')}<div style={{ marginTop: 10 }}><Bar v={1284 / 1800} hue={155} /></div><div style={{ fontSize: T.f(13.5), color: T.ok.fg, fontWeight: 700, marginTop: 8 }}>€516 left</div></div>;
  if (id === 'shopping') { const left = data.shop.filter(x => !x.done); return <div>{big(left.length, 'left to buy')}{wide && <div style={{ fontSize: T.f(14), color: T.inkSoft, marginTop: 8 }}>{left.slice(0, 4).map(x => x.name).join(', ')}</div>}</div>; }
  if (id === 'maintenance') return big('5 days', 'Descale espresso machine');
  if (id === 'items') return big(data.items.length + 237, 'things in your home');
  if (id === 'calendar') return big('Tomorrow', 'Streaming renews');
  if (id === 'subscriptions') return big('€85', wide ? '7 regular payments a month' : 'a month');
  if (id === 'utilities') return big('312 kWh', 'power this month');
  if (id === 'recipes') return big('5', 'recipes you can cook now');
  if (id === 'supplies') return big('2 low', 'Batteries, dish soap');
  if (id === 'wardrobe') return big('64', 'pieces of clothing');
  if (id === 'locations') return big(HROOMS.length, 'rooms');
  if (id === 'printing') return big('2 low', 'filament spools');
  return big('Open', hmod(id).desc);
}

function HomeScreen() {
  const { T, s, set, nav, desk } = useH();
  const [edit, setEdit] = useState(false);
  const blocks = s.home.filter(b => b.id === 'today' || s.enabled.includes(b.id));
  const keys = blocks.map(b => b.id);
  const setOrder = o => set({ home: [...o.map(id => s.home.find(b => b.id === id)), ...s.home.filter(b => !o.includes(b.id))] });
  const rp = useReorder(keys, setOrder);
  const cols = desk ? 8 : 4;
  const iconR = Math.min(64 * 0.34, T.r * 64 / 52);
  return (
    <Screen top={<TopBar right={desk ? null : <React.Fragment><IconBtn n="search" label="Search" onClick={nav.openSearch} /><IconBtn n="notifications" label="Notifications" badge onClick={() => nav.go('notifications')} /><IconBtn n="add" label="Add something" accent onClick={() => nav.sheet('quickadd')} /></React.Fragment>} />}>
      <div style={{ display: 'flex', alignItems: 'flex-end', gap: 12, margin: '2px 4px 18px' }}>
        <div style={{ flex: 1 }}>
          <div style={{ fontSize: T.f(14), fontWeight: 600, color: T.inkSoft }}>Monday, 19 October</div>
          <h1 style={{ margin: '4px 0 0', fontSize: T.f(desk ? 36 : 28), lineHeight: 1.1, fontWeight: 800, color: T.ink, letterSpacing: -0.7 }}>Good morning, Anna</h1>
        </div>
        {!edit && <Btn kind="glass" sm icon="edit" onClick={() => setEdit(true)}>Edit</Btn>}
      </div>
      {edit && (
        <Glass pad={12} style={{ display: 'flex', alignItems: 'center', gap: 10, marginBottom: 18, flexWrap: 'wrap' }}>
          <I n="touch_app" c={T.accentText} />
          <div style={{ flex: 1, minWidth: 160, fontSize: T.f(14), color: T.inkSoft, lineHeight: 1.35 }}>Drag to move. Tap a tile to make it an icon or a widget.</div>
          <Btn kind="tonal" sm icon="add" onClick={() => nav.sheet('homeAdd')}>Add</Btn>
          <Btn sm onClick={() => setEdit(false)}>Done</Btn>
        </Glass>
      )}
      <div style={{ display: 'grid', gridTemplateColumns: `repeat(${cols}, minmax(0,1fr))`, gridAutoRows: 96, gap: desk ? '16px 16px' : '14px 8px', gridAutoFlow: 'dense' }}>
        {blocks.map(b => {
          const m = hblockMod(b.id); const p = rp(b.id);
          const open = () => edit ? nav.sheet('homeBlock', { id: b.id }) : b.id === 'today' ? null : nav.tab(b.id);
          const wrap = { ...(edit ? p : {}), key: b.id, className: edit ? 'hm-wiggle' : 'hm-press', onClick: open };
          if (b.kind === 'icon') return (
            <div {...wrap} style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 7, cursor: edit ? 'grab' : 'pointer', position: 'relative', opacity: p.dragging ? 0.35 : 1, minWidth: 0 }}>
              <div style={{ position: 'relative' }}>
                {edit && <EditBadge onClick={() => set({ home: s.home.filter(x => x.id !== b.id) })} />}
                <ModIcon m={m} size={64} />
              </div>
              <span style={{ fontSize: Math.min(T.f(12.5), 14), fontWeight: 700, color: T.ink, textAlign: 'center', lineHeight: 1.2, maxWidth: '100%', overflow: 'hidden', textOverflow: 'ellipsis', whiteSpace: 'nowrap' }}>{m.name}</span>
            </div>
          );
          return (
            <div {...wrap} style={{ gridColumn: `span ${b.size === 'w' ? 4 : 2}`, gridRow: 'span 2', position: 'relative', opacity: p.dragging ? 0.35 : 1, minWidth: 0 }}>
              {edit && <EditBadge onClick={() => set({ home: s.home.filter(x => x.id !== b.id) })} />}
              <Glass pad={15} style={{ height: '100%', boxSizing: 'border-box', overflow: 'hidden', cursor: edit ? 'grab' : 'pointer', background: s.cardStyle === 'glass' ? `linear-gradient(160deg, oklch(${T.d ? 0.42 : 0.92} 0.09 ${m.hue} / ${s.opacity}), ${T.card.background})` : T.card.background }}>
                <div style={{ display: 'flex', alignItems: 'center', gap: 10, marginBottom: 12 }}>
                  <ModIcon m={m} size={30} />
                  <span style={{ flex: 1, fontWeight: 800, fontSize: T.f(14.5), color: T.ink, whiteSpace: 'nowrap', overflow: 'hidden', textOverflow: 'ellipsis' }}>{b.id === 'today' ? 'Today' : m.name}</span>
                  {b.id !== 'today' && <I n="arrow_outward" s={18} c={T.inkMuted} />}
                </div>
                <WidgetBody id={b.id} size={b.size} />
              </Glass>
            </div>
          );
        })}
        {!edit && (
          <div onClick={() => nav.sheet('apps')} className="hm-press" style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 7, cursor: 'pointer' }}>
            <div style={{ ...T.card, boxShadow: 'none', width: 64, height: 64, borderRadius: iconR, display: 'grid', placeItems: 'center', color: T.inkSoft, boxSizing: 'border-box' }}><I n="apps" s={30} /></div>
            <span style={{ fontSize: Math.min(T.f(12.5), 14), fontWeight: 700, color: T.inkSoft }}>All apps</span>
          </div>
        )}
      </div>
    </Screen>
  );
}

function OptionCard({ on, icon, title, sub, onClick, preview }) {
  const { T } = useH();
  return (
    <button onClick={onClick} aria-pressed={on} className="hm-press" style={{ ...T.card, boxShadow: 'none', border: on ? `2.5px solid ${T.accent}` : T.card.border, borderRadius: T.r, padding: 12, display: 'flex', flexDirection: 'column', alignItems: 'flex-start', gap: 8, cursor: 'pointer', fontFamily: 'inherit', textAlign: 'left', minWidth: 0 }}>
      {preview || <I n={icon} s={26} c={on ? T.accentText : T.inkSoft} fill={on} />}
      <div style={{ fontWeight: 800, fontSize: T.f(14.5), color: T.ink }}>{title}</div>
      {sub && <div style={{ fontSize: T.f(12.5), color: T.inkSoft, lineHeight: 1.3 }}>{sub}</div>}
    </button>
  );
}

function HomeBlockSheet({ id }) {
  const { T, s, set, nav } = useH();
  const b = s.home.find(x => x.id === id) || { id, kind: 'icon' };
  const m = hblockMod(id);
  const cur = b.kind === 'icon' ? 'icon' : b.size;
  const pick = v => { set({ home: s.home.map(x => x.id === id ? (v === 'icon' ? { id, kind: 'icon' } : { id, kind: 'widget', size: v }) : x) }); nav.closeSheet(); };
  const mini = (cells) => <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 10px)', gridAutoRows: 10, gap: 3 }}>{cells}</div>;
  const cell = (span, on, k) => <span key={k} style={{ gridColumn: `span ${span[0]}`, gridRow: `span ${span[1]}`, borderRadius: 3, background: on ? T.accent : T.hair }}></span>;
  const opts = [
    id !== 'today' && { v: 'icon', t: 'App icon', d: 'Small, just opens', p: mini([cell([1, 1], true, 0), cell([1, 1], false, 1), cell([1, 1], false, 2), cell([1, 1], false, 3), cell([1, 1], false, 4), cell([1, 1], false, 5), cell([1, 1], false, 6), cell([1, 1], false, 7)]) },
    { v: 's', t: 'Small widget', d: 'Shows one number', p: mini([cell([2, 2], true, 0), cell([1, 1], false, 1), cell([1, 1], false, 2), cell([1, 1], false, 3), cell([1, 1], false, 4)]) },
    { v: 'w', t: 'Wide widget', d: 'Shows more detail', p: mini([cell([4, 2], true, 0)]) },
  ].filter(Boolean);
  return (
    <SheetFrame title={m.name} onClose={nav.closeSheet}>
      <div style={{ fontSize: T.f(14.5), color: T.inkSoft, margin: '-6px 0 14px' }}>How should this look on Home?</div>
      <div style={{ display: 'grid', gridTemplateColumns: `repeat(${opts.length}, minmax(0,1fr))`, gap: 10 }}>
        {opts.map(o => <OptionCard key={o.v} on={cur === o.v} title={o.t} sub={o.d} preview={o.p} onClick={() => pick(o.v)} />)}
      </div>
      <div style={{ marginTop: 16 }}><Btn kind="danger" full icon="remove_circle" onClick={() => { set({ home: s.home.filter(x => x.id !== id) }); nav.closeSheet(); nav.toast(m.name + ' removed from Home'); }}>Remove from Home</Btn></div>
    </SheetFrame>
  );
}

function HomeAddSheet() {
  const { T, s, set, nav } = useH();
  const on = s.home.map(b => b.id);
  const avail = [!on.includes('today') && HTODAY, ...HMODULES.filter(m => s.enabled.includes(m.id) && !on.includes(m.id))].filter(Boolean);
  const add = (m, kind) => { set({ home: [...s.home, kind === 'icon' ? { id: m.id, kind: 'icon' } : { id: m.id, kind: 'widget', size: kind }] }); nav.toast(m.name + ' added to Home'); };
  return (
    <SheetFrame title="Add to Home" onClose={nav.closeSheet} tall>
      <div style={{ fontSize: T.f(14), fontWeight: 800, color: T.inkSoft, margin: '0 4px 8px' }}>Start from a layout</div>
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(3, minmax(0,1fr))', gap: 10 }}>
        <OptionCard icon="apps" title="Icons" sub="Like a phone" onClick={() => { set({ home: HHOME_PRESETS.icons() }); nav.closeSheet(); }} />
        <OptionCard icon="dashboard" title="Widgets" sub="Numbers first" onClick={() => { set({ home: HHOME_PRESETS.widgets() }); nav.closeSheet(); }} />
        <OptionCard icon="view_quilt" title="Mix" sub="A bit of both" onClick={() => { set({ home: HHOME_PRESETS.mix() }); nav.closeSheet(); }} />
      </div>
      <SecTitle>Not on Home yet</SecTitle>
      {avail.length === 0 && <div style={{ color: T.inkSoft, fontSize: T.f(15), padding: '4px 4px 10px' }}>Everything is already on Home.</div>}
      {avail.map((m, i) => (
        <Row key={m.id} divider={i > 0} left={m.id === 'today' ? <div style={{ width: 42, height: 42, borderRadius: 13, background: T.warn.bg, color: T.warn.fg, display: 'grid', placeItems: 'center' }}><I n="wb_sunny" fill /></div> : <ModIcon m={m} size={42} />} title={m.name} sub={m.desc}
          right={<div style={{ display: 'flex', gap: 6 }}>{m.id !== 'today' && <Btn kind="glass" sm onClick={() => add(m, 'icon')}>Icon</Btn>}<Btn kind="tonal" sm onClick={() => add(m, m.id === 'today' ? 'w' : 's')}>Widget</Btn></div>} />
      ))}
    </SheetFrame>
  );
}

function AllAppsSheet() {
  const { T, s, set, nav } = useH();
  const [pinMode, setPinMode] = useState(false);
  const on = HMODULES.filter(m => s.enabled.includes(m.id));
  const off = HMODULES.filter(m => !s.enabled.includes(m.id));
  const tap = m => {
    if (pinMode) {
      if (s.barSlots.includes(m.id)) return set({ barSlots: s.barSlots.filter(x => x !== m.id) });
      if (s.barSlots.length >= 3) return nav.toast('The bar holds 3 shortcuts. Remove one first.');
      return set({ barSlots: [...s.barSlots, m.id] });
    }
    nav.closeSheet(); nav.tab(m.id);
  };
  return (
    <SheetFrame title="All apps" onClose={nav.closeSheet} tall>
      <Glass pad={12} style={{ display: 'flex', alignItems: 'center', gap: 12, marginBottom: 18, boxShadow: 'none' }}>
        <I n="push_pin" fill c={T.accentText} />
        <div style={{ flex: 1, fontSize: T.f(14), color: T.inkSoft, lineHeight: 1.35 }}>{pinMode ? `Tap to add or remove. ${s.barSlots.length} of 3 used.` : 'Choose up to 3 shortcuts for the bottom bar.'}</div>
        <Btn kind={pinMode ? 'primary' : 'tonal'} sm onClick={() => setPinMode(!pinMode)}>{pinMode ? 'Done' : 'Choose'}</Btn>
      </Glass>
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, minmax(0,1fr))', gap: '18px 6px' }}>
        {on.map(m => {
          const pinned = s.barSlots.includes(m.id);
          return (
            <div key={m.id} onClick={() => tap(m)} className="hm-press" style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 7, cursor: 'pointer', position: 'relative', minWidth: 0 }}>
              <div style={{ position: 'relative', opacity: pinMode && !pinned ? 0.55 : 1 }}>
                <ModIcon m={m} size={60} />
                {pinned && <span style={{ position: 'absolute', top: -6, right: -6, width: 24, height: 24, borderRadius: 99, background: T.accent, color: T.accentInk, display: 'grid', placeItems: 'center' }}><I n="push_pin" s={15} fill /></span>}
              </div>
              <span style={{ fontSize: T.f(12.5), fontWeight: 700, color: T.ink, textAlign: 'center', lineHeight: 1.2, maxWidth: '100%', overflow: 'hidden', textOverflow: 'ellipsis', whiteSpace: 'nowrap' }}>{m.name}</span>
            </div>
          );
        })}
      </div>
      {off.length > 0 && <React.Fragment>
        <SecTitle>Not turned on</SecTitle>
        {off.map((m, i) => <Row key={m.id} divider={i > 0} left={<div style={{ filter: 'grayscale(0.6)', opacity: 0.8 }}><ModIcon m={m} size={42} /></div>} title={m.name} sub={m.desc} right={<Btn kind="tonal" sm onClick={() => { set({ enabled: [...s.enabled, m.id], home: [...s.home, { id: m.id, kind: 'icon' }] }); nav.toast(m.name + ' turned on'); }}>Turn on</Btn>} />)}
      </React.Fragment>}
      <div style={{ marginTop: 18 }}><Btn kind="glass" full icon="tune" onClick={() => { nav.closeSheet(); nav.tab('modules'); }}>Manage apps</Btn></div>
    </SheetFrame>
  );
}

function SearchOverlay() {
  const { T, s, nav, data, desk } = useH();
  const [q, setQ] = useState('');
  const [type, setType] = useState('All');
  const ql = q.trim().toLowerCase();
  const groups = [];
  if (ql.length >= 2) {
    const add = (k, rows) => rows.length && (type === 'All' || type === k) && groups.push({ k, rows });
    add('Apps', HMODULES.filter(m => s.enabled.includes(m.id) && (m.name + ' ' + m.desc).toLowerCase().includes(ql)).map(m => ({ key: 'm' + m.id, left: <ModIcon m={m} size={42} />, title: m.name, sub: 'Open app', go: () => nav.tab(m.id) })));
    add('Items', data.items.filter(i => (i.name + i.cat).toLowerCase().includes(ql)).map(i => ({ key: 'i' + i.id, left: <Thumb icon={i.icon} hue={255} size={42} />, title: i.name, sub: hroom(i.room).name + ' · ' + i.spot, go: () => nav.go('item', { id: i.id }) })));
    if (s.enabled.includes('pantry')) add('Food', data.pantry.filter(p => p.name.toLowerCase().includes(ql)).map(p => ({ key: 'p' + p.id, left: <Thumb icon={p.icon} hue={135} size={42} />, title: p.name, sub: p.store + ' · ' + p.qty + ' ' + p.unit, go: () => nav.tab('pantry') })));
    add('Rooms', HROOMS.filter(r => r.name.toLowerCase().includes(ql)).map(r => ({ key: 'r' + r.id, left: <Thumb icon={r.icon} hue={r.hue} size={42} />, title: r.name, sub: 'Room', go: () => nav.go('room', { id: r.id }) })));
    if (s.enabled.includes('expenses')) add('Money', data.tx.filter(t => (t.payee + t.cat).toLowerCase().includes(ql)).map(t => ({ key: 't' + t.id, left: <Thumb icon={t.icon} hue={155} size={42} />, title: t.payee, sub: eur(t.amt, true) + ' · ' + t.date, go: () => nav.tab('expenses') })));
  }
  const pick = g => { nav.closeSearch(); g(); };
  const body = (
    <React.Fragment>
      <div style={{ padding: desk ? '20px 20px 8px' : '56px 16px 8px', display: 'flex', gap: 10, alignItems: 'center' }}>
        <div style={{ flex: 1 }}><Field autoFocus value={q} onChange={setQ} icon="search" placeholder="Search items, food, rooms…" /></div>
        <Btn kind="ghost" sm onClick={nav.closeSearch}>{desk ? 'Esc' : 'Cancel'}</Btn>
      </div>
      <div className="hm-hscroll" style={{ display: 'flex', gap: 8, overflowX: 'auto', padding: desk ? '6px 20px 10px' : '6px 16px 10px' }}>
        {['All', 'Apps', 'Items', 'Food', 'Rooms', 'Money'].map(k => <Chip key={k} on={type === k} onClick={() => setType(k)}>{k}</Chip>)}
      </div>
      <div className="hm-scroll" style={{ flex: 1, overflowY: 'auto', padding: desk ? '0 20px 24px' : '0 16px 40px' }}>
        {ql.length < 2 && <React.Fragment>
          <SecTitle style={{ marginTop: 12 }}>Recent</SecTitle>
          <div style={{ display: 'flex', flexWrap: 'wrap', gap: 8 }}>{['drill', 'milk', 'kitchen', 'router'].map(r => <Chip key={r} icon="history" onClick={() => setQ(r)}>{r}</Chip>)}</div>
          <div style={{ textAlign: 'center', color: T.inkSoft, fontSize: T.f(15), marginTop: 40, lineHeight: 1.5 }}><I n="manage_search" s={44} c={T.accentText} /><div style={{ fontWeight: 800, color: T.ink, fontSize: T.f(17), marginTop: 8 }}>Find anything in your home</div>Type a name, a room or an app.</div>
        </React.Fragment>}
        {ql.length >= 2 && groups.length === 0 && <div style={{ textAlign: 'center', color: T.inkSoft, fontSize: T.f(15), marginTop: 50 }}><I n="search_off" s={44} c={T.inkMuted} /><div style={{ fontWeight: 800, color: T.ink, fontSize: T.f(17), marginTop: 8 }}>Nothing found for “{q}”</div>Check the spelling or try another word.</div>}
        {groups.map(g => (
          <div key={g.k}>
            <div style={{ fontSize: T.f(13), fontWeight: 800, color: T.inkMuted, margin: '16px 4px 4px' }}>{g.k}</div>
            <Glass pad={6} style={{ padding: '2px 12px' }}>{g.rows.map((r, i) => <Row key={r.key} divider={i > 0} onClick={() => pick(r.go)} left={r.left} title={r.title} sub={r.sub} right={<I n="chevron_right" c={T.inkMuted} />} />)}</Glass>
          </div>
        ))}
      </div>
    </React.Fragment>
  );
  if (desk) return (
    <div style={{ position: 'absolute', inset: 0, zIndex: 80, display: 'flex', justifyContent: 'center', alignItems: 'flex-start', paddingTop: 70 }}>
      <div className="hm-fade" onClick={nav.closeSearch} style={{ position: 'absolute', inset: 0, background: 'oklch(0.1 0.02 0 / 0.38)' }}></div>
      <div className="hm-up" style={{ ...T.sheet, position: 'relative', width: 680, height: 600, borderRadius: T.r + 6, display: 'flex', flexDirection: 'column', overflow: 'hidden' }}>{body}</div>
    </div>
  );
  return <div className="hm-fade" style={{ position: 'absolute', inset: 0, zIndex: 80, ...T.sheet, borderRadius: 0, border: 'none', display: 'flex', flexDirection: 'column' }}>{body}</div>;
}

function QuickAddSheet() {
  const { T, s, nav } = useH();
  const opts = [
    { m: 'items', l: 'Something I own', d: 'A thing with a photo and a place', go: () => nav.go('itemNew') },
    { m: 'pantry', l: 'Food', d: 'With an expiry date', go: () => nav.sheet('quickform', { kind: 'food' }) },
    { m: 'shopping', l: 'To shopping list', d: 'Weekly groceries', go: () => nav.sheet('quickform', { kind: 'shop' }) },
    { m: 'expenses', l: 'An expense', d: 'What you paid', go: () => nav.sheet('expense') },
    { m: 'locations', l: 'A room or shelf', d: 'Where things live', go: () => nav.sheet('quickform', { kind: 'room' }) },
    { m: 'maintenance', l: 'A reminder', d: 'Clean, service, repair', go: () => nav.sheet('quickform', { kind: 'reminder' }) },
    { m: 'utilities', l: 'Meter reading', d: 'Power, water or gas', go: () => nav.sheet('reading') },
    { m: 'subscriptions', l: 'A subscription', d: 'Something you pay regularly', go: () => nav.sheet('quickform', { kind: 'sub' }) },
  ].filter(o => s.enabled.includes(o.m));
  return (
    <SheetFrame title="What do you want to add?" onClose={nav.closeSheet}>
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(2, minmax(0,1fr))', gap: 10 }}>
        {opts.map(o => (
          <Glass key={o.l} pad={14} onClick={o.go} className="hm-press">
            <ModIcon m={o.m} size={44} />
            <div style={{ fontWeight: 800, fontSize: T.f(15.5), color: T.ink, marginTop: 12, lineHeight: 1.25 }}>{o.l}</div>
            <div style={{ fontSize: T.f(13), color: T.inkSoft, marginTop: 3, lineHeight: 1.3 }}>{o.d}</div>
          </Glass>
        ))}
      </div>
      <div style={{ marginTop: 12 }}><Btn kind="glass" full icon="qr_code_scanner" onClick={() => { nav.closeSheet(); nav.go('scan'); }}>Scan a barcode instead</Btn></div>
    </SheetFrame>
  );
}

function QuickFormSheet({ kind }) {
  const { T, nav, setData } = useH();
  const cfg = {
    food: { t: 'Add food', ph: 'e.g. Tomatoes', chips: ['Fridge', 'Freezer', 'Cupboard'], cl: 'Where is it?' },
    shop: { t: 'Add to shopping list', ph: 'e.g. Coffee beans', chips: ['Fruit & veg', 'Dairy', 'Bakery', 'Pantry', 'Household'], cl: 'Aisle' },
    room: { t: 'Add a room or shelf', ph: 'e.g. Guest room', chips: ['Room', 'Shelf', 'Box', 'Cupboard'], cl: 'What is it?' },
    reminder: { t: 'Add a reminder', ph: 'e.g. Clean the oven', chips: ['Once', 'Every month', 'Every 3 months', 'Every year'], cl: 'How often?' },
    sub: { t: 'Add a subscription', ph: 'e.g. Music streaming', chips: ['Every month', 'Every 3 months', 'Every year'], cl: 'How often do you pay?' },
    tag: { t: 'New tag', ph: 'e.g. Gifts', chips: ['Pink', 'Orange', 'Green', 'Blue', 'Violet'], cl: 'Colour' },
  }[kind];
  const [v, setV] = useState('');
  const [c, setC] = useState(cfg.chips[0]);
  const save = () => {
    if (!v.trim()) return;
    if (kind === 'food') setData(d => ({ ...d, pantry: [...d.pantry, { id: Date.now(), name: v, icon: 'nutrition', store: c, qty: 1, unit: '', days: 7 }] }));
    if (kind === 'shop') setData(d => ({ ...d, shop: [{ id: Date.now(), name: v, qty: '1', aisle: c, done: false }, ...d.shop] }));
    nav.closeSheet(); nav.toast(`“${v}” added`);
  };
  return (
    <SheetFrame title={cfg.t} onClose={nav.closeSheet}>
      <div style={{ display: 'grid', gap: 16 }}>
        <Field autoFocus value={v} onChange={setV} placeholder={cfg.ph} onEnter={save} />
        <div>
          <div style={{ fontSize: T.f(14), fontWeight: 700, color: T.inkSoft, margin: '0 4px 8px' }}>{cfg.cl}</div>
          <div style={{ display: 'flex', flexWrap: 'wrap', gap: 8 }}>{cfg.chips.map(x => <Chip key={x} on={c === x} onClick={() => setC(x)}>{x}</Chip>)}</div>
        </div>
        <Btn full icon="check" onClick={save}>Save</Btn>
      </div>
    </SheetFrame>
  );
}

Object.assign(window, { useReorder, useAttention, HomeScreen, HomeBlockSheet, HomeAddSheet, OptionCard, AllAppsSheet, SearchOverlay, QuickAddSheet, QuickFormSheet, HTODAY });
