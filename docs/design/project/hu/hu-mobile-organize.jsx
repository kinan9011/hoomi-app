// Mobile · Locations tree, location detail, tag detail, templates

function MLocations({ t }) {
  const tree = [
    { name:'The Smith House', items:1247, level:0, expanded:true, icon:<Icon.home size={16}/>, color:'primary' },
    { name:'Garage',          items:286,  level:1, expanded:true, icon:<Icon.box size={14}/>, color:'secondary' },
    { name:'Shelf 1',         items:42,   level:2 },
    { name:'Shelf 2',         items:64,   level:2, current:true },
    { name:'Tool wall',       items:118,  level:2 },
    { name:'Bike rack',       items:24,   level:2 },
    { name:'Kitchen',         items:312,  level:1, expanded:true, icon:<Icon.box size={14}/>, color:'success' },
    { name:'Cabinet A',       items:48,   level:2 },
    { name:'Cabinet B',       items:74,   level:2 },
    { name:'Pantry',          items:124,  level:2 },
    { name:'Living room',     items:184,  level:1, icon:<Icon.box size={14}/>, color:'warning' },
    { name:'Office',          items:155,  level:1, icon:<Icon.box size={14}/>, color:'danger' },
    { name:'Outdoor · Patio', items:88,   level:1, icon:<Icon.box size={14}/>, color:'primary' },
  ];

  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t} large
          title="Locations"
          subtitle="6 rooms · 22 sub-locations"
          leading={<MIconButton t={t}><Icon.menu size={22}/></MIconButton>}
          trailing={<>
            <MIconButton t={t}><Icon.search size={20}/></MIconButton>
            <MIconButton t={t}><Icon.plus size={22}/></MIconButton>
          </>}/>
      }
      body={
        <MBody t={t} gap={10}>
          <MSegment t={t} active="tree" items={[
            {key:'tree', icon:<Icon.layers size={14}/>, label:'Tree'},
            {key:'grid', icon:<Icon.grid size={14}/>, label:'Grid'},
            {key:'map',  icon:<Icon.pin size={14}/>,  label:'Map'},
          ]}/>

          <Card t={t} padded={false} style={{padding:'6px 4px'}}>
            {tree.map((node,i)=>(
              <div key={i} style={{
                display:'flex', alignItems:'center', gap:8, padding:'10px 12px',
                paddingLeft: 12 + node.level*20,
                background: node.current ? t.primarySoftBg : 'transparent',
                borderRadius: HU_RADIUS.md,
                cursor:'pointer',
              }}>
                {node.level<2
                  ? <Icon.chevDown size={14} stroke={node.expanded?t.fg:t.fgMuted} style={{transform: node.expanded?'none':'rotate(-90deg)'}}/>
                  : <span style={{width:14}}/>}
                <div style={{
                  width:28, height:28, borderRadius:9,
                  background: node.level===0 ? t.primary : (node.icon ? t[node.color+'SoftBg']||t.content2 : t.content2),
                  color: node.level===0 ? '#fff' : (node.icon ? t[node.color+'SoftFg']||t.fgMuted : t.fgMuted),
                  display:'inline-flex', alignItems:'center', justifyContent:'center',
                }}>
                  {node.icon || <Icon.pin size={12}/>}
                </div>
                <div style={{flex:1, fontSize:14, fontWeight: node.current ? 700 : node.level===0?700:600, color: node.current ? t.primarySoftFg : t.fg, letterSpacing:'-0.005em'}}>
                  {node.name}
                </div>
                <span style={{fontSize:12, color: node.current ? t.primarySoftFg : t.fgMuted, fontVariantNumeric:'tabular-nums'}}>{node.items}</span>
                {node.level >= 1 && <Icon.chevRight size={14} stroke={node.current?t.primarySoftFg:t.fgMuted}/>}
              </div>
            ))}
          </Card>

          <Button t={t} variant="bordered" color="default" fullWidth leftIcon={<Icon.plus size={16}/>}>New room or sub-location</Button>
        </MBody>
      }
      nav={<MBottomNav t={t} active="more"/>}/>
  );
}

function MLocationDetail({ t }) {
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t}
          leading={<MIconButton t={t}><Icon.chevLeft size={22}/></MIconButton>}
          title="Garage · Shelf 2"
          subtitle="The Smith House · 64 items"
          trailing={<>
            <MIconButton t={t}><Icon.edit size={20}/></MIconButton>
            <MIconButton t={t}><Icon.more size={20}/></MIconButton>
          </>}/>
      }
      body={
        <MBody t={t} gap={14}>
          {/* Cover */}
          <ImgPlaceholder t={t} label="garage shelf · photo" height={150} radius="lg"/>

          {/* Quick stats */}
          <div style={{display:'flex', gap:10}}>
            <MStatCard t={t} label="Items"     value="64"     color="primary"   icon={<Icon.box size={16}/>}/>
            <MStatCard t={t} label="Value"     value="$3,820" color="success"   icon={<Icon.zap size={16}/>}/>
            <MStatCard t={t} label="Warranty" value="12"     color="secondary" icon={<Icon.shield size={16}/>}/>
          </div>

          {/* Path */}
          <Card t={t} padded={false} style={{padding:'10px 14px'}}>
            <div style={{display:'flex', alignItems:'center', gap:6, fontSize:12.5, color:t.fgMuted, flexWrap:'wrap'}}>
              <Icon.home size={14} stroke={t.fgMuted}/>
              <span>The Smith House</span>
              <Icon.chevRight size={12} stroke={t.fgDim}/>
              <span>Garage</span>
              <Icon.chevRight size={12} stroke={t.fgDim}/>
              <span style={{color:t.fg, fontWeight:700}}>Shelf 2</span>
            </div>
          </Card>

          {/* Items in this location */}
          <MSectionHeading t={t} title="Items · 64"
            action={<Button t={t} variant="light" color="primary" size="sm" rightIcon={<Icon.chevDown size={12}/>}>Sort</Button>}/>
          <div style={{display:'flex', flexDirection:'column', gap:8}}>
            {M_ITEMS.slice(2,5).map(it => <MItemRow key={it.id} t={t} item={it}/>)}
          </div>
          <Button t={t} variant="light" color="primary" size="sm">Show all 64 items</Button>
        </MBody>
      }/>
  );
}

