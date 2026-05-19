// Other inventory pages: locations, tag, templates, calendar, maintenance, reports

function LocationNode({ t, name, count, value, color, indent=0, open=true, hasChildren, items=[] }) {
  return (
    <div>
      <div style={{display:'flex', alignItems:'center', gap:8, padding:'8px 12px', borderRadius:HU_RADIUS.md,
        marginLeft: indent*20, background: indent===0?t.content2:'transparent'}}>
        {hasChildren ? <Icon.chevDown size={14} stroke={t.fgMuted} style={{transform: open?'none':'rotate(-90deg)'}}/> : <span style={{width:14}}/>}
        <div style={{
          width:28, height:28, borderRadius:HU_RADIUS.sm,
          background:t[color+'SoftBg']||t.content3, color:t[color+'SoftFg']||t.fg,
          display:'inline-flex', alignItems:'center', justifyContent:'center',
        }}><Icon.pin size={14}/></div>
        <div style={{flex:1}}>
          <span style={{fontSize:14, fontWeight:600, color:t.fg}}>{name}</span>
          <span style={{fontSize:12, color:t.fgMuted, marginLeft:8}}>{count} items · {value}</span>
        </div>
        <IconButton t={t} variant="light" size="sm"><Icon.plus size={14}/></IconButton>
        <IconButton t={t} variant="light" size="sm"><Icon.more/></IconButton>
      </div>
      {open && items.length>0 && (
        <div style={{marginLeft: (indent+1)*20 + 14, marginTop:4, marginBottom:8, display:'flex', flexDirection:'column', gap:2}}>
          {items.map((it,i)=>(
            <div key={i} style={{display:'flex', alignItems:'center', gap:8, padding:'4px 8px', fontSize:13, color:t.fgMuted}}>
              <Icon.box size={12}/><span style={{color:t.fg}}>{it}</span>
            </div>
          ))}
        </div>
      )}
    </div>
  );
}

function ScreenLocations({ t }) {
  return (
    <Shell t={t} active="locations" title="Locations"
      rightOnTop={<Button t={t} color="primary" leftIcon={<Icon.plus/>}>New location</Button>}>
      <Card t={t} padded={false} style={{padding:'14px 16px', display:'flex', gap:10, alignItems:'center'}}>
        <Input t={t} size="sm" placeholder="Search locations…" leftIcon={<Icon.search size={16}/>} style={{flex:1, maxWidth:360}}/>
        <Divider t={t} vertical/>
        <Switch t={t} label="Show items in tree" checked size="sm"/>
        <Divider t={t} vertical/>
        <Button t={t} variant="light" size="sm" color="default" leftIcon={<Icon.chevDown size={14}/>}>Expand all</Button>
        <Button t={t} variant="light" size="sm" color="default" leftIcon={<Icon.chevRight size={14}/>}>Collapse all</Button>
      </Card>

      <Card t={t}>
        <div style={{display:'flex', flexDirection:'column', gap:6}}>
          <LocationNode t={t} name="Garage" count={142} value="$8,420" color="primary" hasChildren indent={0} items={[]}/>
          <LocationNode t={t} name="Shelf 1 · Tools"        count={28}  value="$1,840" color="default" hasChildren indent={1} items={['Cordless drill kit','Circular saw','Levels (3)']}/>
          <LocationNode t={t} name="Shelf 2 · Power tools"  count={36}  value="$3,210" color="default" hasChildren indent={1} items={['Miter saw','Belt sander','Drill bits (21pc)','DeWalt 20V kit']}/>
          <LocationNode t={t} name="Wall · Pegboard"        count={48}  value="$640"   color="default" indent={1} items={[]}/>
          <LocationNode t={t} name="Bike rack"              count={6}   value="$2,210" color="default" indent={1} items={[]}/>

          <LocationNode t={t} name="Kitchen" count={186} value="$5,810" color="warning" hasChildren indent={0} items={[]}/>
          <LocationNode t={t} name="Pantry"           count={58} value="$420"  color="default" indent={1} items={[]}/>
          <LocationNode t={t} name="Cabinet A · Mugs" count={24} value="$180"  color="default" indent={1} items={[]}/>
          <LocationNode t={t} name="Cabinet B"        count={36} value="$1,810" color="default" indent={1} items={['KitchenAid stand mixer','Le Creuset dutch oven']}/>
          <LocationNode t={t} name="Built-in appliances" count={4} value="$3,400" color="default" indent={1} items={[]}/>

          <LocationNode t={t} name="Office"  count={94} value="$6,120" color="secondary" hasChildren indent={0} items={[]}/>
          <LocationNode t={t} name="Desk"   count={12} value="$3,200" color="default" indent={1} items={['MacBook Pro 16″','LG 5K monitor']}/>
          <LocationNode t={t} name="Cabinet" count={42} value="$2,120" color="default" indent={1} items={[]}/>

          <LocationNode t={t} name="Living room" count={62} value="$4,820" color="success" hasChildren indent={0} items={[]}/>
        </div>
      </Card>
    </Shell>
  );
}

