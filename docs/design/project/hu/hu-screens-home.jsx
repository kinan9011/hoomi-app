// Home dashboard

function StatBlock({ t, label, value, delta, color='primary', icon }) {
  return (
    <Card t={t} style={{padding:'16px 18px'}}>
      <div style={{display:'flex', alignItems:'center', gap:12}}>
        <div style={{
          width:40,height:40, borderRadius:HU_RADIUS.md,
          background: t[color+'SoftBg']||t.primarySoftBg, color: t[color+'SoftFg']||t.primarySoftFg,
          display:'inline-flex', alignItems:'center', justifyContent:'center',
        }}>{icon}</div>
        <div style={{flex:1}}>
          <div style={{fontSize:12, color:t.fgMuted, fontWeight:500}}>{label}</div>
          <div style={{fontSize:24, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>{value}</div>
        </div>
        {delta && <Chip t={t} size="sm" color={delta.startsWith('+')?'success':'danger'} variant="flat">{delta}</Chip>}
      </div>
    </Card>
  );
}

function CategoryRow({ t, name, value, pct, color }) {
  return (
    <div style={{display:'flex', flexDirection:'column', gap:6}}>
      <div style={{display:'flex', alignItems:'center', justifyContent:'space-between', fontSize:13, fontWeight:500}}>
        <span style={{display:'inline-flex', alignItems:'center', gap:8, color:t.fg}}>
          <ColorDot color={color} size={10}/>{name}
        </span>
        <span style={{color:t.fgMuted}}>{value}</span>
      </div>
      <div style={{height:8, background:t.content2, borderRadius:99, overflow:'hidden'}}>
        <div style={{width:pct+'%', height:'100%', background:color, borderRadius:99}}/>
      </div>
    </div>
  );
}

function BarChart({ t, data, color, height=120 }) {
  const max = Math.max(...data.map(d=>d.v));
  return (
    <div style={{display:'flex', alignItems:'flex-end', gap:10, height, padding:'8px 4px'}}>
      {data.map((d,i)=>(
        <div key={i} style={{flex:1, display:'flex', flexDirection:'column', alignItems:'center', gap:6}}>
          <div style={{
            width:'100%', height: (d.v/max*(height-30))+'px', minHeight:4,
            background: color, borderRadius:6, opacity: d.v===max ? 1 : 0.55,
          }}/>
          <div style={{fontSize:11, color:t.fgMuted}}>{d.l}</div>
        </div>
      ))}
    </div>
  );
}

function ItemMini({ t, name, loc, price, icon, color='primary', warning }) {
  return (
    <div style={{display:'flex', alignItems:'center', gap:12, padding:'10px 0', borderBottom:'1px solid '+t.divider}}>
      <div style={{
        width:38, height:38, borderRadius:HU_RADIUS.md,
        background:t[color+'SoftBg']||t.primarySoftBg, color:t[color+'SoftFg']||t.primarySoftFg,
        display:'inline-flex', alignItems:'center', justifyContent:'center',
      }}>{icon || <Icon.box size={18}/>}</div>
      <div style={{flex:1, minWidth:0}}>
        <div style={{fontSize:13.5, fontWeight:600, color:t.fg, whiteSpace:'nowrap', overflow:'hidden', textOverflow:'ellipsis'}}>{name}</div>
        <div style={{fontSize:12, color:t.fgMuted}}>{loc}</div>
      </div>
      {warning && <Chip t={t} size="sm" color="warning" variant="flat">{warning}</Chip>}
      {price && <div style={{fontSize:13, fontWeight:700, color:t.fg}}>{price}</div>}
    </div>
  );
}

function ScreenHome({ t }) {
  const colors = [t.primary, t.secondary, t.success, t.warning, t.danger];
  return (
    <Shell t={t} active="home" title="Home"
      rightOnTop={<>
        <Button t={t} variant="flat" color="primary" leftIcon={<Icon.plus/>}>Add item</Button>
      </>}>
      {/* welcome */}
      <div style={{display:'flex', alignItems:'flex-end', justifyContent:'space-between', marginBottom:4}}>
        <div>
          <div style={{fontSize:26, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>Good afternoon, Jordan</div>
          <div style={{fontSize:14, color:t.fgMuted, marginTop:4}}>1,247 items across 4 rooms · last activity 12 minutes ago</div>
        </div>
        <div style={{display:'flex', gap:8}}>
          <Button t={t} variant="bordered" color="default" leftIcon={<Icon.qr size={16}/>}>Scan</Button>
          <Button t={t} variant="bordered" color="default" leftIcon={<Icon.download size={16}/>}>Export</Button>
        </div>
      </div>

      {/* stats row */}
      <div style={{display:'grid', gridTemplateColumns:'repeat(4,1fr)', gap:14}}>
        <StatBlock t={t} label="Total inventory" value="$28,430" delta="+4.2%" color="primary" icon={<Icon.box size={18}/>}/>
        <StatBlock t={t} label="Active warranties" value="27"      delta="+3"    color="success" icon={<Icon.shield size={18}/>}/>
        <StatBlock t={t} label="Maintenance due" value="6"          delta="-2"    color="warning" icon={<Icon.wrench size={18}/>}/>
        <StatBlock t={t} label="Items on loan"   value="3"          color="secondary" icon={<Icon.users size={18}/>}/>
      </div>

      {/* bento grid */}
      <div style={{display:'grid', gridTemplateColumns:'2fr 1fr', gap:16}}>
        <Card t={t}>
          <CardHeader t={t} title="Value by location" subtitle="Top 5 rooms by inventory value"
            action={<Tabs t={t} size="sm" variant="solid" active="month"
              items={[{key:'week',label:'7d'},{key:'month',label:'30d'},{key:'year',label:'1y'}]}/>}/>
          <BarChart t={t} color={t.primary} height={160}
            data={[{l:'Garage',v:8.4},{l:'Living',v:6.2},{l:'Kitchen',v:5.8},{l:'Office',v:4.1},{l:'Bedroom',v:3.5},{l:'Attic',v:1.6}]}/>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Value by category" action={<IconButton t={t} variant="light" size="sm"><Icon.more/></IconButton>}/>
          <div style={{display:'flex', flexDirection:'column', gap:12, marginTop:6}}>
            <CategoryRow t={t} name="Electronics"   value="$10,520" pct={78} color={t.primary}/>
            <CategoryRow t={t} name="Tools"         value="$5,840"  pct={48} color={t.secondary}/>
            <CategoryRow t={t} name="Appliances"    value="$4,210"  pct={36} color={t.success}/>
            <CategoryRow t={t} name="Furniture"     value="$3,650"  pct={30} color={t.warning}/>
            <CategoryRow t={t} name="Other"         value="$4,210"  pct={26} color={t.danger}/>
          </div>
        </Card>
      </div>

      <div style={{display:'grid', gridTemplateColumns:'1fr 1fr 1fr', gap:16}}>
        <Card t={t}>
          <CardHeader t={t} title="Top value assets" subtitle="By recorded purchase price"/>
          <ItemMini t={t} name="LG OLED C3 65″" loc="Living room · TV stand" price="$1,899" icon={<Icon.zap size={18}/>}/>
          <ItemMini t={t} name="DJI Mavic 3 Pro" loc="Office · Cabinet" price="$1,749" icon={<Icon.box size={18}/>} color="secondary"/>
          <ItemMini t={t} name="DeWalt cordless drill kit" loc="Garage · Shelf 2" price="$1,120" icon={<Icon.wrench size={18}/>} color="success"/>
          <ItemMini t={t} name="MacBook Pro 16″ M3" loc="Office · Desk" price="$2,499" icon={<Icon.package size={18}/>} color="warning"/>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Warranty pulse" subtitle="Next 90 days"/>
          <ItemMini t={t} name="Dyson V15 vacuum" loc="Closet · Hall" warning="14 days" icon={<Icon.shield size={18}/>} color="warning"/>
          <ItemMini t={t} name="Bosch dishwasher"  loc="Kitchen · Built-in" warning="38 days" icon={<Icon.shield size={18}/>} color="warning"/>
          <ItemMini t={t} name="Anker power bank"  loc="Office · Drawer 1" warning="62 days" icon={<Icon.shield size={18}/>} color="success"/>
          <ItemMini t={t} name="Garmin Edge 540"   loc="Garage · Bike rack" warning="85 days" icon={<Icon.shield size={18}/>} color="success"/>
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Lent items" subtitle="Currently out"/>
          <ItemMini t={t} name="Cordless drill"     loc="To: Alex (since Mar 4)"  warning="overdue" icon={<Icon.wrench size={18}/>} color="danger"/>
          <ItemMini t={t} name="Ladder · 6ft"       loc="To: Mom (since Apr 1)"   icon={<Icon.box size={18}/>}/>
          <ItemMini t={t} name="Espresso machine"   loc="To: Sam (since Apr 12)"  icon={<Icon.package size={18}/>}/>
          <Button t={t} variant="light" color="primary" size="sm" style={{marginTop:8}} rightIcon={<Icon.arrow size={14}/>}>View all lending</Button>
        </Card>
      </div>

      <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:16}}>
        <Card t={t}>
          <CardHeader t={t} title="Upcoming maintenance" subtitle="Scheduled tasks · next 30 days"
            action={<Button t={t} variant="flat" color="primary" size="sm" leftIcon={<Icon.plus size={14}/>}>Schedule</Button>}/>
          {[
            { d:'May 18', n:'HVAC filter change', l:'Air handler · attic', tag:'Overdue', c:'danger' },
            { d:'May 22', n:'Sharpen kitchen knives', l:'Knife block', tag:'4d', c:'warning' },
            { d:'May 28', n:'Oil chainsaw', l:'Garage · Tool wall', tag:'10d', c:'default' },
            { d:'Jun 02', n:'Replace smoke alarm batteries', l:'All rooms', tag:'15d', c:'default' },
          ].map((row,i)=>(
            <div key={i} style={{display:'flex', alignItems:'center', gap:14, padding:'10px 0', borderBottom: i<3 ? '1px solid '+t.divider : 'none'}}>
              <div style={{
                width:46, height:46, borderRadius:HU_RADIUS.md, background:t.content2,
                display:'flex', flexDirection:'column', alignItems:'center', justifyContent:'center',
              }}>
                <span style={{fontSize:10, color:t.fgMuted, fontWeight:700, letterSpacing:'.04em'}}>{row.d.split(' ')[0].toUpperCase()}</span>
                <span style={{fontSize:18, fontWeight:800, color:t.fg, marginTop:-2}}>{row.d.split(' ')[1]}</span>
              </div>
              <div style={{flex:1}}>
                <div style={{fontSize:13.5, fontWeight:600, color:t.fg}}>{row.n}</div>
                <div style={{fontSize:12, color:t.fgMuted}}>{row.l}</div>
              </div>
              <Chip t={t} size="sm" color={row.c} variant="flat">{row.tag}</Chip>
            </div>
          ))}
        </Card>

        <Card t={t}>
          <CardHeader t={t} title="Activity" subtitle="Across the household"/>
          {[
            { t:'2m ago',  by:'Sam',    a:'updated condition', n:'KitchenAid stand mixer', c:'good' },
            { t:'18m ago', by:'Jordan', a:'moved',             n:'Bike helmet', n2:'to Garage · Hooks' },
            { t:'1h ago',  by:'Alex',   a:'added 3 photos to', n:'DJI Mavic 3 Pro' },
            { t:'2h ago',  by:'System', a:'logged warranty expiry for', n:'Dyson V15' },
            { t:'Yest.',   by:'Mom',    a:'created',           n:'Patio umbrella' },
          ].map((row,i)=>(
            <div key={i} style={{display:'flex', gap:10, padding:'10px 0', borderBottom:i<4?'1px solid '+t.divider:'none'}}>
              <Avatar t={t} name={row.by} size={28} color={row.by==='System'?'default':'primary'}/>
              <div style={{flex:1, fontSize:13}}>
                <div style={{color:t.fg}}>
                  <span style={{fontWeight:600}}>{row.by}</span> {row.a}{' '}
                  <span style={{fontWeight:600, color:t.primary}}>{row.n}</span>
                  {row.n2 && <span style={{color:t.fgMuted}}> {row.n2}</span>}
                </div>
                <div style={{fontSize:12, color:t.fgMuted, marginTop:2}}>{row.t}</div>
              </div>
            </div>
          ))}
        </Card>
      </div>
    </Shell>
  );
}

Object.assign(window, { StatBlock, CategoryRow, BarChart, ItemMini, ScreenHome });
