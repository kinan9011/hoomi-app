// Mobile · Workflows: calendar, maintenance, reports

function MCalendar({ t }) {
  const days = ['M','T','W','T','F','S','S'];
  const cells = Array.from({length:35}, (_,i) => {
    const day = i - 2; // pretend month starts on Wed
    return { d: day>0 && day<31 ? day : null };
  });
  // mark some days
  const events = {
    3:{c:'primary'}, 8:{c:'warning'}, 12:{c:'primary'}, 14:{c:'danger'},
    17:{c:'success'}, 18:{c:'danger',today:true}, 22:{c:'warning'}, 28:{c:'primary'},
  };
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t} large
          title="May 2026"
          subtitle="12 events · 2 overdue"
          leading={<MIconButton t={t}><Icon.menu size={22}/></MIconButton>}
          trailing={<>
            <MIconButton t={t}><Icon.search size={20}/></MIconButton>
            <MIconButton t={t}><Icon.plus size={22}/></MIconButton>
          </>}/>
      }
      body={
        <MBody t={t} gap={12}>
          <div style={{display:'flex', justifyContent:'space-between', alignItems:'center'}}>
            <MSegment t={t} active="month" items={[
              {key:'week', label:'Week'},
              {key:'month',label:'Month'},
              {key:'list', label:'List'},
            ]}/>
            <div style={{display:'inline-flex', gap:4}}>
              <MIconButton t={t} size={36}><Icon.chevLeft size={18}/></MIconButton>
              <MIconButton t={t} size={36}><Icon.chevRight size={18}/></MIconButton>
            </div>
          </div>

          <Card t={t} padded={false} style={{padding:'12px 10px'}}>
            <div style={{display:'grid', gridTemplateColumns:'repeat(7,1fr)', gap:2, marginBottom:8}}>
              {days.map((d,i) => <div key={i} style={{textAlign:'center', fontSize:10, fontWeight:700, color:t.fgMuted, letterSpacing:'.06em'}}>{d}</div>)}
            </div>
            <div style={{display:'grid', gridTemplateColumns:'repeat(7,1fr)', gap:2}}>
              {cells.map((c,i)=>{
                const ev = c.d ? events[c.d] : null;
                const today = ev && ev.today;
                return (
                  <div key={i} style={{
                    aspectRatio:'1/1', display:'flex', flexDirection:'column', alignItems:'center', justifyContent:'flex-start',
                    padding:'4px 0', borderRadius:10,
                    background: today ? t.primary : 'transparent',
                    color: today ? '#fff' : (c.d ? t.fg : t.content4),
                    fontWeight: today ? 800 : 500, fontSize:13, gap:3,
                  }}>
                    <span>{c.d || ''}</span>
                    {ev && !today && <span style={{width:5, height:5, borderRadius:99, background: t[ev.c]||t.primary}}/>}
                    {today && <span style={{width:5, height:5, borderRadius:99, background:'#fff'}}/>}
                  </div>
                );
              })}
            </div>
          </Card>

          <MSectionHeading t={t} title="May 18 · today"/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            <MListRow t={t}
              leading={<div style={{width:38,height:38, borderRadius:10, background:t.dangerSoftBg, color:t.danger, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.wrench size={18}/></div>}
              title="HVAC filter change · overdue"
              subtitle="Air handler · attic · 4 days late"
              trailing={<Chip t={t} size="sm" color="danger" variant="flat">overdue</Chip>}/>
            <MListRow t={t}
              leading={<div style={{width:38,height:38, borderRadius:10, background:t.primarySoftBg, color:t.primary, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.shield size={18}/></div>}
              title="Dyson V15 warranty starts"
              subtitle="Vacuum · Closet · Hall"
              trailing={<Chip t={t} size="sm" color="primary" variant="flat">today</Chip>} last/>
          </Card>

          <MSectionHeading t={t} title="May 22 · Saturday"/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            <MListRow t={t}
              leading={<div style={{width:38,height:38, borderRadius:10, background:t.warningSoftBg, color:t.warning, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.wrench size={18}/></div>}
              title="Sharpen kitchen knives"
              subtitle="Knife block · monthly"
              trailing={<Chip t={t} size="sm" color="warning" variant="flat">4d</Chip>} last/>
          </Card>
        </MBody>
      }
      nav={<MBottomNav t={t} active="calendar"/>}/>
  );
}

function MMaintenance({ t }) {
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t} large
          title="Maintenance"
          subtitle="6 due · 2 overdue"
          leading={<MIconButton t={t}><Icon.menu size={22}/></MIconButton>}
          trailing={<MIconButton t={t}><Icon.plus size={22}/></MIconButton>}/>
      }
      body={
        <MBody t={t} gap={12}>
          <Alert t={t} color="danger" icon={<Icon.alert size={18}/>}
            title="2 tasks overdue"
            description="HVAC filter (4d) · Smoke alarm check (1w)"
            action={<Button t={t} variant="flat" color="danger" size="sm">Resolve</Button>}/>

          <div style={{display:'flex', gap:6, overflowX:'auto'}}>
            <Chip t={t} variant="solid" color="primary" size="md">All · 12</Chip>
            <Chip t={t} variant="flat"  color="danger"  size="md">Overdue · 2</Chip>
            <Chip t={t} variant="flat"  color="warning" size="md">This week · 3</Chip>
            <Chip t={t} variant="flat"  color="default" size="md">Done · 27</Chip>
          </div>

          {[
            { n:'HVAC filter change',        l:'Air handler · attic',     date:'May 14',  status:'overdue',  c:'danger',  every:'every 3 months' },
            { n:'Sharpen kitchen knives',    l:'Knife block',             date:'May 22',  status:'4d left',  c:'warning', every:'monthly' },
            { n:'Oil chainsaw',              l:'Garage · Tool wall',      date:'May 28',  status:'10d left', c:'default', every:'after each use' },
            { n:'Replace smoke alarm batt.', l:'All rooms',               date:'Jun 02',  status:'15d left', c:'default', every:'every 6 months' },
            { n:'Service espresso machine',  l:'Kitchen · Counter',       date:'Jun 15',  status:'28d left', c:'default', every:'yearly' },
          ].map((row,i)=>(
            <Card key={i} t={t} padded={false} style={{padding:'12px 14px', display:'flex', alignItems:'center', gap:12}}>
              <div style={{
                width:46, height:46, borderRadius:12, background:t.content2,
                display:'flex', flexDirection:'column', alignItems:'center', justifyContent:'center',
              }}>
                <span style={{fontSize:9, color:t.fgMuted, fontWeight:700, letterSpacing:'.05em'}}>{row.date.split(' ')[0].toUpperCase()}</span>
                <span style={{fontSize:16, fontWeight:800, color:t.fg, marginTop:-1, letterSpacing:'-0.02em'}}>{row.date.split(' ')[1]}</span>
              </div>
              <div style={{flex:1, minWidth:0}}>
                <div style={{fontSize:14, fontWeight:700, color:t.fg, letterSpacing:'-0.01em'}}>{row.n}</div>
                <div style={{fontSize:12, color:t.fgMuted, marginTop:2}}>{row.l}</div>
                <div style={{fontSize:11.5, color:t.fgMuted, marginTop:4, display:'flex', alignItems:'center', gap:5}}>
                  <Icon.refresh size={11} stroke={t.fgMuted}/>{row.every}
                </div>
              </div>
              <Chip t={t} size="sm" color={row.c} variant="flat">{row.status}</Chip>
            </Card>
          ))}
        </MBody>
      }
      nav={<MBottomNav t={t} active="calendar"/>}/>
  );
}

function MReports({ t }) {
  const reports = [
    { n:'Insurance valuation',  d:'PDF · all items · for renewals',          icon:<Icon.shield size={20}/>, c:'primary', updated:'May 12' },
    { n:'Tax depreciation',     d:'CSV · items > $500 · by purchase year',   icon:<Icon.report size={20}/>, c:'success', updated:'Mar 30' },
    { n:'Room-by-room',         d:'PDF · grouped by location · with photos', icon:<Icon.pin size={20}/>,    c:'secondary', updated:'Apr 02' },
    { n:'Warranty schedule',    d:'iCal · expiring next 12 months',          icon:<Icon.calendar size={20}/>, c:'warning', updated:'May 10' },
    { n:'Label sheet',          d:'PDF · QR + barcode labels for printing',  icon:<Icon.qr size={20}/>,     c:'danger',  updated:'never' },
    { n:'Lending log',          d:'CSV · all loans · last 12 months',        icon:<Icon.share size={20}/>,  c:'primary', updated:'May 02' },
  ];
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t} large
          title="Reports"
          subtitle="Generate, share, schedule"
          leading={<MIconButton t={t}><Icon.menu size={22}/></MIconButton>}/>
      }
      body={
        <MBody t={t} gap={12}>
          {/* Hero */}
          <Card t={t} style={{padding:18, background:`linear-gradient(135deg, ${t.accent[600]}, ${t.accent[400]})`, color:'#fff', border:0}}>
            <div style={{fontSize:11, fontWeight:700, opacity:0.9, letterSpacing:'.06em', textTransform:'uppercase'}}>Featured</div>
            <div style={{fontSize:20, fontWeight:800, letterSpacing:'-0.02em', marginTop:6, lineHeight:1.2}}>Generate insurance valuation</div>
            <div style={{fontSize:13, opacity:0.92, marginTop:6}}>Audit-ready PDF with item photos, receipts and value.</div>
            <Button t={t} size="sm" variant="solid" color="default" style={{background:'#fff', color:t.primary, marginTop:14}} rightIcon={<Icon.arrow size={14}/>}>Start report</Button>
          </Card>

          {/* List */}
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            {reports.map((r,i,arr)=>(
              <MListRow key={i} t={t}
                leading={
                  <div style={{
                    width:42, height:42, borderRadius:12,
                    background: t[r.c+'SoftBg'], color: t[r.c+'SoftFg'],
                    display:'inline-flex', alignItems:'center', justifyContent:'center',
                  }}>{r.icon}</div>
                }
                title={r.n}
                subtitle={<><span>{r.d}</span></>}
                trailing={
                  <div style={{display:'flex', flexDirection:'column', alignItems:'flex-end', gap:4}}>
                    <Chip t={t} size="sm" variant="dot" color="default">{r.updated}</Chip>
                    <Icon.chevRight size={14} stroke={t.fgMuted}/>
                  </div>
                }
                last={i===arr.length-1}/>
            ))}
          </Card>

          <MSectionHeading t={t} title="Scheduled · 2"/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            <MListRow t={t}
              leading={<div style={{width:36,height:36, borderRadius:10, background:t.primarySoftBg, color:t.primary, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.mail size={16}/></div>}
              title="Insurance · monthly to Allianz"
              subtitle="Next: Jun 1 · 09:00 CET"
              trailing={<Switch t={t} checked color="primary"/>}/>
            <MListRow t={t}
              leading={<div style={{width:36,height:36, borderRadius:10, background:t.successSoftBg, color:t.success, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.mail size={16}/></div>}
              title="Warranty digest · weekly"
              subtitle="Every Mon · to me"
              trailing={<Switch t={t} checked color="success"/>}
              last/>
          </Card>
        </MBody>
      }
      nav={<MBottomNav t={t} active="more"/>}/>
  );
}

Object.assign(window, { MCalendar, MMaintenance, MReports });
