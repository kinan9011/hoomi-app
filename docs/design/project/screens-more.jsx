// Screens — 3D Printing, Subscriptions, Chores, Equipment, Notifications,
// Search, Profile, Settings, AI/MCP permissions.

function ScreenPrinting({ theme, data, navVariant }) {
  return (
    <Phone theme={theme}>
      <TopBar theme={theme} leading={<IconBtn theme={theme}><Icon.menu size={20}/></IconBtn>} title="3D Printing" subtitle="Spools & spend" large
        trailing={<><IconBtn theme={theme}><Icon.history size={20}/></IconBtn><IconBtn theme={theme}><Icon.plus size={22}/></IconBtn></>}/>
      <div style={{ padding: '4px 18px 0', display: 'flex', gap: 8 }}>
        <Stat theme={theme} label="Spools" value={data.filaments.length}/>
        <Stat theme={theme} label="Material" value={data.filaments.reduce((s,f)=>s+parseFloat(f.weight),0).toFixed(1)+'kg'} hint="on hand"/>
        <Stat theme={theme} label="Spend" value={`${data.home.currency}320`} hint="last 90d"/>
      </div>
      <div style={{ padding: '12px 14px 0' }}>
        <Card theme={theme} padding={14}>
          <div style={{ display: 'flex', alignItems: 'center', gap: 8, marginBottom: 8 }}>
            <div style={{ fontSize: 11, fontWeight: 700, textTransform: 'uppercase', letterSpacing: 0.6, color: theme.inkMuted }}>Material consumption</div>
            <div style={{ flex: 1 }}/>
            <Chip theme={theme} label="6 mo" size="sm" active/>
          </div>
          <MiniBars theme={theme} data={[0.4, 0.55, 0.3, 0.7, 0.45, 0.85]} labels={['Dec','Jan','Feb','Mar','Apr','May']}/>
        </Card>
      </div>
      <div style={{ flex: 1, overflow: 'auto', padding: '12px 14px 14px', display: 'flex', flexDirection: 'column', gap: 8 }}>
        <SectionHeader theme={theme} title="Spools" action="Filter"/>
        {data.filaments.map((f, i) => (
          <Card key={i} theme={theme} padding={12}>
            <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
              <SpoolGlyph theme={theme} pct={f.pct}/>
              <div style={{ flex: 1 }}>
                <div style={{ fontSize: 13.5, fontWeight: 700, color: theme.ink }}>{f.brand} · {f.color}</div>
                <div style={{ fontSize: 11, color: theme.inkSoft }}>{f.mat} · {f.weight} remaining</div>
                <div style={{ marginTop: 6 }}>
                  <Progress theme={theme} value={f.pct} color={f.pct < 20 ? theme.danger : f.pct < 50 ? theme.warning : theme.success} height={5}/>
                </div>
              </div>
              <div style={{ fontSize: 14, fontWeight: 800, color: theme.ink, fontFamily: '"JetBrains Mono", monospace' }}>{f.pct}%</div>
            </div>
          </Card>
        ))}
      </div>
      <BottomNav theme={theme} active="" variant={navVariant}/>
    </Phone>
  );
}

function SpoolGlyph({ theme, pct }) {
  return (
    <div style={{ width: 44, height: 44, borderRadius: '50%', position: 'relative', display: 'flex', alignItems: 'center', justifyContent: 'center', border: `4px solid ${theme.accentSoft}` }}>
      <div style={{ width: 18, height: 18, borderRadius: '50%', background: theme.surfaceAlt, border: `1px solid ${theme.hairline}` }}/>
      <div style={{ position: 'absolute', inset: -4, borderRadius: '50%', border: `4px solid transparent`, borderTopColor: theme.accent, transform: `rotate(${pct * 3.6}deg)`, transition: 'transform .3s' }}/>
    </div>
  );
}

function MiniBars({ theme, data, labels, color }) {
  const max = Math.max(...data);
  const accent = color || theme.accent;
  return (
    <div style={{ display: 'flex', alignItems: 'flex-end', gap: 6, height: 80 }}>
      {data.map((v, i) => (
        <div key={i} style={{ flex: 1, display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 4 }}>
          <div style={{ width: '100%', height: `${(v/max)*70}px`, borderRadius: 5,
            background: i === data.length - 1 ? accent : (color ? tint(color, theme.mode) : theme.accentSoft) }}/>
          <div style={{ fontSize: 9, color: theme.inkMuted }}>{labels[i]}</div>
        </div>
      ))}
    </div>
  );
}

