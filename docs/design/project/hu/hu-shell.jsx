// App shell: sidebar + topbar
function HoomiLogo({ t, size=22 }) {
  return (
    <div style={{display:'inline-flex', alignItems:'center', gap:8}}>
      <div style={{
        width:size+8, height:size+8, borderRadius:HU_RADIUS.md, background:t.primary, color:'#fff',
        display:'inline-flex', alignItems:'center', justifyContent:'center', fontWeight:800,
        fontSize: size*0.7, letterSpacing:'-0.04em', boxShadow:`0 6px 14px ${t.primary}55`,
      }}>h</div>
      <div style={{fontWeight:800, color:t.fg, fontSize: size*0.85, letterSpacing:'-0.03em'}}>Hoomi</div>
    </div>
  );
}

function NavItem({ t, icon, label, active, locked, warned, badge, dense }) {
  const bg = active ? t.primarySoftBg : 'transparent';
  const fg = active ? t.primarySoftFg : (locked ? t.fgDim : t.fg);
  return (
    <div style={{
      display:'flex', alignItems:'center', gap:10, padding: dense ? '6px 10px' : '8px 12px',
      borderRadius:HU_RADIUS.md, background:bg, color:fg, fontSize:14, fontWeight: active ? 600 : 500,
      cursor: locked?'not-allowed':'pointer', opacity: locked?0.6:1,
    }}>
      <span style={{display:'inline-flex', color: active ? t.primary : (warned?t.warning:t.fgMuted)}}>{icon}</span>
      <span style={{flex:1}}>{label}</span>
      {locked && <Icon.lock size={14} stroke={t.fgDim}/>}
      {warned && <Icon.alert size={14} stroke={t.warning}/>}
      {badge != null && <Chip t={t} size="sm" variant={active?'solid':'flat'} color={active?'primary':'default'}>{badge}</Chip>}
    </div>
  );
}

function Sidebar({ t, active='home', adminCount }) {
  const items = [
    { key:'home',         icon:<Icon.home/>,      label:'Home' },
    { key:'locations',    icon:<Icon.pin/>,       label:'Locations' },
    { key:'items',        icon:<Icon.box/>,       label:'Items' },
    { key:'templates',    icon:<Icon.template/>,  label:'Templates' },
    { key:'maintenance',  icon:<Icon.wrench/>,    label:'Maintenance', warned:true },
    { key:'calendar',     icon:<Icon.calendar/>,  label:'Calendar' },
    { key:'reports',      icon:<Icon.report/>,    label:'Reports' },
  ];
  return (
    <aside style={{
      width:248, background:t.content1, borderRight:'1px solid '+t.divider,
      display:'flex', flexDirection:'column', height:'100%', minHeight:0,
    }}>
      <div style={{padding:'18px 16px 12px 16px'}}>
        <HoomiLogo t={t}/>
      </div>

      {/* Collection switcher */}
      <div style={{padding:'4px 12px 10px 12px'}}>
        <div style={{
          display:'flex', alignItems:'center', gap:10, padding:'8px 10px',
          background:t.content2, borderRadius:HU_RADIUS.md, border:'1px solid '+t.border,
        }}>
          <div style={{
            width:30, height:30, borderRadius:HU_RADIUS.sm, background:t.primarySoftBg,
            color:t.primarySoftFg, display:'inline-flex', alignItems:'center', justifyContent:'center',
          }}><Icon.home size={16}/></div>
          <div style={{flex:1, minWidth:0}}>
            <div style={{fontSize:13, fontWeight:700, color:t.fg, letterSpacing:'-0.01em'}}>The Smith House</div>
            <div style={{fontSize:11, color:t.fgMuted}}>Pro · 4 members</div>
          </div>
          <Icon.chevDown size={16} stroke={t.fgMuted}/>
        </div>
      </div>

      {/* Create */}
      <div style={{padding:'2px 12px 12px 12px'}}>
        <Button t={t} fullWidth color="primary" variant="solid" leftIcon={<Icon.plus/>} rightIcon={<Icon.chevDown/>}>
          Create
        </Button>
      </div>

      <div style={{padding:'4px 8px', display:'flex', flexDirection:'column', gap:2, overflow:'auto'}}>
        <div style={{padding:'8px 12px 4px', fontSize:11, fontWeight:700, color:t.fgDim, letterSpacing:'.08em', textTransform:'uppercase'}}>Workspace</div>
        {items.map(it => <NavItem key={it.key} t={t} {...it} active={active===it.key}/>)}

        <div style={{padding:'14px 12px 4px', fontSize:11, fontWeight:700, color:t.fgDim, letterSpacing:'.08em', textTransform:'uppercase'}}>Settings</div>
        <NavItem t={t} icon={<Icon.cog/>}    label="Collection settings"  active={active==='settings'}/>
        <NavItem t={t} icon={<Icon.user/>}   label="Account"              active={active==='account'}/>
        <NavItem t={t} icon={<Icon.shield/>} label="Admin"                active={active==='admin'} badge={adminCount}/>
      </div>

      <div style={{marginTop:'auto', padding:12, borderTop:'1px solid '+t.divider}}>
        <div style={{display:'flex', alignItems:'center', gap:10, padding:6}}>
          <Avatar t={t} name="Jordan Smith" size={32} color="primary"/>
          <div style={{flex:1, minWidth:0}}>
            <div style={{fontSize:13, fontWeight:600, color:t.fg}}>Jordan Smith</div>
            <div style={{fontSize:11, color:t.fgMuted}}>jordan@smith.house</div>
          </div>
          <IconButton t={t} size="sm" variant="light"><Icon.more/></IconButton>
        </div>
      </div>
    </aside>
  );
}

