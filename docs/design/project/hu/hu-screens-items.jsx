// Items: list, detail, edit, activity, lending, history
const SAMPLE_ITEMS = [
  { id:'a1', name:'LG OLED C3 65″ TV',           loc:'Living room · TV stand',  tags:['electronics','warranty'], qty:1, price:'$1,899', updated:'2d ago',  cond:'new'  },
  { id:'a2', name:'DJI Mavic 3 Pro drone',       loc:'Office · Cabinet',         tags:['electronics','insured'],  qty:1, price:'$1,749', updated:'4d ago',  cond:'good' },
  { id:'a3', name:'DeWalt 20V drill kit',        loc:'Garage · Shelf 2',         tags:['tools'],                  qty:1, price:'$429',   updated:'1w ago',  cond:'good' },
  { id:'a4', name:'KitchenAid stand mixer',      loc:'Kitchen · Cabinet B',      tags:['appliance'],              qty:1, price:'$379',   updated:'3w ago',  cond:'good' },
  { id:'a5', name:'Garmin Edge 540 GPS',         loc:'Garage · Bike rack',       tags:['cycling','electronics'],  qty:1, price:'$399',   updated:'2mo ago', cond:'new'  },
  { id:'a6', name:'Bosch 800 dishwasher',        loc:'Kitchen · Built-in',       tags:['appliance','warranty'],   qty:1, price:'$999',   updated:'3mo ago', cond:'good' },
  { id:'a7', name:'AA batteries (rechargeable)', loc:'Office · Drawer 1',        tags:['consumable'],             qty:24, price:'—',     updated:'1d ago',  cond:'new', low:true  },
  { id:'a8', name:'Patio umbrella',              loc:'Outdoor · Patio',          tags:['outdoor'],                qty:1, price:'$210',   updated:'1mo ago', cond:'fair' },
];

function ItemCardTile({ t, item }) {
  return (
    <Card t={t} padded={false} style={{padding:14, display:'flex', flexDirection:'column', gap:10}}>
      <ImgPlaceholder t={t} label={item.name.split(' ')[0].toLowerCase()} height={130} radius="md"/>
      <div style={{display:'flex', justifyContent:'space-between', alignItems:'center'}}>
        <Chip t={t} size="sm" variant="dot" color={item.cond==='new'?'success':(item.cond==='good'?'primary':'warning')}>{item.cond}</Chip>
        {item.low && <Chip t={t} size="sm" variant="flat" color="warning">low stock</Chip>}
      </div>
      <div>
        <div style={{fontSize:14, fontWeight:700, color:t.fg, letterSpacing:'-0.005em', whiteSpace:'nowrap', overflow:'hidden', textOverflow:'ellipsis'}}>{item.name}</div>
        <div style={{fontSize:12, color:t.fgMuted, marginTop:2}}>{item.loc}</div>
      </div>
      <div style={{display:'flex', alignItems:'center', justifyContent:'space-between'}}>
        <div style={{display:'flex', gap:4}}>
          {item.tags.slice(0,2).map(tag => <Chip key={tag} t={t} size="sm" variant="flat" color="default">{tag}</Chip>)}
        </div>
        <div style={{fontSize:13, fontWeight:700, color:t.fg}}>{item.price}</div>
      </div>
    </Card>
  );
}

