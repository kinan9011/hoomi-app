// Phone shell + shared UI primitives. Everything reads from `theme` so a
// single tweak swap restyles all 20+ screens.

const PHONE_W = 360;
const PHONE_H = 760;

// ─────────────────────────────────────────────────────────────
// Phone — outer device frame. Shows status bar + home indicator.
// `noChrome` strips bezel for canvas thumbnails (rare).
// ─────────────────────────────────────────────────────────────
function Phone({ theme, time = '9:41', children, statusBarStyle, dim }) {
  const isDark = theme.mode === 'dark';
  const statusFg = statusBarStyle === 'light' ? '#fff' : (isDark ? '#fff' : theme.ink);
  return (
    <div style={{
      width: PHONE_W, height: PHONE_H, position: 'relative',
      borderRadius: 38, padding: 5, boxSizing: 'border-box',
      background: isDark ? '#0a0a0c' : '#1a1814',
      boxShadow: '0 30px 60px rgba(40,30,20,.18), 0 6px 14px rgba(40,30,20,.08)',
      fontFamily: '"Plus Jakarta Sans", system-ui, sans-serif',
      color: theme.ink,
    }}>
      <div style={{
        width: '100%', height: '100%', borderRadius: 33,
        background: theme.bg, position: 'relative', overflow: 'hidden',
        display: 'flex', flexDirection: 'column',
      }}>
        {/* status bar */}
        <div style={{
          height: 36, padding: '8px 22px 0', display: 'flex',
          alignItems: 'center', justifyContent: 'space-between',
          color: statusFg, fontSize: 13, fontWeight: 600, letterSpacing: -0.1,
          position: 'relative', zIndex: 5, flexShrink: 0,
        }}>
          <span>{time}</span>
          {/* notch */}
          <div style={{
            position: 'absolute', left: '50%', top: 8, transform: 'translateX(-50%)',
            width: 88, height: 22, borderRadius: 99, background: '#0a0a0c',
          }} />
          <div style={{ display: 'flex', gap: 6, alignItems: 'center' }}>
            {/* signal bars */}
            <svg width="16" height="11" viewBox="0 0 16 11"><g fill={statusFg}>
              <rect x="0"  y="7" width="3" height="4" rx="0.5"/>
              <rect x="5"  y="4" width="3" height="7" rx="0.5"/>
              <rect x="10" y="0" width="3" height="11" rx="0.5"/>
            </g></svg>
            {/* wifi */}
            <svg width="15" height="11" viewBox="0 0 15 11" fill="none" stroke={statusFg} strokeWidth="1.4">
              <path d="M1 4.2A10 10 0 0 1 14 4.2"/>
              <path d="M3.4 6.5a6.5 6.5 0 0 1 8.2 0"/>
              <circle cx="7.5" cy="9" r="0.9" fill={statusFg} stroke="none"/>
            </svg>
            {/* battery */}
            <svg width="24" height="11" viewBox="0 0 24 11">
              <rect x="0.5" y="0.5" width="20" height="10" rx="2.5" fill="none" stroke={statusFg} opacity="0.4"/>
              <rect x="2"   y="2"   width="16" height="7" rx="1.2" fill={statusFg}/>
              <rect x="21"  y="3.5" width="1.5" height="4" rx="0.5" fill={statusFg} opacity="0.4"/>
            </svg>
          </div>
        </div>

        {/* page surface */}
        <div style={{ flex: 1, minHeight: 0, position: 'relative', display: 'flex', flexDirection: 'column' }}>
          {children}
        </div>

        {/* gesture indicator */}
        <div style={{
          position: 'absolute', left: 0, right: 0, bottom: 8, display: 'flex', justifyContent: 'center',
          pointerEvents: 'none',
        }}>
          <div style={{
            width: 124, height: 4, borderRadius: 2,
            background: statusBarStyle === 'light' ? 'rgba(255,255,255,.7)' : (isDark ? 'rgba(255,255,255,.7)' : 'rgba(20,16,12,.6)'),
          }} />
        </div>
      </div>
      {dim && <div style={{
        position: 'absolute', inset: 5, borderRadius: 33, background: 'rgba(0,0,0,.0)',
        pointerEvents: 'none',
      }} />}
    </div>
  );
}