function TopBar({ t, title, breadcrumb, right, hideSearch }) {
  return (
    <header style={{
      display:'flex', alignItems:'center', gap:16, padding:'14px 24px',
      borderBottom:'1px solid '+t.divider, background:t.content1, minHeight:64,
    }}>
      <div style={{flex:1, minWidth:0, display:'flex', alignItems:'center', gap:14}}>
        {breadcrumb}
        {title && <div style={{fontSize:18, fontWeight:700, color:t.fg, letterSpacing:'-0.02em'}}>{title}</div>}
      </div>
      {!hideSearch && (
        <div style={{flex:1, maxWidth:420}}>
          <Input t={t} size="sm" placeholder="Search items, locations, tags…" leftIcon={<Icon.search size={16}/>}
            rightIcon={<Kbd t={t}>/</Kbd>}/>
        </div>
      )}
      <div style={{display:'inline-flex', alignItems:'center', gap:6}}>
        {right}
        <IconButton t={t} variant="light"><Icon.scan/></IconButton>
        <Badge t={t} count={3}><IconButton t={t} variant="light"><Icon.bell/></IconButton></Badge>
        <IconButton t={t} variant="light">{t.mode==='dark' ? <Icon.sun/> : <Icon.moon/>}</IconButton>
        <IconButton t={t} variant="light"><Icon.help/></IconButton>
        <Avatar t={t} name="Jordan Smith" size={32} color="primary"/>
      </div>
    </header>
  );
}

function Breadcrumb({ t, items }) {
  return (
    <div style={{display:'inline-flex', alignItems:'center', gap:6, fontSize:13, color:t.fgMuted, flexWrap:'wrap'}}>
      {items.map((it,i) => (
        <React.Fragment key={i}>
          {i>0 && <Icon.chevRight size={12} stroke={t.fgDim}/>}
          <span style={{color: i===items.length-1 ? t.fg : t.fgMuted, fontWeight: i===items.length-1 ? 600 : 500}}>{it}</span>
        </React.Fragment>
      ))}
    </div>
  );
}

function PageBody({ children, style }) {
  return <div style={{padding:'24px 28px', display:'flex', flexDirection:'column', gap:20, minHeight:'100%', ...style}}>{children}</div>;
}

function Shell({ t, active, title, breadcrumb, banner, children, rightOnTop, adminCount }) {
  return (
    <div style={{
      display:'flex', height:'100%', minHeight:0,
      background:t.mode==='dark' ? '#09090b' : t.content2, color:t.fg,
      fontFamily: HU_FONT, fontSize:14, lineHeight:1.45,
    }}>
      <Sidebar t={t} active={active} adminCount={adminCount}/>
      <div style={{flex:1, display:'flex', flexDirection:'column', minWidth:0}}>
        <TopBar t={t} title={title} breadcrumb={breadcrumb} right={rightOnTop}/>
        {banner}
        <div style={{flex:1, overflow:'auto', background:t.mode==='dark' ? '#09090b' : t.content2}}>
          <PageBody>{children}</PageBody>
        </div>
      </div>
    </div>
  );
}

// Simple "frame" component to render a page mock inside a fixed container in design canvas
function ScreenFrame({ t, width=1280, height=820, children }) {
  return (
    <div style={{
      width, height, background:t.bg, color:t.fg, fontFamily: HU_FONT,
      borderRadius: 0, overflow:'hidden', display:'flex', flexDirection:'column',
    }}>{children}</div>
  );
}

Object.assign(window, {
  HoomiLogo, NavItem, Sidebar, TopBar, Breadcrumb, PageBody, Shell, ScreenFrame,
});
