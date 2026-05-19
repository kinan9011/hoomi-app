// Mobile · Items list, detail, edit, activity, lending

const M_ITEMS = [
  { id:'a1', name:'LG OLED C3 65″ TV',          loc:'Living room · TV stand', tag:'electronics', qty:1, price:'$1,899', cond:'new',  warranty:'2026-09' },
  { id:'a2', name:'DJI Mavic 3 Pro drone',      loc:'Office · Cabinet',       tag:'electronics', qty:1, price:'$1,749', cond:'good', warranty:'2026-11' },
  { id:'a3', name:'DeWalt 20V drill kit',       loc:'Garage · Shelf 2',       tag:'tools',       qty:1, price:'$429',   cond:'good', warranty:'2028-01' },
  { id:'a4', name:'KitchenAid stand mixer',     loc:'Kitchen · Cabinet B',    tag:'appliance',   qty:1, price:'$379',   cond:'good', warranty:'expired' },
  { id:'a5', name:'Garmin Edge 540 GPS',        loc:'Garage · Bike rack',     tag:'cycling',     qty:1, price:'$399',   cond:'new',  warranty:'2027-04' },
  { id:'a6', name:'Bosch 800 dishwasher',       loc:'Kitchen · Built-in',     tag:'appliance',   qty:1, price:'$999',   cond:'good', warranty:'2027-08' },
  { id:'a7', name:'AA batteries rechargeable',  loc:'Office · Drawer 1',      tag:'consumable',  qty:24, price:'—',     cond:'new',  warranty:'—', low:true },
];

function MItemRow({ t, item, onClick }) {
  const cColor = item.cond==='new'?'success':item.cond==='good'?'primary':'warning';
  return (
    <div onClick={onClick} style={{
      display:'flex', gap:12, padding:'10px 14px',
      background:t.content1, borderRadius: HU_RADIUS.lg,
      border:'1px solid '+t.divider,
    }}>
      <div style={{width:62, height:62, borderRadius:14, overflow:'hidden', flexShrink:0}}>
        <ImgPlaceholder t={t} label={item.tag} height={62} radius="md"/>
      </div>
      <div style={{flex:1, minWidth:0}}>
        <div style={{fontSize:14, fontWeight:700, color:t.fg, letterSpacing:'-0.01em',
          whiteSpace:'nowrap', overflow:'hidden', textOverflow:'ellipsis'}}>{item.name}</div>
        <div style={{fontSize:12, color:t.fgMuted, marginTop:2, display:'flex', alignItems:'center', gap:4}}>
          <Icon.pin size={11} stroke={t.fgMuted}/>{item.loc}
        </div>
        <div style={{display:'flex', gap:5, marginTop:6}}>
          <Chip t={t} size="sm" variant="dot" color={cColor}>{item.cond}</Chip>
          <Chip t={t} size="sm" variant="flat" color="default">{item.tag}</Chip>
          {item.low && <Chip t={t} size="sm" variant="flat" color="warning">low</Chip>}
        </div>
      </div>
      <div style={{textAlign:'right', display:'flex', flexDirection:'column', justifyContent:'space-between'}}>
        <div style={{fontSize:14, fontWeight:800, color:t.fg, letterSpacing:'-0.01em'}}>{item.price}</div>
        <div style={{fontSize:10.5, color:t.fgMuted}}>×{item.qty}</div>
      </div>
    </div>
  );
}

