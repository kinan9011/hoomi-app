// Settings (Collection), Account, Admin

function SettingsSidebar({ t, active, items }) {
  return (
    <aside style={{width:240, flexShrink:0, padding:'4px 12px', display:'flex', flexDirection:'column', gap:2}}>
      {items.map(it => (
        <div key={it.key}
          style={{
            display:'flex', alignItems:'center', gap:10, padding:'8px 12px',
            borderRadius:HU_RADIUS.md, fontSize:13.5, fontWeight: active===it.key ? 600 : 500,
            background: active===it.key ? t.content2 : 'transparent',
            color: active===it.key ? t.fg : t.fgMuted,
          }}>
          <span style={{color: active===it.key ? t.primary : t.fgMuted}}>{it.icon}</span>
          {it.label}
          {it.badge && <Chip t={t} size="sm" variant="flat" color="primary">{it.badge}</Chip>}
        </div>
      ))}
    </aside>
  );
}

const COLLECTION_NAV = (t) => [
  { key:'general',     label:'Home settings',    icon:<Icon.home size={16}/> },
  { key:'members',     label:'People',           icon:<Icon.users size={16}/> },
  { key:'invites',     label:'Invites',          icon:<Icon.mail size={16}/> },
  { key:'roles',       label:'Roles & permissions', icon:<Icon.shield size={16}/> },
  { key:'notifiers',   label:'Notifications',    icon:<Icon.bell size={16}/> },
  { key:'shares',      label:'Shared links',     icon:<Icon.share size={16}/> },
  { key:'tools',       label:'Reports & tools',  icon:<Icon.wrench size={16}/> },
  { key:'imports',     label:'Imports / exports', icon:<Icon.database size={16}/> },
  { key:'trash',       label:'Trash',            icon:<Icon.trash size={16}/> },
  { key:'subscription',label:'Subscription',     icon:<Icon.card size={16}/> },
];

function SettingsLayout({ t, active, children }) {
  return (
    <div style={{display:'flex', gap:18, alignItems:'flex-start'}}>
      <SettingsSidebar t={t} active={active} items={COLLECTION_NAV(t)}/>
      <div style={{flex:1, display:'flex', flexDirection:'column', gap:16, minWidth:0}}>{children}</div>
    </div>
  );
}

function ScreenSettingsGeneral({ t }) {
  return (
    <Shell t={t} active="settings"
      breadcrumb={<Breadcrumb t={t} items={['Settings','Home settings']}/>}>
      <SettingsLayout t={t} active="general">
        <Card t={t}>
          <CardHeader t={t} title="Collection" subtitle="The shared inventory workspace for your household."/>
          <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:14}}>
            <Input t={t} label="Name"     value="The Smith House"/>
            <Select t={t} label="Currency" value="USD ($)"/>
            <Select t={t} label="Timezone" value="America/New_York (auto)"/>
            <Select t={t} label="Default item type" value="Durable"/>
          </div>
          <Textarea t={t} label="Description" rows={3} value="Our primary household inventory — Garage, Kitchen, Living, Office, Bedrooms."/>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Defaults"/>
          <div style={{display:'flex', flexDirection:'column', gap:14}}>
            <Switch t={t} label="Require 2FA for all members" checked color="primary"/>
            <Switch t={t} label="Auto-generate asset IDs on create" checked color="primary"/>
            <Switch t={t} label="Use receipt OCR" checked color="primary"/>
            <Switch t={t} label="Track condition history"/>
          </div>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Danger zone" subtitle="Be careful — these actions cannot be undone."/>
          <div style={{display:'flex', flexDirection:'column', gap:10}}>
            <div style={{display:'flex', alignItems:'center', gap:14, padding:14, border:'1px solid '+t.danger+'33', borderRadius:HU_RADIUS.md}}>
              <div style={{flex:1}}>
                <div style={{fontSize:14, fontWeight:700, color:t.fg}}>Wipe inventory</div>
                <div style={{fontSize:12.5, color:t.fgMuted}}>Delete all items, attachments, and locations in this collection.</div>
              </div>
              <Button t={t} variant="bordered" color="danger" size="sm">Wipe…</Button>
            </div>
            <div style={{display:'flex', alignItems:'center', gap:14, padding:14, border:'1px solid '+t.danger+'33', borderRadius:HU_RADIUS.md}}>
              <div style={{flex:1}}>
                <div style={{fontSize:14, fontWeight:700, color:t.fg}}>Delete collection</div>
                <div style={{fontSize:12.5, color:t.fgMuted}}>You must be the sole member.</div>
              </div>
              <Button t={t} color="danger" size="sm">Delete collection</Button>
            </div>
          </div>
        </Card>

        <div style={{display:'flex', justifyContent:'flex-end', gap:8}}>
          <Button t={t} variant="light">Cancel</Button>
          <Button t={t} color="primary">Save changes</Button>
        </div>
      </SettingsLayout>
    </Shell>
  );
}

function ScreenSettingsMembers({ t }) {
  return (
    <Shell t={t} active="settings"
      breadcrumb={<Breadcrumb t={t} items={['Settings','People']}/>}
      rightOnTop={<Button t={t} color="primary" leftIcon={<Icon.mail size={14}/>}>Invite member</Button>}>
      <SettingsLayout t={t} active="members">
        <Card t={t} padded={false}>
          <div style={{padding:'14px 16px', display:'flex', alignItems:'center', gap:10, borderBottom:'1px solid '+t.divider}}>
            <Input t={t} size="sm" placeholder="Search people…" leftIcon={<Icon.search size={14}/>} style={{maxWidth:300}}/>
            <Select t={t} size="sm" value="All roles"/>
            <Select t={t} size="sm" value="All homes"/>
            <div style={{flex:1}}/>
            <Tabs t={t} variant="solid" size="sm" active="table"
              items={[{key:'table',label:'Table'},{key:'grouped',label:'Grouped'}]}/>
          </div>
          <Table t={t} selectable columns={[
            { title:'Member', key:'n', render:r=>(
              <div style={{display:'flex',alignItems:'center',gap:10}}>
                <Avatar t={t} name={r.n} size={32} color={r.color}/>
                <div>
                  <div style={{fontSize:14, fontWeight:600, color:t.fg, display:'flex', alignItems:'center', gap:6}}>{r.n}{r.su && <Chip t={t} size="sm" color="warning" variant="flat">superuser</Chip>}</div>
                  <div style={{fontSize:12, color:t.fgMuted}}>{r.e}</div>
                </div>
              </div>)
            },
            { title:'Role',     key:'role', render:r=> <Select t={t} size="sm" value={r.role} /> },
            { title:'2FA',      key:'tfa',  render:r=> r.tfa
              ? <Chip t={t} size="sm" color="success" variant="dot">Enabled</Chip>
              : <Chip t={t} size="sm" color="warning" variant="dot">Off</Chip> },
            { title:'Joined',   key:'jd' },
            { title:'',         key:'_', render:()=>(<IconButton t={t} variant="light" size="sm"><Icon.moreH/></IconButton>)},
          ]} rows={[
            { n:'Jordan Smith',  e:'jordan@smith.house', role:'Owner',  tfa:true,  jd:'Mar 2, 2023', color:'primary', su:true },
            { n:'Sam Park',      e:'sam@smith.house',    role:'Admin',  tfa:true,  jd:'Apr 18, 2023', color:'success' },
            { n:'Alex Chen',     e:'alex@smith.house',   role:'Editor', tfa:false, jd:'Jun 4, 2023',  color:'secondary' },
            { n:'Mom',           e:'mom@smith.house',    role:'Viewer', tfa:false, jd:'Jul 21, 2024', color:'warning' },
          ]}/>
        </Card>
      </SettingsLayout>
    </Shell>
  );
}

