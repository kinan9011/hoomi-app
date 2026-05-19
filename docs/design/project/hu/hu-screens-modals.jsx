// Modal / dialog screens — shown over a dimmed page

function ModalShell({ t, children, w=520 }) {
  return (
    <div style={{
      position:'absolute', inset:0,
      background: t.mode==='dark' ? 'rgba(0,0,0,0.65)' : 'rgba(0,0,0,0.40)',
      display:'flex', alignItems:'center', justifyContent:'center', padding:24, backdropFilter:'blur(4px)',
    }}>
      <div style={{
        width:w, maxWidth:'100%', background:t.content1, borderRadius:HU_RADIUS.lg,
        boxShadow:'0 24px 60px rgba(0,0,0,0.32)', border:'1px solid '+t.border,
        display:'flex', flexDirection:'column', maxHeight:'92%', overflow:'hidden',
      }}>{children}</div>
    </div>
  );
}

function ModalBackdrop({ t, children }) {
  // background shell to render behind a modal
  return (
    <div style={{position:'relative', width:'100%', height:'100%'}}>
      <div style={{position:'absolute', inset:0, overflow:'hidden'}}>
        {children}
      </div>
    </div>
  );
}

function ScreenItemCreate({ t }) {
  return (
    <ModalBackdrop t={t}>
      <ScreenHome t={t}/>
      <ModalShell t={t} w={760}>
        <div style={{padding:'18px 22px', borderBottom:'1px solid '+t.divider, display:'flex', alignItems:'center', justifyContent:'space-between'}}>
          <div>
            <h2 style={{margin:0, fontSize:18, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>New item</h2>
            <div style={{fontSize:12.5, color:t.fgMuted, marginTop:2}}>Quick add · Cmd-Shift-1</div>
          </div>
          <div style={{display:'flex', gap:6}}>
            <Button t={t} variant="bordered" size="sm" leftIcon={<Icon.qr size={14}/>}>Scan</Button>
            <Button t={t} variant="bordered" size="sm" leftIcon={<Icon.camera size={14}/>}>Camera</Button>
            <Button t={t} variant="bordered" size="sm" leftIcon={<Icon.template size={14}/>}>Template</Button>
            <IconButton t={t} variant="light" size="sm"><Icon.x/></IconButton>
          </div>
        </div>
        <div style={{padding:22, overflow:'auto', display:'flex', flexDirection:'column', gap:14}}>
          <Alert t={t} color="warning" icon={<Icon.alert size={16}/>}
            title="Possible duplicate"
            description={`"DeWalt drill" already exists in Garage · Shelf 2.`}
            action={<Button t={t} size="sm" variant="flat" color="warning">Open existing</Button>}/>
          <div style={{display:'grid', gridTemplateColumns:'140px 1fr', gap:16, alignItems:'flex-start'}}>
            <ImgPlaceholder t={t} label="photo" height={140}/>
            <div style={{display:'flex', flexDirection:'column', gap:12}}>
              <Input t={t} label="Name" placeholder="What is it?"/>
              <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:10}}>
                <Select t={t} label="Location" value="Garage · Shelf 2"/>
                <Input  t={t} label="Quantity" value="1"/>
              </div>
              <div style={{display:'grid', gridTemplateColumns:'1fr 1fr 1fr', gap:10}}>
                <Select t={t} label="Type" value="Durable"/>
                <Select t={t} label="Condition" value="New"/>
                <Select t={t} label="Parent item" value="— none —"/>
              </div>
              <div>
                <label style={{fontSize:13, fontWeight:600, color:t.fg, display:'block', marginBottom:6}}>Tags</label>
                <div style={{
                  display:'flex', alignItems:'center', flexWrap:'wrap', gap:6,
                  padding:'8px 10px', background:t.content2, borderRadius:HU_RADIUS.md, minHeight:42,
                }}>
                  <Chip t={t} color="primary" variant="flat" onClose={()=>{}}>tools</Chip>
                  <span style={{fontSize:13, color:t.fgMuted}}>+ Add a tag…</span>
                </div>
              </div>
            </div>
          </div>
        </div>
        <div style={{padding:'14px 22px', borderTop:'1px solid '+t.divider, display:'flex', justifyContent:'space-between', alignItems:'center', background:t.content2}}>
          <Switch t={t} label="Open detail after create" size="sm"/>
          <div style={{display:'flex', gap:8}}>
            <Button t={t} variant="light">Cancel</Button>
            <Button t={t} variant="flat" color="primary">Create & add another</Button>
            <Button t={t} color="primary" leftIcon={<Icon.check size={14}/>}>Create item</Button>
          </div>
        </div>
      </ModalShell>
    </ModalBackdrop>
  );
}