// ─────────────────────────────────────────────────────────────
// Top bar inside a phone (not the status bar).
// ─────────────────────────────────────────────────────────────
function TopBar({ theme, title, subtitle, leading, trailing, large, onBack, accent, children }) {
  return (
    <div style={{
      padding: large ? '14px 18px 4px' : '10px 14px',
      display: 'flex', flexDirection: 'column', gap: 4,
      background: 'transparent',
    }}>
      <div style={{ display: 'flex', alignItems: 'center', gap: 8, minHeight: 36 }}>
        {onBack ? (
          <IconBtn theme={theme} onClick={onBack}><Icon.back size={20}/></IconBtn>
        ) : leading}
        {!large && (
          <div style={{ flex: 1, fontSize: 16, fontWeight: 700, color: theme.ink, letterSpacing: -0.2 }}>{title}</div>
        )}
        {large && <div style={{ flex: 1 }}/>}
        <div style={{ display: 'flex', gap: 4, alignItems: 'center' }}>{trailing}</div>
      </div>
      {large && (
        <div style={{ padding: '6px 4px 8px', display: 'flex', flexDirection: 'column', gap: 2 }}>
          <div style={{
            fontSize: 28, fontWeight: 800, color: theme.ink, letterSpacing: -0.7, lineHeight: 1.1,
          }}>{title}</div>
          {subtitle && <div style={{ fontSize: 13, color: theme.inkSoft }}>{subtitle}</div>}
        </div>
      )}
      {children}
    </div>
  );
}

function IconBtn({ theme, onClick, children, accent, size = 36 }) {
  return (
    <div onClick={onClick} style={{
      width: size, height: size, borderRadius: size/2,
      display: 'flex', alignItems: 'center', justifyContent: 'center',
      color: accent ? theme.accent : theme.ink,
      cursor: 'pointer',
    }}>{children}</div>
  );
}

// ─────────────────────────────────────────────────────────────
// Card wrapper (uses theme.cardStyle)
// ─────────────────────────────────────────────────────────────
function Card({ theme, children, style = {}, padding = 14, radius = 20, onClick }) {
  return (
    <div onClick={onClick} style={{
      borderRadius: radius, padding,
      ...cardStyleFor(theme),
      ...style,
    }}>{children}</div>
  );
}

// ─────────────────────────────────────────────────────────────
// Pill / chip
// ─────────────────────────────────────────────────────────────
function Chip({ theme, label, active, tone = 'neutral', size = 'md', icon, onClick }) {
  const tones = {
    neutral: { bg: theme.surfaceAlt, fg: theme.inkSoft, br: theme.hairline },
    accent:  { bg: theme.accentSoft, fg: theme.accent,  br: 'transparent' },
    success: { bg: tint(theme.success, theme.mode), fg: theme.success, br: 'transparent' },
    warning: { bg: tint(theme.warning, theme.mode), fg: theme.warning, br: 'transparent' },
    danger:  { bg: tint(theme.danger,  theme.mode), fg: theme.danger,  br: 'transparent' },
    info:    { bg: tint(theme.info,    theme.mode), fg: theme.info,    br: 'transparent' },
  };
  const t = tones[tone] || tones.neutral;
  const sz = size === 'sm'
    ? { padding: '4px 8px', fontSize: 11, gap: 4 }
    : { padding: '6px 12px', fontSize: 12, gap: 6 };
  return (
    <span onClick={onClick} style={{
      display: 'inline-flex', alignItems: 'center', justifyContent: 'center',
      ...sz,
      borderRadius: 99,
      background: active ? theme.accent : t.bg,
      color:      active ? theme.accentInk : t.fg,
      border: `1px solid ${active ? theme.accent : t.br}`,
      fontWeight: 600, whiteSpace: 'nowrap', letterSpacing: -0.1,
    }}>
      {icon && <span style={{ display: 'flex' }}>{icon}</span>}
      {label}
    </span>
  );
}

// helper: light/dark-aware tinted bg from a fg color (very rough — used for chip bg)
function tint(fg, mode) {
  // Replace last lightness in oklch() with light or dark fill
  if (typeof fg === 'string' && fg.startsWith('oklch(')) {
    const m = fg.match(/oklch\(\s*([\d.]+)\s+([\d.]+)\s+([\d.]+)\s*\)/);
    if (m) {
      const [, , c, h] = m;
      return mode === 'dark'
        ? `oklch(0.30 ${Math.min(parseFloat(c), 0.06)} ${h})`
        : `oklch(0.95 ${Math.min(parseFloat(c), 0.04)} ${h})`;
    }
  }
  return mode === 'dark' ? 'rgba(255,255,255,.05)' : 'rgba(0,0,0,.04)';
}

