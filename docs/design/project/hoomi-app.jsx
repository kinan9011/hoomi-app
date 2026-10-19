const HSCREENS = {
  home: HomeScreen, items: ItemsScreen, item: ItemDetail, itemNew: ItemNew, locations: LocationsScreen, room: RoomScreen, scan: ScannerScreen,
  pantry: PantryScreen, supplies: () => <PantryScreen tab0="sup" />, shopping: ShoppingHome, shopList: ShoppingScreen,
  food: FoodDetail, recipe: RecipeDetail, cook: CookMode, task: TaskDetail, spool: SpoolDetail, meter: MeterDetail, sub: SubDetail, cloth: ClothDetail, outfit: OutfitDetail, tx: TxDetail, budget: BudgetDetail, expenses: ExpensesScreen, modules: ModulesScreen, appearance: AppearanceScreen, more: MoreScreen,
  maintenance: MaintenanceScreen, calendar: CalendarScreen, recipes: RecipesScreen, subscriptions: SubscriptionsScreen, utilities: UtilitiesScreen, reports: ReportsScreen,
  wardrobe: WardrobeScreen, tags: TagsScreen, printing: PrintingScreen, templates: TemplatesScreen, notifications: NotificationsScreen,
};
const HSHEETS = { apps: AllAppsSheet, quickadd: QuickAddSheet, quickform: QuickFormSheet, expense: ExpenseSheet, homeBlock: HomeBlockSheet, homeAdd: HomeAddSheet, reading: ReadingSheet };

function DeskSidebar({ active }) {
  const { T, s, nav } = useH();
  const item = (id, l, icon, m) => {
    const on = active === id;
    return (
      <button key={id} onClick={() => nav.tab(id)} className="hm-row" aria-current={on ? 'page' : undefined} style={{ display: 'flex', alignItems: 'center', gap: 12, width: '100%', minHeight: 44, padding: '4px 10px', border: 'none', borderRadius: 14, background: on ? T.accentSoft : 'transparent', color: on ? T.accentText : T.ink, fontFamily: 'inherit', fontSize: T.f(14.5), fontWeight: 700, cursor: 'pointer', textAlign: 'left' }}>
        {m ? <ModIcon m={m} size={30} /> : <span style={{ width: 30, display: 'grid', placeItems: 'center' }}><I n={icon} s={22} fill={on} /></span>}
        <span style={{ flex: 1, overflow: 'hidden', textOverflow: 'ellipsis', whiteSpace: 'nowrap' }}>{l}</span>
      </button>
    );
  };
  const label = t => <div style={{ fontSize: T.f(12.5), fontWeight: 800, color: T.inkMuted, margin: '18px 10px 6px' }}>{t}</div>;
  const favs = s.barSlots.filter(id => s.enabled.includes(id) && id !== 'items' && id !== 'locations');
  const rest = s.enabled.filter(id => !['items', 'locations'].includes(id) && !favs.includes(id));
  return (
    <aside style={{ ...T.bar, position: 'absolute', top: 12, bottom: 12, left: 12, width: 264, borderRadius: T.r + 4, padding: '18px 12px 12px', display: 'flex', flexDirection: 'column', boxSizing: 'border-box', zIndex: 10 }}>
      <button onClick={() => nav.toast('Switch household')} style={{ display: 'flex', alignItems: 'center', gap: 12, border: 'none', background: 'transparent', padding: '0 6px 10px', cursor: 'pointer', fontFamily: 'inherit', textAlign: 'left' }}>
        <img src="assets/hoomi-logo.png" alt="" style={{ width: 40, height: 40, borderRadius: 12, background: T.d ? 'oklch(1 0 0 / 0.08)' : '#fff', padding: 4 }} />
        <div style={{ flex: 1 }}><div style={{ fontWeight: 800, fontSize: T.f(16), color: T.ink }}>Becker home</div><div style={{ fontSize: T.f(12.5), color: T.inkSoft }}>4 members</div></div>
        <I n="unfold_more" c={T.inkMuted} />
      </button>
      <div className="hm-scroll" style={{ flex: 1, overflowY: 'auto', margin: '0 -4px', padding: '0 4px' }}>
        {item('home', 'Home', 'home')}
        {item('items', 'Items', 'inventory_2')}
        {item('locations', 'Rooms', 'meeting_room')}
        {item('scan', 'Scan a code', 'qr_code_scanner')}
        {favs.length > 0 && label('Favourites')}
        {favs.map(id => item(id, hmod(id).name, null, hmod(id)))}
        {label('All apps')}
        {rest.map(id => item(id, hmod(id).name, null, hmod(id)))}
      </div>
      <div style={{ borderTop: `1px solid ${T.hair}`, paddingTop: 8, marginTop: 8 }}>
        {item('modules', 'Add or remove apps', 'apps')}
        {item('appearance', 'Look & feel', 'palette')}
        {item('more', 'Settings', 'settings')}
      </div>
    </aside>
  );
}