function ScreenItemsCards({ t }) {
  return (
    <Shell t={t} active="items" title="Items"
      rightOnTop={<Button t={t} color="primary" leftIcon={<Icon.plus/>}>Add item</Button>}>
      <Card t={t} padded={false} style={{padding:'14px 16px'}}>
        <div style={{display:'flex', gap:10, alignItems:'center', flexWrap:'wrap'}}>
          <div style={{flex:1, minWidth:260}}>
            <Input t={t} size="sm" placeholder="Search inventory · try #ASSET123 or warranty"
              leftIcon={<Icon.search size={16}/>}/>
          </div>
          <Select t={t} size="sm" value="All locations"/>
          <Select t={t} size="sm" value="All tags"/>
          <Button t={t} variant="bordered" color="default" size="sm" leftIcon={<Icon.filter size={14}/>}>Filters</Button>
          <Divider t={t} vertical/>
          <Tabs t={t} variant="solid" size="sm" active="cards"
            items={[{key:'cards', label:'Cards', icon:<Icon.grid size={14}/>},{key:'table', label:'Table', icon:<Icon.table size={14}/>}]}/>
        </div>
        <div style={{display:'flex', gap:6, marginTop:10, alignItems:'center', flexWrap:'wrap'}}>
          <span style={{fontSize:12, color:t.fgMuted, marginRight:4}}>Active filters:</span>
          <Chip t={t} size="sm" variant="flat" color="primary" onClose={()=>{}}>location: Garage</Chip>
          <Chip t={t} size="sm" variant="flat" color="primary" onClose={()=>{}}>tag: warranty</Chip>
          <Chip t={t} size="sm" variant="flat" color="warning" onClose={()=>{}}>only with photo</Chip>
          <Button t={t} variant="light" color="default" size="sm">Reset</Button>
        </div>
      </Card>

      <div style={{display:'grid', gridTemplateColumns:'repeat(4,1fr)', gap:14}}>
        {SAMPLE_ITEMS.map(item => <ItemCardTile key={item.id} t={t} item={item}/>)}
      </div>

      <div style={{display:'flex', justifyContent:'space-between', alignItems:'center'}}>
        <div style={{fontSize:13, color:t.fgMuted}}>Showing 1–8 of 1,247 items</div>
        <Pagination t={t} page={1} total={12}/>
      </div>
    </Shell>
  );
}

function ScreenItemsTable({ t }) {
  const cols = [
    { title:'Item', key:'name', render:(r)=>(
      <div style={{display:'flex',alignItems:'center',gap:10}}>
        <div style={{width:34,height:34, borderRadius:HU_RADIUS.sm, background:t.content2, display:'flex', alignItems:'center', justifyContent:'center', color:t.fgMuted}}>
          <Icon.box size={16}/>
        </div>
        <div>
          <div style={{fontSize:13.5, fontWeight:600, color:t.fg}}>{r.name}</div>
          <div style={{fontSize:11.5, color:t.fgMuted, fontFamily:'ui-monospace, Menlo, monospace'}}>#{r.id.toUpperCase()}{r.id.slice(0,4).toUpperCase()}</div>
        </div>
      </div>
    )},
    { title:'Location', key:'loc' },
    { title:'Tags', key:'tags', render:(r)=>(
      <div style={{display:'flex',gap:4,flexWrap:'wrap'}}>{r.tags.map(x=><Chip key={x} t={t} size="sm" variant="flat" color="default">{x}</Chip>)}</div>
    )},
    { title:'Qty',   key:'qty', align:'right' },
    { title:'Value', key:'price', align:'right', render:r=><span style={{fontWeight:600}}>{r.price}</span> },
    { title:'Cond.', key:'cond', render:r=>(<Chip t={t} size="sm" variant="dot" color={r.cond==='new'?'success':(r.cond==='good'?'primary':'warning')}>{r.cond}</Chip>) },
    { title:'Updated', key:'updated' },
    { title:'', key:'_act', render:()=>(<IconButton t={t} variant="light" size="sm"><Icon.moreH/></IconButton>) },
  ];
  return (
    <Shell t={t} active="items" title="Items"
      rightOnTop={<Button t={t} color="primary" leftIcon={<Icon.plus/>}>Add item</Button>}>
      <Card t={t} padded={false} style={{padding:'14px 16px'}}>
        <div style={{display:'flex', gap:10, alignItems:'center', flexWrap:'wrap'}}>
          <div style={{flex:1, minWidth:260}}><Input t={t} size="sm" placeholder="Search inventory…" leftIcon={<Icon.search size={16}/>}/></div>
          <Select t={t} size="sm" value="All locations"/>
          <Select t={t} size="sm" value="All tags"/>
          <Button t={t} variant="bordered" color="default" size="sm" leftIcon={<Icon.filter size={14}/>}>Filters</Button>
          <Divider t={t} vertical/>
          <Tabs t={t} variant="solid" size="sm" active="table"
            items={[{key:'cards', label:'Cards', icon:<Icon.grid size={14}/>},{key:'table', label:'Table', icon:<Icon.table size={14}/>}]}/>
        </div>
      </Card>

      {/* Bulk action bar */}
      <Alert t={t} color="primary" icon={<Icon.box size={18}/>}
        title="3 items selected"
        description="Apply a bulk action to the current selection."
        action={
          <div style={{display:'flex', gap:6}}>
            <Button t={t} size="sm" variant="flat" color="primary" leftIcon={<Icon.pin size={14}/>}>Set location</Button>
            <Button t={t} size="sm" variant="flat" color="primary" leftIcon={<Icon.tag size={14}/>}>Add tags</Button>
            <Button t={t} size="sm" variant="flat" color="danger" leftIcon={<Icon.trash size={14}/>}>Delete</Button>
            <Button t={t} size="sm" variant="light" color="default">Clear</Button>
          </div>
        }/>

      <Card t={t} padded={false}>
        <Table t={t} columns={cols} rows={SAMPLE_ITEMS} selectable/>
        <div style={{display:'flex', alignItems:'center', justifyContent:'space-between', padding:'12px 16px', borderTop:'1px solid '+t.divider}}>
          <div style={{fontSize:13, color:t.fgMuted}}>Showing 1–8 of 1,247 items</div>
          <div style={{display:'flex', gap:10, alignItems:'center'}}>
            <span style={{fontSize:12, color:t.fgMuted}}>Rows per page</span>
            <Select t={t} size="sm" value="50"/>
            <Pagination t={t} page={1} total={12}/>
          </div>
        </div>
      </Card>
    </Shell>
  );
}