function ScreenSubscriptions({ theme, data, navVariant }) {
  const monthly = data.subscriptions.filter(s => s.freq === 'monthly').reduce((a,s)=>a+s.amt,0);
  const yearly  = data.subscriptions.reduce((a,s)=>a+(s.freq==='yearly'?s.amt:s.amt*12),0);
  return (
    <Phone theme={theme}>
      <TopBar theme={theme} leading={<IconBtn theme={theme}><Icon.menu size={20}/></IconBtn>} title="Subscriptions" subtitle="Recurring spend" large
        trailing={<><IconBtn theme={theme}><Icon.history size={20}/></IconBtn><IconBtn theme={theme}><Icon.plus size={22}/></IconBtn></>}/>
      <div style={{ padding: '4px 18px 0', display: 'flex', gap: 8 }}>
        <Stat theme={theme} label="Monthly" value={`${data.home.currency}${monthly.toFixed(2)}`} hint={`${data.subscriptions.length} active`}/>
        <Stat theme={theme} label="Yearly" value={`${data.home.currency}${Math.round(yearly)}`} hint="projected" tone="info"/>
      </div>
      <div style={{ padding: '12px 18px 0' }}>
        <SectionHeader theme={theme} title="Spend by category"/>
        <Card theme={theme} padding={14}>
          {[
            { c: 'Hosting',   pct: 60, amt: 30 },
            { c: 'Streaming', pct: 40, amt: 19.99 },
            { c: 'Storage',   pct: 20, amt: 9.99 },
          ].map(b => (
            <div key={b.c} style={{ marginBottom: 10 }}>
              <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: 11, marginBottom: 4 }}>
                <span style={{ color: theme.inkSoft, fontWeight: 600 }}>{b.c}</span>
                <span style={{ color: theme.ink, fontFamily: '"JetBrains Mono", monospace' }}>{data.home.currency}{b.amt}/mo</span>
              </div>
              <Progress theme={theme} value={b.pct} height={6}/>
            </div>
          ))}
        </Card>
      </div>
      <div style={{ flex: 1, overflow: 'auto', padding: '12px 14px 14px', display: 'flex', flexDirection: 'column', gap: 8 }}>
        <SectionHeader theme={theme} title="Upcoming renewals"/>
        {data.subscriptions.map((s, i) => (
          <Card key={i} theme={theme} padding={12}>
            <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
              <div style={{ width: 40, height: 40, borderRadius: 11, background: theme.accentSoft, color: theme.accent, display: 'flex', alignItems: 'center', justifyContent: 'center' }}><Icon.card size={18}/></div>
              <div style={{ flex: 1 }}>
                <div style={{ fontSize: 13.5, fontWeight: 700, color: theme.ink }}>{s.name}</div>
                <div style={{ fontSize: 11, color: theme.inkSoft }}>{s.cat} · in {s.in} days</div>
              </div>
              <div style={{ textAlign: 'right' }}>
                <div style={{ fontSize: 14, fontWeight: 800, color: theme.ink, fontFamily: '"JetBrains Mono", monospace' }}>{data.home.currency}{s.amt}</div>
                <div style={{ fontSize: 10, color: theme.inkMuted }}>/{s.freq}</div>
              </div>
            </div>
          </Card>
        ))}
      </div>
      <BottomNav theme={theme} active="" variant={navVariant}/>
    </Phone>
  );
}

function ScreenChores({ theme, data, navVariant }) {
  return (
    <Phone theme={theme}>
      <TopBar theme={theme} leading={<IconBtn theme={theme}><Icon.menu size={20}/></IconBtn>} title="Chores" subtitle="3 due today · 2 done" large
        trailing={<><IconBtn theme={theme}><Icon.calendar size={20}/></IconBtn><IconBtn theme={theme}><Icon.plus size={22}/></IconBtn></>}/>
      <div style={{ padding: '4px 18px 0' }}>
        <Card theme={theme} padding={14}>
          <div style={{ fontSize: 11, fontWeight: 700, textTransform: 'uppercase', letterSpacing: 0.6, color: theme.inkMuted, marginBottom: 8 }}>Household streak</div>
          <div style={{ display: 'flex', alignItems: 'flex-end', gap: 4 }}>
            {[3,4,2,5,4,3,5].map((v, i) => (
              <div key={i} style={{ flex: 1, display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 4 }}>
                <div style={{ width: '100%', height: v * 8, borderRadius: 4, background: i === 6 ? theme.accent : theme.accentSoft }}/>
                <div style={{ fontSize: 9, color: theme.inkMuted }}>{['M','T','W','T','F','S','S'][i]}</div>
              </div>
            ))}
          </div>
        </Card>
      </div>
      <div style={{ flex: 1, overflow: 'auto', padding: '12px 14px 14px', display: 'flex', flexDirection: 'column', gap: 8 }}>
        {data.chores.map((c, i) => (
          <Card key={i} theme={theme} padding={12}>
            <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
              <div style={{
                width: 24, height: 24, borderRadius: 12, border: `2px solid ${c.done ? theme.accent : theme.hairline}`,
                background: c.done ? theme.accent : 'transparent', color: theme.accentInk,
                display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0,
              }}>{c.done && <Icon.check size={14} sw={3}/>}</div>
              <div style={{ flex: 1 }}>
                <div style={{ fontSize: 13.5, fontWeight: 700, color: c.done ? theme.inkMuted : theme.ink, textDecoration: c.done ? 'line-through' : 'none' }}>{c.name}</div>
                <div style={{ fontSize: 11, color: theme.inkSoft, display: 'flex', alignItems: 'center', gap: 6, marginTop: 2 }}>
                  <Icon.repeat size={11}/>{c.repeat} · due {c.due}
                </div>
              </div>
              <Avatar theme={theme} name={c.who} size={28}/>
            </div>
          </Card>
        ))}
      </div>
      <BottomNav theme={theme} active="" variant={navVariant}/>
    </Phone>
  );
}

function ScreenNotifications({ theme, data }) {
  return (
    <Phone theme={theme}>
      <TopBar theme={theme} title="Notifications" subtitle={`${data.notifications.length} recent`} large onBack={() => {}}
        trailing={<IconBtn theme={theme}><Icon.settings size={20}/></IconBtn>}/>
      <div style={{ padding: '4px 18px 0', display: 'flex', gap: 6, overflow: 'auto' }}>
        {['All', 'Pantry', 'Subs', 'Maint.', 'Chores'].map((t, i) => <Chip key={t} theme={theme} label={t} active={i === 0} size="sm"/>)}
      </div>
      <div style={{ flex: 1, overflow: 'auto', padding: '12px 14px 14px', display: 'flex', flexDirection: 'column', gap: 8 }}>
        {data.notifications.map((n, i) => (
          <Card key={i} theme={theme} padding={12}>
            <div style={{ display: 'flex', gap: 12, alignItems: 'flex-start' }}>
              <NotifDot theme={theme} kind={n.kind}/>
              <div style={{ flex: 1 }}>
                <div style={{ fontSize: 13, fontWeight: 700, color: theme.ink, lineHeight: 1.35 }}>{n.title}</div>
                <div style={{ fontSize: 11, color: theme.inkMuted, marginTop: 2 }}>{n.meta}</div>
              </div>
            </div>
          </Card>
        ))}
      </div>
    </Phone>
  );
}

