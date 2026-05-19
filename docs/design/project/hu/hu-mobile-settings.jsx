// Mobile · Settings: more menu, home settings, members, account, appearance, security

// ─── More tab — replaces a full drawer with a tappable list ───
function MMore({ t }) {
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t} large
          title="More"
          subtitle="Hannah Smith · Owner"
          trailing={<MIconButton t={t}><Icon.cog size={22}/></MIconButton>}/>
      }
      body={
        <MBody t={t} gap={12}>
          {/* current home card */}
          <Card t={t} style={{padding:14}}>
            <div style={{display:'flex', alignItems:'center', gap:12}}>
              <div style={{
                width:46, height:46, borderRadius:14, background:t.primarySoftBg,
                color:t.primarySoftFg, display:'inline-flex', alignItems:'center', justifyContent:'center',
              }}><Icon.home size={22}/></div>
              <div style={{flex:1}}>
                <div style={{fontSize:15, fontWeight:800, color:t.fg, letterSpacing:'-0.01em'}}>The Smith House</div>
                <div style={{fontSize:12, color:t.fgMuted}}>Pro · 4 members · €28,430</div>
              </div>
              <Button t={t} variant="bordered" color="default" size="sm" rightIcon={<Icon.chevDown size={14}/>}>Switch</Button>
            </div>
          </Card>

          <MSectionHeading t={t} title="Workspace"/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            {[
              { i:<Icon.pin size={18}/>,       l:'Locations',    s:'6 rooms · 22 sub-locations', c:'primary' },
              { i:<Icon.tag size={18}/>,       l:'Tags',         s:'14 in use',                   c:'secondary' },
              { i:<Icon.template size={18}/>,  l:'Templates',    s:'5 item templates',            c:'success' },
              { i:<Icon.wrench size={18}/>,    l:'Maintenance',  s:'6 due · 2 overdue', warn:true, c:'warning' },
              { i:<Icon.report size={18}/>,    l:'Reports',      s:'Insurance, depreciation, …',  c:'danger' },
              { i:<Icon.share size={18}/>,     l:'Shared links', s:'3 public · 1 private',        c:'primary' },
            ].map((row,i,arr)=>(
              <MListRow key={i} t={t}
                leading={<div style={{width:36,height:36, borderRadius:10, background:t[row.c+'SoftBg'], color:t[row.c+'SoftFg'], display:'inline-flex', alignItems:'center', justifyContent:'center'}}>{row.i}</div>}
                title={row.l} subtitle={row.s}
                trailing={row.warn
                  ? <div style={{display:'flex', alignItems:'center', gap:6}}><Icon.alert size={14} stroke={t.warning}/><Icon.chevRight size={14} stroke={t.fgMuted}/></div>
                  : <Icon.chevRight size={14} stroke={t.fgMuted}/>}
                last={i===arr.length-1}/>
            ))}
          </Card>

          <MSectionHeading t={t} title="Home"/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            {[
              { i:<Icon.cog size={18}/>,    l:'Home settings',    c:'default' },
              { i:<Icon.users size={18}/>,  l:'People & roles',   c:'default' },
              { i:<Icon.card size={18}/>,   l:'Subscription',     s:'Pro · €10/mo · renews May 30', c:'default' },
            ].map((row,i,arr)=>(
              <MListRow key={i} t={t}
                leading={<div style={{width:36,height:36, borderRadius:10, background:t.content2, color:t.fgMuted, display:'inline-flex', alignItems:'center', justifyContent:'center'}}>{row.i}</div>}
                title={row.l} subtitle={row.s}
                trailing={<Icon.chevRight size={14} stroke={t.fgMuted}/>}
                last={i===arr.length-1}/>
            ))}
          </Card>

          <MSectionHeading t={t} title="Account"/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            <MListRow t={t}
              leading={<Avatar t={t} name="Hannah Smith" size={36} color="primary"/>}
              title="Profile" subtitle="hannah@smithhome.io"
              trailing={<Icon.chevRight size={14} stroke={t.fgMuted}/>}/>
            <MListRow t={t}
              leading={<div style={{width:36,height:36, borderRadius:10, background:t.content2, color:t.fgMuted, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.brush size={18}/></div>}
              title="Appearance" subtitle="Light · Hoomi blue"
              trailing={<Icon.chevRight size={14} stroke={t.fgMuted}/>}/>
            <MListRow t={t}
              leading={<div style={{width:36,height:36, borderRadius:10, background:t.successSoftBg, color:t.success, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.shield size={18}/></div>}
              title="Security & 2FA" subtitle="Passkey + email · last sign-in 2h ago"
              trailing={<Icon.chevRight size={14} stroke={t.fgMuted}/>}/>
            <MListRow t={t}
              leading={<div style={{width:36,height:36, borderRadius:10, background:t.content2, color:t.fgMuted, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.key size={18}/></div>}
              title="API keys" subtitle="2 active · for Home Assistant"
              trailing={<Icon.chevRight size={14} stroke={t.fgMuted}/>}
              last/>
          </Card>

          <Button t={t} variant="bordered" color="danger" fullWidth leftIcon={<Icon.logout size={16}/>}>Sign out</Button>

          <div style={{textAlign:'center', fontSize:11, color:t.fgDim, padding:'2px 0 4px'}}>Hoomi · 2.4.0 (mobile build 482)</div>
        </MBody>
      }
      nav={<MBottomNav t={t} active="more"/>}/>
  );
}

// ─── Home settings ───
function MSettingsHome({ t }) {
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t}
          leading={<MIconButton t={t}><Icon.chevLeft size={22}/></MIconButton>}
          title="Home settings"
          subtitle="The Smith House"
          trailing={<Button t={t} color="primary" size="sm">Save</Button>}/>
      }
      body={
        <MBody t={t} gap={14}>
          <Card t={t} style={{padding:14, display:'flex', flexDirection:'column', gap:12}}>
            <div style={{display:'flex', alignItems:'center', gap:14}}>
              <div style={{
                width:62, height:62, borderRadius:18, background:t.primarySoftBg, color:t.primarySoftFg,
                display:'inline-flex', alignItems:'center', justifyContent:'center', fontWeight:800, fontSize:30,
              }}>🏡</div>
              <div style={{flex:1}}>
                <div style={{fontSize:13, fontWeight:700, color:t.fg}}>Home avatar</div>
                <div style={{fontSize:12, color:t.fgMuted, marginTop:2}}>Shown to every member</div>
              </div>
              <Button t={t} variant="bordered" color="default" size="sm">Change</Button>
            </div>
          </Card>

          <Card t={t} style={{padding:14, display:'flex', flexDirection:'column', gap:12}}>
            <Input t={t} label="Home name"  size="md" value="The Smith House"/>
            <div style={{display:'flex', gap:10}}>
              <Select t={t} label="Currency" size="md" value="EUR · €"/>
              <Select t={t} label="Locale"   size="md" value="en-CH"/>
            </div>
            <Select t={t} label="Timezone" size="md" value="Europe / Zürich"/>
          </Card>

          <Card t={t} style={{padding:14, display:'flex', flexDirection:'column', gap:12}}>
            <div style={{fontSize:13, fontWeight:700, color:t.fg}}>Preferences</div>
            <div style={{display:'flex', alignItems:'center', justifyContent:'space-between'}}>
              <div>
                <div style={{fontSize:13.5, fontWeight:600, color:t.fg}}>Track depreciation</div>
                <div style={{fontSize:12, color:t.fgMuted, marginTop:1}}>Default rate 12%/year</div>
              </div>
              <Switch t={t} checked color="primary"/>
            </div>
            <div style={{display:'flex', alignItems:'center', justifyContent:'space-between'}}>
              <div>
                <div style={{fontSize:13.5, fontWeight:600, color:t.fg}}>Public sharing</div>
                <div style={{fontSize:12, color:t.fgMuted, marginTop:1}}>Allow shared view links</div>
              </div>
              <Switch t={t} checked color="primary"/>
            </div>
            <div style={{display:'flex', alignItems:'center', justifyContent:'space-between'}}>
              <div>
                <div style={{fontSize:13.5, fontWeight:600, color:t.fg}}>AI suggestions</div>
                <div style={{fontSize:12, color:t.fgMuted, marginTop:1}}>Auto-tag and detect duplicates</div>
              </div>
              <Switch t={t} color="primary"/>
            </div>
          </Card>

          <Card t={t} style={{padding:14, display:'flex', flexDirection:'column', gap:10}}>
            <div style={{fontSize:13, fontWeight:700, color:t.fg}}>Danger zone</div>
            <Button t={t} variant="bordered" color="warning" fullWidth leftIcon={<Icon.archive size={16}/>}>Archive collection</Button>
            <Button t={t} variant="bordered" color="danger"  fullWidth leftIcon={<Icon.trash size={16}/>}>Delete collection</Button>
          </Card>
        </MBody>
      }/>
  );
}

// ─── Members ───
function MSettingsMembers({ t }) {
  const members = [
    { n:'Hannah Smith', e:'hannah@smithhome.io', r:'Owner',  color:'primary',   s:'online' },
    { n:'Jordan Smith', e:'jordan@smithhome.io', r:'Admin',  color:'secondary', s:'2h ago' },
    { n:'Liam Smith',   e:'liam@smithhome.io',   r:'Member', color:'success',   s:'today' },
    { n:'Mara Smith',   e:'mara@smithhome.io',   r:'Viewer', color:'warning',   s:'3d ago' },
  ];
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t}
          leading={<MIconButton t={t}><Icon.chevLeft size={22}/></MIconButton>}
          title="People & roles"
          subtitle="4 of 5 seats used"
          trailing={<MIconButton t={t} variant="flat" color="primary"><Icon.plus size={22}/></MIconButton>}/>
      }
      body={
        <MBody t={t} gap={12}>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            {members.map((m,i,arr)=>(
              <MListRow key={i} t={t}
                leading={<Avatar t={t} name={m.n} size={42} color={m.color}/>}
                title={m.n}
                subtitle={m.e}
                trailing={
                  <div style={{display:'flex', flexDirection:'column', alignItems:'flex-end', gap:4}}>
                    <Chip t={t} size="sm" variant="flat" color={m.r==='Owner'?'primary':m.r==='Admin'?'secondary':m.r==='Member'?'success':'default'}>{m.r}</Chip>
                    <span style={{fontSize:10.5, color:t.fgMuted}}>{m.s}</span>
                  </div>
                }
                last={i===arr.length-1}/>
            ))}
          </Card>

          <MSectionHeading t={t} title="Pending invites · 1"/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            <MListRow t={t}
              leading={<div style={{width:42,height:42, borderRadius:'50%', background:t.warningSoftBg, color:t.warning, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.mail size={18}/></div>}
              title="tom@smithhome.io"
              subtitle="Invited as Member · 2 days ago"
              trailing={<Button t={t} variant="light" color="primary" size="sm">Resend</Button>}
              last/>
          </Card>

          <MSectionHeading t={t} title="Roles · 4"
            action={<Button t={t} variant="light" color="primary" size="sm" leftIcon={<Icon.plus size={12}/>}>New</Button>}/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            {[
              { r:'Owner', d:'Full access to everything', n:1, c:'primary' },
              { r:'Admin', d:'Manage items, locations, members', n:1, c:'secondary' },
              { r:'Member',d:'Add/edit items in any room', n:1, c:'success' },
              { r:'Viewer',d:'Read-only access',           n:1, c:'default' },
            ].map((r,i,arr)=>(
              <MListRow key={i} t={t}
                leading={<div style={{width:36,height:36, borderRadius:10, background:t[r.c+'SoftBg']||t.content2, color:t[r.c+'SoftFg']||t.fgMuted, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.shield size={16}/></div>}
                title={r.r} subtitle={r.d}
                trailing={<><span style={{fontSize:12, color:t.fgMuted, marginRight:6}}>{r.n}</span><Icon.chevRight size={14} stroke={t.fgMuted}/></>}
                last={i===arr.length-1}/>
            ))}
          </Card>
        </MBody>
      }/>
  );
}

// ─── Account profile ───
function MAccountProfile({ t }) {
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t}
          leading={<MIconButton t={t}><Icon.chevLeft size={22}/></MIconButton>}
          title="Profile"
          trailing={<Button t={t} color="primary" size="sm">Save</Button>}/>
      }
      body={
        <MBody t={t} gap={14}>
          <Card t={t} style={{padding:14, display:'flex', flexDirection:'column', alignItems:'center', gap:10}}>
            <Avatar t={t} name="Hannah Smith" size={88} color="primary"/>
            <Button t={t} variant="light" color="primary" size="sm" leftIcon={<Icon.camera size={14}/>}>Change photo</Button>
          </Card>

          <Card t={t} style={{padding:14, display:'flex', flexDirection:'column', gap:12}}>
            <Input t={t} label="Full name" value="Hannah Smith"/>
            <Input t={t} label="Display name" value="Hannah"/>
            <Input t={t} label="Email" type="email" value="hannah@smithhome.io" leftIcon={<Icon.mail size={14}/>}/>
            <Select t={t} label="Default home" value="The Smith House"/>
          </Card>

          <Card t={t} style={{padding:14, display:'flex', flexDirection:'column', gap:12}}>
            <div style={{fontSize:13, fontWeight:700, color:t.fg}}>Connected accounts</div>
            {[
              { p:'Apple',  c:'Connected · since 2024',   on:true },
              { p:'Google', c:'Connect for one-tap sign-in', on:false },
              { p:'GitHub', c:'For Home Assistant deploys', on:false },
            ].map((p,i)=>(
              <div key={i} style={{display:'flex', alignItems:'center', justifyContent:'space-between', padding:'4px 0'}}>
                <div>
                  <div style={{fontSize:13.5, fontWeight:600, color:t.fg}}>{p.p}</div>
                  <div style={{fontSize:12, color:t.fgMuted, marginTop:1}}>{p.c}</div>
                </div>
                <Switch t={t} checked={p.on} color="primary"/>
              </div>
            ))}
          </Card>
        </MBody>
      }/>
  );
}

