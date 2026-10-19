const HSHOP2 = [
  { id: 101, list: 'diy', name: 'Wall plugs 6 mm', qty: '1 box', aisle: 'Fixings', done: false },
  { id: 102, list: 'diy', name: 'Wood screws', qty: '50', aisle: 'Fixings', done: false },
  { id: 103, list: 'diy', name: 'Paint roller', qty: '1', aisle: 'Paint', done: true },
  { id: 104, list: 'diy', name: 'White wall paint', qty: '5 L', aisle: 'Paint', done: false },
  { id: 111, list: 'party', name: 'Balloons', qty: '20', aisle: 'Decoration', done: false },
  { id: 112, list: 'party', name: 'Candles', qty: '8', aisle: 'Decoration', done: false },
  { id: 113, list: 'party', name: 'Juice', qty: '4 L', aisle: 'Drinks', done: false },
  { id: 114, list: 'party', name: 'Paper plates', qty: '24', aisle: 'Household', done: true },
  { id: 115, list: 'party', name: 'Strawberries', qty: '1 kg', aisle: 'Fruit & veg', done: false },
];
const HLISTS = [
  { id: 'weekly', name: 'Weekly groceries', icon: 'local_grocery_store', who: 'Shared with Tom', when: 'Every Saturday' },
  { id: 'diy', name: 'Hardware store', icon: 'hardware', who: 'Only you', when: 'No date' },
  { id: 'party', name: "Mia's birthday", icon: 'cake', who: 'Shared with Tom and Oma', when: 'Sat, 31 Oct' },
];
const HTASKS = [
  { id: 1, name: 'Replace smoke alarm batteries', item: 'Hallway', icon: 'detector_smoke', due: -2, every: 'Every year', last: '15 Oct 2025', takes: '10 min', steps: ['Twist the alarm off its base.', 'Swap the 9 V battery for a new one.', 'Press the test button until it beeps.', 'Twist it back onto the base.'] },
  { id: 2, name: 'Clean the dryer filter', item: 'Dryer', icon: 'local_laundry_service', due: 0, every: 'Every month', last: '19 Sep 2026', takes: '5 min', steps: ['Open the dryer door.', 'Pull the lint filter out.', 'Wipe the fluff off with your hand.', 'Rinse with water if it looks greasy and let it dry.'] },
  { id: 3, name: 'Descale espresso machine', item: 'Espresso machine', icon: 'coffee_maker', due: 5, every: 'Every 3 months', last: '24 Jul 2026', takes: '30 min', steps: ['Fill the tank with water and descaler.', 'Start the descaling program.', 'Rinse twice with clean water.'] },
  { id: 4, name: 'Boiler service', item: 'Boiler', icon: 'heat_pump', due: 24, every: 'Every year', last: '12 Nov 2025', takes: 'Book a technician', steps: ['Call the heating company to book a visit.', 'Keep the area around the boiler clear.', 'Save the service report here afterwards.'] },
  { id: 5, name: 'Change fridge water filter', item: 'Fridge', icon: 'water_drop', due: 40, every: 'Every 6 months', last: '28 May 2026', takes: '5 min', steps: ['Turn the old filter a quarter turn and pull it out.', 'Push the new filter in and turn it.', 'Run 2 litres of water to flush it.'] },
  { id: 6, name: 'Check bike tyres', item: 'Kids bike', icon: 'pedal_bike', due: 60, every: 'Every 3 months', last: '18 Aug 2026', takes: '10 min', steps: ['Squeeze each tyre.', 'Pump them up if they feel soft.'] },
];
const HRECIPES = [
  { name: 'Spinach omelette', time: 15, serves: 1, missing: [], ing: [['Eggs', '3'], ['Spinach', '1 handful'], ['Cheddar', '30 g'], ['Olive oil', '1 tbsp']], steps: ['Whisk the eggs with a pinch of salt.', 'Warm the oil in a pan over medium heat.', 'Wilt the spinach for 1 minute.', 'Pour in the eggs and cook for 3 minutes.', 'Add the cheese, fold and serve.'] },
  { name: 'Pasta al pomodoro', time: 25, serves: 4, missing: [], ing: [['Pasta', '400 g'], ['Canned tomatoes', '2 cans'], ['Olive oil', '3 tbsp'], ['Garlic', '2 cloves']], steps: ['Boil salted water and cook the pasta for 10 minutes.', 'Fry the garlic in oil for 1 minute.', 'Add the tomatoes and simmer for 15 minutes.', 'Mix with the pasta and serve.'] },
  { name: 'Chicken curry', time: 40, serves: 4, missing: ['Coconut milk', 'Ginger'], ing: [['Chicken breast', '2 packs'], ['Rice', '300 g'], ['Coconut milk', '1 can'], ['Ginger', '1 piece'], ['Curry paste', '2 tbsp']], steps: ['Cut the chicken into pieces.', 'Fry the curry paste and ginger for 2 minutes.', 'Add chicken and brown it for 5 minutes.', 'Pour in coconut milk and simmer for 20 minutes.', 'Serve with rice.'] },
  { name: 'Banana pancakes', time: 20, serves: 2, missing: ['Bananas'], ing: [['Bananas', '2'], ['Eggs', '2'], ['Milk', '100 ml']], steps: ['Mash the bananas.', 'Mix in the eggs and milk.', 'Fry small pancakes for 2 minutes each side.'] },
  { name: 'Vegetable rice bowl', time: 30, serves: 2, missing: [], ing: [['Rice', '200 g'], ['Frozen peas', '1 cup'], ['Eggs', '2']], steps: ['Cook the rice for 15 minutes.', 'Warm the peas.', 'Fry the eggs.', 'Put everything in a bowl.'] },
  { name: 'Greek salad', time: 10, serves: 2, missing: ['Cucumber', 'Feta', 'Olives'], ing: [['Cucumber', '1'], ['Tomatoes', '3'], ['Feta', '200 g'], ['Olives', '1 handful'], ['Olive oil', '2 tbsp']], steps: ['Chop the vegetables.', 'Add feta and olives.', 'Drizzle with oil and serve.'] },
];
const HCLOTHES = [['Denim jacket', 'Jackets', 250, 0.1, 0.55, 12, 'M', 'Levi’s'], ['White shirt', 'Tops', 90, 0.01, 0.95, 20, 'M', 'Uniqlo'], ['Navy chinos', 'Bottoms', 260, 0.08, 0.35, 15, '32', 'Dockers'], ['Running shoes', 'Shoes', 25, 0.15, 0.65, 30, '39', 'Asics'], ['Wool sweater', 'Tops', 50, 0.07, 0.7, 8, 'M', 'COS'], ['Black jeans', 'Bottoms', 0, 0, 0.25, 25, '31', 'Weekday'], ['Rain coat', 'Jackets', 150, 0.12, 0.6, 4, 'M', 'Rains'], ['White sneakers', 'Shoes', 0, 0, 0.96, 18, '39', 'Veja'], ['Striped tee', 'Tops', 230, 0.06, 0.75, 11, 'S', 'Armor Lux']];
const HLOOKS = [['Office Monday', [4, 2, 7], 'Last worn 12 Oct'], ['Rainy weekend', [6, 5, 3], 'Last worn 4 Oct'], ['Dinner out', [1, 5, 7], 'Never worn']];
const HSPOOLS = [['PLA Matte Black', 'Prusament', 820, 1000, 0, 0, 0.3], ['PETG Orange', 'Prusament', 140, 1000, 50, 0.17, 0.7], ['PLA White', 'Generic', 600, 1000, 0, 0, 0.95], ['TPU Blue', 'Polymaker', 90, 500, 250, 0.15, 0.6], ['PLA Silk Gold', 'Eryone', 450, 1000, 80, 0.12, 0.75], ['ASA Grey', 'Polymaker', 1000, 1000, 0, 0, 0.6]];
const HMATERIAL = { PLA: ['210 °C', '60 °C', 'Easy to print, for most things'], PETG: ['240 °C', '80 °C', 'Strong, a bit flexible'], TPU: ['225 °C', '50 °C', 'Soft and rubbery'], ASA: ['250 °C', '100 °C', 'Weather-proof, for outdoors'] };
const HPRINTERS = [{ name: 'Prusa MK4', icon: 'print', status: 'Printing', job: 'Plant pot', pct: 64, eta: '1 h 20 min left', spool: 'PLA Matte Black' }, { name: 'Bambu A1 mini', icon: 'print', status: 'Ready', job: null, spool: 'PETG Orange' }];