function ScreenSearch({ theme }) {
  return (
    <Phone theme={theme}>
      <div style={{ padding: '14px 18px 4px', display: 'flex', alignItems: 'center', gap: 10 }}>
        <IconBtn theme={theme}><Icon.back size={20}/></IconBtn>
        <div style={{
          flex: 1, display: 'flex', alignItems: 'center', gap: 8, padding: '8px 14px',
          background: theme.surfaceAlt, borderRadius: 99, border: `1px solid ${theme.hairlineSoft}`,
        }}>
          <Icon.search size={18} stroke={theme.inkSoft}/>
          <input readOnly value="vita" style={{ flex: 1, border: 'none', background: 'transparent', outline: 'none', fontSize: 14, color: theme.ink, fontFamily: 'inherit' }}/>
          <Icon.x size={16} stroke={theme.inkMuted}/>
        </div>
      </div>
      <div style={{ padding: '4px 18px 0', display: 'flex', gap: 6, overflow: 'auto' }}>
        {['All', 'Items', 'Pantry', 'Recipes', 'Locations'].map((t, i) => <Chip key={t} theme={theme} label={t} active={i === 0} size="sm"/>)}
      </div>
      <div style={{ flex: 1, overflow: 'auto', padding: '10px 18px 14px', display: 'flex', flexDirection: 'column', gap: 6 }}>
        <SectionHeader theme={theme} title="Items · 1"/>
        <Card theme={theme} padding={12}>
          <div style={{ display: 'flex', gap: 12, alignItems: 'center' }}>
            <Placeholder theme={theme} label="IMG" height={44} radius={11}/>
            <div style={{ flex: 1 }}>
              <div style={{ fontSize: 13.5, fontWeight: 700 }}><span style={{ background: theme.accentSoft, color: theme.accent, padding: '0 3px', borderRadius: 4 }}>Vita</span>mix 5200 Blender</div>
              <div style={{ fontSize: 11, color: theme.inkSoft }}>Kitchen · €449</div>
            </div>
            <Icon.chev size={16} stroke={theme.inkMuted}/>
          </div>
        </Card>
        <SectionHeader theme={theme} title="Recipes · 2"/>
        <Card theme={theme} padding={12}>
          <div style={{ display: 'flex', gap: 12, alignItems: 'center' }}>
            <div style={{ width: 44, height: 44, borderRadius: 11, background: theme.accentSoft, color: theme.accent, display: 'flex', alignItems: 'center', justifyContent: 'center' }}><Icon.book size={18}/></div>
            <div style={{ flex: 1 }}>
              <div style={{ fontSize: 13.5, fontWeight: 700 }}>Lemon Risotto</div>
              <div style={{ fontSize: 11, color: theme.inkSoft }}>Uses <span style={{ color: theme.accent, fontWeight: 600 }}>Vita</span>min C garnish · 30m</div>
            </div>
          </div>
        </Card>
        <SectionHeader theme={theme} title="Recent searches"/>
        <div style={{ display: 'flex', gap: 6, flexWrap: 'wrap' }}>
          {['drill', 'bosch', 'eggplant', 'PLA white', 'spaghetti'].map(t => <Chip key={t} theme={theme} label={t} size="sm" icon={<Icon.history size={11}/>}/>)}
        </div>
      </div>
    </Phone>
  );
}