function ScreenQuickMenu({ t }) {
  return (
    <ModalBackdrop t={t}>
      <ScreenHome t={t}/>
      <ModalShell t={t} w={620}>
        <div style={{padding:'14px 18px', borderBottom:'1px solid '+t.divider, display:'flex', alignItems:'center', gap:10}}>
          <Icon.search size={16} stroke={t.fgMuted}/>
          <input placeholder="Type a command, search, or paste an asset ID…" autoFocus
            style={{flex:1, border:0, outline:'none', background:'transparent', color:t.fg, fontSize:15, fontFamily:'inherit'}}/>
          <Kbd t={t}>esc</Kbd>
        </div>
        <div style={{padding:'8px 0', overflow:'auto'}}>
          {[
            { h:'Quick create', items:[
              { i:<Icon.plus  size={16}/>, n:'New item',     k:'⇧ 1' },
              { i:<Icon.tag   size={16}/>, n:'New tag',      k:'⇧ 2' },
              { i:<Icon.pin   size={16}/>, n:'New location', k:'⇧ 3' },
              { i:<Icon.qr    size={16}/>, n:'Open scanner', k:'⇧ S' },
            ]},
            { h:'Navigate', items:[
              { i:<Icon.home   size={16}/>, n:'Home dashboard',    k:'G H' },
              { i:<Icon.box    size={16}/>, n:'Items',             k:'G I' },
              { i:<Icon.calendar size={16}/>, n:'Calendar',        k:'G C' },
              { i:<Icon.cog    size={16}/>, n:'Collection settings', k:'G S' },
            ]},
            { h:'Recent items', items:[
              { i:<Icon.wrench size={16}/>, n:'DeWalt 20V Max XR drill kit', k:'#DW20-XR' },
              { i:<Icon.zap    size={16}/>, n:'LG OLED C3 65″',              k:'#LG-OLED' },
            ]},
          ].map((sect,k)=>(
            <div key={k}>
              <div style={{padding:'6px 16px', fontSize:11, color:t.fgMuted, fontWeight:700, letterSpacing:'.08em', textTransform:'uppercase'}}>{sect.h}</div>
              {sect.items.map((it,i)=>(
                <div key={i} style={{
                  display:'flex', alignItems:'center', gap:12, padding:'8px 16px',
                  background: k===0 && i===0 ? t.primarySoftBg : 'transparent',
                  color: k===0 && i===0 ? t.primarySoftFg : t.fg,
                }}>
                  <span style={{display:'inline-flex'}}>{it.i}</span>
                  <span style={{flex:1, fontSize:14, fontWeight:500}}>{it.n}</span>
                  <Kbd t={t}>{it.k}</Kbd>
                </div>
              ))}
            </div>
          ))}
        </div>
        <div style={{padding:'10px 14px', borderTop:'1px solid '+t.divider, background:t.content2, fontSize:12, color:t.fgMuted, display:'flex', gap:14}}>
          <span><Kbd t={t}>↑</Kbd> <Kbd t={t}>↓</Kbd> Navigate</span>
          <span><Kbd t={t}>⏎</Kbd> Select</span>
          <span><Kbd t={t}>esc</Kbd> Close</span>
        </div>
      </ModalShell>
    </ModalBackdrop>
  );
}

