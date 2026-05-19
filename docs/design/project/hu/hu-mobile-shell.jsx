// Mobile shell: device frame, status bar, top app bar, bottom nav, FAB, sheets.
// Sits ON TOP of the shared HeroUI primitives (Button, Card, Chip, …) from hu-ui.jsx.

const MOBILE_W = 390;
const MOBILE_H = 820;
const MOBILE_STATUS_H = 44;
const MOBILE_NAV_H = 88;     // bottom nav incl. home indicator
const MOBILE_APPBAR_H = 56;

// Outer phone shell. No body chrome — just a clipped rect with a status bar and
// (optionally) a bottom nav. Use within a DCArtboard width=390 height=820.
function MPhone({ t, children, statusBarStyle, bg }) {
  const isDark = statusBarStyle === 'light' || t.mode === 'dark';
  return (
    <div style={{
      width: MOBILE_W, height: MOBILE_H,
      background: bg || (t.mode==='dark' ? '#0b0b0e' : t.content2),
      color: t.fg, fontFamily: HU_FONT,
      display: 'flex', flexDirection: 'column', overflow: 'hidden',
      position: 'relative',
    }}>
      <MStatusBar t={t} dark={isDark}/>
      <div style={{flex:1, minHeight:0, display:'flex', flexDirection:'column', position:'relative'}}>
        {children}
      </div>
    </div>
  );
}

function MStatusBar({ t, dark, time='9:41', overlay }) {
  const fg = overlay ? '#fff' : (dark ? '#fff' : '#11181C');
  return (
    <div style={{
      height: MOBILE_STATUS_H, display:'flex', alignItems:'flex-end',
      justifyContent:'space-between', padding:'0 22px 8px',
      color: fg, fontWeight: 600, fontSize: 15,
      letterSpacing:'-0.01em', flexShrink: 0,
      position: overlay ? 'absolute' : 'relative',
      top: overlay ? 0 : undefined, left: 0, right: 0, zIndex: 10,
    }}>
      <span>{time}</span>
      <div style={{display:'inline-flex', alignItems:'center', gap:6}}>
        {/* signal */}
        <svg width="18" height="11" viewBox="0 0 18 11" fill={fg}>
          <rect x="0" y="7" width="3" height="4" rx="0.6"/>
          <rect x="5" y="5" width="3" height="6" rx="0.6"/>
          <rect x="10" y="2" width="3" height="9" rx="0.6"/>
          <rect x="15" y="0" width="3" height="11" rx="0.6"/>
        </svg>
        {/* wifi */}
        <svg width="16" height="12" viewBox="0 0 16 12" fill="none" stroke={fg} strokeWidth="1.8" strokeLinecap="round">
          <path d="M1 4a11 11 0 0 1 14 0"/>
          <path d="M3.5 6.7a7 7 0 0 1 9 0"/>
          <path d="M6 9.3a3.5 3.5 0 0 1 4 0"/>
          <circle cx="8" cy="11.2" r="0.6" fill={fg}/>
        </svg>
        {/* battery */}
        <svg width="26" height="12" viewBox="0 0 26 12">
          <rect x="0.5" y="0.5" width="22" height="11" rx="2.6" fill="none" stroke={fg} strokeOpacity="0.5"/>
          <rect x="2" y="2" width="19" height="8" rx="1.4" fill={fg}/>
          <rect x="23" y="3.5" width="2" height="5" rx="1" fill={fg} opacity="0.5"/>
        </svg>
      </div>
    </div>
  );
}

// Floating top app bar — title, leading icon, trailing icons.
function MAppBar({ t, title, subtitle, leading, trailing, large, transparent, sticky, style }) {
  const h = large ? 110 : MOBILE_APPBAR_H;
  return (
    <div style={{
      minHeight: h, padding: large ? '8px 18px 14px' : '0 8px 0 8px',
      background: transparent ? 'transparent' : t.content1,
      borderBottom: transparent ? 'none' : '1px solid '+t.divider,
      display: 'flex', flexDirection: large ? 'column' : 'row',
      alignItems: large ? 'flex-start' : 'center', gap: large ? 10 : 8,
      position: sticky ? 'sticky' : 'relative', top: sticky ? 0 : undefined, zIndex: 5,
      flexShrink: 0, ...style,
    }}>
      <div style={{display:'flex', alignItems:'center', gap:8, width:'100%', minHeight:48}}>
        {leading}
        {!large && title && (
          <div style={{flex:1, minWidth:0, padding:'0 4px'}}>
            <div style={{fontSize:17, fontWeight:700, color:t.fg, letterSpacing:'-0.02em',
              overflow:'hidden', textOverflow:'ellipsis', whiteSpace:'nowrap'}}>{title}</div>
            {subtitle && <div style={{fontSize:12, color:t.fgMuted, marginTop:1}}>{subtitle}</div>}
          </div>
        )}
        {large && <div style={{flex:1}}/>}
        <div style={{display:'inline-flex', alignItems:'center', gap:2}}>{trailing}</div>
      </div>
      {large && (
        <div style={{padding:'0 8px 4px'}}>
          <div style={{fontSize:32, fontWeight:800, color:t.fg, letterSpacing:'-0.03em', lineHeight:1.05}}>{title}</div>
          {subtitle && <div style={{fontSize:13.5, color:t.fgMuted, marginTop:4}}>{subtitle}</div>}
        </div>
      )}
    </div>
  );
}