function ScreenProfile({ theme, data, navVariant }) {
  return (
    <Phone theme={theme}>
      <TopBar theme={theme} leading={<IconBtn theme={theme}><Icon.menu size={20}/></IconBtn>} title="Profile" large
        trailing={<IconBtn theme={theme}><Icon.edit size={20}/></IconBtn>}/>
      <div style={{ padding: '4px 18px 14px', display: 'flex', flexDirection: 'column', gap: 12, flex: 1, overflow: 'auto' }}>
        <Card theme={theme}>
          <div style={{ display: 'flex', alignItems: 'center', gap: 14 }}>
            <Avatar theme={theme} name={data.user.name} size={64}/>
            <div style={{ flex: 1 }}>
              <div style={{ fontSize: 17, fontWeight: 800, color: theme.ink, letterSpacing: -0.3 }}>{data.user.name}</div>
              <div style={{ fontSize: 12, color: theme.inkSoft }}>{data.user.email}</div>
              <div style={{ marginTop: 6 }}>
                <Chip theme={theme} label={data.user.role} tone="accent" size="sm"/>
              </div>
            </div>
          </div>
        </Card>
        <div style={{ display: 'flex', gap: 8 }}>
          <Stat theme={theme} label="Items added" value="312" hint="all-time"/>
          <Stat theme={theme} label="Lent" value="4" hint="active"/>
          <Stat theme={theme} label="Streak" value="14d" hint="chores" tone="success"/>
        </div>
        <SectionHeader theme={theme} title="Homes"/>
        <Card theme={theme} padding={0}>
          {[
            { name: 'Smith Home', role: 'Owner',  members: 4, active: true },
            { name: 'Beach House', role: 'Member', members: 2, active: false },
          ].map((h, i, a) => (
            <div key={i} style={{ display: 'flex', alignItems: 'center', gap: 12, padding: '14px',
              borderBottom: i < a.length - 1 ? `1px solid ${theme.hairlineSoft}` : 'none',
            }}>
              <div style={{ width: 38, height: 38, borderRadius: 10, background: h.active ? theme.accent : theme.surfaceAlt, color: h.active ? theme.accentInk : theme.inkSoft, display: 'flex', alignItems: 'center', justifyContent: 'center' }}><Icon.home size={18}/></div>
              <div style={{ flex: 1 }}>
                <div style={{ fontSize: 13.5, fontWeight: 700 }}>{h.name}</div>
                <div style={{ fontSize: 11, color: theme.inkSoft }}>{h.role} · {h.members} members</div>
              </div>
              {h.active && <Chip theme={theme} label="Active" tone="success" size="sm"/>}
            </div>
          ))}
        </Card>
        <SectionHeader theme={theme} title="Account"/>
        <Card theme={theme} padding={0}>
          {[
            { l: 'Security & 2FA', ic: Icon.shield },
            { l: 'API keys',       ic: Icon.lock },
            { l: 'Language',       ic: Icon.globe, v: 'English' },
            { l: 'Sign out',       ic: Icon.arrow, danger: true },
          ].map((r, i, a) => (
            <div key={i} style={{ display: 'flex', alignItems: 'center', gap: 12, padding: '12px 14px',
              borderBottom: i < a.length - 1 ? `1px solid ${theme.hairlineSoft}` : 'none',
            }}>
              <div style={{ width: 32, height: 32, borderRadius: 10, background: r.danger ? tint(theme.danger, theme.mode) : theme.surfaceAlt, color: r.danger ? theme.danger : theme.inkSoft, display: 'flex', alignItems: 'center', justifyContent: 'center' }}><r.ic size={16}/></div>
              <div style={{ flex: 1, fontSize: 13.5, fontWeight: 600, color: r.danger ? theme.danger : theme.ink }}>{r.l}</div>
              {r.v && <span style={{ fontSize: 12, color: theme.inkSoft }}>{r.v}</span>}
              <Icon.chev size={16} stroke={theme.inkMuted}/>
            </div>
          ))}
        </Card>
      </div>
      <BottomNav theme={theme} active="profile" variant={navVariant}/>
    </Phone>
  );
}

function ScreenSettings({ theme }) {
  return (
    <Phone theme={theme}>
      <TopBar theme={theme} title="Settings" large onBack={() => {}}/>
      <div style={{ padding: '4px 18px 14px', display: 'flex', flexDirection: 'column', gap: 12, flex: 1, overflow: 'auto' }}>
        <SectionHeader theme={theme} title="Modules"/>
        <Card theme={theme} padding={0}>
          {[
            { l: 'Inventory',     ic: Icon.box,    on: true },
            { l: 'Pantry & Shopping', ic: Icon.apple, on: true },
            { l: 'Recipes',       ic: Icon.book,   on: true },
            { l: '3D Printing',   ic: Icon.spool,  on: true },
            { l: 'Subscriptions', ic: Icon.card,   on: true },
            { l: 'Chores',        ic: Icon.broom,  on: false },
            { l: 'Equipment',     ic: Icon.wrench, on: false },
          ].map((r, i, a) => (
            <div key={i} style={{ display: 'flex', alignItems: 'center', gap: 12, padding: '12px 14px',
              borderBottom: i < a.length - 1 ? `1px solid ${theme.hairlineSoft}` : 'none',
            }}>
              <div style={{ width: 32, height: 32, borderRadius: 10, background: theme.surfaceAlt, color: theme.inkSoft, display: 'flex', alignItems: 'center', justifyContent: 'center' }}><r.ic size={16}/></div>
              <div style={{ flex: 1, fontSize: 13.5, fontWeight: 600 }}>{r.l}</div>
              <Switch theme={theme} on={r.on}/>
            </div>
          ))}
        </Card>
        <SectionHeader theme={theme} title="Appearance"/>
        <Card theme={theme} padding={0}>
          <div style={{ padding: 14 }}>
            <div style={{ fontSize: 12, fontWeight: 600, color: theme.inkSoft, marginBottom: 8 }}>Theme</div>
            <div style={{ display: 'flex', gap: 8 }}>
              {['Light', 'Dark', 'System'].map((t, i) => (
                <div key={t} style={{ flex: 1, padding: '10px 6px', borderRadius: 12,
                  border: i === 0 ? `1.5px solid ${theme.accent}` : `1px solid ${theme.hairline}`,
                  background: i === 0 ? theme.accentSoft : 'transparent',
                  textAlign: 'center', fontSize: 12, fontWeight: 700,
                  color: i === 0 ? theme.accent : theme.ink,
                }}>{t}</div>
              ))}
            </div>
          </div>
        </Card>
        <SectionHeader theme={theme} title="Server"/>
        <Card theme={theme} padding={0}>
          {[
            { l: 'Self-hosted instance', v: 'hoomi.smithhome.io', ic: Icon.cloud },
            { l: 'Backups',              v: 'Nightly · 2 AM',     ic: Icon.download },
            { l: 'Roles & permissions',  v: '4 members',          ic: Icon.user },
            { l: 'Imports / exports',    v: '',                   ic: Icon.refresh },
          ].map((r, i, a) => (
            <div key={i} style={{ display: 'flex', alignItems: 'center', gap: 12, padding: '12px 14px',
              borderBottom: i < a.length - 1 ? `1px solid ${theme.hairlineSoft}` : 'none',
            }}>
              <div style={{ width: 32, height: 32, borderRadius: 10, background: theme.surfaceAlt, color: theme.inkSoft, display: 'flex', alignItems: 'center', justifyContent: 'center' }}><r.ic size={16}/></div>
              <div style={{ flex: 1 }}>
                <div style={{ fontSize: 13.5, fontWeight: 600 }}>{r.l}</div>
                {r.v && <div style={{ fontSize: 11, color: theme.inkMuted, fontFamily: '"JetBrains Mono", monospace' }}>{r.v}</div>}
              </div>
              <Icon.chev size={16} stroke={theme.inkMuted}/>
            </div>
          ))}
        </Card>
        <div style={{ textAlign: 'center', fontSize: 10.5, color: theme.inkMuted, padding: '8px', fontFamily: '"JetBrains Mono", monospace' }}>
          Hoomi · v2.4.1 · build 8821
        </div>
      </div>
    </Phone>
  );
}