function ScreenSettingsRoles({ t }) {
  return (
    <Shell t={t} active="settings"
      breadcrumb={<Breadcrumb t={t} items={['Settings','Roles & permissions']}/>}
      rightOnTop={<Button t={t} color="primary" leftIcon={<Icon.plus size={14}/>}>New role</Button>}>
      <SettingsLayout t={t} active="roles">
        <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:14}}>
          {[
            { n:'Owner',  d:'Full access. Cannot be deleted.', users:1, c:'primary',  perms:{items:[true,true,true,true],loc:[true,true,true,true],tools:[true,true],admin:[true]} },
            { n:'Admin',  d:'Manage members, items, settings.', users:1, c:'success',  perms:{items:[true,true,true,true],loc:[true,true,true,false],tools:[true,true],admin:[false]} },
            { n:'Editor', d:'Create and edit items.',           users:2, c:'secondary',perms:{items:[true,true,true,false],loc:[true,true,false,false],tools:[true,false],admin:[false]} },
            { n:'Viewer', d:'Read-only access.',                users:1, c:'warning',  perms:{items:[true,false,false,false],loc:[true,false,false,false],tools:[false,false],admin:[false]} },
          ].map((r,i)=>(
            <Card t={t} key={i}>
              <CardHeader t={t}
                leading={<div style={{
                  width:42, height:42, borderRadius:HU_RADIUS.md,
                  background:t[r.c+'SoftBg'], color:t[r.c+'SoftFg'],
                  display:'inline-flex', alignItems:'center', justifyContent:'center',
                }}><Icon.shield size={18}/></div>}
                title={r.n}
                subtitle={`${r.d} · ${r.users} member${r.users>1?'s':''}`}
                action={<div style={{display:'flex', gap:4}}><IconButton t={t} variant="light" size="sm"><Icon.edit/></IconButton><IconButton t={t} variant="light" size="sm"><Icon.more/></IconButton></div>}
              />
              <div style={{display:'flex', flexDirection:'column', gap:8, fontSize:13}}>
                <div style={{fontSize:11.5, color:t.fgMuted, fontWeight:700, letterSpacing:'.08em', textTransform:'uppercase'}}>Items</div>
                <div style={{display:'flex', gap:6, flexWrap:'wrap'}}>
                  {['View','Create','Edit','Delete'].map((p,k)=>(
                    <Chip key={p} t={t} size="sm" variant={r.perms.items[k]?'flat':'bordered'} color={r.perms.items[k]?'success':'default'}>{r.perms.items[k]?'✓':'·'} {p}</Chip>
                  ))}
                </div>
                <div style={{fontSize:11.5, color:t.fgMuted, fontWeight:700, letterSpacing:'.08em', textTransform:'uppercase', marginTop:4}}>Locations & Tags</div>
                <div style={{display:'flex', gap:6, flexWrap:'wrap'}}>
                  {['View','Create','Edit','Delete'].map((p,k)=>(
                    <Chip key={p} t={t} size="sm" variant={r.perms.loc[k]?'flat':'bordered'} color={r.perms.loc[k]?'success':'default'}>{r.perms.loc[k]?'✓':'·'} {p}</Chip>
                  ))}
                </div>
                <div style={{fontSize:11.5, color:t.fgMuted, fontWeight:700, letterSpacing:'.08em', textTransform:'uppercase', marginTop:4}}>Tools</div>
                <div style={{display:'flex', gap:6, flexWrap:'wrap'}}>
                  {['Reports','Imports'].map((p,k)=>(
                    <Chip key={p} t={t} size="sm" variant={r.perms.tools[k]?'flat':'bordered'} color={r.perms.tools[k]?'success':'default'}>{r.perms.tools[k]?'✓':'·'} {p}</Chip>
                  ))}
                </div>
              </div>
            </Card>
          ))}
        </div>
      </SettingsLayout>
    </Shell>
  );
}

function ScreenSettingsTools({ t }) {
  const tools = [
    { i:<Icon.qr size={18}/>,      n:'Asset label generator', d:'Print sheets of QR labels for items.', c:'primary' },
    { i:<Icon.report size={18}/>,  n:'Insurance report',       d:'PDF inventory for your insurer.',       c:'success' },
    { i:<Icon.fileText size={18}/>,n:'Bill of materials',      d:'CSV/JSON of items grouped by location.', c:'secondary' },
    { i:<Icon.database size={18}/>,n:'Ensure asset IDs',       d:'Assign asset IDs to items missing one.', c:'warning' },
    { i:<Icon.refresh size={18}/>, n:'Repair datetimes',       d:'Fix items with zero/missing dates.',     c:'warning' },
    { i:<Icon.camera size={18}/>,  n:'Create missing thumbnails', d:'Generate thumbnails for all photos.', c:'success' },
    { i:<Icon.upload size={18}/>,  n:'Import CSV',             d:'Bulk import items from a spreadsheet.',  c:'primary' },
    { i:<Icon.download size={18}/>,n:'Export CSV',             d:'Download full inventory as CSV.',        c:'primary' },
  ];
  return (
    <Shell t={t} active="settings"
      breadcrumb={<Breadcrumb t={t} items={['Settings','Reports & tools']}/>}>
      <SettingsLayout t={t} active="tools">
        <Card t={t}>
          <CardHeader t={t} title="Tools" subtitle="Collection-level reports, data fixes, and bulk operations."/>
          <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:10}}>
            {tools.map((tool,i)=>(
              <div key={i} style={{display:'flex', alignItems:'center', gap:12, padding:14, background:t.content2, borderRadius:HU_RADIUS.md}}>
                <div style={{
                  width:40, height:40, borderRadius:HU_RADIUS.md,
                  background:t[tool.c+'SoftBg'], color:t[tool.c+'SoftFg'],
                  display:'inline-flex',alignItems:'center',justifyContent:'center',
                }}>{tool.i}</div>
                <div style={{flex:1}}>
                  <div style={{fontSize:14, fontWeight:700, color:t.fg}}>{tool.n}</div>
                  <div style={{fontSize:12.5, color:t.fgMuted}}>{tool.d}</div>
                </div>
                <Icon.chevRight size={14} stroke={t.fgMuted}/>
              </div>
            ))}
          </div>
        </Card>
      </SettingsLayout>
    </Shell>
  );
}