function MItemsList({ t }) {
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t} large
          title="Items"
          subtitle="1,247 items · 4 rooms · €28,430"
          leading={<MIconButton t={t}><Icon.menu size={22}/></MIconButton>}
          trailing={<>
            <MIconButton t={t}><Icon.search size={20}/></MIconButton>
            <MIconButton t={t}><Icon.filter size={20}/></MIconButton>
          </>}/>
      }
      body={
        <MBody t={t} gap={10}>
          {/* search row */}
          <div style={{display:'flex', gap:8, alignItems:'center'}}>
            <Input t={t} placeholder="Search items, #IDs, warranty…" leftIcon={<Icon.search size={16}/>} size="md"/>
            <MIconButton t={t} variant="flat" color="primary"><Icon.qr size={20}/></MIconButton>
          </div>

          {/* category chips */}
          <div style={{display:'flex', gap:6, overflow:'auto', paddingBottom:2, margin:'0 -2px'}}>
            {['All · 1,247', 'Electronics · 412', 'Tools · 86', 'Appliances · 42', 'Furniture · 51', 'Outdoor · 24'].map((c,i)=>(
              <Chip key={c} t={t} size="md" variant={i===0?'solid':'flat'} color={i===0?'primary':'default'} style={{whiteSpace:'nowrap'}}>{c}</Chip>
            ))}
          </div>

          {/* segmented view + sort */}
          <div style={{display:'flex', justifyContent:'space-between', alignItems:'center'}}>
            <MSegment t={t} active="list" items={[
              {key:'list', icon:<Icon.list size={14}/>, label:'List'},
              {key:'grid', icon:<Icon.grid size={14}/>, label:'Grid'},
            ]}/>
            <Button t={t} variant="light" color="default" size="sm" rightIcon={<Icon.chevDown size={14}/>}>
              By value · desc
            </Button>
          </div>

          {/* items */}
          <div style={{display:'flex', flexDirection:'column', gap:8}}>
            {M_ITEMS.map(it => <MItemRow key={it.id} t={t} item={it}/>)}
          </div>
        </MBody>
      }
      overlay={
        <button style={{
          position:'absolute', right:18, bottom:18,
          height:56, padding:'0 22px 0 18px',
          background: t.primary, color:'#fff', border:0, borderRadius:28,
          display:'inline-flex', alignItems:'center', gap:8, fontWeight:700, fontSize:14,
          boxShadow:`0 12px 24px ${t.primary}66`, cursor:'pointer',
        }}><Icon.plus size={18}/>New item</button>
      }
      nav={<MBottomNav t={t} active="items"/>}/>
  );
}