function ScreenAI({ theme }) {
  const modules = [
    { l: 'Inventory',     ic: Icon.box,    perm: 'read-write' },
    { l: 'Pantry',        ic: Icon.apple,  perm: 'read' },
    { l: 'Recipes',       ic: Icon.book,   perm: 'read' },
    { l: 'Subscriptions', ic: Icon.card,   perm: 'off' },
    { l: 'Chores',        ic: Icon.broom,  perm: 'read-write' },
    { l: 'Settings',      ic: Icon.settings, perm: 'off' },
  ];
  const permTone = { 'read-write': 'accent', 'read': 'info', 'off': 'neutral' };
  return (
    <Phone theme={theme}>
      <TopBar theme={theme} title="AI access" subtitle="MCP server permissions" large onBack={() => {}}/>
      <div style={{ padding: '4px 18px 14px', display: 'flex', flexDirection: 'column', gap: 12, flex: 1, overflow: 'auto' }}>
        <Card theme={theme}>
          <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
            <div style={{ width: 44, height: 44, borderRadius: 12, background: theme.accentSoft, color: theme.accent, display: 'flex', alignItems: 'center', justifyContent: 'center' }}><Icon.sparkle size={20}/></div>
            <div style={{ flex: 1 }}>
              <div style={{ fontSize: 14, fontWeight: 800 }}>MCP server</div>
              <div style={{ fontSize: 11, color: theme.inkSoft, fontFamily: '"JetBrains Mono", monospace' }}>mcp.smithhome.io · online</div>
            </div>
            <Switch theme={theme} on={true}/>
          </div>
        </Card>
        <Card theme={theme} padding={14}>
          <div style={{ fontSize: 12.5, color: theme.inkSoft, lineHeight: 1.5 }}>
            Connected assistants can read or write data for the modules you allow below. Toggle any module to revoke instantly.
          </div>
        </Card>
        <SectionHeader theme={theme} title="Per-module access"/>
        <Card theme={theme} padding={0}>
          {modules.map((m, i, a) => (
            <div key={i} style={{ display: 'flex', alignItems: 'center', gap: 12, padding: '14px',
              borderBottom: i < a.length - 1 ? `1px solid ${theme.hairlineSoft}` : 'none',
            }}>
              <div style={{ width: 32, height: 32, borderRadius: 10, background: theme.surfaceAlt, color: theme.inkSoft, display: 'flex', alignItems: 'center', justifyContent: 'center' }}><m.ic size={16}/></div>
              <div style={{ flex: 1, fontSize: 13.5, fontWeight: 600 }}>{m.l}</div>
              <Chip theme={theme} label={m.perm} tone={permTone[m.perm]} size="sm"/>
              <Icon.chev size={16} stroke={theme.inkMuted}/>
            </div>
          ))}
        </Card>
        <SectionHeader theme={theme} title="Recent activity"/>
        <Card theme={theme} padding={0}>
          {[
            { who: 'Claude', what: 'queried pantry expirations', when: '2m ago' },
            { who: 'Claude', what: 'added 3 items to shopping list', when: '14m ago' },
            { who: 'Local agent', what: 'read warranty list', when: '1h ago' },
          ].map((a_, i, a) => (
            <div key={i} style={{ display: 'flex', alignItems: 'center', gap: 12, padding: '12px 14px',
              borderBottom: i < a.length - 1 ? `1px solid ${theme.hairlineSoft}` : 'none',
            }}>
              <div style={{ width: 28, height: 28, borderRadius: 9, background: theme.accentSoft, color: theme.accent, display: 'flex', alignItems: 'center', justifyContent: 'center' }}><Icon.brain size={14}/></div>
              <div style={{ flex: 1 }}>
                <div style={{ fontSize: 12.5, fontWeight: 700 }}><span style={{ color: theme.accent }}>{a_.who}</span> {a_.what}</div>
                <div style={{ fontSize: 10.5, color: theme.inkMuted }}>{a_.when}</div>
              </div>
            </div>
          ))}
        </Card>
      </div>
    </Phone>
  );
}

