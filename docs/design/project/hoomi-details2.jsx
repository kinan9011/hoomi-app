function Ring({ v, size = 170, color, children }) {
  const { T } = useH();
  return (
    <div style={{ width: size, height: size, borderRadius: 999, background: `conic-gradient(${color || T.accent} ${Math.min(v, 1) * 360}deg, ${T.d ? 'oklch(1 0 0 / 0.12)' : `oklch(0.3 0.02 ${T.h} / 0.1)`} 0)`, display: 'grid', placeItems: 'center' }}>
      <div style={{ width: size - 28, height: size - 28, borderRadius: 999, background: T.d ? `oklch(0.22 0.02 ${T.h})` : `oklch(0.99 0.004 ${T.h})`, display: 'grid', placeItems: 'center', textAlign: 'center' }}>{children}</div>
    </div>
  );
}

function SpoolDetail({ name }) {
  const { T, nav } = useH();
  const sp = HSPOOLS.find(x => x[0] === name) || HSPOOLS[0];
  const [n, brand, left0, tot, h, ch, l] = sp;
  const [left, setLeft] = useState(left0);
  const [w, setW] = useState('');
  const mat = HMATERIAL[n.split(' ')[0]] || HMATERIAL.PLA;
  const pct = left / tot, low = pct < 0.2;
  const hero = (
    <React.Fragment>
      <Glass pad={20} style={{ display: 'grid', placeItems: 'center' }}>
        <Ring v={pct} color={low ? T.danger.fg : T.accent}>
          <div>
            <div style={{ width: 44, height: 44, borderRadius: 99, margin: '0 auto 6px', background: `oklch(${l} ${ch} ${h})`, border: `1px solid ${T.hair}` }}></div>
            <div style={{ fontSize: T.f(24), fontWeight: 800, color: T.ink }}>{left} g</div>
            <div style={{ fontSize: T.f(12.5), color: T.inkSoft }}>of {tot} g left</div>
          </div>
        </Ring>
      </Glass>
      <HeroTitle title={n} sub={`${brand} · ${n.split(' ')[0]} · 1.75 mm`} />
      {low && <Banner tone="danger" icon="warning" title="Running low" sub="About 2 small prints left" action="Buy more" onAction={() => nav.toast(n + ' added to shopping')} />}
      <Actions items={[['Print label', 'qr_code_2', () => nav.toast('Label sent to printer')], ['Load', 'input', () => nav.toast('Loaded into Prusa MK4')], ['Dry it', 'heat', () => nav.toast('Drying reminder set')], ['Empty', 'delete', () => { nav.back(); nav.toast('Spool archived'); }]]} />
    </React.Fragment>
  );
  return (
    <DetailScreen>
      <DetailLayout hero={hero}>
        <SecTitle>Weigh the spool</SecTitle>
        <Glass pad={14}>
          <div style={{ fontSize: T.f(14.5), color: T.inkSoft, marginBottom: 10, lineHeight: 1.4 }}>Put the spool on a kitchen scale and type what it shows. Hoomi takes off the empty spool weight (250 g).</div>
          <div style={{ display: 'flex', gap: 8 }}><div style={{ flex: 1 }}><Field value={w} onChange={setW} type="number" placeholder="e.g. 1070" icon="scale" /></div><Btn onClick={() => { const v = +w - 250; if (v > 0) { setLeft(Math.min(v, tot)); setW(''); nav.toast('Weight updated'); } }}>Save</Btn></div>
        </Glass>
        <SecTitle>Print settings</SecTitle>
        <Facts items={[['Nozzle', mat[0], 'device_thermostat'], ['Bed', mat[1], 'heat'], ['Good for', mat[2], 'lightbulb'], ['Opened', '3 Sep 2026', 'event']]} />
        <SecTitle>Used for</SecTitle>
        <History rows={[['view_in_ar', 'Plant pot', 'Today · 62 g', <Pill tone="info">Printing</Pill>], ['view_in_ar', 'Cable clips ×10', '14 Oct · 18 g'], ['view_in_ar', 'Phone stand', '9 Oct · 41 g']]} />
      </DetailLayout>
    </DetailScreen>
  );
}