// ─── Item detail ───
function MItemDetail({ t }) {
  const it = M_ITEMS[2]; // DeWalt drill
  return (
    <MPhone t={t} statusBarStyle="light">
      {/* hero photo */}
      <div style={{position:'absolute', top:0, left:0, right:0, height:320, zIndex:0}}>
        <div style={{
          width:'100%', height:'100%',
          background: `linear-gradient(135deg, ${t.accent[600]}, ${t.accent[800]})`,
          display:'flex', alignItems:'center', justifyContent:'center', color:'rgba(255,255,255,0.4)',
          fontFamily:'ui-monospace, monospace', fontSize:14, letterSpacing:'.1em',
        }}>HERO · DEWALT 20V</div>
      </div>
      {/* overlay status bar */}
      <MStatusBar t={t} dark overlay/>

      <div style={{position:'relative', zIndex:1, padding: MOBILE_STATUS_H+'px 12px 0', display:'flex', justifyContent:'space-between'}}>
        <button style={{
          width:40, height:40, borderRadius:'50%', background:'rgba(0,0,0,0.4)', color:'#fff',
          backdropFilter:'blur(6px)', border:0, display:'inline-flex', alignItems:'center', justifyContent:'center',
        }}><Icon.chevLeft size={22}/></button>
        <div style={{display:'flex', gap:8}}>
          <button style={{
            width:40, height:40, borderRadius:'50%', background:'rgba(0,0,0,0.4)', color:'#fff',
            backdropFilter:'blur(6px)', border:0, display:'inline-flex', alignItems:'center', justifyContent:'center',
          }}><Icon.share size={18}/></button>
          <button style={{
            width:40, height:40, borderRadius:'50%', background:'rgba(0,0,0,0.4)', color:'#fff',
            backdropFilter:'blur(6px)', border:0, display:'inline-flex', alignItems:'center', justifyContent:'center',
          }}><Icon.more size={18}/></button>
        </div>
      </div>

      {/* photo dots */}
      <div style={{position:'relative', zIndex:1, display:'flex', justifyContent:'center', gap:5, marginTop:'auto', padding:'12px 0 0'}}>
        {[0,1,2,3].map(i=>(
          <span key={i} style={{
            width: i===0 ? 18:6, height:6, borderRadius:3,
            background: i===0 ? '#fff' : 'rgba(255,255,255,0.5)',
          }}/>
        ))}
      </div>

      {/* sheet */}
      <div style={{
        position:'relative', zIndex:1, marginTop:80, flex:1,
        background: t.mode==='dark' ? '#0b0b0e' : t.content2,
        borderTopLeftRadius:28, borderTopRightRadius:28,
        padding:'4px 0 0', display:'flex', flexDirection:'column', overflow:'hidden', minHeight:0,
      }}>
        <MSheetHandle t={t}/>
        <div style={{flex:1, overflow:'auto', padding:'4px 16px 90px', display:'flex', flexDirection:'column', gap:14}}>
          <div style={{display:'flex', alignItems:'flex-start', justifyContent:'space-between', gap:10}}>
            <div style={{flex:1, minWidth:0}}>
              <div style={{display:'flex', gap:5, marginBottom:8}}>
                <Chip t={t} variant="dot" color="primary" size="sm">good</Chip>
                <Chip t={t} variant="flat" color="default" size="sm">tools</Chip>
                <Chip t={t} variant="flat" color="success" size="sm">warranty</Chip>
              </div>
              <div style={{fontSize:22, fontWeight:800, color:t.fg, letterSpacing:'-0.02em', lineHeight:1.15}}>DeWalt 20V drill kit</div>
              <div style={{fontSize:12.5, color:t.fgMuted, marginTop:4}}>#A3 · Garage · Shelf 2 · purchased Mar 2025</div>
            </div>
            <div style={{textAlign:'right'}}>
              <div style={{fontSize:22, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>$429</div>
              <div style={{fontSize:10, color:t.fgMuted}}>est. value</div>
            </div>
          </div>

          {/* quick actions row */}
          <div style={{display:'flex', gap:8}}>
            <Button t={t} variant="flat" color="primary" size="sm" leftIcon={<Icon.share size={14}/>} fullWidth>Lend</Button>
            <Button t={t} variant="flat" color="primary" size="sm" leftIcon={<Icon.edit size={14}/>} fullWidth>Edit</Button>
            <Button t={t} variant="flat" color="primary" size="sm" leftIcon={<Icon.copy size={14}/>} fullWidth>Duplicate</Button>
            <Button t={t} variant="flat" color="default" size="sm" leftIcon={<Icon.more size={14}/>}></Button>
          </div>

          {/* tabs */}
          <Tabs t={t} variant="underlined" size="md" fullWidth active="details" items={[
            {key:'details',  label:'Details'},
            {key:'maint',    label:'Maintenance', count:2},
            {key:'activity', label:'Activity'},
          ]}/>

          {/* details grid */}
          <Card t={t} padded={false} style={{padding:14}}>
            <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', rowGap:14, columnGap:10}}>
              {[
                { l:'Location',  v:'Garage · Shelf 2', i:<Icon.pin size={14}/> },
                { l:'Quantity',  v:'1',                i:<Icon.box size={14}/> },
                { l:'Bought',    v:'14 Mar 2025',      i:<Icon.calendar size={14}/> },
                { l:'Warranty',  v:'Jan 2028',         i:<Icon.shield size={14}/> },
                { l:'Serial',    v:'DWC ·1·2031',      i:<Icon.qr size={14}/> },
                { l:'Insured',   v:'Allianz Home',     i:<Icon.fileText size={14}/> },
              ].map((row,i)=>(
                <div key={i}>
                  <div style={{display:'flex', alignItems:'center', gap:6, fontSize:11, color:t.fgMuted, fontWeight:600}}>
                    {React.cloneElement(row.i, { stroke: t.fgMuted })}{row.l}
                  </div>
                  <div style={{fontSize:13.5, color:t.fg, fontWeight:600, marginTop:3}}>{row.v}</div>
                </div>
              ))}
            </div>
          </Card>

          {/* description */}
          <Card t={t}>
            <div style={{fontSize:11, color:t.fgMuted, fontWeight:700, letterSpacing:'.06em', textTransform:'uppercase'}}>Notes</div>
            <div style={{fontSize:13.5, color:t.fg, marginTop:6, lineHeight:1.5}}>
              Brushless ½-inch combi drill kit, two 4Ah batteries, fast charger, TSTAK carry case.
              Used regularly for shelving and bike maintenance. Comes with bit set in side pocket.
            </div>
          </Card>

          {/* attachments */}
          <MSectionHeading t={t} title="Attachments · 3"
            action={<Button t={t} variant="light" color="primary" size="sm" leftIcon={<Icon.plus size={12}/>}>Add</Button>}/>
          <div style={{display:'flex', gap:8, overflowX:'auto'}}>
            <ImgPlaceholder t={t} label="receipt.pdf" height={96} radius="md" style={{width:120, flexShrink:0}}/>
            <ImgPlaceholder t={t} label="manual.pdf" height={96} radius="md" style={{width:120, flexShrink:0}}/>
            <ImgPlaceholder t={t} label="warranty.jpg" height={96} radius="md" style={{width:120, flexShrink:0}}/>
          </div>
        </div>
      </div>
    </MPhone>
  );
}

// ─── Edit item ───
function MItemEdit({ t }) {
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t}
          leading={<MIconButton t={t}><Icon.x size={22}/></MIconButton>}
          title="Edit item"
          trailing={<Button t={t} color="primary" size="sm">Save</Button>}/>
      }
      body={
        <MBody t={t} gap={14}>
          {/* photo grid */}
          <div style={{display:'grid', gridTemplateColumns:'repeat(3,1fr)', gap:8}}>
            <ImgPlaceholder t={t} label="primary" height={92} radius="md"/>
            <ImgPlaceholder t={t} label="" height={92} radius="md"/>
            <div style={{
              height:92, borderRadius:HU_RADIUS.md, background:t.content2,
              border:'2px dashed '+t.border, display:'flex', flexDirection:'column',
              alignItems:'center', justifyContent:'center', color:t.fgMuted, gap:4,
            }}>
              <Icon.camera size={20}/>
              <span style={{fontSize:11, fontWeight:600}}>Add photo</span>
            </div>
          </div>

          <Card t={t} style={{padding:14, display:'flex', flexDirection:'column', gap:12}}>
            <Input t={t} label="Name" size="md" value="DeWalt 20V drill kit"/>
            <div style={{display:'flex', gap:10}}>
              <Select t={t} label="Category" size="md" value="Tools"/>
              <Input  t={t} label="Quantity" size="md" value="1" leftIcon={<Icon.box size={14}/>}/>
            </div>
            <Select t={t} label="Location" size="md" value="Garage · Shelf 2"/>
            <Textarea t={t} label="Notes" rows={3} value="Brushless ½-inch combi drill kit. Two batteries."/>
          </Card>

          <Card t={t} style={{padding:14, display:'flex', flexDirection:'column', gap:12}}>
            <div style={{fontSize:13, fontWeight:700, color:t.fg}}>Purchase</div>
            <div style={{display:'flex', gap:10}}>
              <Input t={t} label="Price" size="md" value="429.00" leftIcon={<span style={{fontWeight:700, color:t.fgMuted}}>$</span>}/>
              <Input t={t} label="Date" size="md" value="14 Mar 2025"/>
            </div>
            <Input t={t} label="Warranty until" size="md" value="Jan 2028" leftIcon={<Icon.shield size={14}/>}/>
            <Input t={t} label="Serial / barcode" size="md" value="DWC-1-2031"/>
          </Card>

          <Card t={t} style={{padding:14, display:'flex', flexDirection:'column', gap:8}}>
            <div style={{fontSize:13, fontWeight:700, color:t.fg}}>Tags</div>
            <div style={{display:'flex', flexWrap:'wrap', gap:6}}>
              <Chip t={t} color="primary" variant="flat" onClose={()=>{}}>tools</Chip>
              <Chip t={t} color="primary" variant="flat" onClose={()=>{}}>warranty</Chip>
              <Chip t={t} variant="bordered" color="default" leftIcon={<Icon.plus size={12}/>}>Add</Chip>
            </div>
          </Card>

          <Button t={t} variant="bordered" color="danger" fullWidth leftIcon={<Icon.trash size={16}/>}>Delete item</Button>
        </MBody>
      }/>
  );
}