function HeroBox({ hue, icon, h = 200, children, label }) {
  const { T } = useH();
  const t = T.modTone(hue);
  return (
    <div style={{ height: h, borderRadius: T.r, background: t.bg, color: t.fg, display: 'grid', placeItems: 'center', position: 'relative', overflow: 'hidden', border: `1px solid ${T.hair}` }}>
      {children || <I n={icon} s={Math.round(h * 0.42)} fill />}
      {label && <span style={{ position: 'absolute', bottom: 12, right: 12, ...T.bar, borderRadius: 99, padding: '6px 12px', fontSize: T.f(12.5), fontWeight: 700, color: T.ink, display: 'flex', gap: 6, alignItems: 'center' }}><I n="photo_camera" s={16} />{label}</span>}
    </div>
  );
}

function HeroTitle({ title, sub, chips }) {
  const { T } = useH();
  return (
    <div style={{ margin: '16px 4px 0' }}>
      <h1 style={{ margin: 0, fontSize: T.f(28), lineHeight: 1.15, fontWeight: 800, color: T.ink, letterSpacing: -0.5, textWrap: 'pretty' }}>{title}</h1>
      {sub && <div style={{ fontSize: T.f(15), color: T.inkSoft, marginTop: 4, fontWeight: 500 }}>{sub}</div>}
      {chips && <div style={{ display: 'flex', flexWrap: 'wrap', gap: 6, marginTop: 10 }}>{chips}</div>}
    </div>
  );
}