function ScreenLocationDetail({ t }) {
  return (
    <Shell t={t} active="locations"
      breadcrumb={<Breadcrumb t={t} items={['Locations','Garage','Shelf 2 · Power tools']}/>}>
      <Card t={t}>
        <div style={{display:'flex', gap:18, alignItems:'flex-start'}}>
          <div style={{
            width:64, height:64, borderRadius:HU_RADIUS.lg, background:t.primarySoftBg, color:t.primarySoftFg,
            display:'inline-flex', alignItems:'center', justifyContent:'center',
          }}><Icon.pin size={26}/></div>
          <div style={{flex:1}}>
            <h1 style={{fontSize:24, fontWeight:800, color:t.fg, letterSpacing:'-0.02em', margin:0}}>Shelf 2 · Power tools</h1>
            <div style={{fontSize:13.5, color:t.fgMuted, marginTop:6}}>Inside <b>Garage</b> · 36 items · $3,210 total value</div>
            <div style={{fontSize:13.5, color:t.fg, marginTop:10, maxWidth:600}}>
              Upper steel shelf, holds the heavy power tools. Reachable with the kick-stool. Drill kits live in the yellow cases on the right side.
            </div>
          </div>
          <div style={{display:'flex', gap:6}}>
            <Button t={t} variant="bordered" size="sm" leftIcon={<Icon.plus size={14}/>}>Add child location</Button>
            <Button t={t} color="primary" size="sm" leftIcon={<Icon.plus size={14}/>}>Add item here</Button>
            <IconButton t={t} variant="light" size="sm"><Icon.edit/></IconButton>
            <IconButton t={t} variant="light" size="sm"><Icon.trash/></IconButton>
          </div>
        </div>
      </Card>

      <div style={{display:'grid', gridTemplateColumns:'1fr 1fr 1fr 1fr', gap:14}}>
        {SAMPLE_ITEMS.slice(0,4).map(it => <ItemCardTile key={it.id} t={t} item={it}/>)}
      </div>

      <Card t={t}>
        <CardHeader t={t} title="Child locations"
          action={<Button t={t} size="sm" variant="flat" color="primary" leftIcon={<Icon.plus size={12}/>}>Add</Button>}/>
        <div style={{display:'grid', gridTemplateColumns:'repeat(3,1fr)', gap:12}}>
          {['Drill cases','Saw bay','Sanders'].map(name => (
            <div key={name} style={{display:'flex', alignItems:'center', gap:10, padding:14, background:t.content2, borderRadius:HU_RADIUS.md}}>
              <div style={{width:34,height:34, borderRadius:HU_RADIUS.sm, background:t.primarySoftBg, color:t.primarySoftFg, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.pin size={16}/></div>
              <div style={{flex:1}}>
                <div style={{fontSize:14, fontWeight:600, color:t.fg}}>{name}</div>
                <div style={{fontSize:12, color:t.fgMuted}}>{Math.floor(Math.random()*20+5)} items</div>
              </div>
              <Icon.chevRight size={14} stroke={t.fgMuted}/>
            </div>
          ))}
        </div>
      </Card>
    </Shell>
  );
}

function ScreenTagDetail({ t }) {
  return (
    <Shell t={t} active="items"
      breadcrumb={<Breadcrumb t={t} items={['Items','Tag · warranty']}/>}>
      <Card t={t}>
        <div style={{display:'flex', gap:16, alignItems:'flex-start'}}>
          <div style={{
            width:64, height:64, borderRadius:HU_RADIUS.lg, background:t.successSoftBg, color:t.successSoftFg,
            display:'inline-flex', alignItems:'center', justifyContent:'center',
          }}><Icon.tag size={26}/></div>
          <div style={{flex:1}}>
            <div style={{display:'flex', alignItems:'center', gap:10}}>
              <h1 style={{fontSize:24, fontWeight:800, color:t.fg, letterSpacing:'-0.02em', margin:0}}>warranty</h1>
              <Chip t={t} variant="flat" color="success">green</Chip>
            </div>
            <div style={{fontSize:13.5, color:t.fgMuted, marginTop:6}}>27 items · Tracks active manufacturer or extended warranties.</div>
          </div>
          <div style={{display:'flex', gap:6}}>
            <Button t={t} variant="bordered" size="sm" leftIcon={<Icon.edit size={14}/>}>Edit tag</Button>
            <Button t={t} variant="flat" color="danger" size="sm" leftIcon={<Icon.trash size={14}/>}>Delete</Button>
          </div>
        </div>
      </Card>
      <div style={{display:'grid', gridTemplateColumns:'repeat(4,1fr)', gap:14}}>
        {SAMPLE_ITEMS.slice(0,8).map(it => <ItemCardTile key={it.id} t={t} item={it}/>)}
      </div>
    </Shell>
  );
}

function ScreenTemplates({ t }) {
  const templates = [
    { name:'Power tool', desc:'Generic durable power tool with battery + warranty.', fields:5, color:'primary', icon:<Icon.wrench size={18}/> },
    { name:'Kitchen appliance', desc:'Small appliance with model, serial, warranty.', fields:7, color:'success', icon:<Icon.zap size={18}/> },
    { name:'Electronics', desc:'TVs, laptops, monitors, audio.', fields:9, color:'secondary', icon:<Icon.package size={18}/> },
    { name:'Outdoor gear', desc:'Camping, garden, bikes.', fields:4, color:'warning', icon:<Icon.box size={18}/> },
    { name:'Consumable', desc:'Stocked pantry/garage supplies with low-stock threshold.', fields:3, color:'danger', icon:<Icon.archive size={18}/> },
    { name:'Subscription', desc:'Recurring service with renewal date and cost.', fields:6, color:'primary', icon:<Icon.card size={18}/> },
  ];
  return (
    <Shell t={t} active="templates" title="Templates"
      rightOnTop={<Button t={t} color="primary" leftIcon={<Icon.plus/>}>New template</Button>}>
      <div style={{display:'grid', gridTemplateColumns:'repeat(3,1fr)', gap:14}}>
        {templates.map(tp => (
          <Card t={t} key={tp.name}>
            <div style={{display:'flex', gap:12, alignItems:'flex-start'}}>
              <div style={{
                width:44, height:44, borderRadius:HU_RADIUS.md,
                background:t[tp.color+'SoftBg'], color:t[tp.color+'SoftFg'],
                display:'inline-flex', alignItems:'center', justifyContent:'center',
              }}>{tp.icon}</div>
              <div style={{flex:1}}>
                <div style={{fontSize:15, fontWeight:700, color:t.fg, letterSpacing:'-0.01em'}}>{tp.name}</div>
                <div style={{fontSize:12.5, color:t.fgMuted, marginTop:4, lineHeight:1.5}}>{tp.desc}</div>
                <div style={{display:'flex', alignItems:'center', justifyContent:'space-between', marginTop:14}}>
                  <Chip t={t} size="sm" variant="flat" color="default">{tp.fields} fields</Chip>
                  <div style={{display:'flex', gap:4}}>
                    <IconButton t={t} variant="light" size="sm"><Icon.copy/></IconButton>
                    <IconButton t={t} variant="light" size="sm"><Icon.edit/></IconButton>
                    <IconButton t={t} variant="light" size="sm"><Icon.more/></IconButton>
                  </div>
                </div>
              </div>
            </div>
          </Card>
        ))}
      </div>
    </Shell>
  );
}

function ScreenCalendar({ t }) {
  // build a simple 5-week grid
  const weeks = Array.from({length:5}, (_,w) => Array.from({length:7}, (_,d) => (w*7+d-3))); // offset
  const events = {
    4:[{title:'HVAC filter', c:'warning'}],
    7:[{title:'Patio refresh', c:'primary'}],
    10:[{title:'Knife sharpen', c:'primary'}],
    12:[{title:'Espresso descale', c:'success'},{title:'Garmin firmware', c:'secondary'}],
    14:[{title:'Smoke detectors', c:'danger'},{title:'Bike service', c:'primary'}],
    16:[{title:'Filter change', c:'warning'}],
    18:[{title:'Backup HDD', c:'secondary'}],
    20:[{title:'Furnace inspection', c:'warning'}],
    23:[{title:'Warranty exp · TV', c:'danger'}],
    27:[{title:'Lawn aerate', c:'success'}],
  };
  const today = 14;
  return (
    <Shell t={t} active="calendar" title="Calendar"
      rightOnTop={<>
        <Tabs t={t} variant="solid" size="sm" active="month"
          items={[{key:'month',label:'Month'},{key:'week',label:'Week'},{key:'day',label:'Day'}]}/>
        <Button t={t} variant="flat" color="primary" size="sm" leftIcon={<Icon.calendar size={14}/>}>Today</Button>
        <Button t={t} color="primary" size="sm" leftIcon={<Icon.plus size={14}/>}>New task</Button>
      </>}>
      <Card t={t} padded={false} style={{padding:0, overflow:'hidden'}}>
        <div style={{padding:'16px 20px', display:'flex', alignItems:'center', justifyContent:'space-between', borderBottom:'1px solid '+t.divider}}>
          <div style={{display:'flex', alignItems:'center', gap:12}}>
            <IconButton t={t} variant="light"><Icon.chevLeft/></IconButton>
            <h2 style={{margin:0, fontSize:20, fontWeight:800, letterSpacing:'-0.02em', color:t.fg}}>May 2026</h2>
            <IconButton t={t} variant="light"><Icon.chevRight/></IconButton>
          </div>
          <div style={{display:'flex', gap:6, alignItems:'center'}}>
            <Chip t={t} size="sm" variant="dot" color="warning">Maintenance</Chip>
            <Chip t={t} size="sm" variant="dot" color="danger">Warranty</Chip>
            <Chip t={t} size="sm" variant="dot" color="primary">Tasks</Chip>
            <Chip t={t} size="sm" variant="dot" color="success">Other</Chip>
          </div>
        </div>
        <div style={{display:'grid', gridTemplateColumns:'repeat(7, 1fr)', borderBottom:'1px solid '+t.divider}}>
          {['Mon','Tue','Wed','Thu','Fri','Sat','Sun'].map(d => (
            <div key={d} style={{padding:'10px 12px', fontSize:11.5, fontWeight:700, color:t.fgMuted, letterSpacing:'.06em', textTransform:'uppercase'}}>{d}</div>
          ))}
        </div>
        <div style={{display:'grid', gridTemplateColumns:'repeat(7, 1fr)', gridAutoRows:'minmax(108px, auto)'}}>
          {weeks.flat().map((d,i) => {
            const inMonth = d>=1 && d<=31;
            const isToday = d===today;
            const evs = events[d] || [];
            return (
              <div key={i} style={{
                borderRight: (i+1)%7!==0 ? '1px solid '+t.divider : 'none',
                borderBottom: '1px solid '+t.divider,
                padding:8, background: isToday ? t.primarySoftBg : 'transparent',
                opacity: inMonth?1:0.45, position:'relative',
              }}>
                <div style={{
                  display:'inline-flex', width:24, height:24, borderRadius:99,
                  alignItems:'center', justifyContent:'center', fontSize:12, fontWeight:700,
                  background: isToday ? t.primary : 'transparent', color: isToday ? '#fff' : t.fg,
                }}>{inMonth ? d : (d<=0 ? 30+d : d-31)}</div>
                <div style={{display:'flex', flexDirection:'column', gap:4, marginTop:6}}>
                  {evs.map((e,k)=>(
                    <div key={k} style={{
                      fontSize:11.5, padding:'2px 6px', borderRadius:6,
                      background:t[e.c+'SoftBg'], color:t[e.c+'SoftFg'],
                      whiteSpace:'nowrap', overflow:'hidden', textOverflow:'ellipsis', fontWeight:600,
                    }}>{e.title}</div>
                  ))}
                </div>
              </div>
            );
          })}
        </div>
      </Card>
    </Shell>
  );
}

function ScreenMaintenance({ t }) {
  return (
    <Shell t={t} active="maintenance" title="Maintenance"
      banner={<Alert t={t} color="warning" icon={<Icon.alert size={18}/>}
        title="Maintenance is on the Pro module"
        description="You're on a free trial · 8 days left. Upgrade to keep schedules running automatically."
        action={<Button t={t} size="sm" color="warning" variant="flat">Upgrade</Button>}
        style={{margin:'16px 24px 0'}}/>}
      rightOnTop={<Button t={t} color="primary" leftIcon={<Icon.plus/>}>Schedule task</Button>}>
      <div style={{display:'grid', gridTemplateColumns:'1fr 1fr 1fr 1fr', gap:14}}>
        <StatBlock t={t} label="Open"        value="14" color="primary"   icon={<Icon.wrench size={18}/>}/>
        <StatBlock t={t} label="Due this week" value="3" color="warning"  icon={<Icon.calendar size={18}/>}/>
        <StatBlock t={t} label="Overdue"     value="2"  color="danger"    icon={<Icon.alert size={18}/>}/>
        <StatBlock t={t} label="Last 30d cost" value="$182" color="success" icon={<Icon.card size={18}/>}/>
      </div>

      <Card t={t} padded={false}>
        <div style={{padding:'14px 16px', display:'flex', gap:10, alignItems:'center', borderBottom:'1px solid '+t.divider}}>
          <Tabs t={t} variant="underlined" active="upcoming"
            items={[{key:'upcoming',label:'Upcoming', count:14},{key:'done',label:'Completed', count:88},{key:'all',label:'All'}]}/>
          <div style={{flex:1}}/>
          <Input t={t} size="sm" placeholder="Search tasks…" leftIcon={<Icon.search size={14}/>} style={{maxWidth:260}}/>
          <Select t={t} size="sm" value="All items"/>
        </div>
        <Table t={t} columns={[
          { title:'Task', key:'task', render:r=>(
            <div style={{display:'flex',alignItems:'center',gap:10}}>
              <div style={{width:34,height:34, borderRadius:HU_RADIUS.sm, background:t[r.c+'SoftBg'], color:t[r.c+'SoftFg'], display:'flex',alignItems:'center',justifyContent:'center'}}><Icon.wrench size={16}/></div>
              <div><div style={{fontSize:14, fontWeight:600, color:t.fg}}>{r.task}</div>
                   <div style={{fontSize:12, color:t.fgMuted}}>{r.item}</div></div>
            </div>
          )},
          { title:'Due',     key:'due' },
          { title:'Frequency', key:'freq' },
          { title:'Cost',    key:'cost' },
          { title:'Status',  key:'st', render:r => <Chip t={t} size="sm" color={r.c} variant="flat">{r.st}</Chip> },
          { title:'',        key:'_', render:()=>(<IconButton t={t} variant="light" size="sm"><Icon.moreH/></IconButton>)},
        ]} rows={[
          { task:'HVAC filter change',         item:'Air handler · Attic',     due:'Today',     freq:'Every 3 months', cost:'$24',  st:'Overdue', c:'danger' },
          { task:'Sharpen kitchen knives',     item:'Knife block',              due:'In 4 days', freq:'Every 6 months', cost:'$0',   st:'Due soon', c:'warning' },
          { task:'Oil chainsaw',                item:'Garage · Tool wall',       due:'May 28',    freq:'Yearly',         cost:'$8',   st:'Upcoming', c:'primary' },
          { task:'Smoke alarm batteries',       item:'All rooms',                due:'Jun 02',    freq:'Yearly',         cost:'$18',  st:'Upcoming', c:'primary' },
          { task:'Furnace pro inspection',      item:'Basement · Furnace',       due:'Jun 14',    freq:'Yearly',         cost:'$140', st:'Scheduled', c:'success' },
          { task:'Espresso machine descale',    item:'Kitchen · Counter',        due:'Jun 28',    freq:'Every 2 months', cost:'$0',   st:'Upcoming', c:'primary' },
        ]}/>
      </Card>
    </Shell>
  );
}

function ScreenReports({ t }) {
  return (
    <Shell t={t} active="reports" title="Reports">
      <Tabs t={t} variant="solid" active="insurance"
        items={[{key:'insurance',label:'Insurance report'},{key:'labels',label:'Asset labels'},{key:'bom',label:'Bill of materials'}]}/>

      <div style={{display:'grid', gridTemplateColumns:'320px 1fr', gap:16}}>
        <Card t={t}>
          <CardHeader t={t} title="Filters"/>
          <div style={{display:'flex', flexDirection:'column', gap:12}}>
            <Select t={t} label="Location" value="All locations"/>
            <Select t={t} label="Tag" value="insured"/>
            <Select t={t} label="Min. value" value="$100"/>
            <Switch t={t} label="Include archived"/>
            <Switch t={t} label="Photos in PDF" checked/>
            <Switch t={t} label="Group by location" checked/>
            <Divider t={t}/>
            <Button t={t} color="primary" leftIcon={<Icon.download size={14}/>}>Download PDF</Button>
            <Button t={t} variant="bordered" color="default" leftIcon={<Icon.fileText size={14}/>}>Export CSV</Button>
          </div>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Preview"
            subtitle="64 items · $24,920 total · last generated 3 days ago"
            action={<Button t={t} size="sm" variant="flat" color="primary" leftIcon={<Icon.refresh size={14}/>}>Regenerate</Button>}/>
          <Table t={t} columns={[
            { title:'Item', key:'name', render:r=>(<div><div style={{fontWeight:600, color:t.fg}}>{r.name}</div><div style={{fontSize:11.5, color:t.fgMuted, fontFamily:'ui-monospace, monospace'}}>{r.id}</div></div>) },
            { title:'Location', key:'loc' },
            { title:'Purchased', key:'pd' },
            { title:'Value', key:'val', align:'right', render:r=><span style={{fontWeight:700}}>{r.val}</span>},
            { title:'Receipt', key:'rc', render:r=>r.rc?<Chip t={t} size="sm" color="success" variant="flat">Attached</Chip>:<Chip t={t} size="sm" color="warning" variant="flat">Missing</Chip>},
          ]} rows={[
            { name:'LG OLED C3 65" TV',         id:'#LG-OLED4421', loc:'Living room', pd:'Mar 12, 2024', val:'$1,899', rc:true  },
            { name:'MacBook Pro 16″ M3',        id:'#MBP-M3-001',  loc:'Office',      pd:'Nov 02, 2023', val:'$2,499', rc:true  },
            { name:'DJI Mavic 3 Pro',           id:'#DJI-M3P-22',  loc:'Office',      pd:'Jun 18, 2024', val:'$1,749', rc:true  },
            { name:'KitchenAid stand mixer',    id:'#KA-580',      loc:'Kitchen',     pd:'Jan 04, 2023', val:'$379',   rc:false },
            { name:'Bosch 800 dishwasher',      id:'#BOSCH-800',   loc:'Kitchen',     pd:'Mar 22, 2024', val:'$999',   rc:true  },
            { name:'Sony WH-1000XM5',           id:'#SONY-XM5',    loc:'Office',      pd:'Sep 02, 2023', val:'$399',   rc:true  },
            { name:'Trek Domane SL bike',       id:'#TREK-DSL',    loc:'Garage',      pd:'Apr 12, 2022', val:'$3,299', rc:false },
          ]}/>
        </Card>
      </div>
    </Shell>
  );
}

function ScreenLabelGenerator({ t }) {
  return (
    <Shell t={t} active="reports"
      breadcrumb={<Breadcrumb t={t} items={['Reports','Asset labels']}/>}>
      <div style={{display:'grid', gridTemplateColumns:'320px 1fr', gap:16}}>
        <Card t={t}>
          <CardHeader t={t} title="Sheet layout"/>
          <div style={{display:'flex', flexDirection:'column', gap:12}}>
            <Select t={t} label="Paper size" value="US Letter"/>
            <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:8}}>
              <Input t={t} label="Rows" value="10"/>
              <Input t={t} label="Columns" value="3"/>
            </div>
            <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:8}}>
              <Input t={t} label="Margin (mm)" value="12"/>
              <Input t={t} label="Spacing (mm)" value="3"/>
            </div>
            <Input t={t} label="QR size (mm)" value="20"/>
            <Divider t={t}/>
            <Select t={t} label="Show on label" value="QR · Asset ID · Name · Location"/>
            <Input t={t} label="Header text" value="Hoomi · Smith House"/>
            <Switch t={t} label="Replace Hoomi text"/>
            <Input t={t} label="Start at position" value="1"/>
            <Input t={t} label="How many labels"  value="30"/>
            <Button t={t} color="primary" leftIcon={<Icon.printer size={14}/>}>Generate PDF</Button>
          </div>
        </Card>

        <Card t={t} padded={false} style={{padding:18, background:t.content2}}>
          <div style={{
            background:'#fff', borderRadius:HU_RADIUS.md, padding:24,
            boxShadow:t.shadowMd, aspectRatio:'8.5/11', maxHeight:760, margin:'0 auto',
          }}>
            <div style={{display:'grid', gridTemplateColumns:'1fr 1fr 1fr', gap:8}}>
              {Array.from({length: 30}).map((_,i)=>(
                <div key={i} style={{
                  border:'1px dashed #d4d4d8', borderRadius:8, padding:8,
                  display:'flex', alignItems:'center', gap:8, aspectRatio:'2.5/1',
                }}>
                  <div style={{width:44, height:44, background:
                    'repeating-linear-gradient(0deg, #000 0 2px, #fff 2px 4px), repeating-linear-gradient(90deg, #000 0 2px, transparent 2px 4px)',
                  }}/>
                  <div>
                    <div style={{fontSize:9, fontWeight:700, color:'#27272a'}}>Hoomi</div>
                    <div style={{fontFamily:'monospace', fontSize:9, color:'#52525b'}}>{`#A${(2400+i).toString().slice(-4)}`}</div>
                  </div>
                </div>
              ))}
            </div>
          </div>
        </Card>
      </div>
    </Shell>
  );
}