function ScreenEquipment({ theme, data, navVariant }) {
  return (
    <Phone theme={theme}>
      <TopBar theme={theme} leading={<IconBtn theme={theme}><Icon.menu size={20}/></IconBtn>} title="Equipment" subtitle="Assets & maintenance" large
        trailing={<IconBtn theme={theme}><Icon.plus size={22}/></IconBtn>}/>
      <div style={{ padding: '4px 18px 0', display: 'flex', gap: 8 }}>
        <Stat theme={theme} label="Assets" value="14" hint="tracked"/>
        <Stat theme={theme} label="Service" value="3" hint="due soon" tone="warning"/>
      </div>
      <div style={{ flex: 1, overflow: 'auto', padding: '12px 14px 14px', display: 'flex', flexDirection: 'column', gap: 8 }}>
        {[
          { name: 'HVAC Heat Pump',    next: 'Filter change in 6d',  meta: 'Basement · serviced 2x/yr', tone: 'warning' },
          { name: 'Bosch 18V Drill',   next: 'Battery cycle test',   meta: 'Garage · annual', tone: 'success' },
          { name: 'Vitamix Blender',   next: 'Blade inspection',     meta: 'Kitchen · every 250 hr', tone: 'success' },
          { name: 'Lawn Mower',        next: 'Oil change overdue',   meta: 'Shed · seasonal', tone: 'danger' },
        ].map((e, i) => (
          <Card key={i} theme={theme} padding={12}>
            <div style={{ display: 'flex', gap: 12, alignItems: 'center' }}>
              <div style={{ width: 44, height: 44, borderRadius: 11, background: theme.accentSoft, color: theme.accent, display: 'flex', alignItems: 'center', justifyContent: 'center' }}><Icon.wrench size={20}/></div>
              <div style={{ flex: 1 }}>
                <div style={{ fontSize: 13.5, fontWeight: 700 }}>{e.name}</div>
                <div style={{ fontSize: 11, color: theme.inkSoft }}>{e.meta}</div>
              </div>
              <Chip theme={theme} label={e.next} tone={e.tone} size="sm"/>
            </div>
          </Card>
        ))}
      </div>
      <BottomNav theme={theme} active="" variant={navVariant}/>
    </Phone>
  );
}

// ─────────────────────────────────────────────────────────────
// Drawer — module switcher. Slides over a dimmed dashboard.
// Top: brand + household. Below: pinned modules and "All modules"
// list. Footer: settings + sign out. The 5 static tabs DO NOT
// appear here — those live in the bottom nav permanently.
// ─────────────────────────────────────────────────────────────
function ScreenDrawer({ theme, data, navVariant }) {
  const pinned = [
    { icon: Icon.box,    label: 'Inventory', meta: `${data.pulse.itemsTotal} items`,    active: true },
    { icon: Icon.apple,  label: 'Pantry',    meta: `${data.pulse.expiringFood} expiring`, tone: 'warning' },
    { icon: Icon.cart,   label: 'Shopping',  meta: `${data.shoppingItems.length} on list` },
    { icon: Icon.book,   label: 'Recipes',   meta: `${data.recipes.length} saved` },
  ];
  const more = [
    { icon: Icon.spool,    label: '3D Printing', meta: `${data.filaments.length} spools` },
    { icon: Icon.card,     label: 'Subscriptions', meta: `${data.subscriptions.length} active` },
    { icon: Icon.broom,    label: 'Chores',      meta: '3 due today' },
    { icon: Icon.tools,    label: 'Equipment',   meta: '2 maint. due' },
    { icon: Icon.pin,      label: 'Locations',   meta: `${data.locations.length} rooms` },
    { icon: Icon.tag,      label: 'Lending',     meta: '4 out' },
    { icon: Icon.shield,   label: 'Insurance',   meta: 'Linked' },
    { icon: Icon.sparkle,  label: 'AI assistant',meta: 'MCP', tone: 'accent' },
  ];

  return (
    <Phone theme={theme}>
      {/* Behind: dim overlay representing the dashboard */}
      <div style={{
        position: 'absolute', inset: 0,
        background: theme.mode === 'dark' ? 'rgba(0,0,0,.55)' : 'rgba(20,15,12,.45)',
      }}/>
      {/* Drawer panel */}
      <div style={{
        position: 'relative', flex: 1, display: 'flex', flexDirection: 'column',
        marginLeft: 0, width: '86%', maxWidth: 320,
        background: theme.bg, color: theme.ink,
        borderTopRightRadius: 24, borderBottomRightRadius: 24,
        boxShadow: '0 30px 60px rgba(0,0,0,.35)',
        overflow: 'hidden',
      }}>
        {/* Brand header */}
        <div style={{ padding: '18px 18px 14px', display: 'flex', alignItems: 'center', gap: 12,
          borderBottom: `1px solid ${theme.hairlineSoft}` }}>
          <HoomiMark size={42} theme={theme}/>
          <div style={{ flex: 1, minWidth: 0 }}>
            <div style={{ fontSize: 17, fontWeight: 800, letterSpacing: -0.4, color: theme.ink }}>hoomi</div>
            <div style={{ fontSize: 11, color: theme.inkMuted, fontWeight: 600 }}>{data.home.name} · {data.home.members} members</div>
          </div>
          <IconBtn theme={theme}><Icon.x size={18}/></IconBtn>
        </div>

        <div style={{ flex: 1, overflow: 'auto', padding: '12px 0' }}>
          {/* Pinned grid */}
          <div style={{ padding: '6px 14px 4px', fontSize: 10.5, fontWeight: 700, textTransform: 'uppercase', letterSpacing: 0.6, color: theme.inkMuted }}>
            Pinned
          </div>
          <div style={{ padding: '6px 14px 10px', display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 8 }}>
            {pinned.map((m, i) => <DrawerTile key={i} theme={theme} {...m}/>)}
          </div>

          {/* All modules list */}
          <div style={{ padding: '12px 14px 4px', fontSize: 10.5, fontWeight: 700, textTransform: 'uppercase', letterSpacing: 0.6, color: theme.inkMuted }}>
            All modules
          </div>
          <div>
            {more.map((m, i) => <DrawerRow key={i} theme={theme} {...m}/>)}
          </div>
        </div>

        {/* Footer */}
        <div style={{ borderTop: `1px solid ${theme.hairlineSoft}`, padding: '10px 6px' }}>
          <DrawerRow theme={theme} icon={Icon.settings} label="Settings" meta="Preferences & data"/>
          <DrawerRow theme={theme} icon={Icon.history} label="Activity" meta="Household feed"/>
        </div>
      </div>
    </Phone>
  );
}