function Banner({ tone = 'info', icon, title, sub, action, onAction }) {
  const { T } = useH();
  return (
    <div style={{ marginTop: 16, borderRadius: T.r, padding: 14, background: T[tone].bg, display: 'flex', alignItems: 'center', gap: 12, flexWrap: 'wrap' }}>
      <I n={icon} s={28} fill c={T[tone].fg} />
      <div style={{ flex: 1, minWidth: 140 }}>
        <div style={{ fontWeight: 800, fontSize: T.f(15.5), color: T.ink }}>{title}</div>
        {sub && <div style={{ fontSize: T.f(13.5), color: T.inkSoft }}>{sub}</div>}
      </div>
      {action && <Btn kind="glass" sm onClick={onAction}>{action}</Btn>}
    </div>
  );
}

function Actions({ items }) {
  const { T } = useH();
  return (
    <div style={{ display: 'grid', gridTemplateColumns: `repeat(${items.length}, minmax(0,1fr))`, gap: 6, marginTop: 18 }}>
      {items.map(([l, n, fn]) => (
        <button key={l} onClick={fn} className="hm-press" style={{ border: 'none', background: 'transparent', display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 6, cursor: 'pointer', fontFamily: 'inherit', color: T.ink, fontSize: T.f(13), fontWeight: 700, textAlign: 'center', lineHeight: 1.2 }}>
          <span style={{ width: 54, height: 54, borderRadius: 99, background: T.accentSoft, color: T.accentText, display: 'grid', placeItems: 'center' }}><I n={n} s={24} /></span>{l}
        </button>
      ))}
    </div>
  );
}

function Facts({ items }) {
  const { T } = useH();
  return (
    <div style={{ display: 'grid', gridTemplateColumns: 'repeat(2, minmax(0,1fr))', gap: 10 }}>
      {items.map(([l, v, icon]) => (
        <Glass key={l} pad={14} style={{ boxShadow: 'none' }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: 6, color: T.inkSoft, fontSize: T.f(13), fontWeight: 700 }}><I n={icon} s={18} />{l}</div>
          <div style={{ fontSize: T.f(17), fontWeight: 800, color: T.ink, marginTop: 6 }}>{v || '—'}</div>
        </Glass>
      ))}
    </div>
  );
}

function History({ rows }) {
  const { T } = useH();
  return <Glass pad={0} style={{ padding: '2px 14px' }}>{rows.map((h, i) => <Row key={i} divider={i > 0} left={<span style={{ width: 36, display: 'grid', placeItems: 'center', color: T.inkSoft }}><I n={h[0]} /></span>} title={h[1]} sub={h[2]} right={h[3]} />)}</Glass>;
}

