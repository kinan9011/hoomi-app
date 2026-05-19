// Mobile · Home dashboard
// Single-screen mobile equivalent of the web home page.

function MStatCard({ t, label, value, delta, color='primary', icon }) {
  return (
    <div style={{
      flex:1, background: t.content1, borderRadius:HU_RADIUS.lg, padding:'12px 14px',
      border:'1px solid '+t.divider, boxShadow:t.shadowSm,
      display:'flex', flexDirection:'column', gap:6, minWidth:0,
    }}>
      <div style={{display:'flex', alignItems:'center', justifyContent:'space-between'}}>
        <div style={{
          width:30, height:30, borderRadius:9,
          background: t[color+'SoftBg']||t.primarySoftBg,
          color: t[color+'SoftFg']||t.primarySoftFg,
          display:'inline-flex', alignItems:'center', justifyContent:'center',
        }}>{icon}</div>
        {delta && <Chip t={t} size="sm" color={delta.startsWith('+')?'success':'danger'} variant="flat">{delta}</Chip>}
      </div>
      <div>
        <div style={{fontSize:11, color:t.fgMuted, fontWeight:500}}>{label}</div>
        <div style={{fontSize:20, fontWeight:800, color:t.fg, letterSpacing:'-0.02em', marginTop:1}}>{value}</div>
      </div>
    </div>
  );
}

function MHero({ t }) {
  // Big "value of household" hero block at the top
  return (
    <div style={{
      borderRadius:HU_RADIUS.xl, padding:'18px 18px 16px',
      background: `linear-gradient(135deg, ${t.accent[600]} 0%, ${t.accent[400]} 100%)`,
      color:'#fff', boxShadow: `0 14px 30px ${t.accent[500]}55`, position:'relative', overflow:'hidden',
    }}>
      <div style={{
        position:'absolute', right:-40, top:-40, width:160, height:160, borderRadius:'50%',
        background:'rgba(255,255,255,0.12)',
      }}/>
      <div style={{
        position:'absolute', right:30, bottom:-50, width:120, height:120, borderRadius:'50%',
        background:'rgba(255,255,255,0.08)',
      }}/>
      <div style={{position:'relative'}}>
        <div style={{fontSize:12, opacity:0.85, fontWeight:600, letterSpacing:'.03em', textTransform:'uppercase'}}>Total inventory</div>
        <div style={{fontSize:38, fontWeight:800, letterSpacing:'-0.03em', marginTop:2, lineHeight:1}}>$28,430</div>
        <div style={{fontSize:13, marginTop:6, opacity:0.92}}>+$420 this week · 1,247 items · 4 rooms</div>
        <div style={{display:'flex', gap:8, marginTop:14}}>
          <Button t={t} size="sm" variant="flat" color="default" leftIcon={<Icon.plus size={14}/>} style={{background:'rgba(255,255,255,0.18)', color:'#fff', border:'1px solid rgba(255,255,255,0.25)'}}>Add</Button>
          <Button t={t} size="sm" variant="flat" color="default" leftIcon={<Icon.qr size={14}/>} style={{background:'rgba(255,255,255,0.18)', color:'#fff', border:'1px solid rgba(255,255,255,0.25)'}}>Scan</Button>
          <Button t={t} size="sm" variant="flat" color="default" leftIcon={<Icon.share size={14}/>} style={{background:'rgba(255,255,255,0.18)', color:'#fff', border:'1px solid rgba(255,255,255,0.25)'}}>Lend</Button>
        </div>
      </div>
    </div>
  );
}