function DetailRow({ t, label, value, mono }) {
  return (
    <div style={{display:'flex', alignItems:'flex-start', justifyContent:'space-between', padding:'10px 0', borderBottom:'1px solid '+t.divider, gap:14}}>
      <span style={{fontSize:13, color:t.fgMuted, minWidth:140}}>{label}</span>
      <span style={{fontSize:13, color:t.fg, fontWeight:500, fontFamily: mono ? 'ui-monospace, Menlo, monospace' : 'inherit', textAlign:'right'}}>{value}</span>
    </div>
  );
}

function ScreenItemDetail({ t }) {
  const [tab, setTab] = React.useState('details');
  return (
    <Shell t={t} active="items"
      breadcrumb={<Breadcrumb t={t} items={['Items','Garage','Shelf 2','DeWalt 20V drill kit']}/>}>
      {/* Header card */}
      <Card t={t} padded={false} style={{padding:0, overflow:'hidden'}}>
        <div style={{display:'flex', gap:24, padding:20}}>
          <ImgPlaceholder t={t} label="hero photo" width={220} height={180} radius="md" style={{flexShrink:0}}/>
          <div style={{flex:1, minWidth:0}}>
            <div style={{display:'flex', alignItems:'flex-start', justifyContent:'space-between'}}>
              <div>
                <div style={{display:'flex', alignItems:'center', gap:10}}>
                  <h1 style={{fontSize:26, fontWeight:800, color:t.fg, letterSpacing:'-0.02em', margin:0}}>DeWalt 20V Max XR drill kit</h1>
                  <Chip t={t} variant="dot" color="primary" size="sm">good</Chip>
                  <Chip t={t} variant="flat" color="success" size="sm">in warranty</Chip>
                </div>
                <div style={{fontSize:13, color:t.fgMuted, marginTop:6, display:'flex', gap:14}}>
                  <span><Icon.pin size={12}/> Garage · Shelf 2</span>
                  <span><Icon.calendar size={12}/> Added Aug 12, 2024 · Updated 1 week ago</span>
                  <span style={{fontFamily:'ui-monospace, Menlo, monospace', color:t.primary}}>#DW20-XR4421</span>
                </div>
                <div style={{display:'flex', gap:6, marginTop:10}}>
                  <Chip t={t} size="sm" variant="flat" color="primary">tools</Chip>
                  <Chip t={t} size="sm" variant="flat" color="success">warranty</Chip>
                  <Chip t={t} size="sm" variant="flat" color="default">durable</Chip>
                </div>
              </div>
              <div style={{display:'flex', gap:6}}>
                <Button t={t} variant="bordered" size="sm" color="default" leftIcon={<Icon.qr size={14}/>}>QR label</Button>
                <Button t={t} variant="bordered" size="sm" color="default" leftIcon={<Icon.edit size={14}/>}>Edit</Button>
                <Button t={t} color="primary" size="sm" leftIcon={<Icon.plus size={14}/>}>Add subitem</Button>
                <IconButton t={t} variant="light" size="sm"><Icon.more/></IconButton>
              </div>
            </div>
          </div>
        </div>
        <div style={{borderTop:'1px solid '+t.divider, padding:'0 20px'}}>
          <Tabs t={t} variant="underlined" active={tab} onChange={setTab}
            items={[
              { key:'details',    label:'Details' },
              { key:'maint',      label:'Maintenance', count:2 },
              { key:'activity',   label:'Activity' },
              { key:'moves',      label:'Moves',    count:8 },
              { key:'lending',    label:'Lending',  count:1 },
              { key:'history',    label:'Condition history' },
            ]}/>
        </div>
      </Card>

      <div style={{display:'grid', gridTemplateColumns:'2fr 1fr', gap:16}}>
        {/* Main column */}
        <div style={{display:'flex', flexDirection:'column', gap:16}}>
          <Card t={t}>
            <CardHeader t={t} title="Details"
              action={<Switch t={t} label="Show empty" size="sm"/>}/>
            <DetailRow t={t} label="Asset ID"      value="DW20-XR4421" mono/>
            <DetailRow t={t} label="Manufacturer"  value="DeWalt"/>
            <DetailRow t={t} label="Model"         value="DCD800P1"/>
            <DetailRow t={t} label="Serial"        value="4421-XR-2024-088" mono/>
            <DetailRow t={t} label="Quantity"      value="1"/>
            <DetailRow t={t} label="Type"          value="Durable"/>
            <DetailRow t={t} label="Condition"     value="Good"/>
            <DetailRow t={t} label="Insured"       value="Yes · State Farm"/>
            <DetailRow t={t} label="Parent item"   value="— none —"/>
          </Card>

          <Card t={t}>
            <CardHeader t={t} title="Photos"
              action={<Button t={t} variant="flat" size="sm" color="primary" leftIcon={<Icon.upload size={14}/>}>Upload</Button>}/>
            <div style={{display:'grid', gridTemplateColumns:'repeat(4,1fr)', gap:10}}>
              {['drill body','battery','case','manual'].map(l => <ImgPlaceholder key={l} t={t} label={l} height={110}/>)}
            </div>
          </Card>

          <Card t={t}>
            <CardHeader t={t} title="Attachments"
              action={<Button t={t} variant="flat" size="sm" color="primary" leftIcon={<Icon.upload size={14}/>}>Upload</Button>}/>
            <div style={{display:'flex', flexDirection:'column', gap:8}}>
              {[
                { i:<Icon.fileText size={16}/>, n:'Receipt — Home Depot.pdf', m:'Receipt · 184 KB', c:'success' },
                { i:<Icon.shield  size={16}/>,  n:'Warranty card.pdf',        m:'Warranty · 2 pages · 122 KB', c:'primary' },
                { i:<Icon.doc     size={16}/>,  n:'DCD800P1 manual.pdf',       m:'Manual · 64 pages · 2.1 MB',  c:'secondary' },
              ].map((row,i)=>(
                <div key={i} style={{display:'flex', alignItems:'center', gap:12, padding:'10px 12px', background:t.content2, borderRadius:HU_RADIUS.md}}>
                  <div style={{
                    width:36, height:36, borderRadius:HU_RADIUS.sm,
                    background:t[row.c+'SoftBg']||t.content3, color:t[row.c+'SoftFg']||t.fg,
                    display:'inline-flex', alignItems:'center', justifyContent:'center',
                  }}>{row.i}</div>
                  <div style={{flex:1}}>
                    <div style={{fontSize:13.5, fontWeight:600, color:t.fg}}>{row.n}</div>
                    <div style={{fontSize:12, color:t.fgMuted}}>{row.m}</div>
                  </div>
                  <IconButton t={t} variant="light" size="sm"><Icon.download/></IconButton>
                  <IconButton t={t} variant="light" size="sm"><Icon.more/></IconButton>
                </div>
              ))}
            </div>
          </Card>

          <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:16}}>
            <Card t={t}>
              <CardHeader t={t} title="Purchase"/>
              <DetailRow t={t} label="Purchased from" value="Home Depot"/>
              <DetailRow t={t} label="Price"          value="$429.00"/>
              <DetailRow t={t} label="Date"           value="Aug 12, 2024"/>
            </Card>
            <Card t={t}>
              <CardHeader t={t} title="Warranty"
                action={<Chip t={t} size="sm" color="success" variant="flat">23 months left</Chip>}/>
              <DetailRow t={t} label="Type"     value="Manufacturer · 3 years"/>
              <DetailRow t={t} label="Expires"  value="Aug 12, 2027"/>
              <DetailRow t={t} label="Details"  value="Includes battery"/>
            </Card>
          </div>
        </div>

        {/* Side column */}
        <div style={{display:'flex', flexDirection:'column', gap:16}}>
          <Card t={t}>
            <CardHeader t={t} title="QR Label" action={<Button t={t} size="sm" variant="flat" color="primary" leftIcon={<Icon.printer size={14}/>}>Print</Button>}/>
            <div style={{display:'flex', flexDirection:'column', alignItems:'center', gap:12}}>
              <div style={{width:160, height:160, background:'#fff', border:'1px solid '+t.border, borderRadius:HU_RADIUS.md, padding:14}}>
                <div style={{width:'100%', height:'100%',
                  background:'repeating-linear-gradient(0deg, #000 0 4px, #fff 4px 8px), repeating-linear-gradient(90deg, #000 0 4px, transparent 4px 8px)',
                }}/>
              </div>
              <div style={{fontFamily:'ui-monospace, Menlo, monospace', fontSize:13, color:t.fg, fontWeight:600}}>DW20-XR4421</div>
            </div>
          </Card>

          <Card t={t}>
            <CardHeader t={t} title="Subitems" subtitle="2 items"
              action={<Button t={t} variant="flat" size="sm" color="primary" leftIcon={<Icon.plus size={14}/>}>New</Button>}/>
            <ItemMini t={t} name="Battery pack 5Ah" loc="Garage · Shelf 2" icon={<Icon.zap size={16}/>} color="warning"/>
            <ItemMini t={t} name="Drill bit set 21pc" loc="Garage · Shelf 2" icon={<Icon.box size={16}/>}/>
          </Card>

          <Card t={t}>
            <CardHeader t={t} title="Description"/>
            <div style={{fontSize:13.5, color:t.fgMuted, lineHeight:1.6}}>
              Brushless 20V Max XR drill driver with 5Ah battery and rapid charger. Lives in the garage tool wall in DeWalt yellow tough case. Used for everything from drywall to garden carpentry.
            </div>
          </Card>
        </div>
      </div>
    </Shell>
  );
}