function Steps({ steps }) {
  const { T } = useH();
  return (
    <Glass pad={0} style={{ padding: '4px 14px' }}>
      {steps.map((st, i) => (
        <div key={i} style={{ display: 'flex', gap: 14, padding: '12px 2px', borderTop: i ? `1px solid ${T.hair}` : 'none', alignItems: 'flex-start' }}>
          <span style={{ width: 30, height: 30, borderRadius: 99, background: T.accentSoft, color: T.accentText, display: 'grid', placeItems: 'center', fontWeight: 800, fontSize: T.f(14), flexShrink: 0 }}>{i + 1}</span>
          <span style={{ fontSize: T.f(15.5), color: T.ink, lineHeight: 1.45, paddingTop: 4 }}>{st}</span>
        </div>
      ))}
    </Glass>
  );
}

function DetailLayout({ hero, children }) {
  const { desk } = useH();
  if (desk) return <div style={{ display: 'grid', gridTemplateColumns: '400px minmax(0,1fr)', gap: 32, alignItems: 'start' }}><div>{hero}</div><div style={{ marginTop: -26 }}>{children}</div></div>;
  return <React.Fragment>{hero}{children}</React.Fragment>;
}

function DetailScreen({ children, right }) {
  const { nav } = useH();
  return <Screen bar={false} top={<TopBar left="back" right={right || <IconBtn n="more_horiz" label="More options" onClick={() => nav.toast('Edit, share or delete')} />} />}>{children}</Screen>;
}

const hdays = d => d < 0 ? 'Expired' : d === 0 ? 'Today' : d === 1 ? 'Tomorrow' : d <= 14 ? `In ${d} days` : d < 60 ? `In ${Math.round(d / 7)} weeks` : `In ${Math.round(d / 30)} months`;

function FoodDetail({ id }) {
  const { T, nav, data, setData } = useH();
  const p = data.pantry.find(x => x.id === id);
  if (!p) return <DetailScreen><Glass style={{ textAlign: 'center' }}>This food was used up.</Glass></DetailScreen>;
  const tone = p.days < 0 ? 'danger' : p.days <= 3 ? 'warn' : 'ok';
  const upd = patch => setData(d => ({ ...d, pantry: d.pantry.map(x => x.id === p.id ? { ...x, ...patch } : x) }));
  const toShop = () => { setData(d => ({ ...d, shop: [{ id: Date.now(), name: p.name, qty: '1', aisle: 'Pantry', done: false }, ...d.shop] })); nav.toast(p.name + ' added to shopping'); };
  const remove = msg => { setData(d => ({ ...d, pantry: d.pantry.filter(x => x.id !== p.id) })); nav.back(); nav.toast(msg); };
  const recipes = HRECIPES.filter(r => r.ing.some(i => i[0] === p.name));
  const hero = (
    <React.Fragment>
      <HeroBox hue={135} icon={p.icon} h={190} label="Add photo" />
      <HeroTitle title={p.name} sub={`${p.store} · ${p.qty} ${p.unit}`} />
      {p.days <= 3 && <Banner tone={tone} icon={p.days < 0 ? 'error' : 'schedule'} title={p.days < 0 ? 'This has expired' : `Use it ${hdays(p.days).toLowerCase()}`} sub={p.days < 0 ? 'Check it before eating' : 'Or freeze it to keep it longer'} action={p.days < 0 ? 'Throw away' : 'Freeze it'} onAction={() => p.days < 0 ? remove(p.name + ' thrown away') : (upd({ store: 'Freezer', days: 60 }), nav.toast('Moved to freezer'))} />}
      <Actions items={[['Used it', 'restaurant', () => p.qty > 1 ? upd({ qty: p.qty - 1 }) : remove(p.name + ' used up')], ['Buy more', 'add_shopping_cart', toShop], ['Move', 'move_item', () => nav.toast('Move to fridge, freezer or cupboard')], ['Throw away', 'delete', () => remove(p.name + ' thrown away')]]} />
    </React.Fragment>
  );
  return (
    <DetailScreen>
      <DetailLayout hero={hero}>
        <SecTitle>How much is left</SecTitle>
        <Glass pad={14} style={{ display: 'flex', alignItems: 'center', gap: 14 }}>
          <IconBtn n="remove" label="One less" onClick={() => p.qty > 1 && upd({ qty: p.qty - 1 })} />
          <div style={{ flex: 1, textAlign: 'center' }}><div style={{ fontSize: T.f(30), fontWeight: 800, color: T.ink }}>{p.qty}</div><div style={{ fontSize: T.f(14), color: T.inkSoft }}>{p.unit || 'pieces'}</div></div>
          <IconBtn n="add" label="One more" onClick={() => upd({ qty: p.qty + 1 })} />
        </Glass>
        <SecTitle>Details</SecTitle>
        <Facts items={[['Best before', hdays(p.days), 'event'], ['Kept in', p.store, 'kitchen'], ['Bought', '12 Oct', 'shopping_bag'], ['Running low at', '1 ' + (p.unit || 'piece'), 'notifications']]} />
        {p.qty > 1 && <React.Fragment>
          <SecTitle>Packs</SecTitle>
          <History rows={[['inventory_2', `${Math.ceil(p.qty / 2)} ${p.unit} · bought 12 Oct`, 'Best before ' + hdays(p.days).toLowerCase(), <Pill tone={tone}>{hdays(p.days)}</Pill>], ['inventory_2', `${Math.floor(p.qty / 2)} ${p.unit} · bought 18 Oct`, 'Best before ' + hdays(p.days + 6).toLowerCase(), <Pill tone="ok">{hdays(p.days + 6)}</Pill>]]} />
        </React.Fragment>}
        {recipes.length > 0 && <React.Fragment>
          <SecTitle>Cook it</SecTitle>
          <Glass pad={0} style={{ padding: '2px 14px' }}>{recipes.map((r, i) => <Row key={r.name} divider={i > 0} onClick={() => nav.go('recipe', { name: r.name })} left={<ModIcon m="recipes" size={40} />} title={r.name} sub={`${r.time} min · ${r.missing.length ? 'Missing ' + r.missing.length : 'Ready to cook'}`} right={<I n="chevron_right" c={T.inkMuted} />} />)}</Glass>
        </React.Fragment>}
      </DetailLayout>
    </DetailScreen>
  );
}