// ─── Activity log ───
function MItemActivity({ t }) {
  const events = [
    { d:'Today',     items: [
      { t:'12:08', by:'Sam',    a:'updated condition to good',         i:<Icon.edit size={14}/>, c:'primary' },
      { t:'09:14', by:'System', a:'logged warranty starts Jan 2028',   i:<Icon.shield size={14}/>, c:'success' },
    ]},
    { d:'Yesterday', items: [
      { t:'18:42', by:'Alex',   a:'lent to Mom · returns May 22',      i:<Icon.share size={14}/>, c:'warning' },
      { t:'08:11', by:'Hannah', a:'added 2 photos',                    i:<Icon.camera size={14}/>, c:'secondary' },
    ]},
    { d:'14 Mar 2025', items: [
      { t:'10:22', by:'Hannah', a:'created item from barcode lookup',  i:<Icon.plus size={14}/>, c:'primary' },
    ]},
  ];
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t}
          leading={<MIconButton t={t}><Icon.chevLeft size={22}/></MIconButton>}
          title="Activity log"
          subtitle="DeWalt 20V drill kit · #A3"
          trailing={<MIconButton t={t}><Icon.download size={20}/></MIconButton>}/>
      }
      body={
        <MBody t={t} gap={14}>
          <div style={{display:'flex', gap:6, overflowX:'auto', paddingBottom:2}}>
            <Chip t={t} variant="solid" color="primary" size="sm">All</Chip>
            <Chip t={t} variant="flat"  color="default" size="sm">Edits</Chip>
            <Chip t={t} variant="flat"  color="default" size="sm">Photos</Chip>
            <Chip t={t} variant="flat"  color="default" size="sm">Lending</Chip>
            <Chip t={t} variant="flat"  color="default" size="sm">Maintenance</Chip>
          </div>

          {events.map(group=>(
            <div key={group.d} style={{display:'flex', flexDirection:'column', gap:6}}>
              <MSectionHeading t={t} title={group.d}/>
              <Card t={t} padded={false} style={{padding:'4px 14px'}}>
                {group.items.map((ev,i,arr)=>(
                  <MListRow key={i} t={t}
                    leading={
                      <div style={{
                        width:36, height:36, borderRadius:10,
                        background: t[ev.c+'SoftBg'], color: t[ev.c+'SoftFg'],
                        display:'inline-flex', alignItems:'center', justifyContent:'center',
                      }}>{React.cloneElement(ev.i, {stroke:t[ev.c+'SoftFg']})}</div>
                    }
                    title={<><span style={{fontWeight:700}}>{ev.by}</span> {ev.a}</>}
                    subtitle={ev.t}
                    last={i===arr.length-1}/>
                ))}
              </Card>
            </div>
          ))}
        </MBody>
      }/>
  );
}