function MeterDetail({ id }) {
  const { T, nav, desk } = useH();
  const m = HMETERS.find(x => x.id === id) || HMETERS[0];
  const months = ['May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct'];
  const max = Math.max(...m.hist);
  const hero = (
    <React.Fragment>
      <Glass pad={18}>
        <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}><Thumb icon={m.icon} hue={m.hue} size={48} /><div style={{ fontWeight: 800, fontSize: T.f(18), color: T.ink }}>{m.name}</div></div>
        <div style={{ fontSize: T.f(14.5), color: T.inkSoft, fontWeight: 700, marginTop: 16 }}>Used in October</div>
        <div style={{ fontSize: T.f(36), fontWeight: 800, color: T.ink, letterSpacing: -1 }}>{m.now} {m.unit}</div>
        <div style={{ fontSize: T.f(14.5), color: T.inkSoft }}>About {eur(m.cost)} so far</div>
        <div style={{ marginTop: 10 }}><Pill tone={m.change < 0 ? 'ok' : 'warn'} icon={m.change < 0 ? 'trending_down' : 'trending_up'}>{Math.abs(m.change)}% {m.change < 0 ? 'less' : 'more'} than September</Pill></div>
      </Glass>
      <div style={{ marginTop: 14 }}><Btn full icon="add" onClick={() => nav.sheet('reading', { meter: m.id })}>Add a reading</Btn></div>
    </React.Fragment>
  );
  return (
    <DetailScreen>
      <DetailLayout hero={hero}>
        <SecTitle>Last 6 months</SecTitle>
        <Glass pad={16}>
          <div style={{ display: 'flex', alignItems: 'flex-end', gap: desk ? 18 : 10, height: 180 }}>
            {m.hist.map((v, i) => (
              <div key={i} style={{ flex: 1, display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 6, height: '100%', justifyContent: 'flex-end' }}>
                <span style={{ fontSize: T.f(12), fontWeight: 800, color: i === 5 ? T.ink : T.inkSoft }}>{v}</span>
                <div style={{ width: '100%', height: `${(v / max) * 120}px`, borderRadius: 8, background: i === 5 ? `oklch(0.66 0.16 ${m.hue})` : (T.d ? 'oklch(1 0 0 / 0.16)' : `oklch(0.5 0.05 ${m.hue} / 0.2)`) }}></div>
                <span style={{ fontSize: T.f(12.5), color: T.inkMuted, fontWeight: 700 }}>{months[i]}</span>
              </div>
            ))}
          </div>
        </Glass>
        <SecTitle>Readings</SecTitle>
        <History rows={[['speed', '48 213', 'Today · photo by Anna', <Pill tone="ok" icon="photo_camera">Photo</Pill>], ['speed', '48 104', '12 Oct · typed by Tom'], ['speed', '47 902', '1 Oct · photo by Anna']]} />
        <SecTitle>Your contract</SecTitle>
        <Facts items={[['Provider', 'City Energy', 'apartment'], ['Price', m.id === 'water' ? '€2.10 per m³' : '€0.32 per ' + m.unit, 'sell'], ['Monthly base', '€12.00', 'calendar_month'], ['Ends', '31 Mar 2027', 'event']]} />
      </DetailLayout>
    </DetailScreen>
  );
}