function HoomiApp({ id, preset, onboarding, desk }) {
  const key = 'hoomi-proto-v3-' + id;
  const saved = useMemo(() => { try { return JSON.parse(localStorage.getItem(key)); } catch (e) { return null; } }, []);
  const [s, setS] = useState(saved?.s || { ...HPRESETS[preset], enabled: HDEFAULT_ENABLED, home: preset === 'aurora' ? HHOME_PRESETS.widgets() : HHOME_PRESETS.icons(), barSlots: HBAR_PRESETS[preset], onboarded: !onboarding });
  const [data, setData] = useState(saved?.data || { items: HITEMS, pantry: HPANTRY, shop: [...HSHOP, ...HSHOP2], tx: HTX, attention: HATTENTION });
  const [stack, setStack] = useState(saved?.stack || [{ n: 'home' }]);
  const [drawer, setDrawer] = useState(false);
  const [search, setSearch] = useState(false);
  const [sheet, setSheet] = useState(null);
  const [toast, setToast] = useState(null);
  const tRef = useRef();
  useEffect(() => { localStorage.setItem(key, JSON.stringify({ s, data, stack })); }, [s, data, stack]);
  useEffect(() => {
    if (!desk) return;
    const k = e => { if ((e.metaKey || e.ctrlKey) && e.key.toLowerCase() === 'k') { e.preventDefault(); setSearch(true); } if (e.key === 'Escape') { setSearch(false); setSheet(null); } };
    window.addEventListener('keydown', k); return () => window.removeEventListener('keydown', k);
  }, [desk]);
  const T = useMemo(() => makeT(s), [s]);
  const route = stack[stack.length - 1];
  const closeAll = () => { setDrawer(false); setSearch(false); setSheet(null); };
  const nav = {
    tab: id => { closeAll(); setStack([{ n: id }]); },
    go: (n, p) => { closeAll(); setStack(st => [...st, { n, p }]); },
    replace: (n, p) => { closeAll(); setStack(st => [...st.slice(0, -1), { n, p }]); },
    back: () => setStack(st => st.length > 1 ? st.slice(0, -1) : [{ n: 'home' }]),
    openDrawer: () => setDrawer(true), closeDrawer: () => setDrawer(false),
    openSearch: () => setSearch(true), closeSearch: () => setSearch(false),
    sheet: (type, props) => { setDrawer(false); setSheet({ type, props }); }, closeSheet: () => setSheet(null),
    toast: m => { setToast(m); clearTimeout(tRef.current); tRef.current = setTimeout(() => setToast(null), 2200); },
  };
  const set = patch => setS(prev => ({ ...prev, ...patch }));
  const ctx = { T, s, set, nav, data, setData, route, desk };
  const Scr = HSCREENS[route.n] || GenericModule;
  const SheetC = sheet && HSHEETS[sheet.type];
  const screen = <div key={stack.length + route.n} className="hm-fade" style={{ position: 'absolute', inset: 0 }}><Scr {...(route.p || {})} id={route.p?.id ?? route.n} /></div>;
  const overlays = <React.Fragment>{drawer && !desk && <Drawer />}{search && <SearchOverlay />}{SheetC && <SheetC {...(sheet.props || {})} />}{toast && <Toast msg={toast} />}</React.Fragment>;
  const font = { fontFamily: '"Plus Jakarta Sans", system-ui, sans-serif', color: T.ink };
  if (desk) return (
    <HCtx.Provider value={ctx}>
      <div style={{ position: 'relative', width: 1440, height: 900, overflow: 'hidden', borderRadius: 18, boxShadow: '0 30px 80px rgba(0,0,0,0.18), 0 0 0 1px rgba(0,0,0,0.1)', ...font }}>
        <HBg />
        <DeskSidebar active={stack[0].n} />
        <main style={{ position: 'absolute', top: 0, bottom: 0, left: 288, right: 0 }}>{screen}</main>
        {overlays}
      </div>
    </HCtx.Provider>
  );
  return (
    <HCtx.Provider value={ctx}>
      <IOSDevice dark={T.d || route.n === 'scan'}>
        <div style={{ position: 'relative', height: '100%', overflow: 'hidden', ...font }}>
          <HBg />
          {s.onboarded ? <React.Fragment>{screen}{stack.length === 1 && route.n !== 'scan' && route.n !== 'notifications' && <BottomBar active={route.n} />}</React.Fragment> : <OnboardingScreen />}
          {overlays}
        </div>
      </IOSDevice>
    </HCtx.Provider>
  );
}

function HoomiCanvas() {
  return (
    <DesignCanvas>
      <DCSection id="directions" title="Hoomi · phone" subtitle="Both phones are fully clickable with their own settings. On Home tap Edit to drag tiles and switch each one between app icon, small widget and wide widget. Look & feel sets colours, glass, corners, text size and the 3 bottom-bar shortcuts.">
        <DCArtboard id="a" label="A · Frost: light glass, icons + Today widget" width={402} height={874}><HoomiApp id="a" preset="frost" /></DCArtboard>
        <DCArtboard id="b" label="B · Aurora: dark vivid glass, widgets" width={402} height={874}><HoomiApp id="b" preset="aurora" /></DCArtboard>
        <DCArtboard id="onb" label="First run: welcome → apps → look → home name" width={402} height={874}><HoomiApp id="onb" preset="frost" onboarding /></DCArtboard>
      </DCSection>
      <DCSection id="desktop" title="Hoomi · desktop" subtitle="Same screens and settings, with a permanent sidebar, ⌘K search and centred dialogs.">
        <DCArtboard id="da" label="Desktop A · Frost" width={1440} height={900}><HoomiApp id="da" preset="frost" desk /></DCArtboard>
        <DCArtboard id="db" label="Desktop B · Aurora" width={1440} height={900}><HoomiApp id="db" preset="aurora" desk /></DCArtboard>
      </DCSection>
    </DesignCanvas>
  );
}

ReactDOM.createRoot(document.getElementById('root')).render(<HoomiCanvas />);