function ScreenSettingsSubscription({ t }) {
  return (
    <Shell t={t} active="settings"
      breadcrumb={<Breadcrumb t={t} items={['Settings','Subscription']}/>}>
      <SettingsLayout t={t} active="subscription">
        <Card t={t} style={{background:`linear-gradient(135deg, ${t.primary}, ${t.accent[700]})`, color:'#fff', border:'none'}}>
          <div style={{display:'flex', alignItems:'flex-start', justifyContent:'space-between'}}>
            <div>
              <div style={{fontSize:13, opacity:0.85, fontWeight:700, letterSpacing:'.08em', textTransform:'uppercase'}}>Current plan</div>
              <div style={{display:'flex', alignItems:'center', gap:10, marginTop:6}}>
                <div style={{fontSize:32, fontWeight:800, letterSpacing:'-0.02em'}}>Pro</div>
                <Chip t={t} size="sm" color="success" style={{background:'rgba(255,255,255,0.18)', color:'#fff'}}>Active</Chip>
              </div>
              <div style={{fontSize:14, opacity:0.9, marginTop:4}}>$9 / month · renews Jun 12, 2026 · billed via Stripe</div>
            </div>
            <div style={{display:'flex', gap:8}}>
              <Button t={t} variant="bordered" color="default" style={{borderColor:'#fff', color:'#fff'}}>Manage billing</Button>
              <Button t={t} color="default" style={{background:'#fff', color:t.primary, border:'1px solid #fff'}}>Upgrade</Button>
            </div>
          </div>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Plan limits" subtitle="Updated 4 minutes ago"/>
          <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:18}}>
            <Progress t={t} label="Items"           valueLabel="1,247 / unlimited" value={42}  color="primary"/>
            <Progress t={t} label="Storage"         valueLabel="2.3 GB / 10 GB"    value={23}  color="primary"/>
            <Progress t={t} label="AI calls / month" valueLabel="420 / 1000"        value={42}  color="secondary"/>
            <Progress t={t} label="Members"         valueLabel="4 / 6"              value={66}  color="success"/>
            <Progress t={t} label="Collections"     valueLabel="2 / 3"              value={66}  color="success"/>
            <Progress t={t} label="API requests"    valueLabel="20 / 30 per min"    value={66}  color="warning"/>
          </div>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Billing history"/>
          <Table t={t} columns={[
            { title:'Date',     key:'d' },
            { title:'Type',     key:'t', render:r=> <Chip t={t} size="sm" variant="flat" color={r.t==='Renewal'?'success':'primary'}>{r.t}</Chip> },
            { title:'Amount',   key:'a', align:'right', render:r=><span style={{fontWeight:700}}>{r.a}</span> },
            { title:'Status',   key:'s', render:r=> <Chip t={t} size="sm" color="success" variant="dot">{r.s}</Chip> },
            { title:'Receipt',  key:'r', render:()=>(<Button t={t} variant="light" size="sm" leftIcon={<Icon.download size={12}/>}>PDF</Button>)},
          ]} rows={[
            { d:'May 12, 2026', t:'Renewal', a:'$9.00', s:'Paid' },
            { d:'Apr 12, 2026', t:'Renewal', a:'$9.00', s:'Paid' },
            { d:'Mar 12, 2026', t:'Renewal', a:'$9.00', s:'Paid' },
            { d:'Feb 12, 2026', t:'Upgrade', a:'$9.00', s:'Paid' },
          ]}/>
          <div style={{display:'flex', justifyContent:'space-between', marginTop:14}}>
            <Button t={t} variant="light" color="default">Show more</Button>
            <Button t={t} variant="bordered" color="danger" leftIcon={<Icon.alert size={14}/>}>Cancel subscription</Button>
          </div>
        </Card>
      </SettingsLayout>
    </Shell>
  );
}

const ACCOUNT_NAV = [
  { key:'profile',      label:'Profile',       icon:<Icon.user size={16}/> },
  { key:'security',     label:'Security',      icon:<Icon.shield size={16}/> },
  { key:'appearance',   label:'Appearance',    icon:<Icon.brush size={16}/> },
  { key:'notifications',label:'Notifications', icon:<Icon.bell size={16}/> },
  { key:'apikeys',      label:'API keys',      icon:<Icon.key size={16}/> },
  { key:'homes',        label:'Homes',         icon:<Icon.home size={16}/> },
];

function AccountLayout({ t, active, children }) {
  return (
    <div style={{display:'flex', gap:18, alignItems:'flex-start'}}>
      <SettingsSidebar t={t} active={active} items={ACCOUNT_NAV}/>
      <div style={{flex:1, display:'flex', flexDirection:'column', gap:16, minWidth:0}}>{children}</div>
    </div>
  );
}

function ScreenAccountProfile({ t }) {
  return (
    <Shell t={t} active="account"
      breadcrumb={<Breadcrumb t={t} items={['Account','Profile']}/>}>
      <AccountLayout t={t} active="profile">
        <Card t={t}>
          <div style={{display:'flex', gap:18, alignItems:'center'}}>
            <Avatar t={t} name="Jordan Smith" size={72} color="primary"/>
            <div style={{flex:1}}>
              <h2 style={{margin:0, fontSize:22, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>Jordan Smith</h2>
              <div style={{fontSize:14, color:t.fgMuted, marginTop:2}}>jordan@smith.house · Owner · joined Mar 2, 2023</div>
            </div>
            <Button t={t} variant="bordered" leftIcon={<Icon.camera size={14}/>}>Change photo</Button>
          </div>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Profile"/>
          <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:14}}>
            <Input t={t} label="Full name"        value="Jordan Smith"/>
            <Input t={t} label="Email"            value="jordan@smith.house"/>
            <Input t={t} label="Username"         value="jordans"/>
            <Select t={t} label="Preferred language" value="English (US)"/>
          </div>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Preferences"/>
          <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:14}}>
            <Select t={t} label="Date format"  value="May 17, 2026"/>
            <Select t={t} label="Time format"  value="12-hour (4:32 PM)"/>
            <Select t={t} label="Timezone"     value="America/New_York (auto)"/>
            <Select t={t} label="First day of week" value="Monday"/>
          </div>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Danger zone"/>
          <div style={{display:'flex', alignItems:'center', gap:14, padding:14, border:'1px solid '+t.danger+'33', borderRadius:HU_RADIUS.md}}>
            <div style={{flex:1}}>
              <div style={{fontSize:14, fontWeight:700, color:t.fg}}>Delete account</div>
              <div style={{fontSize:12.5, color:t.fgMuted}}>Removes you from every collection and deletes your profile.</div>
            </div>
            <Button t={t} color="danger" size="sm">Delete account</Button>
          </div>
        </Card>

        <div style={{display:'flex', justifyContent:'flex-end', gap:8}}>
          <Button t={t} variant="light">Cancel</Button>
          <Button t={t} color="primary">Save changes</Button>
        </div>
      </AccountLayout>
    </Shell>
  );
}