function ScreenItemEdit({ t }) {
  return (
    <Shell t={t} active="items"
      breadcrumb={<Breadcrumb t={t} items={['Items','Garage','Shelf 2','DeWalt 20V drill kit','Edit']}/>}
      rightOnTop={<>
        <Switch t={t} label="Advanced fields" size="sm"/>
        <Button t={t} variant="light" color="default">Cancel</Button>
        <Button t={t} color="primary" leftIcon={<Icon.check size={14}/>}>Save changes</Button>
      </>}>
      <Alert t={t} color="warning" icon={<Icon.alert size={18}/>}
        title="Looks like a possible duplicate"
        description={`We found 2 similar items in Garage. "DeWalt cordless drill" was last updated 3 months ago.`}
        action={<div style={{display:'flex', gap:6}}>
          <Button t={t} size="sm" variant="bordered" color="warning">Review</Button>
          <Button t={t} size="sm" variant="flat" color="warning">Save anyway</Button>
        </div>}/>

      <div style={{display:'grid', gridTemplateColumns:'2fr 1fr', gap:16}}>
        <div style={{display:'flex', flexDirection:'column', gap:16}}>
          <Card t={t}>
            <CardHeader t={t} title="Basics"/>
            <div style={{display:'flex', flexDirection:'column', gap:14}}>
              <Input t={t} label="Name" value="DeWalt 20V Max XR drill kit"/>
              <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:12}}>
                <Select t={t} label="Location" value="Garage · Shelf 2"/>
                <Select t={t} label="Parent item" value="— none —"/>
              </div>
              <div style={{display:'grid', gridTemplateColumns:'1fr 1fr 1fr', gap:12}}>
                <Select t={t} label="Type" value="Durable"/>
                <Select t={t} label="Condition" value="Good"/>
                <Input  t={t} label="Quantity" value="1"/>
              </div>
              <div>
                <label style={{fontSize:13, fontWeight:600, color:t.fg, display:'block', marginBottom:6}}>Tags</label>
                <div style={{
                  display:'flex', alignItems:'center', flexWrap:'wrap', gap:6,
                  padding:'8px 10px', background:t.content2, borderRadius:HU_RADIUS.md, minHeight:44,
                }}>
                  <Chip t={t} color="primary" variant="flat" onClose={()=>{}}>tools</Chip>
                  <Chip t={t} color="success" variant="flat" onClose={()=>{}}>warranty</Chip>
                  <Chip t={t} color="default" variant="flat" onClose={()=>{}}>durable</Chip>
                  <span style={{fontSize:13, color:t.fgMuted}}>+ Add a tag…</span>
                </div>
              </div>
              <Textarea t={t} label="Description" placeholder="Markdown supported" rows={3} value="Brushless 20V Max XR drill driver with 5Ah battery."/>
            </div>
          </Card>

          <Card t={t}>
            <CardHeader t={t} title="Specs"/>
            <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:12}}>
              <Input t={t} label="Manufacturer" value="DeWalt"/>
              <Input t={t} label="Model"        value="DCD800P1"/>
              <Input t={t} label="Serial number" value="4421-XR-2024-088"/>
              <Input t={t} label="Asset ID"     value="DW20-XR4421"/>
            </div>
          </Card>

          <Card t={t}>
            <CardHeader t={t} title="Purchase" subtitle="Receipt OCR fills these in"
              action={<Button t={t} size="sm" variant="flat" color="secondary" leftIcon={<Icon.receipt size={14}/>}>Scan receipt</Button>}/>
            <div style={{display:'grid', gridTemplateColumns:'1fr 1fr 1fr', gap:12}}>
              <Input t={t} label="Purchased from" value="Home Depot"/>
              <Input t={t} label="Price"   value="$429.00"/>
              <Input t={t} label="Date"    value="2024-08-12" rightIcon={<Icon.calendar size={16}/>}/>
            </div>
          </Card>

          <Card t={t}>
            <CardHeader t={t} title="Warranty"/>
            <div style={{display:'flex', flexDirection:'column', gap:12}}>
              <div style={{display:'flex', gap:18}}>
                <Switch t={t} label="Lifetime warranty"/>
                <Switch t={t} label="Insured" checked color="success"/>
              </div>
              <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:12}}>
                <Input t={t} label="Warranty expiry" value="2027-08-12"/>
                <Input t={t} label="Details" value="Includes battery"/>
              </div>
            </div>
          </Card>
        </div>

        <div style={{display:'flex', flexDirection:'column', gap:16}}>
          <Card t={t}>
            <CardHeader t={t} title="Photos & attachments"/>
            <div style={{
              border:'2px dashed '+t.border, borderRadius:HU_RADIUS.md, padding:24, textAlign:'center',
              background:t.content2,
            }}>
              <Icon.upload size={24} stroke={t.fgMuted}/>
              <div style={{fontSize:13, fontWeight:600, color:t.fg, marginTop:8}}>Drop files here</div>
              <div style={{fontSize:12, color:t.fgMuted, marginTop:2}}>or browse · open camera</div>
              <div style={{display:'flex', justifyContent:'center', gap:6, marginTop:10}}>
                <Button t={t} size="sm" variant="flat" color="primary" leftIcon={<Icon.upload size={12}/>}>Browse</Button>
                <Button t={t} size="sm" variant="flat" color="secondary" leftIcon={<Icon.camera size={12}/>}>Camera</Button>
              </div>
            </div>
            <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:8, marginTop:12}}>
              <ImgPlaceholder t={t} label="hero" height={80}/>
              <ImgPlaceholder t={t} label="battery" height={80}/>
            </div>
          </Card>

          <Card t={t}>
            <CardHeader t={t} title="Custom fields"
              action={<Button t={t} size="sm" variant="flat" color="primary" leftIcon={<Icon.plus size={12}/>}>Add</Button>}/>
            <div style={{display:'flex', flexDirection:'column', gap:10}}>
              <Input t={t} label="Battery Ah" value="5.0"/>
              <Input t={t} label="Case color" value="Yellow tough"/>
            </div>
          </Card>

          <Card t={t}>
            <CardHeader t={t} title="Visibility"/>
            <div style={{display:'flex', flexDirection:'column', gap:12}}>
              <Switch t={t} label="Insured" checked color="success"/>
              <Switch t={t} label="Archived"/>
              <Switch t={t} label="Sync child item locations" checked/>
            </div>
          </Card>
        </div>
      </div>
    </Shell>
  );
}

