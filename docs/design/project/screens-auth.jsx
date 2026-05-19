// Screens — Auth & Onboarding & Dashboard (high-fidelity per user request)

// ─────────────────────────────────────────────────────────────
// Splash
// ─────────────────────────────────────────────────────────────
function ScreenSplash({ theme }) {
  return (
    <Phone theme={theme}>
      <div style={{
        flex: 1, display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center',
        gap: 24, padding: 32, background: theme.accent,
      }}>
        <HoomiMark size={88} bg="rgba(255,255,255,.15)" fg={theme.accentInk}/>
        <div style={{ textAlign: 'center', color: theme.accentInk }}>
          <div style={{ fontSize: 44, fontWeight: 800, letterSpacing: -1.6, lineHeight: 1 }}>hoomi</div>
          <div style={{ fontSize: 13, opacity: 0.85, marginTop: 6, letterSpacing: 0.2 }}>your home, organised.</div>
        </div>
        <div style={{
          position: 'absolute', bottom: 60, left: 0, right: 0, display: 'flex', justifyContent: 'center', gap: 8,
        }}>
          <Spinner color={theme.accentInk}/>
        </div>
      </div>
    </Phone>
  );
}

function HoomiMark({ size = 56, bg, fg, theme, plain }) {
  // Uses the brand mark (house-in-house). `plain` = no background tile.
  const inner = (
    <img src="assets/hoomi-logo.png" alt="" width={size * (plain ? 1 : 0.78)} height={size * (plain ? 1 : 0.78)}
      style={{ filter: fg ? `drop-shadow(0 0 0 ${fg})` : undefined,
        // re-tint the pink mark to currentColor via mask
      }}/>
  );
  if (plain) return <div style={{ display: 'inline-flex', color: fg }}>{inner}</div>;
  return (
    <div style={{
      width: size, height: size, borderRadius: size * 0.28,
      background: bg || (theme && theme.accentSoft),
      display: 'flex', alignItems: 'center', justifyContent: 'center',
      color: fg || (theme && theme.accent),
      flexShrink: 0, overflow: 'hidden',
    }}>
      <div style={{
        width: size * 0.72, height: size * 0.72,
        background: fg || (theme && theme.accent),
        WebkitMask: `url(assets/hoomi-logo.png) center/contain no-repeat`,
        mask: `url(assets/hoomi-logo.png) center/contain no-repeat`,
      }}/>
    </div>
  );
}

function Spinner({ color = '#fff' }) {
  return (
    <div style={{
      width: 22, height: 22, borderRadius: '50%',
      border: `2.5px solid ${color}33`,
      borderTopColor: color,
      animation: 'hoomi-spin 0.9s linear infinite',
    }}/>
  );
}