function ScreenAccountAppearance({ t }) {
  const seedColors = [
    {n:'Hoomi blue', c:t.primary, k:'blue'},
    {n:'Royal',      c:'#7828c8', k:'purple'},
    {n:'Sea',        c:'#17c964', k:'green'},
    {n:'Sunrise',    c:'#f5a524', k:'yellow'},
    {n:'Coral',      c:'#f31260', k:'red'},
    {n:'Bubblegum',  c:'#ff4ecd', k:'pink'},
  ];
  return (
    <Shell t={t} active="account"
      breadcrumb={<Breadcrumb t={t} items={['Account','Appearance']}/>}>
      <AccountLayout t={t} active="appearance">
        <Card t={t}>
          <CardHeader t={t} title="Theme"/>
          <div style={{display:'flex', gap:12}}>
            {[
              {k:'light', l:'Light', icon:<Icon.sun size={18}/>},
              {k:'dark',  l:'Dark',  icon:<Icon.moon size={18}/>},
              {k:'sys',   l:'System', icon:<Icon.cog size={18}/>},
            ].map(opt => (
              <div key={opt.k} style={{
                flex:1, padding:16, borderRadius:HU_RADIUS.md,
                border:'2px solid '+ (opt.k==='light'?t.primary:t.border),
                background: opt.k==='light' ? t.primarySoftBg : t.content2,
                color: opt.k==='light' ? t.primarySoftFg : t.fg,
                display:'flex', flexDirection:'column', alignItems:'center', gap:6, cursor:'pointer',
              }}>{opt.icon}<span style={{fontSize:13, fontWeight:600}}>{opt.l}</span></div>
            ))}
          </div>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Accent color" subtitle="Material You–style dynamic seed."/>
          <div style={{display:'grid', gridTemplateColumns:'repeat(6,1fr)', gap:10}}>
            {seedColors.map((s,i)=>(
              <div key={i} style={{display:'flex', flexDirection:'column', alignItems:'center', gap:6, padding:10, borderRadius:HU_RADIUS.md, border:'2px solid '+(i===0?s.c:t.border), cursor:'pointer'}}>
                <div style={{width:48, height:48, borderRadius:99, background:s.c, boxShadow:`0 4px 14px ${s.c}55`}}/>
                <span style={{fontSize:12, fontWeight:600, color:t.fg}}>{s.n}</span>
              </div>
            ))}
          </div>
          <Divider t={t} style={{margin:'14px 0'}}/>
          <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:14}}>
            <Input t={t} label="Custom seed (HEX)" value="#006FEE"/>
            <Select t={t} label="Density" value="Cozy"/>
          </div>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Display"/>
          <div style={{display:'flex', flexDirection:'column', gap:12}}>
            <Switch t={t} label="Reduce motion"/>
            <Switch t={t} label="High contrast"/>
            <Switch t={t} label="Show photo gallery in item cards" checked color="primary"/>
            <Switch t={t} label="RTL layout (Arabic / Hebrew)"/>
          </div>
        </Card>
      </AccountLayout>
    </Shell>
  );
}

function ScreenAccountSecurity({ t }) {
  return (
    <Shell t={t} active="account"
      breadcrumb={<Breadcrumb t={t} items={['Account','Security']}/>}>
      <AccountLayout t={t} active="security">
        <Card t={t}>
          <CardHeader t={t} title="Password"/>
          <div style={{display:'grid', gridTemplateColumns:'1fr 1fr 1fr', gap:12}}>
            <Input t={t} label="Current password" type="password" value="••••••••" leftIcon={<Icon.lock size={14}/>}/>
            <Input t={t} label="New password"     type="password" leftIcon={<Icon.lock size={14}/>}/>
            <Input t={t} label="Confirm new"      type="password" leftIcon={<Icon.lock size={14}/>}/>
          </div>
          <div style={{display:'flex', justifyContent:'flex-end', marginTop:12}}>
            <Button t={t} color="primary">Update password</Button>
          </div>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Two-factor authentication"
            action={<Chip t={t} color="success" variant="flat">Enabled</Chip>}/>
          <div style={{display:'flex', alignItems:'center', gap:14, padding:14, background:t.content2, borderRadius:HU_RADIUS.md}}>
            <div style={{width:42, height:42, borderRadius:HU_RADIUS.md, background:t.successSoftBg, color:t.successSoftFg, display:'flex', alignItems:'center', justifyContent:'center'}}><Icon.shield size={18}/></div>
            <div style={{flex:1}}>
              <div style={{fontSize:14, fontWeight:700, color:t.fg}}>Authenticator app (TOTP)</div>
              <div style={{fontSize:12.5, color:t.fgMuted}}>Connected to 1Password · added 4 months ago</div>
            </div>
            <Button t={t} variant="bordered" color="default" size="sm">Regenerate recovery codes</Button>
            <Button t={t} variant="bordered" color="danger" size="sm">Disable</Button>
          </div>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Passkeys"
            action={<Button t={t} size="sm" color="primary" variant="flat" leftIcon={<Icon.plus size={14}/>}>Add passkey</Button>}/>
          <div style={{display:'flex', flexDirection:'column', gap:8}}>
            {[
              { n:'MacBook Pro · TouchID', last:'Today, 9:12 AM', icon:<Icon.key size={16}/>, c:'primary' },
              { n:'iPhone 15 · FaceID',    last:'Yesterday, 6:48 PM', icon:<Icon.user size={16}/>, c:'success' },
            ].map((p,i)=>(
              <div key={i} style={{display:'flex', alignItems:'center', gap:12, padding:12, background:t.content2, borderRadius:HU_RADIUS.md}}>
                <div style={{width:36, height:36, borderRadius:HU_RADIUS.sm, background:t[p.c+'SoftBg'], color:t[p.c+'SoftFg'], display:'flex', alignItems:'center', justifyContent:'center'}}>{p.icon}</div>
                <div style={{flex:1}}>
                  <div style={{fontSize:14, fontWeight:600, color:t.fg}}>{p.n}</div>
                  <div style={{fontSize:12, color:t.fgMuted}}>Last used {p.last}</div>
                </div>
                <Button t={t} variant="light" color="danger" size="sm" leftIcon={<Icon.trash size={12}/>}>Remove</Button>
              </div>
            ))}
          </div>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Linked accounts"/>
          <div style={{display:'flex', flexDirection:'column', gap:8}}>
            {[
              { n:'Google', e:'jordan@smith.house', c:true },
              { n:'GitHub', e:'jordans',            c:true },
              { n:'Apple',  e:'—',                  c:false },
            ].map((p,i)=>(
              <div key={i} style={{display:'flex', alignItems:'center', gap:12, padding:12, background:t.content2, borderRadius:HU_RADIUS.md}}>
                <div style={{width:36, height:36, borderRadius:HU_RADIUS.sm, background:t.content3, color:t.fg, display:'flex', alignItems:'center', justifyContent:'center'}}><Icon.link size={16}/></div>
                <div style={{flex:1}}>
                  <div style={{fontSize:14, fontWeight:600, color:t.fg}}>{p.n}</div>
                  <div style={{fontSize:12, color:t.fgMuted}}>{p.c ? p.e : 'Not connected'}</div>
                </div>
                <Button t={t} variant={p.c?'light':'flat'} color={p.c?'danger':'primary'} size="sm">{p.c?'Disconnect':'Connect'}</Button>
              </div>
            ))}
          </div>
        </Card>
      </AccountLayout>
    </Shell>
  );
}