function ScreenShares({ t }) {
  return (
    <Shell t={t} active="settings"
      breadcrumb={<Breadcrumb t={t} items={['Settings','Shared links']}/>}
      rightOnTop={<Button t={t} color="primary" leftIcon={<Icon.share size={14}/>}>New share</Button>}>
      <SettingsLayout t={t} active="shares">
        <Card t={t}>
          <CardHeader t={t} title="Create share"/>
          <div style={{display:'grid', gridTemplateColumns:'1fr 1fr 1fr', gap:12}}>
            <Select t={t} label="Scope to location" value="All locations"/>
            <Select t={t} label="Scope to tag" value="insured"/>
            <Input  t={t} label="Expires" value="2026-12-31"/>
          </div>
          <div style={{display:'flex', justifyContent:'flex-end', marginTop:14}}>
            <Button t={t} color="primary" leftIcon={<Icon.link size={14}/>}>Generate link</Button>
          </div>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Active shares" subtitle="3 active · 1 expired"/>
          <div style={{display:'flex', flexDirection:'column', gap:10}}>
            {[
              { title:'Insurance — full inventory', scope:'All locations · tag: insured', exp:'Dec 31, 2026', tok:'/shared/sLp9xK2…' },
              { title:'Kitchen for new tenant',     scope:'Kitchen',                       exp:'Jul 04, 2026', tok:'/shared/Vh3KPL1…' },
              { title:'Bike club share',            scope:'Garage · tag: cycling',         exp:'Aug 12, 2026', tok:'/shared/M8jzr9C…' },
            ].map((s,i)=>(
              <div key={i} style={{display:'flex', alignItems:'center', gap:12, padding:'12px 14px', background:t.content2, borderRadius:HU_RADIUS.md}}>
                <div style={{
                  width:38, height:38, borderRadius:HU_RADIUS.sm, background:t.primarySoftBg, color:t.primarySoftFg,
                  display:'inline-flex',alignItems:'center',justifyContent:'center',
                }}><Icon.share size={16}/></div>
                <div style={{flex:1, minWidth:0}}>
                  <div style={{fontSize:14, fontWeight:600, color:t.fg}}>{s.title}</div>
                  <div style={{fontSize:12, color:t.fgMuted}}>{s.scope} · expires {s.exp}</div>
                </div>
                <code style={{
                  fontFamily:'ui-monospace, Menlo, monospace', fontSize:12, color:t.fgMuted,
                  background:t.content1, padding:'4px 8px', borderRadius:6, border:'1px solid '+t.border,
                }}>{s.tok}</code>
                <IconButton t={t} variant="light" size="sm" title="Copy"><Icon.copy/></IconButton>
                <Button t={t} variant="flat" color="danger" size="sm" leftIcon={<Icon.trash size={12}/>}>Revoke</Button>
              </div>
            ))}
          </div>
        </Card>
      </SettingsLayout>
    </Shell>
  );
}

Object.assign(window, {
  LocationNode, ScreenLocations, ScreenLocationDetail, ScreenTagDetail,
  ScreenTemplates, ScreenCalendar, ScreenMaintenance,
  ScreenReports, ScreenLabelGenerator, ScreenShares,
});