function DrawerTile({ theme, icon, label, meta, tone, active }) {
  const Ic = icon;
  const bg = tone === 'warning' ? tint(theme.warning, theme.mode)
           : tone === 'accent'  ? theme.accentSoft
           : theme.surfaceAlt;
  const fg = tone === 'warning' ? theme.warning
           : tone === 'accent'  ? theme.accent
           : theme.ink;
  return (
    <div style={{
      borderRadius: 14, padding: 12, position: 'relative',
      background: active ? theme.accent : bg,
      color: active ? theme.accentInk : theme.ink,
      border: active ? 'none' : `1px solid ${theme.hairlineSoft}`,
    }}>
      <div style={{
        width: 32, height: 32, borderRadius: 10,
        background: active ? 'rgba(255,255,255,.18)' : (tone ? bg : theme.bgRaised),
        color: active ? theme.accentInk : fg,
        display: 'flex', alignItems: 'center', justifyContent: 'center',
        marginBottom: 8,
      }}>
        <Ic size={18}/>
      </div>
      <div style={{ fontSize: 13, fontWeight: 700, letterSpacing: -0.2 }}>{label}</div>
      <div style={{ fontSize: 11, opacity: active ? 0.9 : 0.7, marginTop: 1 }}>{meta}</div>
    </div>
  );
}

function DrawerRow({ theme, icon, label, meta, tone }) {
  const Ic = icon;
  const fg = tone === 'warning' ? theme.warning
           : tone === 'accent'  ? theme.accent
           : theme.inkSoft;
  return (
    <div style={{
      display: 'flex', alignItems: 'center', gap: 12,
      padding: '10px 14px', cursor: 'pointer',
    }}>
      <div style={{
        width: 32, height: 32, borderRadius: 9,
        background: theme.surfaceAlt, color: fg,
        display: 'flex', alignItems: 'center', justifyContent: 'center',
        flexShrink: 0,
      }}>
        <Ic size={17}/>
      </div>
      <div style={{ flex: 1, minWidth: 0 }}>
        <div style={{ fontSize: 13.5, fontWeight: 600, color: theme.ink, letterSpacing: -0.1 }}>{label}</div>
        <div style={{ fontSize: 11, color: theme.inkMuted }}>{meta}</div>
      </div>
      <Icon.chev size={15} stroke={theme.inkMuted}/>
    </div>
  );
}