function ScreenAccountApiKeys({ t }) {
  return (
    <Shell t={t} active="account"
      breadcrumb={<Breadcrumb t={t} items={['Account','API keys']}/>}
      rightOnTop={<Button t={t} color="primary" leftIcon={<Icon.plus size={14}/>}>Create key</Button>}>
      <AccountLayout t={t} active="apikeys">
        <Alert t={t} color="primary" icon={<Icon.key size={18}/>}
          title="New key reveal"
          description="Just-generated key — copy it now, you won't see it again."
          action={<>
            <code style={{
              fontFamily:'ui-monospace, Menlo, monospace', fontSize:12,
              background:t.content1, padding:'6px 10px', borderRadius:6, color:t.fg, border:'1px solid '+t.border,
            }}>hoomi_sk_live_8x3M2P9K1q…</code>
            <Button t={t} size="sm" variant="flat" color="primary" leftIcon={<Icon.copy size={12}/>}>Copy</Button>
          </>}/>

        <Card t={t} padded={false}>
          <Table t={t} columns={[
            { title:'Name',     key:'n', render:r=>(<div><div style={{fontWeight:600, color:t.fg}}>{r.n}</div><div style={{fontSize:11.5, color:t.fgMuted, fontFamily:'monospace'}}>{r.id}</div></div>)},
            { title:'Modules',  key:'m', render:r=> (<div style={{display:'flex',gap:4,flexWrap:'wrap'}}>{r.m.map(x=> <Chip key={x} t={t} size="sm" variant="flat" color="default">{x}</Chip>)}</div>) },
            { title:'Created',  key:'c' },
            { title:'Expires',  key:'e' },
            { title:'Last used',key:'lu' },
            { title:'Status',   key:'s', render:r=> r.s==='Active' ? <Chip t={t} size="sm" color="success" variant="dot">{r.s}</Chip> : <Chip t={t} size="sm" color="danger" variant="dot">{r.s}</Chip> },
            { title:'', key:'_', render:()=>(<IconButton t={t} variant="light" size="sm"><Icon.moreH/></IconButton>)},
          ]} rows={[
            { n:'Home Assistant',     id:'hoomi_sk_live_8x3M…', m:['items:r','items:w'],            c:'Apr 2, 2026', e:'never',          lu:'2m ago',   s:'Active' },
            { n:'Backup script',      id:'hoomi_sk_live_K91d…', m:['items:r','locs:r','tags:r'],    c:'Jan 8, 2026', e:'Jul 8, 2026',    lu:'3d ago',   s:'Active' },
            { n:'Old MCP key',        id:'hoomi_sk_live_Eve3…', m:['mcp:r'],                        c:'Aug 12, 2025',e:'Feb 12, 2026',  lu:'2mo ago',  s:'Expired' },
          ]}/>
        </Card>
      </AccountLayout>
    </Shell>
  );
}

// ---------- Admin ----------
const ADMIN_NAV = [
  { key:'settings',      label:'Instance settings', icon:<Icon.cog size={16}/> },
  { key:'users',         label:'Users',             icon:<Icon.users size={16}/> },
  { key:'subs',          label:'Subscriptions',     icon:<Icon.card size={16}/> },
  { key:'collections',   label:'Collections',       icon:<Icon.home size={16}/> },
  { key:'branding',      label:'Branding',          icon:<Icon.brush size={16}/> },
  { key:'auth',          label:'Authentication',    icon:<Icon.shield size={16}/> },
  { key:'ai',            label:'AI / MCP',          icon:<Icon.ai size={16}/> },
  { key:'support',       label:'Support links',     icon:<Icon.help size={16}/> },
  { key:'backup',        label:'Backup & restore',  icon:<Icon.database size={16}/> },
  { key:'unblock',       label:'Unblock requests',  icon:<Icon.alert size={16}/>, badge:3 },
  { key:'modules',       label:'Modules',           icon:<Icon.cube size={16}/> },
  { key:'landing',       label:'Landing page',      icon:<Icon.globe size={16}/> },
];

function AdminLayout({ t, active, children }) {
  return (
    <div style={{display:'flex', gap:18, alignItems:'flex-start'}}>
      <SettingsSidebar t={t} active={active} items={ADMIN_NAV}/>
      <div style={{flex:1, display:'flex', flexDirection:'column', gap:16, minWidth:0}}>{children}</div>
    </div>
  );
}

function ScreenAdminUsers({ t }) {
  return (
    <Shell t={t} active="admin" adminCount={3}
      breadcrumb={<Breadcrumb t={t} items={['Admin','Users']}/>}
      rightOnTop={<Button t={t} color="primary" leftIcon={<Icon.plus size={14}/>}>Add user</Button>}>
      <AdminLayout t={t} active="users">
        <div style={{display:'grid', gridTemplateColumns:'1fr 1fr 1fr 1fr', gap:14}}>
          <StatBlock t={t} label="Total users" value="1,842"  delta="+24"  color="primary"   icon={<Icon.users size={18}/>}/>
          <StatBlock t={t} label="Active 7d"  value="1,103"  delta="+8%"  color="success"   icon={<Icon.zap size={18}/>}/>
          <StatBlock t={t} label="2FA enabled" value="62%"   delta="+3%"  color="secondary" icon={<Icon.shield size={18}/>}/>
          <StatBlock t={t} label="Blocked"    value="14"      color="danger"   icon={<Icon.lock size={18}/>}/>
        </div>

        <Card t={t} padded={false}>
          <div style={{padding:'14px 16px', display:'flex', gap:10, alignItems:'center', borderBottom:'1px solid '+t.divider}}>
            <Input t={t} size="sm" placeholder="Search users…" leftIcon={<Icon.search size={14}/>} style={{maxWidth:300}}/>
            <Select t={t} size="sm" value="All collections"/>
            <Select t={t} size="sm" value="All statuses"/>
          </div>
          <Table t={t} selectable columns={[
            { title:'User', key:'n', render:r=>(
              <div style={{display:'flex',alignItems:'center',gap:10}}>
                <Avatar t={t} name={r.n} size={32} color="primary"/>
                <div>
                  <div style={{fontSize:14, fontWeight:600, color:t.fg, display:'flex', alignItems:'center', gap:6}}>{r.n}{r.su && <Chip t={t} size="sm" color="warning" variant="flat">superuser</Chip>}</div>
                  <div style={{fontSize:12, color:t.fgMuted}}>{r.e}</div>
                </div>
              </div>)},
            { title:'Homes',  key:'h', render:r=>(<div style={{display:'flex',gap:4,flexWrap:'wrap'}}>{r.h.map(x=> <Chip key={x} t={t} size="sm" variant="flat" color="default">{x}</Chip>)}</div>)},
            { title:'Tier',   key:'tier', render:r=> <Chip t={t} size="sm" color={r.tier==='Pro'?'primary':(r.tier==='Household'?'secondary':'default')} variant="flat">{r.tier}</Chip>},
            { title:'2FA',    key:'tfa', render:r=> r.tfa ? <Chip t={t} size="sm" color="success" variant="dot">On</Chip> : <Chip t={t} size="sm" color="warning" variant="dot">Off</Chip>},
            { title:'Joined', key:'jd' },
            { title:'Status', key:'s', render:r=> <Chip t={t} size="sm" color={r.s==='Active'?'success':(r.s==='Pending'?'warning':'danger')} variant="flat">{r.s}</Chip>},
            { title:'', key:'_', render:()=>(<IconButton t={t} variant="light" size="sm"><Icon.moreH/></IconButton>)},
          ]} rows={[
            { n:'Jordan Smith',   e:'jordan@smith.house', h:['Smith House'],            tier:'Pro',       tfa:true,  jd:'Mar 2, 2023',  s:'Active', su:true },
            { n:'Sam Park',       e:'sam@smith.house',    h:['Smith House','Lake Cabin'],tier:'Pro',       tfa:true,  jd:'Apr 18, 2023', s:'Active' },
            { n:'Alex Chen',      e:'alex@smith.house',   h:['Smith House'],            tier:'Free',      tfa:false, jd:'Jun 4, 2023',  s:'Active' },
            { n:'Maria Lopez',    e:'maria@example.com',  h:['Lopez House'],            tier:'Household', tfa:true,  jd:'Jan 12, 2025', s:'Active' },
            { n:'Test User',      e:'test@example.com',   h:['—'],                      tier:'Free',      tfa:false, jd:'May 4, 2026',  s:'Pending' },
            { n:'Spammer',        e:'spam42@xn--bad.com', h:['—'],                      tier:'Free',      tfa:false, jd:'Apr 20, 2026', s:'Blocked' },
          ]}/>
          <div style={{display:'flex', alignItems:'center', justifyContent:'space-between', padding:'12px 16px', borderTop:'1px solid '+t.divider}}>
            <div style={{fontSize:13, color:t.fgMuted}}>Showing 1–6 of 1,842 users</div>
            <Pagination t={t} page={1} total={20}/>
          </div>
        </Card>
      </AdminLayout>
    </Shell>
  );
}