// ─────────────────────────────────────────────────────────────
// Sign-in
// ─────────────────────────────────────────────────────────────
function ScreenSignIn({ theme }) {
  return (
    <Phone theme={theme}>
      <div style={{ flex: 1, padding: '28px 22px 16px', display: 'flex', flexDirection: 'column' }}>
        <HoomiMark size={48} theme={theme}/>
        <div style={{ marginTop: 28, fontSize: 28, fontWeight: 800, letterSpacing: -0.8, color: theme.ink }}>
          Welcome back
        </div>
        <div style={{ marginTop: 6, fontSize: 14, color: theme.inkSoft, lineHeight: 1.5 }}>
          Sign in to your Hoomi server. Your data stays on your hardware.
        </div>

        <div style={{ marginTop: 26, display: 'flex', flexDirection: 'column', gap: 10 }}>
          <FieldGroup theme={theme} label="Server" value="hoomi.smithhome.io" trailing={<Chip theme={theme} label="Connected" tone="success" size="sm"/>}/>
          <FieldGroup theme={theme} label="Email" value="hannah@smithhome.io" />
          <FieldGroup theme={theme} label="Password" value="••••••••••" trailing={<Icon.eye size={18} stroke={theme.inkMuted}/>} />
        </div>

        <div style={{ marginTop: 8, display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
          <label style={{ display: 'flex', alignItems: 'center', gap: 8, fontSize: 12.5, color: theme.inkSoft }}>
            <span style={{ width: 16, height: 16, borderRadius: 5, background: theme.accent, display: 'flex', alignItems: 'center', justifyContent: 'center', color: theme.accentInk }}>
              <Icon.check size={12} sw={3}/>
            </span>
            Keep me signed in
          </label>
          <span style={{ fontSize: 12.5, color: theme.accent, fontWeight: 600 }}>Forgot?</span>
        </div>

        <div style={{ marginTop: 18 }}>
          <Button theme={theme} kind="primary" full size="lg" label="Sign in" iconRight={<Icon.arrow size={18}/>}/>
        </div>

        <div style={{ marginTop: 14, display: 'flex', alignItems: 'center', gap: 10 }}>
          <div style={{ flex: 1, height: 1, background: theme.hairline }}/>
          <span style={{ fontSize: 11, fontWeight: 600, color: theme.inkMuted, textTransform: 'uppercase', letterSpacing: 0.6 }}>or continue with</span>
          <div style={{ flex: 1, height: 1, background: theme.hairline }}/>
        </div>

        <div style={{ marginTop: 14, display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 10 }}>
          <Button theme={theme} kind="outlined" label="Google" icon={<Icon.google size={18}/>}/>
          <Button theme={theme} kind="outlined" label="GitHub" icon={<Icon.github size={18}/>}/>
        </div>

        <div style={{ flex: 1 }}/>
        <div style={{ textAlign: 'center', fontSize: 12.5, color: theme.inkSoft, paddingBottom: 16 }}>
          New here? <span style={{ color: theme.accent, fontWeight: 700 }}>Create an account</span>
        </div>
      </div>
    </Phone>
  );
}

function FieldGroup({ theme, label, value, trailing }) {
  return (
    <div style={{
      borderRadius: 16, padding: '10px 14px',
      background: theme.surfaceAlt,
      border: `1px solid ${theme.hairlineSoft}`,
      display: 'flex', flexDirection: 'column', gap: 2,
    }}>
      <div style={{ fontSize: 10.5, fontWeight: 700, textTransform: 'uppercase', letterSpacing: 0.6, color: theme.inkMuted }}>{label}</div>
      <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
        <div style={{ flex: 1, fontSize: 15, color: theme.ink, fontWeight: 500 }}>{value}</div>
        {trailing}
      </div>
    </div>
  );
}

// ─────────────────────────────────────────────────────────────
// Onboarding (3 steps shown side by side as a single screen w/ progress)
// ─────────────────────────────────────────────────────────────
function ScreenOnboarding({ theme, step = 1 }) {
  const steps = [
    { title: "Bring your home indoors", body: "Catalog every item, scan a barcode, snap a photo. Your couch will thank you.",
      art: <OnboardArtA theme={theme}/> },
    { title: "Pick what you'll track", body: "Hoomi is modular. Toggle Pantry, Recipes, 3D Printing — turn off what you don't need.",
      art: <OnboardArtB theme={theme}/> },
    { title: "Stays on your hardware", body: "Self-host on a Pi, NAS, or homelab. Nothing leaves the house unless you say so.",
      art: <OnboardArtC theme={theme}/> },
  ];
  const cur = steps[step - 1];
  return (
    <Phone theme={theme}>
      <div style={{ padding: '12px 18px 0', display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
        <HoomiMark size={32} theme={theme}/>
        <span style={{ fontSize: 12.5, fontWeight: 600, color: theme.inkSoft }}>Skip</span>
      </div>
      <div style={{ flex: 1, display: 'flex', flexDirection: 'column', padding: '6px 24px 18px' }}>
        <div style={{ flex: 1, display: 'flex', alignItems: 'center', justifyContent: 'center', minHeight: 280 }}>
          {cur.art}
        </div>
        <div style={{ marginTop: 8 }}>
          <div style={{ fontSize: 26, fontWeight: 800, letterSpacing: -0.7, color: theme.ink, lineHeight: 1.15 }}>{cur.title}</div>
          <div style={{ marginTop: 8, fontSize: 14, color: theme.inkSoft, lineHeight: 1.55 }}>{cur.body}</div>
        </div>

        <div style={{ marginTop: 18, display: 'flex', alignItems: 'center', gap: 10 }}>
          {[1,2,3].map(i => (
            <div key={i} style={{
              flex: i === step ? 3 : 1, height: 6, borderRadius: 3,
              background: i === step ? theme.accent : theme.hairline,
              transition: 'flex .25s',
            }}/>
          ))}
        </div>
        <div style={{ marginTop: 14, display: 'flex', gap: 10 }}>
          {step > 1 && <Button theme={theme} kind="outlined" label="Back"/>}
          <Button theme={theme} kind="primary" label={step === 3 ? "Set up home" : "Continue"} iconRight={<Icon.arrow size={18}/>} full/>
        </div>
      </div>
    </Phone>
  );
}

function OnboardArtA({ theme }) {
  // Stack of cards representing items
  return (
    <div style={{ position: 'relative', width: 240, height: 240 }}>
      <div style={{
        position: 'absolute', inset: 0, borderRadius: 28, background: theme.accentSoft,
      }}/>
      {[
        { top: 30, left: 20, rot: -6, w: 130, h: 78, label: "BOX · 16 ITEMS", icon: Icon.box },
        { top: 100, left: 90, rot: 5, w: 130, h: 78, label: "PANTRY · KITCHEN", icon: Icon.apple },
        { top: 56, left: 100, rot: -2, w: 130, h: 78, label: "LIVING · 22", icon: Icon.home },
      ].map((c, i) => (
        <div key={i} style={{
          position: 'absolute', top: c.top, left: c.left, width: c.w, height: c.h,
          transform: `rotate(${c.rot}deg)`,
          ...cardStyleFor(theme),
          borderRadius: 16, padding: 12, display: 'flex', flexDirection: 'column', justifyContent: 'space-between',
          boxShadow: theme.shadow,
        }}>
          <div style={{ width: 28, height: 28, borderRadius: 8, background: theme.accentSoft, color: theme.accent, display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
            {React.createElement(c.icon, { size: 16 })}
          </div>
          <div style={{ fontSize: 9, fontFamily: '"JetBrains Mono", monospace', color: theme.inkMuted, letterSpacing: 0.4 }}>{c.label}</div>
        </div>
      ))}
    </div>
  );
}

function OnboardArtB({ theme }) {
  const mods = [
    { name: "Inventory", on: true,  icon: Icon.box },
    { name: "Pantry",    on: true,  icon: Icon.apple },
    { name: "Recipes",   on: true,  icon: Icon.book },
    { name: "Printing",  on: false, icon: Icon.printer },
    { name: "Subs",      on: true,  icon: Icon.card },
    { name: "Chores",    on: false, icon: Icon.broom },
  ];
  return (
    <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 10, width: 260 }}>
      {mods.map((m) => (
        <div key={m.name} style={{
          ...cardStyleFor(theme), borderRadius: 16, padding: 12,
          display: 'flex', alignItems: 'center', gap: 10,
          border: m.on ? `1.5px solid ${theme.accent}` : `1px solid ${theme.hairline}`,
        }}>
          <div style={{
            width: 32, height: 32, borderRadius: 9,
            background: m.on ? theme.accentSoft : theme.surfaceAlt,
            color: m.on ? theme.accent : theme.inkMuted,
            display: 'flex', alignItems: 'center', justifyContent: 'center',
          }}>
            {React.createElement(m.icon, { size: 18 })}
          </div>
          <div style={{ flex: 1, fontSize: 13, fontWeight: 600, color: theme.ink }}>{m.name}</div>
          <Switch theme={theme} on={m.on}/>
        </div>
      ))}
    </div>
  );
}

function OnboardArtC({ theme }) {
  return (
    <div style={{ position: 'relative', width: 240, height: 240, display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
      <div style={{
        width: 200, height: 200, borderRadius: '50%', background: theme.accentSoft,
        display: 'flex', alignItems: 'center', justifyContent: 'center',
      }}>
        <div style={{ width: 110, height: 70, borderRadius: 12, background: theme.surface, boxShadow: theme.shadow,
          display: 'flex', alignItems: 'center', justifyContent: 'center', flexDirection: 'column', gap: 4,
        }}>
          <div style={{ width: 60, height: 4, borderRadius: 2, background: theme.accent }}/>
          <div style={{ width: 36, height: 4, borderRadius: 2, background: theme.hairline }}/>
          <div style={{ width: 48, height: 4, borderRadius: 2, background: theme.hairline }}/>
          <div style={{ position: 'absolute', marginTop: 80, color: theme.accent }}><Icon.shield size={20}/></div>
        </div>
      </div>
      {/* Orbiting badges */}
      {[
        { label: "Self-host", x: 0, y: 14 },
        { label: "End-to-end", x: 200, y: 30 },
        { label: "Your server", x: 16, y: 200 },
        { label: "No cloud lock-in", x: 130, y: 200 },
      ].map((b, i) => (
        <div key={i} style={{
          position: 'absolute', left: b.x, top: b.y,
          padding: '5px 10px', borderRadius: 99, background: theme.surface, boxShadow: theme.shadow,
          fontSize: 10.5, fontWeight: 700, color: theme.ink, letterSpacing: -0.1, border: `1px solid ${theme.hairlineSoft}`,
        }}>{b.label}</div>
      ))}
    </div>
  );
}

function Switch({ theme, on }) {
  return (
    <div style={{
      width: 32, height: 18, borderRadius: 99, padding: 2,
      background: on ? theme.accent : theme.hairline,
      display: 'flex', alignItems: 'center',
      justifyContent: on ? 'flex-end' : 'flex-start',
    }}>
      <div style={{ width: 14, height: 14, borderRadius: 7, background: '#fff', boxShadow: '0 1px 2px rgba(0,0,0,.2)' }}/>
    </div>
  );
}

// ─────────────────────────────────────────────────────────────
// Dashboard — the hero screen. Shows pulse + modules + alerts.
// ─────────────────────────────────────────────────────────────
function ScreenDashboard({ theme, data, navVariant, navActive = 'home' }) {
  const d = data;
  return (
    <Phone theme={theme}>
      {/* Header */}
      <div style={{ padding: '14px 14px 8px', display: 'flex', alignItems: 'center', gap: 8 }}>
        <IconBtn theme={theme}><Icon.menu size={20}/></IconBtn>
        <Avatar theme={theme} name={d.user.name} size={34}/>
        <div style={{ flex: 1, minWidth: 0 }}>
          <div style={{ fontSize: 10.5, color: theme.inkMuted, fontWeight: 600, textTransform: 'uppercase', letterSpacing: 0.4 }}>Welcome back</div>
          <div style={{ fontSize: 14.5, fontWeight: 800, color: theme.ink, letterSpacing: -0.2 }}>{d.user.name.split(' ')[0]} · {d.home.name}</div>
        </div>
        <IconBtn theme={theme}><Icon.bell size={20}/></IconBtn>
        <IconBtn theme={theme}><Icon.search size={20}/></IconBtn>
      </div>

      <div style={{ flex: 1, overflow: 'hidden', padding: '4px 14px 14px', display: 'flex', flexDirection: 'column', gap: 12 }}>
        {/* Hero pulse card */}
        <div style={{
          borderRadius: 22, padding: 16, position: 'relative', overflow: 'hidden',
          background: theme.accent, color: theme.accentInk,
        }}>
          <div style={{ position: 'absolute', right: -30, top: -30, width: 140, height: 140, borderRadius: '50%', background: 'rgba(255,255,255,.10)' }}/>
          <div style={{ position: 'absolute', right: 30, bottom: -50, width: 100, height: 100, borderRadius: '50%', background: 'rgba(255,255,255,.06)' }}/>
          <div style={{ position: 'relative' }}>
            <div style={{ fontSize: 11, fontWeight: 700, textTransform: 'uppercase', letterSpacing: 0.6, opacity: 0.8 }}>Home pulse</div>
            <div style={{ marginTop: 4, display: 'flex', alignItems: 'baseline', gap: 8 }}>
              <span style={{ fontSize: 30, fontWeight: 800, letterSpacing: -1 }}>{d.home.currency}{d.pulse.itemsValue.toLocaleString()}</span>
              <span style={{ fontSize: 12, opacity: 0.85 }}>insured value</span>
            </div>
            <div style={{ marginTop: 10, display: 'flex', gap: 8, flexWrap: 'wrap' }}>
              <PulseChip label={`${d.pulse.itemsTotal} items`} icon={<Icon.box size={12}/>}/>
              <PulseChip label={`${d.pulse.expiringFood} expiring`} icon={<Icon.flame size={12}/>}/>
              <PulseChip label={`${d.pulse.upcomingMaint} maint.`} icon={<Icon.wrench size={12}/>}/>
            </div>
          </div>
        </div>

        {/* Quick actions row */}
        <div style={{ display: 'flex', gap: 8 }}>
          {[
            { label: "Scan",   icon: Icon.scan },
            { label: "Add",    icon: Icon.plus },
            { label: "Lend",   icon: Icon.share },
            { label: "Report", icon: Icon.receipt },
          ].map(a => (
            <Card key={a.label} theme={theme} padding={10} style={{ flex: 1, display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 6 }}>
              <div style={{ width: 34, height: 34, borderRadius: 10, background: theme.accentSoft, color: theme.accent, display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
                <a.icon size={18}/>
              </div>
              <div style={{ fontSize: 11, fontWeight: 600, color: theme.ink }}>{a.label}</div>
            </Card>
          ))}
        </div>

        {/* Modules grid */}
        <SectionHeader theme={theme} title="Modules" action="Manage"/>
        <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 10 }}>
          <ModuleTile theme={theme} icon={Icon.box}    name="Inventory"    meta={`${d.pulse.itemsTotal} items`}/>
          <ModuleTile theme={theme} icon={Icon.apple}  name="Pantry"       meta={`${d.pulse.expiringFood} expiring`} tone="warning"/>
          <ModuleTile theme={theme} icon={Icon.cart}   name="Shopping"     meta={`${d.shopping.length} active`}/>
          <ModuleTile theme={theme} icon={Icon.book}   name="Recipes"      meta={`${d.recipes.length} saved`}/>
          <ModuleTile theme={theme} icon={Icon.spool}  name="3D Printing"  meta={`${d.filaments.length} spools`}/>
          <ModuleTile theme={theme} icon={Icon.card}   name="Subs"         meta={`${d.subscriptions.length} active`}/>
        </div>

        {/* Today */}
        <SectionHeader theme={theme} title="Today" action="See all"/>
        <Card theme={theme} padding={0}>
          {d.notifications.slice(0, 3).map((n, i, arr) => (
            <div key={i} style={{
              display: 'flex', alignItems: 'center', gap: 12, padding: '12px 14px',
              borderBottom: i < arr.length - 1 ? `1px solid ${theme.hairlineSoft}` : 'none',
            }}>
              <NotifDot theme={theme} kind={n.kind}/>
              <div style={{ flex: 1, minWidth: 0 }}>
                <div style={{ fontSize: 13, fontWeight: 600, color: theme.ink, letterSpacing: -0.1 }}>{n.title}</div>
                <div style={{ fontSize: 11, color: theme.inkMuted }}>{n.meta}</div>
              </div>
              <Icon.chev size={16} stroke={theme.inkMuted}/>
            </div>
          ))}
        </Card>
      </div>

      <BottomNav theme={theme} active={navActive} variant={navVariant}/>
    </Phone>
  );
}

function PulseChip({ label, icon }) {
  return (
    <span style={{
      display: 'inline-flex', alignItems: 'center', gap: 5,
      padding: '4px 9px', borderRadius: 99, background: 'rgba(255,255,255,.18)',
      fontSize: 11, fontWeight: 600,
    }}>{icon}{label}</span>
  );
}

function ModuleTile({ theme, icon, name, meta, tone }) {
  const Ic = icon;
  return (
    <Card theme={theme} padding={12}>
      <div style={{ display: 'flex', alignItems: 'center', gap: 10 }}>
        <div style={{
          width: 36, height: 36, borderRadius: 11,
          background: tone === 'warning' ? tint(theme.warning, theme.mode) : theme.accentSoft,
          color:      tone === 'warning' ? theme.warning : theme.accent,
          display: 'flex', alignItems: 'center', justifyContent: 'center',
        }}><Ic size={20}/></div>
        <div style={{ flex: 1, minWidth: 0 }}>
          <div style={{ fontSize: 13, fontWeight: 700, color: theme.ink, letterSpacing: -0.1 }}>{name}</div>
          <div style={{ fontSize: 11, color: theme.inkSoft }}>{meta}</div>
        </div>
      </div>
    </Card>
  );
}

function NotifDot({ theme, kind }) {
  const map = {
    danger:  { c: theme.danger,  Ic: Icon.warn },
    warning: { c: theme.warning, Ic: Icon.flame },
    info:    { c: theme.info,    Ic: Icon.info },
    success: { c: theme.success, Ic: Icon.check },
  };
  const t = map[kind] || map.info;
  return (
    <div style={{
      width: 32, height: 32, borderRadius: 10,
      background: tint(t.c, theme.mode), color: t.c,
      display: 'flex', alignItems: 'center', justifyContent: 'center',
      flexShrink: 0,
    }}><t.Ic size={16}/></div>
  );
}

Object.assign(window, {
  ScreenSplash, ScreenSignIn, ScreenOnboarding, ScreenDashboard,
  HoomiMark, Switch, NotifDot, ModuleTile,
});