function MTagDetail({ t }) {
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t}
          leading={<MIconButton t={t}><Icon.chevLeft size={22}/></MIconButton>}
          title={<><span style={{color:t.fgMuted, fontWeight:600}}>#</span>warranty</>}
          subtitle="Tag · 27 items"
          trailing={<MIconButton t={t}><Icon.more size={20}/></MIconButton>}/>
      }
      body={
        <MBody t={t} gap={14}>
          <Card t={t}>
            <div style={{display:'flex', alignItems:'center', gap:14}}>
              <div style={{
                width:54, height:54, borderRadius:16, background:t.warningSoftBg, color:t.warning,
                display:'inline-flex', alignItems:'center', justifyContent:'center',
              }}><Icon.shield size={26}/></div>
              <div style={{flex:1}}>
                <div style={{fontSize:18, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>warranty</div>
                <div style={{fontSize:12.5, color:t.fgMuted, marginTop:2}}>27 items · $12,420 total · 4 expiring soon</div>
              </div>
              <Chip t={t} variant="solid" color="warning" size="sm">Active</Chip>
            </div>
          </Card>

          {/* Time bar */}
          <Card t={t}>
            <div style={{fontSize:13, fontWeight:700, color:t.fg, marginBottom:10}}>Expiring next…</div>
            <div style={{display:'flex', flexDirection:'column', gap:10}}>
              <Progress t={t} label="14 days"  valueLabel="2 items" value={20} color="danger"/>
              <Progress t={t} label="30 days"  valueLabel="3 items" value={35} color="warning"/>
              <Progress t={t} label="90 days"  valueLabel="6 items" value={55} color="primary"/>
              <Progress t={t} label="365 days" valueLabel="14 items" value={85} color="success"/>
            </div>
          </Card>

          <MSectionHeading t={t} title="Tagged items"
            action={<Button t={t} variant="light" color="primary" size="sm">View all</Button>}/>
          <div style={{display:'flex', flexDirection:'column', gap:8}}>
            {M_ITEMS.slice(0,3).map(it => <MItemRow key={it.id} t={t} item={it}/>)}
          </div>
        </MBody>
      }/>
  );
}

function MTemplates({ t }) {
  const tpls = [
    { name:'Power tool',   used:18, icon:<Icon.wrench size={20}/>, color:'primary',   fields:7  },
    { name:'Appliance',    used:12, icon:<Icon.zap size={20}/>,    color:'success',   fields:9  },
    { name:'Electronics',  used:42, icon:<Icon.package size={20}/>,color:'secondary', fields:11 },
    { name:'Book',         used:84, icon:<Icon.fileText size={20}/>, color:'warning',   fields:6  },
    { name:'Outdoor gear', used:23, icon:<Icon.box size={20}/>,    color:'danger',    fields:8  },
  ];
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t} large
          title="Templates"
          subtitle="Reusable field-sets for new items"
          leading={<MIconButton t={t}><Icon.menu size={22}/></MIconButton>}
          trailing={<MIconButton t={t}><Icon.plus size={22}/></MIconButton>}/>
      }
      body={
        <MBody t={t} gap={10}>
          <Input t={t} placeholder="Search templates" leftIcon={<Icon.search size={16}/>}/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            {tpls.map((tp,i,arr)=>(
              <MListRow key={i} t={t}
                leading={
                  <div style={{
                    width:42, height:42, borderRadius:12,
                    background: t[tp.color+'SoftBg'], color: t[tp.color+'SoftFg'],
                    display:'inline-flex', alignItems:'center', justifyContent:'center',
                  }}>{tp.icon}</div>
                }
                title={tp.name}
                subtitle={`${tp.fields} fields · used by ${tp.used} items`}
                trailing={<Icon.chevRight size={16} stroke={t.fgMuted}/>}
                last={i===arr.length-1}/>
            ))}
          </Card>
          <Button t={t} variant="bordered" color="default" fullWidth leftIcon={<Icon.plus size={16}/>}>Start from scratch</Button>
        </MBody>
      }
      nav={<MBottomNav t={t} active="more"/>}/>
  );
}

Object.assign(window, { MLocations, MLocationDetail, MTagDetail, MTemplates });