function ScreenAdminSubs({ t }) {
  return (
    <Shell t={t} active="admin" adminCount={3}
      breadcrumb={<Breadcrumb t={t} items={['Admin','Subscriptions']}/>}>
      <AdminLayout t={t} active="subs">
        <Card t={t}>
          <CardHeader t={t} title="Tier configuration"
            action={<Button t={t} size="sm" color="primary" leftIcon={<Icon.plus size={14}/>}>New tier</Button>}/>
          <div style={{display:'grid', gridTemplateColumns:'repeat(3,1fr)', gap:14}}>
            {[
              { n:'Free',       slug:'free',  price:'$0',  active:true, members:1, storage:'200 MB', collections:1, ai:0,    color:'default' },
              { n:'Pro',        slug:'pro',   price:'$9',  active:true, members:6, storage:'10 GB',  collections:3, ai:1000, color:'primary',  featured:true },
              { n:'Household',  slug:'house', price:'$19', active:true, members:'∞', storage:'50 GB', collections:'∞', ai:5000, color:'secondary' },
            ].map((tier,i)=>(
              <Card t={t} key={i} style={{border: tier.featured ? `2px solid ${t.primary}` : '1px solid '+t.border}}>
                <div style={{display:'flex', alignItems:'flex-start', justifyContent:'space-between'}}>
                  <div>
                    <div style={{fontSize:11.5, fontWeight:700, color:t.fgMuted, letterSpacing:'.08em', textTransform:'uppercase'}}>{tier.slug}</div>
                    <div style={{fontSize:24, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>{tier.n}</div>
                    <div style={{fontSize:24, fontWeight:800, color: tier.featured ? t.primary : t.fg, marginTop:4}}>{tier.price}<span style={{fontSize:12, color:t.fgMuted, fontWeight:500}}> / month</span></div>
                  </div>
                  <Switch t={t} checked={tier.active} color="success"/>
                </div>
                <Divider t={t} style={{margin:'12px 0'}}/>
                <div style={{display:'flex', flexDirection:'column', gap:8, fontSize:13, color:t.fg}}>
                  <div style={{display:'flex', justifyContent:'space-between'}}><span style={{color:t.fgMuted}}>Members</span><b>{tier.members}</b></div>
                  <div style={{display:'flex', justifyContent:'space-between'}}><span style={{color:t.fgMuted}}>Collections</span><b>{tier.collections}</b></div>
                  <div style={{display:'flex', justifyContent:'space-between'}}><span style={{color:t.fgMuted}}>Storage</span><b>{tier.storage}</b></div>
                  <div style={{display:'flex', justifyContent:'space-between'}}><span style={{color:t.fgMuted}}>AI calls / mo</span><b>{tier.ai}</b></div>
                </div>
                <Divider t={t} style={{margin:'12px 0'}}/>
                <Button t={t} size="sm" variant="flat" color={tier.color} fullWidth leftIcon={<Icon.edit size={14}/>}>Edit tier</Button>
              </Card>
            ))}
          </div>
        </Card>

        <Card t={t} padded={false}>
          <div style={{padding:'14px 16px', display:'flex', alignItems:'center', gap:10, borderBottom:'1px solid '+t.divider}}>
            <div style={{flex:1}}>
              <div style={{fontSize:14, fontWeight:700, color:t.fg}}>User subscriptions</div>
              <div style={{fontSize:12, color:t.fgMuted}}>1,842 users · 412 paid · 18 Stripe-managed</div>
            </div>
            <Input t={t} size="sm" placeholder="Search…" leftIcon={<Icon.search size={14}/>} style={{maxWidth:240}}/>
            <Button t={t} size="sm" variant="bordered" leftIcon={<Icon.download size={14}/>}>Export</Button>
            <Button t={t} size="sm" color="primary" variant="flat">Bulk assign…</Button>
          </div>
          <Table t={t} columns={[
            { title:'User',     key:'u', render:r=>(<div style={{display:'flex',alignItems:'center',gap:10}}><Avatar t={t} name={r.u} size={28}/><span style={{fontWeight:600}}>{r.u}</span></div>) },
            { title:'Tier',     key:'tier', render:r=> <Chip t={t} size="sm" color={r.tier==='Pro'?'primary':(r.tier==='Household'?'secondary':'default')} variant="flat">{r.tier}</Chip>},
            { title:'Source',   key:'src', render:r=> <Chip t={t} size="sm" variant="dot" color={r.src==='Stripe'?'success':'default'}>{r.src}</Chip>},
            { title:'Expires',  key:'exp' },
            { title:'Notes',    key:'notes', render:r=><span style={{color:t.fgMuted}}>{r.notes}</span>},
            { title:'', key:'_', render:()=>(<IconButton t={t} variant="light" size="sm"><Icon.moreH/></IconButton>)},
          ]} rows={[
            { u:'Jordan Smith', tier:'Pro',       src:'Stripe', exp:'Jun 12, 2026', notes:'Founding member' },
            { u:'Sam Park',     tier:'Pro',       src:'Stripe', exp:'Jun 12, 2026', notes:'Same household' },
            { u:'Maria Lopez',  tier:'Household', src:'Admin',  exp:'Never',        notes:'Beta tester · comp' },
            { u:'Alex Chen',    tier:'Free',      src:'Admin',  exp:'—',            notes:'' },
          ]}/>
        </Card>
      </AdminLayout>
    </Shell>
  );
}

function ScreenAdminModules({ t }) {
  const modules = [
    { n:'Items & Inventory', d:'Core item tracking, photos, attachments.', en:true,  ver:'1.4.2', latest:'1.4.2', icon:<Icon.box size={18}/>, c:'primary' },
    { n:'Maintenance',       d:'Scheduled tasks, calendar, recurring.',    en:true,  ver:'0.8.1', latest:'0.9.0', icon:<Icon.wrench size={18}/>, c:'warning', warn:'Update available' },
    { n:'Lending',           d:'Track items lent to friends and family.',  en:true,  ver:'1.0.0', latest:'1.0.0', icon:<Icon.users size={18}/>, c:'success' },
    { n:'Reports',           d:'Insurance, BOM, label generation.',        en:true,  ver:'1.2.0', latest:'1.2.0', icon:<Icon.report size={18}/>, c:'secondary' },
    { n:'AI / MCP',          d:'Model Context Protocol bridge for items.', en:false, ver:'0.3.0', latest:'0.4.1', icon:<Icon.ai size={18}/>,    c:'secondary', warn:'Beta' },
    { n:'Pantry',            d:'Track perishables and low-stock alerts.',  en:false, ver:'—',     latest:'0.6.0', icon:<Icon.archive size={18}/>, c:'success', lock:true },
    { n:'Recipes',           d:'Connect ingredients to pantry items.',     en:false, ver:'—',     latest:'0.6.0', icon:<Icon.fileText size={18}/>, c:'warning', lock:true },
    { n:'3D Printing',       d:'Track filament spools, prints, parts.',    en:false, ver:'—',     latest:'0.4.0', icon:<Icon.cube size={18}/>, c:'primary', lock:true },
  ];
  return (
    <Shell t={t} active="admin" adminCount={3}
      breadcrumb={<Breadcrumb t={t} items={['Admin','Modules']}/>}>
      <AdminLayout t={t} active="modules">
        <Alert t={t} color="primary" icon={<Icon.refresh size={18}/>}
          title="Hoomi v1.18 is available"
          description="Update brings new maintenance cron, RTL fixes, and faster image thumbnails."
          action={<Button t={t} size="sm" color="primary">View release notes</Button>}/>

        <div style={{display:'grid', gridTemplateColumns:'repeat(2,1fr)', gap:14}}>
          {modules.map((m,i)=>(
            <Card t={t} key={i}>
              <div style={{display:'flex', gap:14, alignItems:'flex-start'}}>
                <div style={{
                  width:44, height:44, borderRadius:HU_RADIUS.md,
                  background:t[m.c+'SoftBg'], color:t[m.c+'SoftFg'],
                  display:'inline-flex', alignItems:'center', justifyContent:'center',
                }}>{m.icon}</div>
                <div style={{flex:1, minWidth:0}}>
                  <div style={{display:'flex', alignItems:'center', gap:8, justifyContent:'space-between'}}>
                    <div style={{fontSize:15, fontWeight:700, color:t.fg, letterSpacing:'-0.01em', display:'inline-flex', alignItems:'center', gap:6}}>
                      {m.n}
                      {m.lock && <Icon.lock size={13} stroke={t.fgMuted}/>}
                    </div>
                    <Switch t={t} checked={m.en} color={m.c} size="sm"/>
                  </div>
                  <div style={{fontSize:12.5, color:t.fgMuted, marginTop:4}}>{m.d}</div>
                  <div style={{display:'flex', gap:6, alignItems:'center', marginTop:10}}>
                    <Chip t={t} size="sm" variant="flat" color="default">v{m.ver}</Chip>
                    {m.ver !== m.latest && <Chip t={t} size="sm" variant="flat" color="warning">↑ {m.latest}</Chip>}
                    {m.warn && <Chip t={t} size="sm" variant="flat" color={m.lock?'default':'warning'}>{m.warn}</Chip>}
                    {m.lock && <Chip t={t} size="sm" variant="flat" color="default">Pro+</Chip>}
                  </div>
                </div>
              </div>
            </Card>
          ))}
        </div>
      </AdminLayout>
    </Shell>
  );
}

function ScreenAdminBackup({ t }) {
  return (
    <Shell t={t} active="admin" adminCount={3}
      breadcrumb={<Breadcrumb t={t} items={['Admin','Backup & restore']}/>}>
      <AdminLayout t={t} active="backup">
        <Tabs t={t} variant="solid" active="export"
          items={[{key:'export',label:'Export'},{key:'import',label:'Import'},{key:'schedule',label:'Schedules'}]}/>

        <Card t={t}>
          <CardHeader t={t} title="Active job · backup-2026-05-17"
            action={<Chip t={t} color="primary" variant="flat">Running</Chip>}/>
          <Progress t={t} label="Compressing collections" valueLabel="63% · ETA 1 min" value={63} color="primary"/>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="New export"
            action={<Button t={t} color="primary" leftIcon={<Icon.download size={14}/>}>Start export</Button>}/>
          <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:14}}>
            <div>
              <label style={{fontSize:13, fontWeight:600, color:t.fg}}>Modules</label>
              <div style={{display:'flex', flexDirection:'column', gap:8, marginTop:8}}>
                {['Items & attachments','Locations','Tags','Templates','Maintenance','Lending','Activity log'].map((m,i)=>(
                  <Checkbox key={m} t={t} label={m} checked={i<5}/>
                ))}
              </div>
            </div>
            <div>
              <label style={{fontSize:13, fontWeight:600, color:t.fg}}>Options</label>
              <div style={{display:'flex', flexDirection:'column', gap:8, marginTop:8}}>
                <Switch t={t} label="Include attachments (recommended)" checked/>
                <Switch t={t} label="Encrypt archive"/>
                <Switch t={t} label="Verify after writing"/>
              </div>
              <Select t={t} label="Destination" value="Local download" style={{marginTop:14}}/>
            </div>
          </div>
        </Card>

        <Card t={t} padded={false}>
          <div style={{padding:'14px 16px', borderBottom:'1px solid '+t.divider}}>
            <div style={{fontSize:14, fontWeight:700, color:t.fg}}>Existing backups</div>
            <div style={{fontSize:12, color:t.fgMuted}}>Local · S3 (encrypted)</div>
          </div>
          <Table t={t} columns={[
            { title:'Archive', key:'n', render:r=>(<div style={{display:'flex',alignItems:'center',gap:10}}><Icon.database size={16} stroke={t.fgMuted}/><span style={{fontFamily:'ui-monospace, Menlo, monospace', fontWeight:600}}>{r.n}</span></div>) },
            { title:'Created', key:'c' },
            { title:'Size',    key:'s', align:'right', render:r=><span style={{fontWeight:600}}>{r.s}</span>},
            { title:'Modules', key:'m', render:r=>(<div style={{display:'flex',gap:4,flexWrap:'wrap'}}>{r.m.map(x=> <Chip key={x} t={t} size="sm" variant="flat" color="default">{x}</Chip>)}</div>)},
            { title:'Destination', key:'d', render:r=> <Chip t={t} size="sm" variant="dot" color={r.d==='S3'?'success':'primary'}>{r.d}</Chip> },
            { title:'', key:'_', render:()=>(<div style={{display:'flex',gap:4}}><IconButton t={t} variant="light" size="sm"><Icon.download/></IconButton><IconButton t={t} variant="light" size="sm"><Icon.trash/></IconButton></div>)},
          ]} rows={[
            { n:'backup-2026-05-16T03-00.zip', c:'10h ago',   s:'1.2 GB', m:['items','locs','tags','maint'], d:'S3' },
            { n:'backup-2026-05-15T03-00.zip', c:'1d ago',    s:'1.2 GB', m:['items','locs','tags','maint'], d:'S3' },
            { n:'backup-2026-05-14T03-00.zip', c:'2d ago',    s:'1.2 GB', m:['items','locs','tags','maint'], d:'Local' },
            { n:'backup-2026-05-13T03-00.zip', c:'3d ago',    s:'1.2 GB', m:['items','locs','tags','maint'], d:'Local' },
          ]}/>
        </Card>
      </AdminLayout>
    </Shell>
  );
}