// ─────────────────────────────────────────────────────────────
// Button
// ─────────────────────────────────────────────────────────────
function Button({ theme, label, kind = 'primary', icon, iconRight, full, size = 'md', onClick, style }) {
  const sizes = {
    sm: { padding: '8px 14px', fontSize: 13, h: 36 },
    md: { padding: '11px 18px', fontSize: 14, h: 44 },
    lg: { padding: '14px 22px', fontSize: 15, h: 52 },
  };
  const s = sizes[size];
  const styles = {
    primary:  { background: theme.accent, color: theme.accentInk, border: '1px solid transparent' },
    soft:     { background: theme.accentSoft, color: theme.accent, border: '1px solid transparent' },
    ghost:    { background: 'transparent', color: theme.ink, border: '1px solid transparent' },
    outlined: { background: 'transparent', color: theme.ink, border: `1px solid ${theme.hairline}` },
    danger:   { background: theme.danger, color: '#fff', border: '1px solid transparent' },
  };
  return (
    <div onClick={onClick} style={{
      display: full ? 'flex' : 'inline-flex', alignItems: 'center', justifyContent: 'center',
      gap: 8, height: s.h, padding: s.padding, borderRadius: 99,
      fontWeight: 700, fontSize: s.fontSize, cursor: 'pointer',
      width: full ? '100%' : 'auto',
      letterSpacing: -0.1,
      ...styles[kind],
      ...style,
    }}>
      {icon}
      {label}
      {iconRight}
    </div>
  );
}

// ─────────────────────────────────────────────────────────────
// Static 5-tab BottomNav.
// Tabs: Home · Items · Scan · Analytics · Profile.
// Scan tab can render as a raised FAB (variant='tabsAction').
// Module navigation lives in the side drawer, not here.
// ─────────────────────────────────────────────────────────────
const HOOMI_TABS = [
  { key: 'home',      label: 'Home',      icon: <Icon.home/> },
  { key: 'inventory', label: 'Items',     icon: <Icon.box/> },
  { key: 'scan',      label: 'Scan',      icon: <Icon.scan/> },
  { key: 'analytics', label: 'Analytics', icon: <Icon.chart/> },
  { key: 'profile',   label: 'Profile',   icon: <Icon.user/> },
];

function BottomNav({ theme, active, variant = 'tabs', onScan }) {
  if (variant === 'tabsAction') {
    const [home, inv, scan, ana, pro] = HOOMI_TABS;
    return (
      <div style={{
        height: 78, position: 'relative',
        background: theme.bgRaised,
        borderTop: `1px solid ${theme.hairlineSoft}`,
        display: 'flex', alignItems: 'flex-start', paddingTop: 8,
      }}>
        <NavItem theme={theme} it={home} active={active === home.key}/>
        <NavItem theme={theme} it={inv}  active={active === inv.key}/>
        <div style={{ width: 64, position: 'relative' }}>
          <div onClick={onScan} style={{
            position: 'absolute', left: '50%', top: -22, transform: 'translateX(-50%)',
            width: 56, height: 56, borderRadius: 28,
            background: theme.accent, color: theme.accentInk,
            display: 'flex', alignItems: 'center', justifyContent: 'center',
            boxShadow: theme.shadow, cursor: 'pointer',
          }}>
            <Icon.scan size={26} sw={2}/>
          </div>
          <div style={{
            position: 'absolute', left: 0, right: 0, bottom: 8, textAlign: 'center',
            fontSize: 10.5, fontWeight: active === 'scan' ? 700 : 500,
            color: active === 'scan' ? theme.accent : theme.inkSoft,
          }}>{scan.label}</div>
        </div>
        <NavItem theme={theme} it={ana} active={active === ana.key}/>
        <NavItem theme={theme} it={pro} active={active === pro.key}/>
      </div>
    );
  }
  // Plain 5-tab pill style
  return (
    <div style={{
      height: 70, background: theme.bgRaised,
      borderTop: `1px solid ${theme.hairlineSoft}`,
      display: 'flex', alignItems: 'center', padding: '4px 4px',
    }}>
      {HOOMI_TABS.map((it) => (
        <NavItem key={it.key} theme={theme} it={it} active={active === it.key}/>
      ))}
    </div>
  );
}

function NavItem({ theme, it, active }) {
  return (
    <div style={{
      flex: 1, display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 2,
      padding: '6px 0', cursor: 'pointer',
    }}>
      <div style={{
        width: 56, height: 28, borderRadius: 14, display: 'flex', alignItems: 'center', justifyContent: 'center',
        background: active ? theme.accentSoft : 'transparent',
        color: active ? theme.accent : theme.inkSoft,
      }}>
        {React.cloneElement(it.icon, { size: 20, sw: active ? 2.2 : 1.8 })}
      </div>
      <span style={{ fontSize: 10.5, fontWeight: active ? 700 : 500,
        color: active ? theme.accent : theme.inkSoft }}>{it.label}</span>
    </div>
  );
}