// ─────────────────────────────────────────────────────────────
// Analytics — household-wide insights, one of the 5 static tabs.
// Cross-module charts: spend, food waste, inventory growth, chores.
// ─────────────────────────────────────────────────────────────
function ScreenAnalytics({ theme, data, navVariant }) {
  const monthlySubs = data.subscriptions.filter(s => s.freq === 'monthly').reduce((a,s)=>a+s.amt,0);
  return (
    <Phone theme={theme}>
      <TopBar theme={theme} leading={<IconBtn theme={theme}><Icon.menu size={20}/></IconBtn>} title="Analytics" subtitle="Last 90 days" large
        trailing={<><IconBtn theme={theme}><Icon.calendar size={20}/></IconBtn><IconBtn theme={theme}><Icon.share size={20}/></IconBtn></>}/>

      <div style={{ flex: 1, overflow: 'auto', padding: '4px 14px 14px', display: 'flex', flexDirection: 'column', gap: 12 }}>

        {/* Spend hero */}
        <Card theme={theme} padding={16} style={{ background: theme.accent, color: theme.accentInk, borderColor: 'transparent' }}>
          <div style={{ fontSize: 11, fontWeight: 700, textTransform: 'uppercase', letterSpacing: 0.6, opacity: 0.85 }}>Household spend</div>
          <div style={{ marginTop: 4, display: 'flex', alignItems: 'baseline', gap: 6 }}>
            <span style={{ fontSize: 30, fontWeight: 800, letterSpacing: -1 }}>{data.home.currency}1,284</span>
            <span style={{ fontSize: 12, opacity: 0.85 }}>this month</span>
            <span style={{ marginLeft: 'auto', fontSize: 11, fontWeight: 700, padding: '3px 8px', borderRadius: 99, background: 'rgba(255,255,255,.2)' }}>−8%</span>
          </div>
          <div style={{ marginTop: 12 }}>
            <SparkLine color="rgba(255,255,255,.95)" fill="rgba(255,255,255,.18)"
              points={[28, 32, 26, 35, 30, 22, 36, 31, 25, 28, 21, 19]}/>
          </div>
          <div style={{ marginTop: 10, display: 'flex', gap: 6 }}>
            <PulseChip label={`Groceries ${data.home.currency}642`} icon={<Icon.cart size={12}/>}/>
            <PulseChip label={`Subs ${data.home.currency}${monthlySubs.toFixed(0)}`} icon={<Icon.card size={12}/>}/>
          </div>
        </Card>

        {/* By module */}
        <SectionHeader theme={theme} title="By module"/>
        <Card theme={theme} padding={14}>
          {[
            { label: 'Groceries',     amt: 642, pct: 100, color: theme.accent },
            { label: '3D Printing',   amt: 320, pct: 50,  color: theme.info },
            { label: 'Subscriptions', amt: monthlySubs, pct: Math.min(100, (monthlySubs/642)*100), color: theme.success },
            { label: 'Maintenance',   amt: 88,  pct: 14,  color: theme.warning },
          ].map((r, i, arr) => (
            <div key={r.label} style={{ display: 'flex', alignItems: 'center', gap: 10, padding: '8px 0',
              borderBottom: i < arr.length - 1 ? `1px solid ${theme.hairlineSoft}` : 'none' }}>
              <div style={{ flex: 1 }}>
                <div style={{ display: 'flex', alignItems: 'baseline', justifyContent: 'space-between', marginBottom: 5 }}>
                  <span style={{ fontSize: 12.5, fontWeight: 600, color: theme.ink }}>{r.label}</span>
                  <span style={{ fontSize: 12, fontWeight: 700, color: theme.ink }}>{data.home.currency}{r.amt}</span>
                </div>
                <Progress theme={theme} value={r.pct} color={r.color} height={5}/>
              </div>
            </div>
          ))}
        </Card>

        {/* Inventory growth + Food waste */}
        <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 10 }}>
          <Card theme={theme} padding={12}>
            <div style={{ fontSize: 10.5, fontWeight: 700, textTransform: 'uppercase', letterSpacing: 0.6, color: theme.inkMuted }}>Items added</div>
            <div style={{ fontSize: 22, fontWeight: 800, letterSpacing: -0.6, marginTop: 2, color: theme.ink }}>+{data.inventory.length}</div>
            <div style={{ marginTop: 8 }}>
              <MiniBars theme={theme} data={[0.3, 0.5, 0.4, 0.7, 0.55, 0.8]} labels={['Dec','Jan','Feb','Mar','Apr','May']}/>
            </div>
          </Card>
          <Card theme={theme} padding={12}>
            <div style={{ fontSize: 10.5, fontWeight: 700, textTransform: 'uppercase', letterSpacing: 0.6, color: theme.inkMuted }}>Food waste</div>
            <div style={{ fontSize: 22, fontWeight: 800, letterSpacing: -0.6, marginTop: 2, color: theme.success }}>−24%</div>
            <div style={{ marginTop: 8 }}>
              <MiniBars theme={theme} data={[0.85, 0.7, 0.65, 0.55, 0.45, 0.4]} labels={['Dec','Jan','Feb','Mar','Apr','May']} color={theme.success}/>
            </div>
          </Card>
        </div>

        {/* Insight */}
        <Card theme={theme} padding={14} style={{ background: theme.accentSoft, borderColor: 'transparent' }}>
          <div style={{ display: 'flex', alignItems: 'flex-start', gap: 10 }}>
            <div style={{ width: 32, height: 32, borderRadius: 9, background: theme.accent, color: theme.accentInk,
              display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0 }}>
              <Icon.sparkle size={18}/>
            </div>
            <div style={{ flex: 1 }}>
              <div style={{ fontSize: 11, fontWeight: 700, textTransform: 'uppercase', letterSpacing: 0.6, color: theme.accent }}>Insight</div>
              <div style={{ fontSize: 13, fontWeight: 600, color: theme.ink, marginTop: 2, lineHeight: 1.4 }}>
                You waste 38% less food on weeks with a planned shopping run. Want me to schedule one for Saturday?
              </div>
              <div style={{ display: 'flex', gap: 6, marginTop: 8 }}>
                <Button theme={theme} kind="primary" size="sm" label="Schedule it"/>
                <Button theme={theme} kind="ghost" size="sm" label="Not now"/>
              </div>
            </div>
          </div>
        </Card>

        {/* Chores completion */}
        <SectionHeader theme={theme} title="Chores · streak"/>
        <Card theme={theme} padding={14}>
          <div style={{ display: 'flex', alignItems: 'center', gap: 10, marginBottom: 10 }}>
            <div style={{ fontSize: 22, fontWeight: 800, color: theme.ink, letterSpacing: -0.6 }}>92%</div>
            <div style={{ fontSize: 11, color: theme.inkMuted }}>completed on time<br/>past 30 days</div>
            <div style={{ flex: 1 }}/>
            <Chip theme={theme} label="🔥 14d" size="sm"/>
          </div>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(15, 1fr)', gap: 4 }}>
            {Array.from({ length: 30 }).map((_, i) => {
              const v = Math.sin(i * 1.7) * 0.5 + 0.5;
              const filled = v > 0.25;
              return (
                <div key={i} style={{
                  height: 14, borderRadius: 3,
                  background: filled
                    ? `oklch(${theme.mode==='dark' ? 0.55 + v*0.2 : 0.85 - v*0.25} 0.10 ${theme.mode==='dark' ? 30 : 30})`
                    : theme.hairlineSoft,
                }}/>
              );
            })}
          </div>
        </Card>
      </div>

      <BottomNav theme={theme} active="analytics" variant={navVariant}/>
    </Phone>
  );
}

// Small inline sparkline used by the analytics hero.
function SparkLine({ points, color = 'currentColor', fill }) {
  const w = 280, h = 56, n = points.length;
  const max = Math.max(...points), min = Math.min(...points);
  const xy = points.map((p, i) => [
    (i / (n - 1)) * w,
    h - 4 - ((p - min) / Math.max(1, max - min)) * (h - 8),
  ]);
  const path = xy.map(([x, y], i) => (i === 0 ? `M${x},${y}` : `L${x},${y}`)).join(' ');
  const fillPath = `${path} L${w},${h} L0,${h} Z`;
  return (
    <svg viewBox={`0 0 ${w} ${h}`} width="100%" height={h} preserveAspectRatio="none">
      {fill && <path d={fillPath} fill={fill}/>}
      <path d={path} fill="none" stroke={color} strokeWidth="2" strokeLinecap="round" strokeLinejoin="round"/>
      {xy.map(([x, y], i) => i === xy.length - 1 && <circle key={i} cx={x} cy={y} r="3" fill={color}/>)}
    </svg>
  );
}

Object.assign(window, {
  ScreenPrinting, ScreenSubscriptions, ScreenChores, ScreenNotifications,
  ScreenSearch, ScreenProfile, ScreenSettings, ScreenAI, ScreenEquipment,
  ScreenDrawer, ScreenAnalytics,
});