function ShoppingHome() {
  const { T, nav, data, setData } = useH();
  const c = useCols(1, 3);
  const quick = ['Milk', 'Bread', 'Bananas', 'Eggs', 'Coffee beans', 'Butter'];
  const add = n => { setData(d => ({ ...d, shop: [{ id: Date.now(), list: 'weekly', name: n, qty: '1', aisle: 'Other', done: false }, ...d.shop] })); nav.toast(n + ' added to Weekly groceries'); };
  return (
    <React.Fragment>
      <Screen top={<TopBar />}>
        <BigTitle title="Shopping" sub="Your lists" mod="shopping" />
        <div style={{ display: 'grid', gridTemplateColumns: `repeat(${c}, minmax(0,1fr))`, gap: 12 }}>
          {HLISTS.map(l => {
            const its = data.shop.filter(x => (x.list || 'weekly') === l.id), left = its.filter(x => !x.done).length;
            return (
              <Glass key={l.id} pad={16} onClick={() => nav.go('shopList', { list: l.id })} className="hm-press">
                <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
                  <Thumb icon={l.icon} hue={25} size={48} />
                  <div style={{ flex: 1, minWidth: 0 }}><div style={{ fontWeight: 800, fontSize: T.f(17), color: T.ink }}>{l.name}</div><div style={{ fontSize: T.f(13.5), color: T.inkSoft }}>{l.who} · {l.when}</div></div>
                  <I n="chevron_right" c={T.inkMuted} />
                </div>
                <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: T.f(14), fontWeight: 700, color: T.ink, margin: '14px 0 8px' }}><span>{left ? `${left} to buy` : 'All done'}</span><span style={{ color: T.inkSoft }}>{its.length - left} of {its.length} in the cart</span></div>
                <Bar v={(its.length - left) / Math.max(1, its.length)} hue={25} h={8} />
              </Glass>
            );
          })}
        </div>
        <SecTitle>You often buy</SecTitle>
        <div style={{ display: 'flex', flexWrap: 'wrap', gap: 8 }}>{quick.map(q => <Chip key={q} icon="add" onClick={() => add(q)}>{q}</Chip>)}</div>
        <SecTitle>Running out at home</SecTitle>
        <Glass pad={0} style={{ padding: '2px 14px' }}>
          {data.pantry.filter(p => p.qty <= 1 || p.days <= 1).slice(0, 4).map((p, i) => <Row key={p.id} divider={i > 0} left={<Thumb icon={p.icon} hue={135} size={42} />} title={p.name} sub={p.days < 0 ? 'Expired' : p.qty <= 1 ? 'Only 1 left' : 'Expires ' + hdays(p.days).toLowerCase()} right={<Btn kind="tonal" sm icon="add" onClick={() => add(p.name)}>Add</Btn>} />)}
        </Glass>
      </Screen>
      <Fab label="New list" onClick={() => nav.toast('New list')} />
    </React.Fragment>
  );
}