function SubDetail({ name }) {
  const { T, nav } = useH();
  const x = HSUBS.find(v => v.name === name) || HSUBS[0];
  const [remind, setRemind] = useState(true);
  const yearly = x.cycle === 'year' ? x.price : x.price * 12;
  const hero = (
    <React.Fragment>
      <Glass pad={20} style={{ textAlign: 'center' }}>
        <div style={{ display: 'grid', placeItems: 'center' }}><Thumb icon={x.icon} hue={285} size={72} /></div>
        <div style={{ fontWeight: 800, fontSize: T.f(22), color: T.ink, marginTop: 14 }}>{x.name}</div>
        <div style={{ fontSize: T.f(36), fontWeight: 800, color: T.ink, letterSpacing: -1, marginTop: 6 }}>{eur(x.price)}</div>
        <div style={{ fontSize: T.f(15), color: T.inkSoft }}>every {x.cycle}</div>
      </Glass>
      <Banner tone={x.soon ? 'warn' : 'info'} icon="event" title={`Next payment: ${x.next}`} sub="From Joint account" />
    </React.Fragment>
  );
  return (
    <DetailScreen right={<IconBtn n="edit" label="Edit" onClick={() => nav.toast('Edit subscription')} />}>
      <DetailLayout hero={hero}>
        <SecTitle>Details</SecTitle>
        <Facts items={[['A year that is', eur(Math.round(yearly * 100) / 100), 'calendar_today'], ['Paid from', 'Joint account', 'account_balance'], ['Started', 'Mar 2024', 'event'], ['Paid so far', eur(Math.round(yearly * 2.6)), 'savings']]} />
        <SecTitle>Reminder</SecTitle>
        <Glass pad={14} style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
          <I n="notifications" c={T.accentText} />
          <div style={{ flex: 1 }}><div style={{ fontWeight: 800, fontSize: T.f(15.5), color: T.ink }}>Remind me 3 days before</div><div style={{ fontSize: T.f(13.5), color: T.inkSoft }}>So you can cancel in time</div></div>
          <Toggle on={remind} onChange={setRemind} label="Reminder" />
        </Glass>
        <SecTitle>Payments</SecTitle>
        <History rows={['20 Sep', '20 Aug', '20 Jul'].map(d => ['receipt_long', eur(x.price), d + ' · Joint account'])} />
        <div style={{ marginTop: 18 }}><Btn kind="danger" full icon="cancel" onClick={() => { nav.back(); nav.toast(x.name + ' marked as cancelled'); }}>I cancelled this</Btn></div>
      </DetailLayout>
    </DetailScreen>
  );
}

function ClothTile({ x, h = 84 }) {
  const { T } = useH();
  return <div style={{ height: h, borderRadius: Math.max(T.r - 8, 6), background: `linear-gradient(160deg, oklch(${x[4]} ${x[3]} ${x[2]}), oklch(${Math.max(x[4] - 0.12, 0.15)} ${x[3]} ${x[2]}))`, border: `1px solid ${T.hair}` }}></div>;
}

function ClothDetail({ name }) {
  const { T, nav } = useH();
  const idx = Math.max(0, HCLOTHES.findIndex(c => c[0] === name));
  const x = HCLOTHES[idx];
  const [worn, setWorn] = useState(x[5]);
  const looks = HLOOKS.filter(l => l[1].includes(idx));
  const hero = (
    <React.Fragment>
      <div style={{ position: 'relative' }}><ClothTile x={x} h={260} /><span style={{ position: 'absolute', bottom: 12, right: 12, ...T.bar, borderRadius: 99, padding: '6px 12px', fontSize: T.f(12.5), fontWeight: 700, color: T.ink, display: 'flex', gap: 6, alignItems: 'center' }}><I n="photo_camera" s={16} />Add photo</span></div>
      <HeroTitle title={x[0]} sub={`${x[7]} · Size ${x[6]}`} chips={<React.Fragment><Pill tone="info" icon="checkroom">{x[1]}</Pill><Pill tone="ok" icon="local_laundry_service">Clean</Pill></React.Fragment>} />
      <div style={{ marginTop: 16 }}><Btn full icon="check" onClick={() => { setWorn(worn + 1); nav.toast('Saved as worn today'); }}>I'm wearing this today</Btn></div>
      <Actions items={[['Outfit', 'style', () => nav.toast('Pick pieces to go with it')], ['Lend', 'handshake', () => nav.toast('Lend to…')], ['Wash', 'local_laundry_service', () => nav.toast('Moved to laundry')], ['Give away', 'volunteer_activism', () => nav.toast('Added to give-away box')]]} />
    </React.Fragment>
  );
  return (
    <DetailScreen right={<IconBtn n="edit" label="Edit" onClick={() => nav.toast('Edit')} />}>
      <DetailLayout hero={hero}>
        <SecTitle>Details</SecTitle>
        <Facts items={[['Worn', worn + ' times', 'repeat'], ['Last worn', '12 Oct', 'event'], ['Bought', 'Sep 2024', 'shopping_bag'], ['Cost per wear', eur(Math.round(8000 / worn) / 100), 'sell']]} />
        <SecTitle>In these outfits</SecTitle>
        {looks.length ? <Glass pad={0} style={{ padding: '2px 14px' }}>{looks.map((l, i) => <Row key={l[0]} divider={i > 0} onClick={() => nav.go('outfit', { name: l[0] })} left={<div style={{ display: 'flex', gap: 3 }}>{l[1].map(j => <div key={j} style={{ width: 22 }}><ClothTile x={HCLOTHES[j]} h={40} /></div>)}</div>} title={l[0]} sub={l[2]} right={<I n="chevron_right" c={T.inkMuted} />} />)}</Glass>
          : <Glass style={{ color: T.inkSoft, fontSize: T.f(15), textAlign: 'center' }}>Not in an outfit yet.</Glass>}
      </DetailLayout>
    </DetailScreen>
  );
}

