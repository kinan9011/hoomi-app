// Mobile · Modals & sheets: scanner, create item, quick menu, lend, invite, confirm, barcode lookup, notifications, search

// ─── Scanner ───
function MScanner({ t }) {
  return (
    <MPhone t={t}>
      {/* black camera viewport */}
      <div style={{position:'absolute', inset:0, background:'#0a0a0a', zIndex:0}}>
        <div style={{
          position:'absolute', inset:0,
          background: 'radial-gradient(60% 50% at 50% 50%, transparent 0%, rgba(0,0,0,0.7) 100%)',
        }}/>
        {/* reticle */}
        <div style={{
          position:'absolute', left:'50%', top:'48%', transform:'translate(-50%,-50%)',
          width:230, height:230, borderRadius:24,
        }}>
          {['tl','tr','bl','br'].map(c=>{
            const pos = {
              tl:{top:-2,left:-2, borderTop:'4px solid #fff', borderLeft:'4px solid #fff', borderTopLeftRadius:24},
              tr:{top:-2,right:-2, borderTop:'4px solid #fff', borderRight:'4px solid #fff', borderTopRightRadius:24},
              bl:{bottom:-2,left:-2, borderBottom:'4px solid #fff', borderLeft:'4px solid #fff', borderBottomLeftRadius:24},
              br:{bottom:-2,right:-2, borderBottom:'4px solid #fff', borderRight:'4px solid #fff', borderBottomRightRadius:24},
            }[c];
            return <span key={c} style={{position:'absolute', width:32, height:32, ...pos}}/>;
          })}
          {/* scan line */}
          <div style={{
            position:'absolute', left:8, right:8, top:'40%', height:2,
            background: `linear-gradient(90deg, transparent, ${t.primary}, transparent)`,
            boxShadow: `0 0 18px ${t.primary}`,
          }}/>
        </div>
      </div>

      {/* overlay status bar */}
      <MStatusBar t={t} dark overlay/>

      <div style={{position:'relative', zIndex:1, display:'flex', flexDirection:'column', flex:1, paddingTop:MOBILE_STATUS_H}}>
        {/* top controls */}
        <div style={{padding:'8px 12px', display:'flex', justifyContent:'space-between', alignItems:'center'}}>
          <button style={{width:40, height:40, borderRadius:'50%', background:'rgba(0,0,0,0.5)', color:'#fff', border:0, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.x size={20}/></button>
          <div style={{
            padding:'6px 14px', borderRadius:99, background:'rgba(0,0,0,0.55)', color:'#fff', fontSize:13, fontWeight:700,
          }}>Scanning · Auto</div>
          <button style={{width:40, height:40, borderRadius:'50%', background:'rgba(0,0,0,0.5)', color:'#fff', border:0, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.help size={20}/></button>
        </div>

        <div style={{flex:1}}/>

        {/* mode chips */}
        <div style={{display:'flex', justifyContent:'center', gap:6, padding:'0 18px 14px'}}>
          {['Barcode', 'QR / Hoomi tag', 'OCR receipt', 'AR room scan'].map((m,i)=>(
            <span key={m} style={{
              padding:'6px 12px', borderRadius:99, fontSize:12, fontWeight:700,
              background: i===0 ? '#fff' : 'rgba(255,255,255,0.18)',
              color: i===0 ? '#11181C' : '#fff', whiteSpace:'nowrap',
            }}>{m}</span>
          ))}
        </div>

        {/* match sheet */}
        <div style={{
          background: t.content1, color: t.fg,
          borderTopLeftRadius:24, borderTopRightRadius:24, padding:'4px 18px 24px',
          boxShadow:'0 -20px 40px rgba(0,0,0,0.3)',
        }}>
          <div style={{display:'flex', justifyContent:'center', padding:'8px 0 4px'}}>
            <div style={{width:36, height:4, borderRadius:99, background: t.content3}}/>
          </div>
          <div style={{fontSize:11, fontWeight:700, color:t.success, letterSpacing:'.06em', textTransform:'uppercase', display:'flex', alignItems:'center', gap:6}}>
            <span style={{width:6, height:6, borderRadius:99, background:t.success}}/> Match found
          </div>
          <div style={{display:'flex', alignItems:'center', gap:12, marginTop:8}}>
            <div style={{width:56, height:56, borderRadius:14, overflow:'hidden', flexShrink:0}}>
              <ImgPlaceholder t={t} label="dewalt" height={56} radius="md"/>
            </div>
            <div style={{flex:1}}>
              <div style={{fontSize:15, fontWeight:700, color:t.fg, letterSpacing:'-0.01em'}}>DeWalt DCD800P1 drill</div>
              <div style={{fontSize:11.5, color:t.fgMuted, fontFamily:'ui-monospace, monospace', marginTop:2}}>EAN 885911710594</div>
            </div>
            <div style={{textAlign:'right'}}>
              <div style={{fontSize:14, fontWeight:800, color:t.fg}}>$429</div>
              <div style={{fontSize:10, color:t.fgMuted}}>est.</div>
            </div>
          </div>
          <div style={{display:'flex', gap:8, marginTop:14}}>
            <Button t={t} variant="bordered" color="default" size="md" fullWidth>Add as new</Button>
            <Button t={t} color="primary" size="md" fullWidth rightIcon={<Icon.arrow size={16}/>}>Use this</Button>
          </div>
        </div>
      </div>
    </MPhone>
  );
}

// ─── Create item sheet ───
function MItemCreate({ t }) {
  return (
    <MPhone t={t}>
      {/* dimmed background */}
      <div style={{position:'absolute', inset:0, background: t.mode==='dark' ? '#0b0b0e':'#e4e4e7', zIndex:0}}>
        {/* fake home dashboard underneath */}
        <div style={{padding:'80px 16px 16px', opacity:0.4}}>
          <div style={{height:24, width:'70%', background:t.content3, borderRadius:6, marginBottom:8}}/>
          <div style={{height:14, width:'50%', background:t.content3, borderRadius:6, marginBottom:14}}/>
          <div style={{height:120, background:t.content3, borderRadius:14, marginBottom:14}}/>
          <div style={{height:80, background:t.content3, borderRadius:14}}/>
        </div>
      </div>
      <MStatusBar t={t} overlay/>

      <MScrim>
        <div style={{
          background: t.content1, borderTopLeftRadius:28, borderTopRightRadius:28,
          padding:'4px 0 0', maxHeight:'88%', display:'flex', flexDirection:'column', overflow:'hidden',
        }}>
          <MSheetHandle t={t}/>
          <div style={{padding:'2px 18px 12px', display:'flex', alignItems:'center', justifyContent:'space-between'}}>
            <Button t={t} variant="light" color="default" size="sm">Cancel</Button>
            <div style={{fontSize:17, fontWeight:700, color:t.fg, letterSpacing:'-0.02em'}}>New item</div>
            <Button t={t} color="primary" size="sm">Save</Button>
          </div>

          <div style={{flex:1, overflow:'auto', padding:'4px 18px 22px', display:'flex', flexDirection:'column', gap:12}}>
            {/* method chooser */}
            <div style={{display:'grid', gridTemplateColumns:'repeat(4,1fr)', gap:8}}>
              {[
                { l:'Photo',   i:<Icon.camera size={20}/>, c:'primary',   active:true },
                { l:'Barcode', i:<Icon.qr size={20}/>,     c:'secondary' },
                { l:'Manual',  i:<Icon.edit size={20}/>,   c:'success' },
                { l:'Template',i:<Icon.template size={20}/>, c:'warning' },
              ].map((m,i)=>(
                <div key={i} style={{
                  display:'flex', flexDirection:'column', alignItems:'center', gap:5, padding:10,
                  borderRadius:14, background: m.active ? t[m.c+'SoftBg'] : t.content2,
                  border: m.active ? '2px solid '+t[m.c] : '1px solid '+t.border,
                  color: m.active ? t[m.c+'SoftFg'] : t.fg,
                }}>
                  {m.i}
                  <span style={{fontSize:11, fontWeight:700}}>{m.l}</span>
                </div>
              ))}
            </div>

            {/* photos */}
            <div style={{display:'grid', gridTemplateColumns:'repeat(3,1fr)', gap:8}}>
              <ImgPlaceholder t={t} label="primary" height={84} radius="md"/>
              <div style={{height:84, borderRadius:HU_RADIUS.md, background:t.content2, border:'2px dashed '+t.border, display:'flex', flexDirection:'column', alignItems:'center', justifyContent:'center', color:t.fgMuted, gap:3}}>
                <Icon.camera size={18}/>
                <span style={{fontSize:10.5, fontWeight:600}}>Add</span>
              </div>
              <div style={{height:84}}/>
            </div>

            <Input t={t} label="Name" value="Bosch ProTwist drill set"/>
            <div style={{display:'flex', gap:10}}>
              <Select t={t} label="Category" value="Tools"/>
              <Input  t={t} label="Quantity" value="1" leftIcon={<Icon.box size={14}/>}/>
            </div>
            <Select t={t} label="Location" value="Garage · Shelf 2"/>
            <div style={{display:'flex', gap:10}}>
              <Input t={t} label="Price" value="89.00" leftIcon={<span style={{fontWeight:700,color:t.fgMuted}}>$</span>}/>
              <Input t={t} label="Purchased" value="May 15, 2026"/>
            </div>

            <Alert t={t} color="primary" icon={<Icon.zap size={18}/>}
              title="Tag suggestions"
              description="tools · drill-bit · workshop"
              action={<Button t={t} variant="flat" color="primary" size="sm">Add all</Button>}/>
          </div>
        </div>
      </MScrim>
    </MPhone>
  );
}

// ─── Quick menu (long-press / cmd-K equivalent) ───
function MQuickMenu({ t }) {
  return (
    <MPhone t={t}>
      <MStatusBar t={t} overlay/>
      <div style={{position:'absolute', inset:0, background: t.mode==='dark'?'#0b0b0e':'#e4e4e7', zIndex:0, opacity:0.6}}/>
      <MScrim>
        <div style={{
          background: t.content1, borderTopLeftRadius:28, borderTopRightRadius:28,
          padding:'4px 0 0', height:'78%', display:'flex', flexDirection:'column', overflow:'hidden',
        }}>
          <MSheetHandle t={t}/>
          <div style={{padding:'2px 18px 12px'}}>
            <Input t={t} placeholder="What do you want to do?" size="lg" leftIcon={<Icon.search size={18}/>} rightIcon={<Kbd t={t}>esc</Kbd>}/>
          </div>

          <div style={{flex:1, overflow:'auto', padding:'0 8px 18px'}}>
            <div style={{padding:'6px 12px', fontSize:11, fontWeight:700, color:t.fgMuted, letterSpacing:'.06em', textTransform:'uppercase'}}>Suggested</div>
            {[
              { i:<Icon.plus size={18}/>,    l:'Add a new item',              s:'Camera · barcode · manual', c:'primary'   },
              { i:<Icon.qr size={18}/>,      l:'Open scanner',                s:'Barcode, QR or OCR',         c:'secondary' },
              { i:<Icon.share size={18}/>,   l:'Lend an item to someone',     s:'Pick item, choose person',   c:'success'   },
              { i:<Icon.report size={18}/>,  l:'Generate insurance report',   s:'PDF · all items',            c:'warning'   },
            ].map((row,i)=>(
              <div key={i} style={{
                display:'flex', alignItems:'center', gap:12, padding:'10px 12px', borderRadius:12,
                background: i===0 ? t.primarySoftBg : 'transparent',
              }}>
                <div style={{
                  width:36, height:36, borderRadius:10,
                  background: t[row.c+'SoftBg']||t.content2, color: t[row.c+'SoftFg']||t.fg,
                  display:'inline-flex', alignItems:'center', justifyContent:'center',
                }}>{row.i}</div>
                <div style={{flex:1}}>
                  <div style={{fontSize:13.5, fontWeight:700, color: i===0?t.primarySoftFg:t.fg}}>{row.l}</div>
                  <div style={{fontSize:11.5, color: i===0?t.primarySoftFg:t.fgMuted, opacity: i===0?0.8:1}}>{row.s}</div>
                </div>
                <Icon.arrow size={16} stroke={i===0?t.primarySoftFg:t.fgMuted}/>
              </div>
            ))}

            <div style={{padding:'12px 12px 6px', fontSize:11, fontWeight:700, color:t.fgMuted, letterSpacing:'.06em', textTransform:'uppercase'}}>Recent</div>
            {[
              'DeWalt 20V drill kit', 'Garage · Shelf 2', '#warranty', 'KitchenAid stand mixer',
            ].map((s,i)=>(
              <div key={i} style={{display:'flex', alignItems:'center', gap:12, padding:'10px 12px'}}>
                <Icon.history size={16} stroke={t.fgMuted}/>
                <div style={{flex:1, fontSize:13.5, color:t.fg}}>{s}</div>
                <Icon.arrow size={14} stroke={t.fgMuted}/>
              </div>
            ))}
          </div>
        </div>
      </MScrim>
    </MPhone>
  );
}

// ─── Lend item sheet ───
function MLend({ t }) {
  return (
    <MPhone t={t}>
      <MStatusBar t={t} overlay/>
      <div style={{position:'absolute', inset:0, background: t.mode==='dark'?'#0b0b0e':'#e4e4e7', zIndex:0, opacity:0.6}}/>
      <MScrim>
        <div style={{
          background: t.content1, borderTopLeftRadius:28, borderTopRightRadius:28,
          padding:'4px 0 0', maxHeight:'88%', display:'flex', flexDirection:'column', overflow:'hidden',
        }}>
          <MSheetHandle t={t}/>
          <div style={{padding:'2px 18px 12px', display:'flex', alignItems:'center', justifyContent:'space-between'}}>
            <Button t={t} variant="light" color="default" size="sm">Cancel</Button>
            <div style={{fontSize:17, fontWeight:700, color:t.fg, letterSpacing:'-0.02em'}}>Lend item</div>
            <Button t={t} color="primary" size="sm">Lend</Button>
          </div>
          <div style={{flex:1, overflow:'auto', padding:'4px 18px 22px', display:'flex', flexDirection:'column', gap:12}}>
            {/* item */}
            <Card t={t} style={{padding:12, display:'flex', alignItems:'center', gap:12}}>
              <ImgPlaceholder t={t} label="drill" height={48} style={{width:48}} radius="md"/>
              <div style={{flex:1}}>
                <div style={{fontSize:14, fontWeight:700, color:t.fg}}>DeWalt 20V drill kit</div>
                <div style={{fontSize:12, color:t.fgMuted}}>Garage · Shelf 2 · $429</div>
              </div>
              <Button t={t} variant="light" color="primary" size="sm">Change</Button>
            </Card>

            {/* recipient */}
            <div>
              <div style={{fontSize:12, fontWeight:700, color:t.fg, marginBottom:6}}>Lend to</div>
              <Input t={t} placeholder="Search people…" leftIcon={<Icon.search size={16}/>}/>
              <div style={{display:'flex', gap:8, overflowX:'auto', marginTop:10, paddingBottom:4}}>
                {[
                  { n:'Mom Smith',    c:'primary', sel:true },
                  { n:'Alex Park',    c:'secondary' },
                  { n:'Sam Liu',      c:'success'   },
                  { n:'Liam Smith',   c:'warning'   },
                  { n:'Tom Jensen',   c:'danger'    },
                ].map(p=>(
                  <div key={p.n} style={{display:'flex', flexDirection:'column', alignItems:'center', gap:5, minWidth:64}}>
                    <div style={{
                      borderRadius:'50%', padding:p.sel?2:0,
                      border: p.sel ? '2px solid '+t.primary : '2px solid transparent',
                    }}>
                      <Avatar t={t} name={p.n} size={48} color={p.c}/>
                    </div>
                    <span style={{fontSize:11, color:t.fg, fontWeight:600, textAlign:'center', whiteSpace:'nowrap'}}>{p.n.split(' ')[0]}</span>
                  </div>
                ))}
                <div style={{display:'flex', flexDirection:'column', alignItems:'center', gap:5, minWidth:64}}>
                  <div style={{width:48, height:48, borderRadius:'50%', border:'2px dashed '+t.border, display:'inline-flex', alignItems:'center', justifyContent:'center', color:t.fgMuted}}>
                    <Icon.plus size={20}/>
                  </div>
                  <span style={{fontSize:11, color:t.fgMuted, fontWeight:600}}>Invite</span>
                </div>
              </div>
            </div>

            {/* dates */}
            <div style={{display:'flex', gap:10}}>
              <Input t={t} label="From" value="May 18, 2026" leftIcon={<Icon.calendar size={14}/>}/>
              <Input t={t} label="Until" value="Jun 1, 2026"  leftIcon={<Icon.calendar size={14}/>}/>
            </div>

            <Textarea t={t} label="Note (optional)" rows={3} value="Bring it back with the battery charged 🙏"/>

            <div style={{display:'flex', alignItems:'center', justifyContent:'space-between', padding:'2px 0'}}>
              <div>
                <div style={{fontSize:13.5, fontWeight:600, color:t.fg}}>Send reminder 2 days before</div>
                <div style={{fontSize:12, color:t.fgMuted, marginTop:1}}>By email and push</div>
              </div>
              <Switch t={t} checked color="primary"/>
            </div>
          </div>
        </div>
      </MScrim>
    </MPhone>
  );
}

// ─── Invite member ───
function MInvite({ t }) {
  return (
    <MPhone t={t}>
      <MStatusBar t={t} overlay/>
      <div style={{position:'absolute', inset:0, background: t.mode==='dark'?'#0b0b0e':'#e4e4e7', zIndex:0, opacity:0.6}}/>
      <MScrim>
        <div style={{
          background: t.content1, borderTopLeftRadius:28, borderTopRightRadius:28,
          padding:'4px 0 0', maxHeight:'82%', display:'flex', flexDirection:'column', overflow:'hidden',
        }}>
          <MSheetHandle t={t}/>
          <div style={{padding:'2px 18px 12px', display:'flex', alignItems:'center', justifyContent:'space-between'}}>
            <Button t={t} variant="light" color="default" size="sm">Cancel</Button>
            <div style={{fontSize:17, fontWeight:700, color:t.fg, letterSpacing:'-0.02em'}}>Invite to home</div>
            <Button t={t} color="primary" size="sm">Send</Button>
          </div>
          <div style={{flex:1, overflow:'auto', padding:'4px 18px 22px', display:'flex', flexDirection:'column', gap:12}}>
            <Input t={t} label="Email"  size="md" value="tom@smithhome.io" leftIcon={<Icon.mail size={14}/>}/>
            <Input t={t} label="Name (optional)" size="md" value="Tom Smith"/>

            <div>
              <div style={{fontSize:12, fontWeight:700, color:t.fg, marginBottom:8}}>Role</div>
              <div style={{display:'flex', flexDirection:'column', gap:8}}>
                {[
                  { r:'Member', d:'Add and edit items in any room',  c:'success', sel:true },
                  { r:'Viewer', d:'Read-only access',                c:'default' },
                  { r:'Admin',  d:'Manage members, rooms, settings', c:'secondary' },
                ].map(r=>(
                  <div key={r.r} style={{
                    display:'flex', alignItems:'flex-start', gap:12, padding:14, borderRadius:14,
                    background: r.sel ? t.primarySoftBg : t.content2,
                    border: r.sel ? '2px solid '+t.primary : '1px solid '+t.border,
                  }}>
                    <div style={{
                      width:20, height:20, borderRadius:'50%',
                      border: r.sel ? '0' : '2px solid '+t.border,
                      background: r.sel ? t.primary : 'transparent',
                      display:'inline-flex', alignItems:'center', justifyContent:'center', flexShrink:0, marginTop:1,
                    }}>{r.sel && <span style={{width:8, height:8, borderRadius:99, background:'#fff'}}/>}</div>
                    <div style={{flex:1}}>
                      <div style={{fontSize:14, fontWeight:700, color: r.sel?t.primarySoftFg:t.fg}}>{r.r}</div>
                      <div style={{fontSize:12, color: r.sel?t.primarySoftFg:t.fgMuted, opacity:r.sel?0.85:1, marginTop:2}}>{r.d}</div>
                    </div>
                  </div>
                ))}
              </div>
            </div>

            <Textarea t={t} label="Welcome message (optional)" rows={3} value={"Hey Tom — joining you to the family inventory. You can see everything but only edit kitchen + garage."}/>

            <Card t={t} style={{padding:12, background:t.content2}}>
              <div style={{display:'flex', alignItems:'flex-start', gap:8}}>
                <Icon.link size={16} stroke={t.fgMuted}/>
                <div>
                  <div style={{fontSize:13, fontWeight:700, color:t.fg}}>Share invite link</div>
                  <div style={{fontSize:11.5, color:t.fgMuted, fontFamily:'ui-monospace, monospace', marginTop:2}}>hoomi.app/join/sm-9hf-xq2</div>
                </div>
                <Button t={t} variant="bordered" color="default" size="sm" style={{marginLeft:'auto'}} leftIcon={<Icon.copy size={12}/>}>Copy</Button>
              </div>
            </Card>
          </div>
        </div>
      </MScrim>
    </MPhone>
  );
}

// ─── Confirm delete ───
function MConfirm({ t }) {
  return (
    <MPhone t={t}>
      <MStatusBar t={t} overlay/>
      <div style={{position:'absolute', inset:0, background: t.mode==='dark'?'#0b0b0e':'#e4e4e7', zIndex:0, opacity:0.6}}/>
      <div style={{position:'absolute', inset:0, background:'rgba(0,0,0,0.55)', display:'flex', alignItems:'center', justifyContent:'center', padding:24, zIndex:20}}>
        <div style={{
          width:'100%', maxWidth:340, background:t.content1, borderRadius:22, padding:22,
          boxShadow:'0 30px 60px rgba(0,0,0,0.4)', display:'flex', flexDirection:'column', gap:14, alignItems:'center',
        }}>
          <div style={{
            width:60, height:60, borderRadius:'50%', background:t.dangerSoftBg, color:t.danger,
            display:'inline-flex', alignItems:'center', justifyContent:'center',
          }}><Icon.trash size={26}/></div>
          <div style={{textAlign:'center'}}>
            <div style={{fontSize:18, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>Delete drill kit?</div>
            <div style={{fontSize:13, color:t.fgMuted, marginTop:6, lineHeight:1.5}}>
              This will permanently remove the item and its 3 photos, 2 attachments and full lending history.
            </div>
          </div>
          <div style={{display:'flex', gap:8, width:'100%', marginTop:4}}>
            <Button t={t} variant="bordered" color="default" size="md" fullWidth>Cancel</Button>
            <Button t={t} color="danger" size="md" fullWidth>Delete</Button>
          </div>
          <div style={{fontSize:11, color:t.fgDim}}>Hold ⌘ to skip this dialog next time</div>
        </div>
      </div>
    </MPhone>
  );
}

// ─── Notifications ───
function MNotifications({ t }) {
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t}
          leading={<MIconButton t={t}><Icon.chevLeft size={22}/></MIconButton>}
          title="Notifications"
          subtitle="3 unread"
          trailing={<>
            <Button t={t} variant="light" color="primary" size="sm">Mark all</Button>
            <MIconButton t={t}><Icon.cog size={20}/></MIconButton>
          </>}/>
      }
      body={
        <MBody t={t} gap={12}>
          <div style={{display:'flex', gap:6, overflowX:'auto'}}>
            <Chip t={t} variant="solid" color="primary" size="md">All · 12</Chip>
            <Chip t={t} variant="flat"  color="danger"  size="md">Urgent · 2</Chip>
            <Chip t={t} variant="flat"  color="warning" size="md">Maintenance · 4</Chip>
            <Chip t={t} variant="flat"  color="primary" size="md">Lending · 1</Chip>
            <Chip t={t} variant="flat"  color="default" size="md">System · 5</Chip>
          </div>

          <MSectionHeading t={t} title="Today"/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            {[
              { i:<Icon.alert size={16}/>,  c:'danger',    t:'HVAC filter overdue by 4 days', s:'Maintenance · 12 min ago', unread:true },
              { i:<Icon.shield size={16}/>, c:'warning',   t:'Dyson V15 warranty ends in 14d', s:'Warranties · 1 h ago', unread:true },
              { i:<Icon.share size={16}/>,  c:'primary',   t:'Mom returned “Bike helmet”',     s:'Lending · 2 h ago', unread:true },
            ].map((n,i,arr)=>(
              <div key={i} style={{
                display:'flex', alignItems:'flex-start', gap:12, padding:'12px 4px',
                borderBottom: i<arr.length-1 ? '1px solid '+t.divider : 'none',
              }}>
                <div style={{
                  width:36, height:36, borderRadius:10,
                  background: t[n.c+'SoftBg'], color: t[n.c+'SoftFg'],
                  display:'inline-flex', alignItems:'center', justifyContent:'center',
                }}>{n.i}</div>
                <div style={{flex:1, minWidth:0}}>
                  <div style={{fontSize:13.5, color:t.fg, fontWeight: n.unread ? 700 : 500, letterSpacing:'-0.005em'}}>{n.t}</div>
                  <div style={{fontSize:11.5, color:t.fgMuted, marginTop:2}}>{n.s}</div>
                </div>
                {n.unread && <span style={{width:8, height:8, borderRadius:99, background: t.primary, marginTop:8, flexShrink:0}}/>}
              </div>
            ))}
          </Card>

          <MSectionHeading t={t} title="Earlier this week"/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            {[
              { i:<Icon.wrench size={16}/>, c:'success',  t:'You completed “Service espresso machine”', s:'Maintenance · yesterday' },
              { i:<Icon.users size={16}/>,  c:'secondary',t:'Liam joined The Smith House',              s:'People · 2 d ago' },
              { i:<Icon.report size={16}/>, c:'primary',  t:'Insurance report ready · May.pdf',          s:'Reports · 3 d ago' },
              { i:<Icon.box size={16}/>,    c:'default',  t:'Backup completed · 612 MB',                s:'System · 5 d ago' },
            ].map((n,i,arr)=>(
              <div key={i} style={{display:'flex', alignItems:'flex-start', gap:12, padding:'12px 4px',
                borderBottom: i<arr.length-1 ? '1px solid '+t.divider : 'none'}}>
                <div style={{width:36, height:36, borderRadius:10, background: t[n.c+'SoftBg']||t.content2, color: t[n.c+'SoftFg']||t.fgMuted, display:'inline-flex', alignItems:'center', justifyContent:'center'}}>{n.i}</div>
                <div style={{flex:1, minWidth:0}}>
                  <div style={{fontSize:13.5, color:t.fg, fontWeight:500}}>{n.t}</div>
                  <div style={{fontSize:11.5, color:t.fgMuted, marginTop:2}}>{n.s}</div>
                </div>
              </div>
            ))}
          </Card>
        </MBody>
      }/>
  );
}

// ─── Search (global) ───
function MSearch({ t }) {
  return (
    <MScreen t={t}
      appbar={
        <MAppBar t={t}
          leading={<MIconButton t={t}><Icon.chevLeft size={22}/></MIconButton>}
          title={<Input t={t} placeholder="Search Hoomi…" size="sm" leftIcon={<Icon.search size={14}/>} value="dewalt"/>}
          trailing={<Button t={t} variant="light" color="primary" size="sm">Cancel</Button>}/>
      }
      body={
        <MBody t={t} gap={12}>
          <div style={{display:'flex', gap:6, overflowX:'auto'}}>
            <Chip t={t} variant="solid" color="primary" size="md">All · 14</Chip>
            <Chip t={t} variant="flat"  color="default" size="md">Items · 8</Chip>
            <Chip t={t} variant="flat"  color="default" size="md">Locations · 1</Chip>
            <Chip t={t} variant="flat"  color="default" size="md">Tags · 2</Chip>
            <Chip t={t} variant="flat"  color="default" size="md">People · 3</Chip>
          </div>

          <MSectionHeading t={t} title="Items"/>
          <div style={{display:'flex', flexDirection:'column', gap:8}}>
            {M_ITEMS.slice(2,5).map(it => <MItemRow key={it.id} t={t} item={it}/>)}
          </div>

          <MSectionHeading t={t} title="Locations"/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            <MListRow t={t}
              leading={<div style={{width:36,height:36, borderRadius:10, background:t.secondarySoftBg, color:t.secondarySoftFg, display:'inline-flex', alignItems:'center', justifyContent:'center'}}><Icon.pin size={16}/></div>}
              title="Garage · DeWalt drawer"
              subtitle="3 items"
              trailing={<Icon.chevRight size={14} stroke={t.fgMuted}/>}
              last/>
          </Card>

          <MSectionHeading t={t} title="People"/>
          <Card t={t} padded={false} style={{padding:'4px 14px'}}>
            <MListRow t={t}
              leading={<Avatar t={t} name="Alex Park" size={36}/>}
              title="Alex Park"
              subtitle="Borrowed drill in March"
              trailing={<Icon.chevRight size={14} stroke={t.fgMuted}/>}
              last/>
          </Card>
        </MBody>
      }/>
  );
}

Object.assign(window, {
  MScanner, MItemCreate, MQuickMenu, MLend, MInvite, MConfirm, MNotifications, MSearch,
});