// Round, ghostable icon button sized for touch (44dp).
function MIconButton({ t, color='default', variant='light', size=44, onClick, children, badge, style }) {
  const c = t[color] || t.fg;
  const bg = variant === 'flat' ? (t[color+'SoftBg']||t.content2) : 'transparent';
  return (
    <button onClick={onClick} style={{
      width:size, height:size, border:0, borderRadius: 999,
      background: bg, color: variant==='flat' ? (t[color+'SoftFg']||t.fg) : (color==='default' ? t.fg : c),
      display:'inline-flex', alignItems:'center', justifyContent:'center',
      cursor:'pointer', position:'relative', flexShrink:0, ...style,
    }}>
      {children}
      {badge != null && (
        <span style={{
          position:'absolute', top:6, right:6, minWidth:16, height:16, padding:'0 4px',
          background: t.danger, color:'#fff', borderRadius:99, fontSize:10, fontWeight:700,
          display:'inline-flex', alignItems:'center', justifyContent:'center',
          border:'2px solid '+t.content1,
        }}>{badge}</span>
      )}
    </button>
  );
}

// Bottom nav with up-to-5 tabs, optional center FAB (raised) for primary action.
function MBottomNav({ t, active='home', onChange, raised=true }) {
  const tabs = [
    { key:'home',     label:'Home',   icon:<Icon.home size={22}/> },
    { key:'items',    label:'Items',  icon:<Icon.box  size={22}/> },
    { key:'scan',     label:'Scan',   icon:<Icon.scan size={22}/>, fab:true },
    { key:'calendar', label:'Plan',   icon:<Icon.calendar size={22}/> },
    { key:'more',     label:'More',   icon:<Icon.menu size={22}/> },
  ];
  return (
    <div style={{
      height: MOBILE_NAV_H, paddingBottom: 22, background: t.content1,
      borderTop:'1px solid '+t.divider,
      display:'flex', alignItems:'flex-start', justifyContent:'space-around',
      paddingTop: 8, flexShrink:0, position:'relative',
    }}>
      {tabs.map(tab => {
        const isActive = active === tab.key;
        if (tab.fab && raised) {
          return (
            <div key={tab.key} style={{flex:1, display:'flex', justifyContent:'center'}}>
              <button onClick={()=>onChange&&onChange(tab.key)} style={{
                width:56, height:56, borderRadius:18, background: t.primary, color:'#fff',
                border:0, display:'inline-flex', alignItems:'center', justifyContent:'center',
                marginTop:-22, boxShadow:`0 8px 20px ${t.primary}55`, cursor:'pointer',
              }}>
                {tab.icon}
              </button>
            </div>
          );
        }
        return (
          <button key={tab.key} onClick={()=>onChange&&onChange(tab.key)}
            style={{
              flex:1, height:50, background:'transparent', border:0, cursor:'pointer',
              display:'inline-flex', flexDirection:'column', alignItems:'center', gap:3,
              color: isActive ? t.primary : t.fgMuted, padding:'4px 2px',
            }}>
            <div style={{
              padding:'2px 14px', borderRadius:99,
              background: isActive ? t.primarySoftBg : 'transparent',
              transition:'background .15s', display:'inline-flex', alignItems:'center', justifyContent:'center',
            }}>{tab.icon}</div>
            <span style={{fontSize:10.5, fontWeight: isActive ? 700 : 500, letterSpacing:'-0.005em'}}>
              {tab.label}
            </span>
          </button>
        );
      })}
      {/* home indicator */}
      <div style={{
        position:'absolute', left:'50%', bottom:8, transform:'translateX(-50%)',
        width:134, height:5, borderRadius:99, background: t.mode==='dark' ? '#fff' : '#11181C',
      }}/>
    </div>
  );
}

// Body scroll container
function MBody({ children, t, padding='14px 16px 16px', style, gap=12 }) {
  return (
    <div style={{
      flex:1, overflow:'auto', display:'flex', flexDirection:'column', gap,
      padding, minHeight:0,
      background: t.mode==='dark' ? '#0b0b0e' : t.content2,
      ...style,
    }}>{children}</div>
  );
}

// Sectioned page: app bar fixed, body scrollable, optional bottom nav.
function MScreen({ t, statusBarStyle, appbar, body, nav, sheet, banner, overlay }) {
  return (
    <MPhone t={t} statusBarStyle={statusBarStyle}>
      {appbar}
      {banner}
      <div style={{flex:1, minHeight:0, display:'flex', flexDirection:'column', position:'relative'}}>
        {body}
        {overlay}
        {sheet}
      </div>
      {nav}
    </MPhone>
  );
}