function ScreenScanner({ t }) {
  return (
    <ModalBackdrop t={t}>
      <ScreenItemsTable t={t}/>
      <ModalShell t={t} w={520}>
        <div style={{padding:'18px 22px', borderBottom:'1px solid '+t.divider, display:'flex', alignItems:'center', justifyContent:'space-between'}}>
          <h2 style={{margin:0, fontSize:18, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>Scanner</h2>
          <IconButton t={t} variant="light" size="sm"><Icon.x/></IconButton>
        </div>
        <div style={{padding:24, display:'flex', flexDirection:'column', alignItems:'center', gap:14}}>
          <div style={{
            width:380, height:280, borderRadius:HU_RADIUS.md, position:'relative',
            background:'linear-gradient(180deg, #14161a 0%, #0a0c0f 100%)', overflow:'hidden',
          }}>
            {/* fake camera feed */}
            <div style={{position:'absolute', inset:0, background:
              'radial-gradient(circle at 30% 40%, rgba(0,111,238,0.18) 0%, transparent 60%), repeating-linear-gradient(0deg, rgba(255,255,255,0.04) 0 2px, transparent 2px 4px)',
            }}/>
            {/* viewfinder corners */}
            {[[20,20,'TL'],[20,'auto','TR'],[ 'auto',20,'BL'],['auto','auto','BR']].map((c,i)=>{
              const isT = i<2, isL = (i%2===0);
              return (
                <div key={i} style={{
                  position:'absolute',
                  top: isT?20:'auto', bottom:!isT?20:'auto',
                  left: isL?20:'auto', right:!isL?20:'auto',
                  width:36, height:36, borderTop:isT?'3px solid '+t.primary:'none', borderBottom:!isT?'3px solid '+t.primary:'none',
                  borderLeft:isL?'3px solid '+t.primary:'none', borderRight:!isL?'3px solid '+t.primary:'none',
                  borderRadius:6,
                }}/>
              );
            })}
            {/* scan bar */}
            <div style={{
              position:'absolute', left:30, right:30, top:'50%',
              height:2, background: `linear-gradient(90deg, transparent, ${t.primary}, transparent)`,
              boxShadow:`0 0 14px ${t.primary}`,
            }}/>
            <div style={{position:'absolute', bottom:14, left:0, right:0, textAlign:'center', color:'#fff', fontFamily:'ui-monospace, Menlo, monospace', fontSize:12, opacity:0.9}}>
              Align a QR or barcode in frame…
            </div>
          </div>
          <div style={{display:'flex', gap:6}}>
            <Chip t={t} variant="dot" color="success">Camera ready</Chip>
            <Chip t={t} variant="flat" color="primary">QR · UPC · EAN</Chip>
          </div>
        </div>
        <div style={{padding:'14px 22px', borderTop:'1px solid '+t.divider, display:'flex', gap:8, justifyContent:'space-between', alignItems:'center', background:t.content2}}>
          <div style={{fontSize:12.5, color:t.fgMuted}}>Or paste an Asset ID below to look up.</div>
          <div style={{display:'flex', gap:8}}>
            <Input t={t} size="sm" placeholder="#ASSET…" style={{width:160}}/>
            <Button t={t} size="sm" color="primary">Look up</Button>
          </div>
        </div>
      </ModalShell>
    </ModalBackdrop>
  );
}

function ScreenLendDialog({ t }) {
  return (
    <ModalBackdrop t={t}>
      <ScreenItemDetail t={t}/>
      <ModalShell t={t} w={480}>
        <div style={{padding:'18px 22px', borderBottom:'1px solid '+t.divider, display:'flex', alignItems:'center', justifyContent:'space-between'}}>
          <div>
            <h2 style={{margin:0, fontSize:18, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>Lend item</h2>
            <div style={{fontSize:12.5, color:t.fgMuted, marginTop:2}}>DeWalt 20V Max XR drill kit</div>
          </div>
          <IconButton t={t} variant="light" size="sm"><Icon.x/></IconButton>
        </div>
        <div style={{padding:22, display:'flex', flexDirection:'column', gap:14}}>
          <Input t={t} label="Borrower" placeholder="Name or email" leftIcon={<Icon.user size={14}/>}/>
          <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:10}}>
            <Input t={t} label="Lent date"     value="2026-05-17"  leftIcon={<Icon.calendar size={14}/>}/>
            <Input t={t} label="Expected back" value="2026-05-24"  leftIcon={<Icon.calendar size={14}/>}/>
          </div>
          <Textarea t={t} label="Notes" placeholder="What is it for?" rows={3}/>
          <Switch t={t} label="Remind me 1 day before due"/>
        </div>
        <div style={{padding:'14px 22px', borderTop:'1px solid '+t.divider, display:'flex', justifyContent:'flex-end', gap:8, background:t.content2}}>
          <Button t={t} variant="light">Cancel</Button>
          <Button t={t} color="primary" leftIcon={<Icon.send size={14}/>}>Lend item</Button>
        </div>
      </ModalShell>
    </ModalBackdrop>
  );
}

function ScreenConfirmDelete({ t }) {
  return (
    <ModalBackdrop t={t}>
      <ScreenItemsTable t={t}/>
      <ModalShell t={t} w={440}>
        <div style={{padding:24, display:'flex', flexDirection:'column', alignItems:'center', textAlign:'center', gap:10}}>
          <div style={{width:56, height:56, borderRadius:99, background:t.dangerSoftBg, color:t.danger, display:'inline-flex', alignItems:'center', justifyContent:'center'}}>
            <Icon.alert size={24}/>
          </div>
          <h2 style={{margin:0, fontSize:20, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>Delete 3 items?</h2>
          <div style={{fontSize:13.5, color:t.fgMuted, lineHeight:1.55, maxWidth:340}}>
            This will move 3 items to the trash. They can be restored from <b>Settings → Trash</b> for the next 30 days.
          </div>
          <Card t={t} padded={false} style={{padding:12, marginTop:6, background:t.content2, border:'none', width:'100%', textAlign:'left'}}>
            <div style={{fontSize:13, color:t.fg, fontWeight:600}}>Selected:</div>
            <div style={{fontSize:12.5, color:t.fgMuted, marginTop:4}}>· DeWalt 20V Max XR drill kit</div>
            <div style={{fontSize:12.5, color:t.fgMuted}}>· KitchenAid stand mixer</div>
            <div style={{fontSize:12.5, color:t.fgMuted}}>· Bosch 800 dishwasher</div>
          </Card>
        </div>
        <div style={{padding:'14px 22px', borderTop:'1px solid '+t.divider, display:'flex', justifyContent:'flex-end', gap:8, background:t.content2}}>
          <Button t={t} variant="light">Cancel</Button>
          <Button t={t} color="danger" leftIcon={<Icon.trash size={14}/>}>Delete 3 items</Button>
        </div>
      </ModalShell>
    </ModalBackdrop>
  );
}

function ScreenBarcodeLookup({ t }) {
  return (
    <ModalBackdrop t={t}>
      <ScreenItemsTable t={t}/>
      <ModalShell t={t} w={620}>
        <div style={{padding:'18px 22px', borderBottom:'1px solid '+t.divider, display:'flex', alignItems:'center', justifyContent:'space-between'}}>
          <h2 style={{margin:0, fontSize:18, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>Barcode lookup</h2>
          <IconButton t={t} variant="light" size="sm"><Icon.x/></IconButton>
        </div>
        <div style={{padding:22}}>
          <Input t={t} placeholder="Paste a UPC / EAN / GTIN…" value="0885909950409" leftIcon={<Icon.qr size={14}/>}/>
          <div style={{fontSize:11.5, color:t.fgMuted, marginTop:6}}>Searching openfoodfacts, upcitemdb, manufacturer DBs…</div>

          <Divider t={t} style={{margin:'18px 0'}}/>

          <div style={{fontSize:12, fontWeight:700, color:t.fgMuted, letterSpacing:'.08em', textTransform:'uppercase'}}>3 results</div>
          <div style={{display:'flex', flexDirection:'column', gap:8, marginTop:8}}>
            {[
              { n:'Apple AirPods Pro (2nd gen)', m:'Apple', s:'Audio · headphones', sel:true },
              { n:'AirPods Pro · USB-C charging case', m:'Apple', s:'Audio · accessories', sel:false },
              { n:'AirPods Pro · Lightning (2022)', m:'Apple', s:'Audio · headphones', sel:false },
            ].map((r,i)=>(
              <div key={i} style={{
                display:'flex', alignItems:'center', gap:12, padding:12,
                background: r.sel ? t.primarySoftBg : t.content2,
                border:'1px solid '+(r.sel ? t.primary : 'transparent'),
                borderRadius:HU_RADIUS.md,
              }}>
                <ImgPlaceholder t={t} label="upc" width={50} height={50}/>
                <div style={{flex:1}}>
                  <div style={{fontSize:14, fontWeight:600, color:t.fg}}>{r.n}</div>
                  <div style={{fontSize:12, color:t.fgMuted}}>{r.m} · {r.s}</div>
                </div>
                <Chip t={t} size="sm" color="default" variant="flat">UPC</Chip>
              </div>
            ))}
          </div>
        </div>
        <div style={{padding:'14px 22px', borderTop:'1px solid '+t.divider, display:'flex', justifyContent:'flex-end', gap:8, background:t.content2}}>
          <Button t={t} variant="light">Cancel</Button>
          <Button t={t} color="primary" leftIcon={<Icon.plus size={14}/>}>Create item from selection</Button>
        </div>
      </ModalShell>
    </ModalBackdrop>
  );
}

function ScreenInviteMember({ t }) {
  return (
    <ModalBackdrop t={t}>
      <ScreenSettingsMembers t={t}/>
      <ModalShell t={t} w={520}>
        <div style={{padding:'18px 22px', borderBottom:'1px solid '+t.divider, display:'flex', alignItems:'center', justifyContent:'space-between'}}>
          <div>
            <h2 style={{margin:0, fontSize:18, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>Invite to Smith House</h2>
            <div style={{fontSize:12.5, color:t.fgMuted, marginTop:2}}>4 of 6 seats used</div>
          </div>
          <IconButton t={t} variant="light" size="sm"><Icon.x/></IconButton>
        </div>
        <div style={{padding:22, display:'flex', flexDirection:'column', gap:14}}>
          <Tabs t={t} variant="solid" active="email" fullWidth
            items={[{key:'email',label:'Email',icon:<Icon.mail size={14}/>},{key:'link',label:'Invite link',icon:<Icon.link size={14}/>}]}/>
          <Input t={t} label="Email"   placeholder="cousin@example.com" leftIcon={<Icon.mail size={14}/>}/>
          <Select t={t} label="Role"   value="Editor"/>
          <Input t={t} label="Expires" value="2026-06-17"/>
          <Switch t={t} label="Send welcome email" checked/>
        </div>
        <div style={{padding:'14px 22px', borderTop:'1px solid '+t.divider, display:'flex', justifyContent:'flex-end', gap:8, background:t.content2}}>
          <Button t={t} variant="light">Cancel</Button>
          <Button t={t} color="primary" leftIcon={<Icon.send size={14}/>}>Send invite</Button>
        </div>
      </ModalShell>
    </ModalBackdrop>
  );
}

Object.assign(window, {
  ModalShell, ModalBackdrop,
  ScreenItemCreate, ScreenQuickMenu, ScreenScanner, ScreenLendDialog,
  ScreenConfirmDelete, ScreenBarcodeLookup, ScreenInviteMember,
});