function ScreenAdminUnblock({ t }) {
  return (
    <Shell t={t} active="admin" adminCount={3}
      breadcrumb={<Breadcrumb t={t} items={['Admin','Unblock requests']}/>}>
      <AdminLayout t={t} active="unblock">
        <Tabs t={t} variant="solid" active="pending"
          items={[{key:'pending',label:'Pending', count:3},{key:'approved',label:'Approved', count:18},{key:'denied',label:'Denied', count:7}]}/>

        <div style={{display:'flex', flexDirection:'column', gap:12}}>
          {[
            { n:'Maria Lopez',     e:'maria@example.com', d:'2 days ago', msg:'Looks like a false positive. I switched ISPs last week and my IP triggered the rate-limit. Please review — I run the Lopez household collection with 312 items.' },
            { n:'Test User',       e:'test@example.com',  d:'5 days ago', msg:'I locked myself out after 5 failed 2FA attempts trying to onboard my partner. Can you reset my 2FA?' },
            { n:'Jordan Yamaguchi', e:'jordan.y@example.com', d:'1 week ago', msg:'Account flagged after I imported 4,000 items from CSV — they were all legit (estate inventory).' },
          ].map((r,i)=>(
            <Card t={t} key={i}>
              <div style={{display:'flex', gap:14}}>
                <Avatar t={t} name={r.n} size={42}/>
                <div style={{flex:1}}>
                  <div style={{display:'flex', alignItems:'center', justifyContent:'space-between'}}>
                    <div>
                      <div style={{fontSize:14, fontWeight:700, color:t.fg}}>{r.n}</div>
                      <div style={{fontSize:12, color:t.fgMuted}}>{r.e} · requested {r.d}</div>
                    </div>
                    <Chip t={t} color="warning" variant="flat">Pending</Chip>
                  </div>
                  <div style={{fontSize:13.5, color:t.fg, marginTop:10, padding:12, background:t.content2, borderRadius:HU_RADIUS.md, lineHeight:1.55}}>
                    {r.msg}
                  </div>
                  <div style={{display:'flex', justifyContent:'flex-end', gap:6, marginTop:10}}>
                    <Button t={t} variant="bordered" color="danger" size="sm" leftIcon={<Icon.x size={14}/>}>Deny</Button>
                    <Button t={t} color="success" size="sm" leftIcon={<Icon.check size={14}/>}>Approve</Button>
                  </div>
                </div>
              </div>
            </Card>
          ))}
        </div>
      </AdminLayout>
    </Shell>
  );
}