function ScreenItemActivity({ t }) {
  return (
    <Shell t={t} active="items"
      breadcrumb={<Breadcrumb t={t} items={['Items','Garage','Shelf 2','DeWalt 20V drill kit','Activity']}/>}>
      <Card t={t} padded={false} style={{padding:0, overflow:'hidden'}}>
        <div style={{padding:20}}>
          <div style={{display:'flex', alignItems:'center', justifyContent:'space-between'}}>
            <div>
              <h1 style={{fontSize:22, fontWeight:800, color:t.fg, letterSpacing:'-0.02em', margin:0}}>Activity</h1>
              <div style={{fontSize:13, color:t.fgMuted, marginTop:4}}>DeWalt 20V drill kit · 27 events</div>
            </div>
            <Tabs t={t} variant="solid" size="sm" active="all"
              items={[{key:'all',label:'All'},{key:'create',label:'Created'},{key:'moves',label:'Moves'},{key:'cond',label:'Condition'},{key:'field',label:'Field changes'}]}/>
          </div>
        </div>
        <Divider t={t}/>
        <div style={{padding:20, position:'relative'}}>
          <div style={{position:'absolute', left: 36, top:24, bottom:24, width:2, background:t.divider}}/>
          {[
            { c:t.success,  by:'Sam', a:'changed condition to', n:'Good',                    at:'2h ago',   note:'Slight wear after garage shelf reshuffle.', icon:<Icon.check size={14}/> },
            { c:t.primary,  by:'Jordan', a:'moved to',           n:'Garage · Shelf 2',        at:'1d ago',   note:'From Garage · Cabinet B', icon:<Icon.pin size={14}/> },
            { c:t.secondary,by:'Jordan', a:'updated field',     n:'Warranty expiry → 2027-08-12', at:'4d ago', icon:<Icon.edit size={14}/> },
            { c:t.warning,  by:'System', a:'flagged',            n:'Possible duplicate found',  at:'1w ago',   icon:<Icon.alert size={14}/> },
            { c:t.fgMuted,  by:'Mom',   a:'added 3 photos to',  n:'DeWalt 20V drill kit',     at:'2w ago', icon:<Icon.camera size={14}/> },
            { c:t.success,  by:'Jordan', a:'created',           n:'DeWalt 20V Max XR drill kit', at:'Aug 12, 2024', icon:<Icon.plus size={14}/> },
          ].map((row,i)=>(
            <div key={i} style={{display:'flex', gap:14, padding:'10px 0', alignItems:'flex-start'}}>
              <div style={{
                width:32, height:32, borderRadius:99, background:t.content1, border:`2px solid ${row.c}`, color:row.c,
                display:'inline-flex', alignItems:'center', justifyContent:'center', flexShrink:0, zIndex:1,
              }}>{row.icon}</div>
              <div style={{flex:1, padding:'2px 0'}}>
                <div style={{fontSize:14, color:t.fg}}>
                  <span style={{fontWeight:600}}>{row.by}</span> {row.a}{' '}
                  <span style={{fontWeight:600, color:t.primary}}>{row.n}</span>
                </div>
                {row.note && <div style={{fontSize:13, color:t.fgMuted, marginTop:2}}>{row.note}</div>}
                <div style={{fontSize:12, color:t.fgDim, marginTop:4}}>{row.at}</div>
              </div>
            </div>
          ))}
          <div style={{display:'flex', justifyContent:'center', marginTop:14}}>
            <Button t={t} variant="bordered" color="default" size="sm" leftIcon={<Icon.refresh size={14}/>}>Load more</Button>
          </div>
        </div>
      </Card>
    </Shell>
  );
}