function OutfitDetail({ name }) {
  const { T, nav } = useH();
  const o = HLOOKS.find(l => l[0] === name) || HLOOKS[0];
  const [day, setDay] = useState(null);
  const days = ['Mon 19', 'Tue 20', 'Wed 21', 'Thu 22', 'Fri 23', 'Sat 24', 'Sun 25'];
  const hero = (
    <React.Fragment>
      <Glass pad={14}>
        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(3, minmax(0,1fr))', gap: 8 }}>
          {o[1].map(j => <div key={j} onClick={() => nav.go('cloth', { name: HCLOTHES[j][0] })} style={{ cursor: 'pointer' }}><ClothTile x={HCLOTHES[j]} h={130} /><div style={{ fontSize: T.f(13), fontWeight: 700, color: T.ink, marginTop: 6 }}>{HCLOTHES[j][0]}</div></div>)}
        </div>
      </Glass>
      <HeroTitle title={o[0]} sub={o[2]} />
      <div style={{ marginTop: 16 }}><Btn full icon="check" onClick={() => nav.toast('Saved as worn today')}>Wear this today</Btn></div>
    </React.Fragment>
  );
  return (
    <DetailScreen>
      <DetailLayout hero={hero}>
        <SecTitle>Plan it for a day</SecTitle>
        <div style={{ display: 'flex', flexWrap: 'wrap', gap: 8 }}>{days.map(d => <Chip key={d} on={day === d} onClick={() => { setDay(d); nav.toast('Planned for ' + d); }}>{d}</Chip>)}</div>
        <SecTitle>Worn</SecTitle>
        <History rows={[['event', '12 Oct', 'Office'], ['event', '28 Sep', 'Office']]} />
        <div style={{ marginTop: 18 }}><Btn kind="glass" full icon="luggage" onClick={() => nav.toast('Added to trip packing list')}>Pack for a trip</Btn></div>
      </DetailLayout>
    </DetailScreen>
  );
}

function TxDetail({ id }) {
  const { T, nav, data, setData } = useH();
  const t = data.tx.find(x => x.id === id) || data.tx[0];
  const [note, setNote] = useState('');
  const hero = (
    <Glass pad={22} style={{ textAlign: 'center' }}>
      <div style={{ display: 'grid', placeItems: 'center' }}><Thumb icon={t.icon} hue={155} size={64} /></div>
      <div style={{ fontWeight: 800, fontSize: T.f(19), color: T.ink, marginTop: 12 }}>{t.payee}</div>
      <div style={{ fontSize: T.f(40), fontWeight: 800, color: t.amt > 0 ? T.ok.fg : T.ink, letterSpacing: -1 }}>{eur(t.amt, true)}</div>
      <div style={{ fontSize: T.f(14.5), color: T.inkSoft }}>{t.date}</div>
    </Glass>
  );
  return (
    <DetailScreen right={<IconBtn n="edit" label="Edit" onClick={() => nav.toast('Edit')} />}>
      <DetailLayout hero={hero}>
        <SecTitle>Details</SecTitle>
        <Facts items={[['Category', t.cat, 'category'], ['Paid from', 'Joint account', 'account_balance'], ['Added by', 'Anna', 'person'], ['Budget', t.amt < 0 ? t.cat : '—', 'savings']]} />
        <SecTitle>Receipt</SecTitle>
        <Placeholder label="drop or photograph a receipt" h={140} />
        <SecTitle>Note</SecTitle>
        <Field value={note} onChange={setNote} placeholder="e.g. Birthday cake for Mia" icon="edit_note" />
        <div style={{ display: 'flex', gap: 10, marginTop: 18 }}>
          <Btn kind="glass" icon="call_split" style={{ flex: 1 }} onClick={() => nav.toast('Split with Tom')}>Split</Btn>
          <Btn kind="danger" icon="delete" style={{ flex: 1 }} onClick={() => { setData(d => ({ ...d, tx: d.tx.filter(x => x.id !== t.id) })); nav.back(); nav.toast('Deleted'); }}>Delete</Btn>
        </div>
      </DetailLayout>
    </DetailScreen>
  );
}