function MHome({ t }) {
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t} large
          title={<>Hi, Hannah <span style={{color:t.fgMuted, fontWeight:400}}>👋</span></>}
          subtitle="The Smith House · last activity 12 min ago"
          leading={<MIconButton t={t}><Icon.menu size={22}/></MIconButton>}
          trailing={<>
            <MIconButton t={t} badge="3"><Icon.bell size={20}/></MIconButton>
            <Avatar t={t} name="Hannah Smith" size={36} color="primary"/>
          </>}/>
      }
      body={
        <MBody t={t}>
          <MHero t={t}/>

          <div style={{display:'flex', gap:10}}>
            <MStatCard t={t} label="Warranties" value="27" delta="+3"  color="success" icon={<Icon.shield size={16}/>}/>
            <MStatCard t={t} label="Maint due"  value="6"  delta="-2"  color="warning" icon={<Icon.wrench size={16}/>}/>
            <MStatCard t={t} label="Lent out"   value="3"             color="secondary" icon={<Icon.users size={16}/>}/>
          </div>

          {/* Quick actions */}
          <Card t={t} padded={false} style={{padding:'10px 8px'}}>
            <div style={{display:'grid', gridTemplateColumns:'repeat(4,1fr)'}}>
              {[
                { i:<Icon.plus size={20}/>,    l:'New item',  c:'primary'   },
                { i:<Icon.pin size={20}/>,     l:'Locations', c:'secondary' },
                { i:<Icon.template size={20}/>,l:'Templates', c:'success'   },
                { i:<Icon.report size={20}/>,  l:'Reports',   c:'warning'   },
              ].map((q,i)=>(
                <div key={i} style={{display:'flex', flexDirection:'column', alignItems:'center', gap:6, padding:'8px 4px'}}>
                  <div style={{
                    width:42, height:42, borderRadius:14,
                    background: t[q.c+'SoftBg'], color: t[q.c+'SoftFg'],
                    display:'inline-flex', alignItems:'center', justifyContent:'center',
                  }}>{q.i}</div>
                  <span style={{fontSize:11.5, color:t.fg, fontWeight:600}}>{q.l}</span>
                </div>
              ))}
            </div>
          </Card>

          {/* Upcoming maintenance */}
          <MSectionHeading t={t} title="Upcoming · next 30 days"
            action={<Button t={t} variant="light" color="primary" size="sm">All</Button>}/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            {[
              { d:'May 18', n:'HVAC filter change',           l:'Air handler · attic',     tag:'Overdue', c:'danger'  },
              { d:'May 22', n:'Sharpen kitchen knives',       l:'Knife block',             tag:'4d',      c:'warning' },
              { d:'May 28', n:'Oil chainsaw',                 l:'Garage · Tool wall',      tag:'10d',     c:'default' },
            ].map((row,i,arr)=>(
              <MListRow key={i} t={t}
                leading={
                  <div style={{
                    width:44, height:44, borderRadius:12, background:t.content2,
                    display:'flex', flexDirection:'column', alignItems:'center', justifyContent:'center',
                  }}>
                    <span style={{fontSize:9, color:t.fgMuted, fontWeight:700, letterSpacing:'.04em'}}>{row.d.split(' ')[0].toUpperCase()}</span>
                    <span style={{fontSize:16, fontWeight:800, color:t.fg, marginTop:-2, letterSpacing:'-0.02em'}}>{row.d.split(' ')[1]}</span>
                  </div>
                }
                title={row.n} subtitle={row.l}
                trailing={<Chip t={t} size="sm" color={row.c} variant="flat">{row.tag}</Chip>}
                last={i===arr.length-1}/>
            ))}
          </Card>

          {/* Lent items */}
          <MSectionHeading t={t} title="Currently lent"
            action={<Button t={t} variant="light" color="primary" size="sm">3 items</Button>}/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            <MListRow t={t}
              leading={<div style={{width:38,height:38, borderRadius:10, background:t.dangerSoftBg, color:t.danger, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.wrench size={18}/></div>}
              title="Cordless drill" subtitle="To Alex · since Mar 4"
              trailing={<Chip t={t} size="sm" color="danger" variant="flat">overdue</Chip>}/>
            <MListRow t={t}
              leading={<div style={{width:38,height:38, borderRadius:10, background:t.content2, color:t.fgMuted, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.box size={18}/></div>}
              title="Ladder · 6ft"  subtitle="To Mom · since Apr 1"/>
            <MListRow t={t}
              leading={<div style={{width:38,height:38, borderRadius:10, background:t.secondarySoftBg, color:t.secondarySoftFg, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.package size={18}/></div>}
              title="Espresso machine" subtitle="To Sam · since Apr 12" last/>
          </Card>

          {/* Activity */}
          <MSectionHeading t={t} title="Activity"
            action={<Button t={t} variant="light" color="primary" size="sm">All</Button>}/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            {[
              { t:'2m ago',  by:'Sam',    a:'updated condition for', n:'KitchenAid stand mixer' },
              { t:'18m ago', by:'Jordan', a:'moved',                  n:'Bike helmet to Garage' },
              { t:'1h ago',  by:'Alex',   a:'added 3 photos to',      n:'DJI Mavic 3 Pro' },
              { t:'2h ago',  by:'System', a:'logged warranty expiry for', n:'Dyson V15' },
            ].map((row,i,arr)=>(
              <div key={i} style={{display:'flex', gap:10, padding:'10px 0',
                borderBottom: i<arr.length-1 ? '1px solid '+t.divider : 'none'}}>
                <Avatar t={t} name={row.by} size={28} color={row.by==='System'?'default':'primary'}/>
                <div style={{flex:1, fontSize:13}}>
                  <div style={{color:t.fg, lineHeight:1.4}}>
                    <span style={{fontWeight:700}}>{row.by}</span> {row.a}{' '}
                    <span style={{fontWeight:600, color:t.primary}}>{row.n}</span>
                  </div>
                  <div style={{fontSize:11.5, color:t.fgMuted, marginTop:2}}>{row.t}</div>
                </div>
              </div>
            ))}
          </Card>
        </MBody>
      }
      nav={<MBottomNav t={t} active="home"/>}/>
  );
}

Object.assign(window, { MStatCard, MHero, MHome });