// ─── Appearance ───
function MAppearance({ t }) {
  const accents = [
    { v:'blue',   c:'#006FEE', l:'Blue'   },
    { v:'purple', c:'#7828c8', l:'Purple' },
    { v:'green',  c:'#17c964', l:'Green'  },
    { v:'yellow', c:'#f5a524', l:'Yellow' },
    { v:'red',    c:'#f31260', l:'Red'    },
    { v:'pink',   c:'#ff4ecd', l:'Pink'   },
  ];
  const current = Object.keys(HU).find(k => HU[k] === t.accent) || 'blue';
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t}
          leading={<MIconButton t={t}><Icon.chevLeft size={22}/></MIconButton>}
          title="Appearance"/>
      }
      body={
        <MBody t={t} gap={14}>
          <Card t={t} style={{padding:14, display:'flex', flexDirection:'column', gap:10}}>
            <div style={{fontSize:13, fontWeight:700, color:t.fg}}>Theme</div>
            <div style={{display:'grid', gridTemplateColumns:'repeat(3,1fr)', gap:8}}>
              {[
                { v:'light',  l:'Light',  bg:'#fff',  fg:'#11181C', selected: t.mode==='light' },
                { v:'dark',   l:'Dark',   bg:'#0b0b0e', fg:'#fff',  selected: t.mode==='dark' },
                { v:'auto',   l:'Auto',   bg:`linear-gradient(135deg, #fff 0 50%, #0b0b0e 50% 100%)`, fg:'#11181C', selected:false },
              ].map(opt=>(
                <div key={opt.v} style={{
                  borderRadius:14, border: opt.selected ? '2px solid '+t.primary : '1px solid '+t.border,
                  padding:4, display:'flex', flexDirection:'column', gap:6,
                }}>
                  <div style={{
                    height:62, borderRadius:10, background: opt.bg,
                    display:'flex', alignItems:'flex-end', padding:6,
                  }}>
                    <div style={{fontSize:11, fontWeight:700, color: opt.fg}}>aA</div>
                  </div>
                  <div style={{fontSize:12, fontWeight:600, color:t.fg, textAlign:'center', paddingBottom:4}}>{opt.l}</div>
                </div>
              ))}
            </div>
          </Card>

          <Card t={t} style={{padding:14, display:'flex', flexDirection:'column', gap:12}}>
            <div style={{fontSize:13, fontWeight:700, color:t.fg}}>Accent color</div>
            <div style={{display:'flex', gap:10, flexWrap:'wrap'}}>
              {accents.map(a => (
                <div key={a.v} style={{display:'flex', flexDirection:'column', alignItems:'center', gap:6}}>
                  <div style={{
                    width:50, height:50, borderRadius:14, background:a.c,
                    display:'inline-flex', alignItems:'center', justifyContent:'center', color:'#fff',
                    boxShadow: current===a.v ? `0 0 0 3px ${t.content1}, 0 0 0 5px ${t.fg}` : 'none',
                  }}>{current===a.v && <Icon.check size={20} sw={2.5}/>}</div>
                  <span style={{fontSize:11, color:t.fgMuted, fontWeight:600}}>{a.l}</span>
                </div>
              ))}
            </div>
          </Card>

          <Card t={t} style={{padding:14, display:'flex', flexDirection:'column', gap:12}}>
            <div style={{fontSize:13, fontWeight:700, color:t.fg}}>Display</div>
            <div style={{display:'flex', alignItems:'center', justifyContent:'space-between'}}>
              <div>
                <div style={{fontSize:13.5, fontWeight:600, color:t.fg}}>Compact mode</div>
                <div style={{fontSize:12, color:t.fgMuted, marginTop:1}}>Denser lists, smaller padding</div>
              </div>
              <Switch t={t} color="primary"/>
            </div>
            <div style={{display:'flex', alignItems:'center', justifyContent:'space-between'}}>
              <div>
                <div style={{fontSize:13.5, fontWeight:600, color:t.fg}}>Larger text</div>
                <div style={{fontSize:12, color:t.fgMuted, marginTop:1}}>Use system Dynamic Type</div>
              </div>
              <Switch t={t} color="primary"/>
            </div>
            <div style={{display:'flex', alignItems:'center', justifyContent:'space-between'}}>
              <div>
                <div style={{fontSize:13.5, fontWeight:600, color:t.fg}}>Reduce motion</div>
                <div style={{fontSize:12, color:t.fgMuted, marginTop:1}}>Fewer animated transitions</div>
              </div>
              <Switch t={t} color="primary"/>
            </div>
          </Card>
        </MBody>
      }/>
  );
}