function RecipeDetail({ name }) {
  const { T, nav, data, setData } = useH();
  const r = HRECIPES.find(x => x.name === name) || HRECIPES[0];
  const [serves, setServes] = useState(r.serves);
  const addMissing = () => { setData(d => ({ ...d, shop: [...r.missing.map((m, i) => ({ id: Date.now() + i, name: m, qty: '1', aisle: 'Pantry', done: false })), ...d.shop] })); nav.toast(`${r.missing.length} added to shopping`); };
  const hero = (
    <React.Fragment>
      <Placeholder label="food photo" h={210} />
      <HeroTitle title={r.name} chips={<React.Fragment><Pill tone="info" icon="schedule">{r.time} min</Pill><Pill tone="info" icon="group">{serves} {serves === 1 ? 'person' : 'people'}</Pill></React.Fragment>} />
      {r.missing.length ? <Banner tone="warn" icon="shopping_basket" title={`You're missing ${r.missing.length} ${r.missing.length === 1 ? 'thing' : 'things'}`} sub={r.missing.join(', ')} action="Add to list" onAction={addMissing} /> : <Banner tone="ok" icon="check_circle" title="You have everything" sub="All ingredients are in your pantry" />}
      <div style={{ marginTop: 16 }}><Btn full icon="skillet" onClick={() => nav.go('cook', { name: r.name })}>Start cooking</Btn></div>
    </React.Fragment>
  );
  return (
    <DetailScreen right={<IconBtn n="calendar_add_on" label="Plan for a day" onClick={() => nav.toast('Added to Saturday')} />}>
      <DetailLayout hero={hero}>
        <SecTitle>Ingredients</SecTitle>
        <Glass pad={14} style={{ display: 'flex', alignItems: 'center', gap: 12, marginBottom: 10, boxShadow: 'none' }}>
          <span style={{ flex: 1, fontWeight: 700, fontSize: T.f(15), color: T.ink }}>Cooking for</span>
          <IconBtn n="remove" label="Fewer people" size={38} onClick={() => setServes(Math.max(1, serves - 1))} />
          <span style={{ fontWeight: 800, fontSize: T.f(17), color: T.ink, minWidth: 24, textAlign: 'center' }}>{serves}</span>
          <IconBtn n="add" label="More people" size={38} onClick={() => setServes(serves + 1)} />
        </Glass>
        <Glass pad={0} style={{ padding: '2px 14px' }}>
          {r.ing.map(([n, q], i) => {
            const miss = r.missing.includes(n);
            return <Row key={n} divider={i > 0} left={<I n={miss ? 'remove_shopping_cart' : 'check_circle'} fill c={miss ? T.warn.fg : T.ok.fg} s={26} />} title={n} sub={miss ? <span style={{ color: T.warn.fg, fontWeight: 700 }}>Not at home</span> : 'In your pantry'} right={<span style={{ fontWeight: 700, color: T.inkSoft, fontSize: T.f(14.5) }}>{serves === r.serves ? q : `${q} ×${Math.round(serves / r.serves * 10) / 10}`}</span>} />;
          })}
        </Glass>
        <SecTitle>Steps</SecTitle>
        <Steps steps={r.steps} />
      </DetailLayout>
    </DetailScreen>
  );
}