// Floating action button (used standalone, e.g. on Items list).
function MFab({ t, icon, label, color='primary', style, onClick }) {
  return (
    <button onClick={onClick} style={{
      position:'absolute', right:18, bottom: nav => nav, // placeholder, see usage
      height:56, padding: label ? '0 22px 0 18px' : 0, width: label ? 'auto' : 56,
      background: t[color] || t.primary, color:'#fff',
      border:0, borderRadius: label ? 28 : 18, cursor:'pointer',
      display:'inline-flex', alignItems:'center', gap:8, fontWeight:700, fontSize:14,
      boxShadow:`0 10px 22px ${(t[color]||t.primary)}55`, ...style,
    }}>
      {icon}{label}
    </button>
  );
}

// Bottom-sheet handle bar
function MSheetHandle({ t }) {
  return (
    <div style={{display:'flex', justifyContent:'center', padding:'8px 0 4px'}}>
      <div style={{width:36, height:4, borderRadius:99, background: t.mode==='dark' ? t.content4 : t.content3}}/>
    </div>
  );
}

// Slide-up sheet overlay (full-width, half-height). Use with MScreen sheet=...
function MSheet({ t, title, children, height='60%', actions, sticky }) {
  return (
    <div style={{
      position:'absolute', left:0, right:0, bottom:0, height,
      background: t.content1, borderTopLeftRadius:24, borderTopRightRadius:24,
      boxShadow:'0 -20px 50px rgba(0,0,0,0.18)',
      display:'flex', flexDirection:'column', overflow:'hidden', zIndex: 30,
      borderTop:'1px solid '+t.divider,
    }}>
      <MSheetHandle t={t}/>
      {title && (
        <div style={{padding:'2px 18px 12px', display:'flex', alignItems:'center', justifyContent:'space-between'}}>
          <div style={{fontSize:18, fontWeight:700, color:t.fg, letterSpacing:'-0.02em'}}>{title}</div>
          <MIconButton t={t} size={32}><Icon.x size={18}/></MIconButton>
        </div>
      )}
      <div style={{flex:1, overflow:'auto', padding:'0 18px 18px', display:'flex', flexDirection:'column', gap:12}}>
        {children}
      </div>
      {actions && (
        <div style={{padding:'12px 18px 28px', borderTop:'1px solid '+t.divider, display:'flex', gap:8}}>{actions}</div>
      )}
    </div>
  );
}

// Scrim
function MScrim({ children }) {
  return (
    <div style={{
      position:'absolute', inset:0, background:'rgba(0,0,0,0.45)',
      display:'flex', flexDirection:'column', justifyContent:'flex-end', zIndex: 20,
    }}>{children}</div>
  );
}

// Section heading inside a screen body
function MSectionHeading({ t, title, action, style }) {
  return (
    <div style={{display:'flex', alignItems:'center', justifyContent:'space-between', padding:'4px 4px 0', ...style}}>
      <div style={{fontSize:13, fontWeight:700, color:t.fgMuted, letterSpacing:'.06em', textTransform:'uppercase'}}>{title}</div>
      {action}
    </div>
  );
}

// Pill segmented control sized for mobile
function MSegment({ t, items=[], active, onChange, color='primary' }) {
  return (
    <div style={{
      display:'inline-flex', background: t.content2, borderRadius:99, padding:4, gap:2,
    }}>
      {items.map(it => {
        const isActive = active === it.key;
        return (
          <button key={it.key} onClick={()=>onChange&&onChange(it.key)} style={{
            border:0, padding:'6px 14px', borderRadius:99, cursor:'pointer',
            background: isActive ? t.content1 : 'transparent',
            color: isActive ? t.fg : t.fgMuted, fontWeight: isActive?700:600, fontSize:13,
            boxShadow: isActive ? t.shadowSm : 'none', fontFamily:'inherit',
            display:'inline-flex', alignItems:'center', gap:6,
          }}>{it.icon}{it.label}</button>
        );
      })}
    </div>
  );
}

// List row used a lot — leading icon, title, subtitle, optional trailing.
function MListRow({ t, leading, title, subtitle, trailing, onClick, last }) {
  return (
    <div onClick={onClick} style={{
      display:'flex', alignItems:'center', gap:12, padding:'12px 4px',
      borderBottom: last ? 'none' : '1px solid '+t.divider, cursor: onClick ? 'pointer' : 'default',
    }}>
      {leading}
      <div style={{flex:1, minWidth:0}}>
        <div style={{fontSize:14, fontWeight:600, color:t.fg, letterSpacing:'-0.01em',
          whiteSpace:'nowrap', overflow:'hidden', textOverflow:'ellipsis'}}>{title}</div>
        {subtitle && <div style={{fontSize:12.5, color:t.fgMuted, marginTop:1,
          whiteSpace:'nowrap', overflow:'hidden', textOverflow:'ellipsis'}}>{subtitle}</div>}
      </div>
      {trailing}
    </div>
  );
}

Object.assign(window, {
  MOBILE_W, MOBILE_H, MOBILE_STATUS_H, MOBILE_NAV_H, MOBILE_APPBAR_H,
  MPhone, MStatusBar, MAppBar, MIconButton, MBottomNav, MBody, MScreen,
  MFab, MSheetHandle, MSheet, MScrim, MSectionHeading, MSegment, MListRow,
});