// ─────────────────────────────────────────────────────────────
// Striped placeholder (used for "photo here" surfaces)
// ─────────────────────────────────────────────────────────────
function Placeholder({ theme, label, height = 120, radius = 16, accent }) {
  const stripeA = accent ? theme.accentSoft : theme.surfaceAlt;
  const stripeB = accent ? theme.accent : theme.hairlineSoft;
  return (
    <div style={{
      height, borderRadius: radius, overflow: 'hidden', position: 'relative',
      background: `repeating-linear-gradient(135deg, ${stripeA} 0 16px, ${stripeB}33 16px 17px)`,
      display: 'flex', alignItems: 'center', justifyContent: 'center',
      color: accent ? theme.accent : theme.inkMuted,
      fontFamily: '"JetBrains Mono", monospace', fontSize: 10, letterSpacing: 0.4,
      textTransform: 'uppercase',
    }}>
      {label}
    </div>
  );
}

// ─────────────────────────────────────────────────────────────
// Avatar — initials in a circle
// ─────────────────────────────────────────────────────────────
function Avatar({ theme, name = '?', size = 36, hue }) {
  const initials = name.split(' ').map(s => s[0]).join('').slice(0, 2).toUpperCase();
  // deterministic hue from name
  const h = hue ?? Array.from(name).reduce((a, c) => a + c.charCodeAt(0), 0) % 360;
  return (
    <div style={{
      width: size, height: size, borderRadius: size/2,
      display: 'flex', alignItems: 'center', justifyContent: 'center',
      background: `oklch(${theme.mode === 'dark' ? 0.45 : 0.85} 0.05 ${h})`,
      color: `oklch(${theme.mode === 'dark' ? 0.95 : 0.30} 0.10 ${h})`,
      fontWeight: 700, fontSize: size * 0.36, letterSpacing: -0.3,
      flexShrink: 0,
    }}>{initials}</div>
  );
}

// ─────────────────────────────────────────────────────────────
// SectionHeader for lists
// ─────────────────────────────────────────────────────────────
function SectionHeader({ theme, title, action }) {
  return (
    <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', padding: '8px 4px 6px' }}>
      <div style={{ fontSize: 11, fontWeight: 700, textTransform: 'uppercase', letterSpacing: 0.6, color: theme.inkMuted }}>{title}</div>
      {action && <div style={{ fontSize: 12, fontWeight: 600, color: theme.accent }}>{action}</div>}
    </div>
  );
}

// ─────────────────────────────────────────────────────────────
// Stat card (small label + big value)
// ─────────────────────────────────────────────────────────────
function Stat({ theme, label, value, hint, tone = 'neutral' }) {
  const tones = {
    neutral: { dot: theme.accent, ring: theme.accentSoft },
    success: { dot: theme.success, ring: tint(theme.success, theme.mode) },
    warning: { dot: theme.warning, ring: tint(theme.warning, theme.mode) },
    danger:  { dot: theme.danger,  ring: tint(theme.danger,  theme.mode) },
    info:    { dot: theme.info,    ring: tint(theme.info,    theme.mode) },
  };
  const t = tones[tone] || tones.neutral;
  return (
    <Card theme={theme} padding={12} style={{ flex: 1, minWidth: 0 }}>
      <div style={{ display: 'flex', alignItems: 'center', gap: 6, marginBottom: 4 }}>
        <span style={{ width: 6, height: 6, borderRadius: 3, background: t.dot, display: 'inline-block' }}/>
        <span style={{ fontSize: 10.5, fontWeight: 600, textTransform: 'uppercase', letterSpacing: 0.6, color: theme.inkMuted }}>{label}</span>
      </div>
      <div style={{ fontSize: 22, fontWeight: 800, color: theme.ink, letterSpacing: -0.6, lineHeight: 1 }}>{value}</div>
      {hint && <div style={{ marginTop: 4, fontSize: 11, color: theme.inkSoft }}>{hint}</div>}
    </Card>
  );
}

// ─────────────────────────────────────────────────────────────
// Progress bar
// ─────────────────────────────────────────────────────────────
function Progress({ theme, value = 0, color, height = 6 }) {
  return (
    <div style={{
      height, borderRadius: height/2, background: theme.hairlineSoft, overflow: 'hidden', position: 'relative',
    }}>
      <div style={{
        position: 'absolute', left: 0, top: 0, bottom: 0,
        width: `${Math.min(100, Math.max(0, value))}%`,
        background: color || theme.accent, borderRadius: height/2,
      }}/>
    </div>
  );
}

Object.assign(window, {
  PHONE_W, PHONE_H, Phone, TopBar, IconBtn, Card, Chip, Button, BottomNav, HOOMI_TABS,
  Placeholder, Avatar, SectionHeader, Stat, Progress, tint,
});