// ─── Lending ───
function MItemLending({ t }) {
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t}
          leading={<MIconButton t={t}><Icon.chevLeft size={22}/></MIconButton>}
          title="Lending"
          subtitle="DeWalt 20V drill kit"
          trailing={<MIconButton t={t}><Icon.plus size={22}/></MIconButton>}/>
      }
      body={
        <MBody t={t} gap={14}>
          {/* current loan */}
          <Card t={t} style={{padding:14, border:'2px solid '+t.primary, background:t.primarySoftBg}}>
            <div style={{fontSize:11, fontWeight:700, color:t.primarySoftFg, letterSpacing:'.06em', textTransform:'uppercase'}}>Out on loan</div>
            <div style={{display:'flex', alignItems:'center', gap:12, marginTop:10}}>
              <Avatar t={t} name="Mom Smith" size={48} color="primary"/>
              <div style={{flex:1}}>
                <div style={{fontSize:16, fontWeight:700, color:t.primarySoftFg}}>Mom Smith</div>
                <div style={{fontSize:12.5, color:t.primarySoftFg, opacity:0.8}}>since Apr 1 · returns May 22</div>
              </div>
              <Chip t={t} size="sm" color="warning" variant="solid">14d left</Chip>
            </div>
            <Divider t={t} style={{margin:'12px 0', background:'rgba(0,0,0,0.06)'}}/>
            <div style={{display:'flex', gap:8}}>
              <Button t={t} color="primary" size="sm" fullWidth leftIcon={<Icon.check size={14}/>}>Mark returned</Button>
              <Button t={t} variant="bordered" color="primary" size="sm" leftIcon={<Icon.send size={14}/>}>Remind</Button>
            </div>
          </Card>

          <MSectionHeading t={t} title="History · 5 loans"/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            {[
              { who:'Alex',  date:'Mar 4 → Mar 18',  status:'returned', overdue:false },
              { who:'Sam',   date:'Jan 12 → Jan 19', status:'returned', overdue:false },
              { who:'Liam',  date:'Nov 8 → Nov 24',  status:'returned', overdue:true  },
              { who:'Mom',   date:'Sep 1 → Sep 4',   status:'returned', overdue:false },
            ].map((row,i,arr)=>(
              <MListRow key={i} t={t}
                leading={<Avatar t={t} name={row.who} size={36}/>}
                title={row.who}
                subtitle={row.date}
                trailing={
                  row.overdue
                    ? <Chip t={t} size="sm" color="danger" variant="flat">late</Chip>
                    : <Chip t={t} size="sm" color="success" variant="flat">on time</Chip>
                }
                last={i===arr.length-1}/>
            ))}
          </Card>

          <Card t={t} style={{padding:14}}>
            <div style={{display:'flex', alignItems:'center', gap:10}}>
              <div style={{width:38, height:38, borderRadius:12, background:t.successSoftBg, color:t.success, display:'inline-flex', alignItems:'center', justifyContent:'center'}}>
                <Icon.history size={18}/>
              </div>
              <div style={{flex:1}}>
                <div style={{fontSize:13.5, fontWeight:700, color:t.fg}}>Average loan: 11 days</div>
                <div style={{fontSize:12, color:t.fgMuted}}>Returned within agreed window 80% of the time</div>
              </div>
            </div>
          </Card>
        </MBody>
      }/>
  );
}

Object.assign(window, { M_ITEMS, MItemRow, MItemsList, MItemDetail, MItemEdit, MItemActivity, MItemLending });