function ScreenAdminLanding({ t }) {
  return (
    <Shell t={t} active="admin" adminCount={3}
      breadcrumb={<Breadcrumb t={t} items={['Admin','Landing page']}/>}
      rightOnTop={<>
        <Tabs t={t} variant="solid" size="sm" active="visual"
          items={[{key:'visual',label:'Visual',icon:<Icon.brush size={14}/>},{key:'code',label:'Code',icon:<Icon.fileText size={14}/>}]}/>
        <Button t={t} variant="bordered" color="default" leftIcon={<Icon.eye size={14}/>}>Preview</Button>
        <Button t={t} color="primary" leftIcon={<Icon.check size={14}/>}>Publish</Button>
      </>}>
      <AdminLayout t={t} active="landing">
        <Card t={t}>
          <CardHeader t={t} title="Hero section"/>
          <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:14}}>
            <Input t={t} label="Title" value="Track every thing in your home."/>
            <Input t={t} label="CTA text" value="Start free"/>
            <Textarea t={t} label="Subtitle" rows={2} value="The inventory app for households that take pride in their tools, kitchens, and gear."/>
            <Input t={t} label="CTA link" value="/subscribe"/>
          </div>
        </Card>
        <Card t={t}>
          <CardHeader t={t} title="Features"
            action={<Button t={t} size="sm" color="primary" variant="flat" leftIcon={<Icon.plus size={14}/>}>Add feature</Button>}/>
          <div style={{display:'flex', flexDirection:'column', gap:8}}>
            {[
              { i:'shield', t:'Warranty pulse',  d:'Stop missing manufacturer warranties.' },
              { i:'qr',     t:'Asset labels',     d:'Print QR labels for every shelf and bin.' },
              { i:'users',  t:'Shared homes',     d:'Bring family in. Roles and permissions built in.' },
              { i:'ai',     t:'AI / MCP',         d:'Bridge your inventory to your AI agent.' },
            ].map((f,i)=>(
              <div key={i} style={{display:'flex', alignItems:'center', gap:12, padding:'10px 12px', background:t.content2, borderRadius:HU_RADIUS.md}}>
                <div style={{width:34, height:34, background:t.content3, borderRadius:HU_RADIUS.sm, display:'flex',alignItems:'center',justifyContent:'center', color:t.fg}}>{Icon[f.i] && Icon[f.i]({size:16})}</div>
                <div style={{flex:1}}>
                  <div style={{fontSize:14, fontWeight:600, color:t.fg}}>{f.t}</div>
                  <div style={{fontSize:12, color:t.fgMuted}}>{f.d}</div>
                </div>
                <IconButton t={t} variant="light" size="sm"><Icon.edit/></IconButton>
                <IconButton t={t} variant="light" size="sm"><Icon.trash/></IconButton>
              </div>
            ))}
          </div>
        </Card>
        <Card t={t}>
          <CardHeader t={t} title="CTA section"/>
          <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:14}}>
            <Input t={t} label="Heading"     value="Stop guessing what you own."/>
            <Input t={t} label="Subheading"  value="Free during the beta. No card required."/>
            <Input t={t} label="Button text" value="Create your home"/>
            <Input t={t} label="Button link" value="/login?mode=register"/>
          </div>
        </Card>
      </AdminLayout>
    </Shell>
  );
}

Object.assign(window, {
  SettingsSidebar, COLLECTION_NAV, SettingsLayout,
  ScreenSettingsGeneral, ScreenSettingsMembers, ScreenSettingsRoles,
  ScreenSettingsTools, ScreenSettingsSubscription,
  ACCOUNT_NAV, AccountLayout,
  ScreenAccountProfile, ScreenAccountAppearance, ScreenAccountSecurity, ScreenAccountApiKeys,
  ADMIN_NAV, AdminLayout,
  ScreenAdminUsers, ScreenAdminSubs, ScreenAdminModules, ScreenAdminBackup, ScreenAdminUnblock, ScreenAdminLanding,
});