function CookMode({ name }) {
  const { T, nav } = useH();
  const r = HRECIPES.find(x => x.name === name) || HRECIPES[0];
  const [i, setI] = useState(0);
  const last = i === r.steps.length - 1;
  const mins = (r.steps[i].match(/(\d+) minute/) || [])[1];
  return (
    <div style={{ position: 'absolute', inset: 0, display: 'flex', flexDirection: 'column', padding: useH().desk ? '28px 80px 40px' : '58px 20px 40px' }}>
      <div style={{ display: 'flex', alignItems: 'center', gap: 10 }}>
        <Btn kind="glass" sm icon="close" onClick={nav.back}>Stop</Btn>
        <div style={{ flex: 1, textAlign: 'center', fontWeight: 700, fontSize: T.f(15), color: T.inkSoft }}>{r.name}</div>
        <span style={{ fontWeight: 800, fontSize: T.f(15), color: T.ink }}>{i + 1} / {r.steps.length}</span>
      </div>
      <div style={{ display: 'flex', gap: 4, marginTop: 16 }}>{r.steps.map((_, j) => <span key={j} style={{ flex: 1, height: 6, borderRadius: 6, background: j <= i ? T.accent : T.hair }}></span>)}</div>
      <div key={i} className="hm-fade" style={{ flex: 1, display: 'flex', flexDirection: 'column', justifyContent: 'center', gap: 22 }}>
        <div style={{ fontSize: T.f(15), fontWeight: 800, color: T.accentText }}>Step {i + 1}</div>
        <div style={{ fontSize: T.f(30), fontWeight: 800, color: T.ink, lineHeight: 1.3, letterSpacing: -0.4, textWrap: 'pretty' }}>{r.steps[i]}</div>
        {mins && <div><Btn kind="tonal" icon="timer" onClick={() => nav.toast(`Timer set for ${mins} min`)}>Start a {mins} min timer</Btn></div>}
      </div>
      <div style={{ display: 'flex', gap: 10 }}>
        <Btn kind="glass" icon="arrow_back" style={{ flex: 1, minHeight: 60 }} onClick={() => setI(Math.max(0, i - 1))}>Back</Btn>
        <Btn icon={last ? 'check' : 'arrow_forward'} style={{ flex: 2, minHeight: 60 }} onClick={() => last ? (nav.back(), nav.toast('Enjoy your meal')) : setI(i + 1)}>{last ? 'Finished' : 'Next step'}</Btn>
      </div>
    </div>
  );
}

function TaskDetail({ id }) {
  const { T, nav } = useH();
  const t = HTASKS.find(x => x.id === id) || HTASKS[0];
  const when = t.due < 0 ? `${-t.due} days late` : t.due === 0 ? 'Due today' : `Due in ${t.due} days`;
  const hero = (
    <React.Fragment>
      <HeroBox hue={45} icon={t.icon} h={170} />
      <HeroTitle title={t.name} sub={t.item + ' · ' + t.every} />
      <Banner tone={t.due < 0 ? 'danger' : t.due <= 7 ? 'warn' : 'ok'} icon={t.due < 0 ? 'error' : 'schedule'} title={when} sub={'Last done ' + t.last} />
      <div style={{ display: 'flex', gap: 10, marginTop: 16 }}>
        <Btn kind="glass" icon="snooze" style={{ flex: 1 }} onClick={() => { nav.back(); nav.toast('Moved to next week'); }}>Next week</Btn>
        <Btn icon="check" style={{ flex: 1 }} onClick={() => { nav.back(); nav.toast('Done. Next one ' + t.every.toLowerCase().replace('every ', 'in ')); }}>Mark as done</Btn>
      </div>
    </React.Fragment>
  );
  return (
    <DetailScreen>
      <DetailLayout hero={hero}>
        <SecTitle>How to do it</SecTitle>
        <Steps steps={t.steps} />
        <SecTitle>Details</SecTitle>
        <Facts items={[['Repeats', t.every, 'repeat'], ['Takes about', t.takes, 'timer'], ['For', t.item, 'inventory_2'], ['Reminder', '1 day before', 'notifications']]} />
        <SecTitle>Done before</SecTitle>
        <History rows={[['check_circle', 'Done by Tom', t.last], ['check_circle', 'Done by Anna', 'A year before']]} />
      </DetailLayout>
    </DetailScreen>
  );
}

Object.assign(window, { HSHOP2, HLISTS, HTASKS, HRECIPES, HCLOTHES, HLOOKS, HSPOOLS, HMATERIAL, HPRINTERS, HeroBox, HeroTitle, Banner, Actions, Facts, History, Steps, DetailLayout, DetailScreen, hdays, FoodDetail, ShoppingHome, RecipeDetail, CookMode, TaskDetail });