function ScreenItemLending({ t }) {
  return (
    <Shell t={t} active="items"
      breadcrumb={<Breadcrumb t={t} items={['Items','Garage','Shelf 2','DeWalt 20V drill kit','Lending']}/>}>
      <Alert t={t} color="warning" icon={<Icon.alert size={18}/>}
        title="Currently lent to Alex Chen"
        description="Out since Mar 4 · expected back Mar 18 · 8 days overdue"
        action={<>
          <Button t={t} size="sm" color="warning" leftIcon={<Icon.check size={14}/>}>Mark returned</Button>
        </>}/>

      <Card t={t}>
        <CardHeader t={t} title="Lending history"
          action={<Button t={t} size="sm" color="primary" leftIcon={<Icon.send size={14}/>}>Lend item</Button>}/>
        <Table t={t} columns={[
          { title:'Borrower', key:'b', render:r=>(<div style={{display:'flex',alignItems:'center',gap:8}}><Avatar t={t} name={r.b} size={26}/><span>{r.b}</span></div>) },
          { title:'Lent',     key:'l' },
          { title:'Expected', key:'e' },
          { title:'Returned', key:'r', render:r=>r.r ? <Chip t={t} size="sm" color="success" variant="flat">{r.r}</Chip> : <Chip t={t} size="sm" color="warning" variant="flat">overdue</Chip> },
          { title:'Notes',    key:'n', render:r=><span style={{color:t.fgMuted}}>{r.n}</span> },
          { title:'',         key:'_', render:()=>(<IconButton t={t} variant="light" size="sm"><Icon.moreH/></IconButton>)},
        ]} rows={[
          { b:'Alex Chen',   l:'Mar 4, 2026', e:'Mar 18',   r:null,           n:'For drywall install' },
          { b:'Mom',         l:'Feb 11, 2026',e:'Feb 13',   r:'Feb 14',       n:'Patio repair' },
          { b:'Sam Park',    l:'Jan 8, 2026', e:'Jan 10',   r:'Jan 9',        n:'Mounting shelves' },
          { b:'Alex Chen',   l:'Dec 22, 2025',e:'Dec 24',   r:'Dec 24',       n:'Christmas decor' },
        ]}/>
      </Card>
    </Shell>
  );
}

Object.assign(window, {
  SAMPLE_ITEMS, ItemCardTile, ScreenItemsCards, ScreenItemsTable, DetailRow,
  ScreenItemDetail, ScreenItemEdit, ScreenItemActivity, ScreenItemLending,
});