function BudgetDetail({ name }) {
  const { T, nav, data } = useH();
  const b = HBUDGETS.find(x => x.name === name) || HBUDGETS[0];
  const [limit, setLimit] = useState(b.limit);
  const over = b.spent > limit;
  const tx = data.tx.filter(t => t.cat === b.name);
  const hero = (
    <React.Fragment>
      <Glass pad={20} style={{ display: 'grid', placeItems: 'center', textAlign: 'center' }}>
        <Ring v={b.spent / limit} color={over ? T.danger.fg : `oklch(0.62 0.15 155)`} size={190}>
          <div><I n={b.icon} s={26} c={T.inkSoft} /><div style={{ fontSize: T.f(26), fontWeight: 800, color: T.ink }}>{eur(b.spent)}</div><div style={{ fontSize: T.f(13), color: T.inkSoft }}>of {eur(limit)}</div></div>
        </Ring>
        <div style={{ fontWeight: 800, fontSize: T.f(20), color: T.ink, marginTop: 14 }}>{b.name}</div>
      </Glass>
      {over ? <Banner tone="danger" icon="warning" title={`${eur(b.spent - limit)} over budget`} sub="12 days left in October" /> : <Banner tone="ok" icon="savings" title={`${eur(limit - b.spent)} left`} sub={`About ${eur(Math.floor((limit - b.spent) / 12))} a day for 12 days`} />}
    </React.Fragment>
  );
  return (
    <DetailScreen>
      <DetailLayout hero={hero}>
        <SecTitle>Monthly limit</SecTitle>
        <Glass pad={14} style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
          <IconBtn n="remove" label="Lower" onClick={() => setLimit(Math.max(50, limit - 50))} />
          <div style={{ flex: 1, textAlign: 'center', fontSize: T.f(24), fontWeight: 800, color: T.ink }}>{eur(limit)}</div>
          <IconBtn n="add" label="Raise" onClick={() => setLimit(limit + 50)} />
        </Glass>
        <SecTitle>Spent on {b.name.toLowerCase()}</SecTitle>
        {tx.length ? <Glass pad={0} style={{ padding: '2px 14px' }}>{tx.map((t, i) => <Row key={t.id} divider={i > 0} onClick={() => nav.go('tx', { id: t.id })} left={<Thumb icon={t.icon} hue={155} size={42} />} title={t.payee} sub={t.date} right={<span style={{ fontWeight: 800, color: T.ink }}>{eur(t.amt, true)}</span>} />)}</Glass>
          : <Glass style={{ color: T.inkSoft, fontSize: T.f(15), textAlign: 'center' }}>No spending recorded here yet this month.</Glass>}
        <SecTitle>Past months</SecTitle>
        <History rows={[['calendar_month', 'September', `${eur(b.limit * 0.92)} of ${eur(b.limit)}`, <Pill tone="ok">On track</Pill>], ['calendar_month', 'August', `${eur(b.limit * 1.08)} of ${eur(b.limit)}`, <Pill tone="danger">Over</Pill>]]} />
      </DetailLayout>
    </DetailScreen>
  );
}

Object.assign(window, { Ring, SpoolDetail, MeterDetail, SubDetail, ClothTile, ClothDetail, OutfitDetail, TxDetail, BudgetDetail });