// ─── Security ───
function MSecurity({ t }) {
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t}
          leading={<MIconButton t={t}><Icon.chevLeft size={22}/></MIconButton>}
          title="Security"/>
      }
      body={
        <MBody t={t} gap={14}>
          <Alert t={t} color="success" icon={<Icon.shield size={18}/>}
            title="Your account is well-protected"
            description="Passkey, 2FA and trusted devices are all set."/>

          <MSectionHeading t={t} title="Sign-in methods"/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            <MListRow t={t}
              leading={<div style={{width:36,height:36, borderRadius:10, background:t.successSoftBg, color:t.success, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.key size={18}/></div>}
              title="Passkey · Face ID"
              subtitle="Added 12 Apr 2025 · last used today"
              trailing={<Chip t={t} variant="dot" color="success" size="sm">active</Chip>}/>
            <MListRow t={t}
              leading={<div style={{width:36,height:36, borderRadius:10, background:t.primarySoftBg, color:t.primary, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.mail size={18}/></div>}
              title="Email + password"
              subtitle="Updated 3 mo ago · strong"
              trailing={<Chip t={t} variant="dot" color="success" size="sm">active</Chip>}/>
            <MListRow t={t}
              leading={<div style={{width:36,height:36, borderRadius:10, background:t.warningSoftBg, color:t.warning, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.shield size={18}/></div>}
              title="2-factor authentication"
              subtitle="Authenticator app + 8 backup codes"
              trailing={<Switch t={t} checked color="success"/>}
              last/>
          </Card>

          <MSectionHeading t={t} title="Sessions · 3 active"
            action={<Button t={t} variant="light" color="danger" size="sm">Sign out all</Button>}/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            <MListRow t={t}
              leading={<div style={{width:36,height:36, borderRadius:10, background:t.primarySoftBg, color:t.primary, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.box size={18}/></div>}
              title="iPhone 15 · this device"
              subtitle="Zürich, CH · just now"
              trailing={<Chip t={t} variant="dot" color="success" size="sm">this</Chip>}/>
            <MListRow t={t}
              leading={<div style={{width:36,height:36, borderRadius:10, background:t.content2, color:t.fgMuted, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.box size={18}/></div>}
              title="MacBook Pro · Safari"
              subtitle="Zürich, CH · 2h ago"
              trailing={<Button t={t} variant="light" color="danger" size="sm">Revoke</Button>}/>
            <MListRow t={t}
              leading={<div style={{width:36,height:36, borderRadius:10, background:t.content2, color:t.fgMuted, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.box size={18}/></div>}
              title="Home Assistant API"
              subtitle="Local · 12d ago"
              trailing={<Button t={t} variant="light" color="danger" size="sm">Revoke</Button>}
              last/>
          </Card>
        </MBody>
      }/>
  );
}

Object.assign(window, { MMore, MSettingsHome, MSettingsMembers, MAccountProfile, MAppearance, MSecurity });
