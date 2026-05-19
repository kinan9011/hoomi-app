// Mobile · Auth & onboarding · public flows
// Splash, Login, Register, 2FA, Forgot, Blocked, Subscribe, NoCollections

function MAuthBg({ t, children }) {
  // Soft gradient hero, used on splash + onboarding.
  const gradient = t.mode==='dark'
    ? `radial-gradient(80% 60% at 30% 0%, ${t.accent[800]} 0%, transparent 60%),
       radial-gradient(80% 60% at 80% 100%, ${t.accent[900]} 0%, transparent 60%),
       linear-gradient(180deg, #0b0b0e 0%, #000 100%)`
    : `radial-gradient(80% 60% at 30% 0%, ${t.accent[100]} 0%, transparent 60%),
       radial-gradient(80% 60% at 80% 100%, ${t.accent[50]} 0%, transparent 70%),
       linear-gradient(180deg, #fff 0%, #fff 100%)`;
  return (
    <div style={{flex:1, background:gradient, display:'flex', flexDirection:'column', minHeight:0}}>{children}</div>
  );
}

function MLogo({ t, size=44 }) {
  return (
    <div style={{display:'inline-flex', alignItems:'center', gap:10}}>
      <div style={{
        width:size, height:size, borderRadius: size*0.32, background:t.primary, color:'#fff',
        display:'inline-flex', alignItems:'center', justifyContent:'center', fontWeight:800,
        fontSize: size*0.55, letterSpacing:'-0.06em', boxShadow:`0 10px 24px ${t.primary}55`,
      }}>h</div>
      <div style={{fontWeight:800, color:t.fg, fontSize: size*0.6, letterSpacing:'-0.03em'}}>Hoomi</div>
    </div>
  );
}

// ─── Splash ───
function MSplash({ t }) {
  return (
    <MPhone t={t}>
      <MAuthBg t={t}>
        <div style={{flex:1, display:'flex', alignItems:'center', justifyContent:'center', flexDirection:'column', gap:18, padding:24}}>
          <div style={{
            width:88, height:88, borderRadius:28, background:t.primary, color:'#fff',
            display:'inline-flex', alignItems:'center', justifyContent:'center', fontWeight:800,
            fontSize:48, letterSpacing:'-0.06em', boxShadow:`0 18px 40px ${t.primary}66`,
          }}>h</div>
          <div style={{textAlign:'center'}}>
            <div style={{fontSize:34, fontWeight:800, color:t.fg, letterSpacing:'-0.03em'}}>Hoomi</div>
            <div style={{fontSize:14, color:t.fgMuted, marginTop:4}}>Your home, organized.</div>
          </div>
        </div>
        <div style={{padding:'0 22px 36px', display:'flex', flexDirection:'column', gap:10}}>
          <Button t={t} color="primary" size="lg" fullWidth>Get started</Button>
          <Button t={t} variant="light" color="default" size="lg" fullWidth>I already have an account</Button>
        </div>
      </MAuthBg>
    </MPhone>
  );
}

// ─── Onboarding ───
const ONBOARD = [
  { title: 'Every item, every room',
    sub: 'Photograph, barcode or import. Hoomi remembers where it is, what it cost, and when the warranty runs out.',
    icon: <Icon.box size={28}/>, color: 'primary' },
  { title: 'Share with the household',
    sub: "Invite people who live with you. Set per-room permissions, lend items, track who's got what.",
    icon: <Icon.users size={28}/>, color: 'secondary' },
  { title: 'Never miss a renewal',
    sub: 'Warranties, maintenance, subscriptions, insurance certificates — all on one calendar.',
    icon: <Icon.calendar size={28}/>, color: 'success' },
];
function MOnboarding({ t, step=1 }) {
  const o = ONBOARD[step-1];
  const c = o.color;
  return (
    <MPhone t={t}>
      <MAuthBg t={t}>
        <div style={{padding:'4px 18px 0', display:'flex', justifyContent:'space-between', alignItems:'center'}}>
          <Button t={t} variant="light" color="default" size="sm">Skip</Button>
          <div style={{display:'flex', gap:6}}>
            {ONBOARD.map((_,i)=>(
              <span key={i} style={{
                width: i===step-1 ? 22 : 6, height:6, borderRadius:3,
                background: i===step-1 ? t.primary : t.content3, transition:'width .2s',
              }}/>
            ))}
          </div>
          <div style={{width:48}}/>
        </div>

        <div style={{flex:1, display:'flex', flexDirection:'column', alignItems:'center', justifyContent:'center', padding:'12px 24px 0', gap:22}}>
          {/* Hero card */}
          <div style={{
            width:'100%', aspectRatio:'1/1', maxHeight:300, borderRadius:32, background: t.content1,
            border:'1px solid '+t.divider, boxShadow:t.shadowMd, padding:18,
            display:'flex', flexDirection:'column', justifyContent:'space-between',
            position:'relative', overflow:'hidden',
          }}>
            <div style={{
              position:'absolute', right:-30, top:-30, width:180, height:180, borderRadius:'50%',
              background: t[c+'SoftBg']||t.primarySoftBg,
            }}/>
            <div style={{position:'relative', display:'flex', alignItems:'center', justifyContent:'space-between'}}>
              <div style={{
                width:54, height:54, borderRadius:16, background:t[c]||t.primary, color:'#fff',
                display:'inline-flex', alignItems:'center', justifyContent:'center',
                boxShadow:`0 10px 22px ${(t[c]||t.primary)}55`,
              }}>{o.icon}</div>
              <Chip t={t} variant="dot" color={c} size="sm">step {step}/3</Chip>
            </div>
            <div style={{position:'relative'}}>
              {step===1 && <ImgPlaceholder t={t} label="grid of household items" height={120} radius="lg"/>}
              {step===2 && <ImgPlaceholder t={t} label="avatars · roles · permissions" height={120} radius="lg"/>}
              {step===3 && <ImgPlaceholder t={t} label="calendar · renewals · alerts" height={120} radius="lg"/>}
            </div>
          </div>

          <div style={{textAlign:'left', width:'100%'}}>
            <div style={{fontSize:26, fontWeight:800, color:t.fg, letterSpacing:'-0.03em', lineHeight:1.15}}>
              {o.title}
            </div>
            <div style={{fontSize:14, color:t.fgMuted, marginTop:8, lineHeight:1.5}}>
              {o.sub}
            </div>
          </div>
        </div>

        <div style={{padding:'12px 22px 30px', display:'flex', gap:10}}>
          <Button t={t} variant="bordered" color="default" size="lg" style={{flex:1}}>Back</Button>
          <Button t={t} color="primary" size="lg" style={{flex:2}} rightIcon={<Icon.arrow size={16}/>}>
            {step===3 ? 'Create my home' : 'Next'}
          </Button>
        </div>
      </MAuthBg>
    </MPhone>
  );
}

// ─── Login ───
function MLogin({ t }) {
  return (
    <MPhone t={t}>
      <MAuthBg t={t}>
        <div style={{padding:'14px 22px 0'}}>
          <MLogo t={t}/>
        </div>
        <div style={{flex:1, padding:'24px 22px 0', display:'flex', flexDirection:'column', gap:18}}>
          <div>
            <div style={{fontSize:30, fontWeight:800, color:t.fg, letterSpacing:'-0.03em', lineHeight:1.1}}>Welcome back</div>
            <div style={{fontSize:14, color:t.fgMuted, marginTop:6}}>Sign in to your Hoomi home.</div>
          </div>

          <div style={{display:'flex', flexDirection:'column', gap:12}}>
            <Input t={t} label="Email" size="lg" value="hannah@smithhome.io" leftIcon={<Icon.mail size={16}/>}/>
            <Input t={t} label="Password" size="lg" type="password" value="••••••••••" leftIcon={<Icon.lock size={16}/>} rightIcon={<Icon.eye size={16}/>}/>
            <div style={{display:'flex', alignItems:'center', justifyContent:'space-between'}}>
              <Checkbox t={t} checked label="Remember me"/>
              <Button t={t} variant="light" color="primary" size="sm">Forgot?</Button>
            </div>
          </div>

          <div style={{display:'flex', flexDirection:'column', gap:10}}>
            <Button t={t} color="primary" size="lg" fullWidth>Sign in</Button>
            <div style={{display:'flex', alignItems:'center', gap:10, color:t.fgMuted, fontSize:12, margin:'4px 0'}}>
              <div style={{flex:1, height:1, background:t.divider}}/>
              <span>or continue with</span>
              <div style={{flex:1, height:1, background:t.divider}}/>
            </div>
            <div style={{display:'flex', gap:8}}>
              <Button t={t} variant="bordered" color="default" size="lg" style={{flex:1}}>Apple</Button>
              <Button t={t} variant="bordered" color="default" size="lg" style={{flex:1}}>Google</Button>
              <Button t={t} variant="bordered" color="default" size="lg" style={{flex:1}}>SSO</Button>
            </div>
          </div>
        </div>

        <div style={{padding:'18px 22px 28px', textAlign:'center', fontSize:13.5, color:t.fgMuted}}>
          Don't have an account? <span style={{color:t.primary, fontWeight:700}}>Create one</span>
        </div>
      </MAuthBg>
    </MPhone>
  );
}

// ─── Register ───
function MRegister({ t }) {
  return (
    <MPhone t={t}>
      <MAuthBg t={t}>
        <div style={{padding:'14px 22px 0', display:'flex', alignItems:'center', justifyContent:'space-between'}}>
          <MIconButton t={t}><Icon.chevLeft size={22}/></MIconButton>
          <MLogo t={t} size={32}/>
          <div style={{width:44}}/>
        </div>
        <div style={{flex:1, overflow:'auto', padding:'14px 22px 16px', display:'flex', flexDirection:'column', gap:14}}>
          <div>
            <div style={{fontSize:28, fontWeight:800, color:t.fg, letterSpacing:'-0.03em', lineHeight:1.1}}>Create your home</div>
            <div style={{fontSize:13.5, color:t.fgMuted, marginTop:6}}>Hoomi pairs a personal account with a household. You can switch homes any time.</div>
          </div>

          <Card t={t} style={{padding:14, background:t.primarySoftBg, border:'1px solid '+t.divider}}>
            <div style={{display:'flex', alignItems:'flex-start', gap:10}}>
              <Icon.zap size={18} stroke={t.primarySoftFg}/>
              <div style={{fontSize:12.5, color:t.primarySoftFg, lineHeight:1.5}}>
                Your account starts on the <b>Free</b> plan — 50 items, 1 collection. Upgrade any time.
              </div>
            </div>
          </Card>

          <div style={{display:'flex', flexDirection:'column', gap:10}}>
            <Input t={t} label="Your name" size="md" value="Hannah Smith"/>
            <Input t={t} label="Email" size="md" type="email" value="hannah@smithhome.io" leftIcon={<Icon.mail size={16}/>}/>
            <Input t={t} label="Password" size="md" type="password" value="••••••••••" leftIcon={<Icon.lock size={16}/>} rightIcon={<Icon.eye size={16}/>} description="At least 12 characters, mixed case, one number."/>
            <Input t={t} label="Home name" size="md" value="The Smith House" leftIcon={<Icon.home size={16}/>}/>
          </div>

          <div style={{display:'flex', alignItems:'flex-start', gap:10, padding:'8px 0'}}>
            <Checkbox t={t} checked/>
            <div style={{fontSize:12, color:t.fgMuted, lineHeight:1.5}}>
              I agree to the <span style={{color:t.primary, fontWeight:600}}>Terms</span> and the <span style={{color:t.primary, fontWeight:600}}>Privacy Policy</span>.
            </div>
          </div>
        </div>

        <div style={{padding:'12px 22px 28px', borderTop:'1px solid '+t.divider, background: t.content1}}>
          <Button t={t} color="primary" size="lg" fullWidth>Create account</Button>
        </div>
      </MAuthBg>
    </MPhone>
  );
}

// ─── 2FA ───
function M2FA({ t }) {
  return (
    <MPhone t={t}>
      <MAuthBg t={t}>
        <div style={{padding:'14px 22px 0', display:'flex', alignItems:'center', justifyContent:'space-between'}}>
          <MIconButton t={t}><Icon.chevLeft size={22}/></MIconButton>
          <div style={{fontSize:13, color:t.fgMuted, fontWeight:600}}>Step 2 of 2</div>
          <div style={{width:44}}/>
        </div>

        <div style={{flex:1, padding:'18px 22px 0', display:'flex', flexDirection:'column', gap:18}}>
          <div style={{
            width:64, height:64, borderRadius:18, background: t.primarySoftBg, color:t.primarySoftFg,
            display:'inline-flex', alignItems:'center', justifyContent:'center',
          }}><Icon.shield size={28}/></div>

          <div>
            <div style={{fontSize:28, fontWeight:800, color:t.fg, letterSpacing:'-0.03em'}}>Enter your code</div>
            <div style={{fontSize:14, color:t.fgMuted, marginTop:6, lineHeight:1.5}}>
              We sent a 6-digit code to <b style={{color:t.fg}}>hannah@s…house.io</b>.
              It expires in <b style={{color:t.warning}}>4:52</b>.
            </div>
          </div>

          <div style={{display:'flex', justifyContent:'space-between', gap:8}}>
            {['9','2','4','8','—','—'].map((d,i)=>(
              <div key={i} style={{
                flex:1, height:64, borderRadius:14, background: t.content2,
                border: i<4 ? '2px solid '+t.primary : '2px solid transparent',
                display:'flex', alignItems:'center', justifyContent:'center',
                fontSize:28, fontWeight:700, color: d==='—' ? t.content4 : t.fg, letterSpacing:'-0.02em',
              }}>{d}</div>
            ))}
          </div>

          <div style={{display:'flex', alignItems:'center', gap:6, fontSize:13, color:t.fgMuted}}>
            <Icon.refresh size={14} stroke={t.fgMuted}/>
            Didn't get it? <span style={{color:t.primary, fontWeight:600}}>Resend code</span>
          </div>

          <Button t={t} color="primary" size="lg" fullWidth>Verify</Button>

          <Card t={t} style={{padding:14}}>
            <div style={{display:'flex', gap:10, alignItems:'flex-start'}}>
              <Icon.key size={18} stroke={t.fgMuted}/>
              <div>
                <div style={{fontSize:13.5, fontWeight:600, color:t.fg}}>Use a passkey instead</div>
                <div style={{fontSize:12, color:t.fgMuted, marginTop:2}}>Sign in with Face ID, fingerprint or your security key.</div>
              </div>
            </div>
          </Card>
        </div>
      </MAuthBg>
    </MPhone>
  );
}

// ─── Forgot password ───
function MForgot({ t }) {
  return (
    <MPhone t={t}>
      <MAuthBg t={t}>
        <div style={{padding:'14px 22px 0'}}>
          <MIconButton t={t}><Icon.chevLeft size={22}/></MIconButton>
        </div>
        <div style={{flex:1, padding:'18px 22px 0', display:'flex', flexDirection:'column', gap:20}}>
          <div>
            <div style={{fontSize:28, fontWeight:800, color:t.fg, letterSpacing:'-0.03em'}}>Reset your password</div>
            <div style={{fontSize:14, color:t.fgMuted, marginTop:6, lineHeight:1.5}}>
              We'll send a reset link to your email. It works for 30 minutes.
            </div>
          </div>
          <Input t={t} label="Email" size="lg" value="hannah@smithhome.io" leftIcon={<Icon.mail size={16}/>}/>
          <Button t={t} color="primary" size="lg" fullWidth>Send reset link</Button>

          <Card t={t} style={{padding:14}}>
            <div style={{fontSize:13, fontWeight:600, color:t.fg, marginBottom:8}}>Other options</div>
            <MListRow t={t} leading={<Icon.key size={20} stroke={t.fgMuted}/>} title="Sign in with passkey" subtitle="If you saved one on this device"/>
            <MListRow t={t} leading={<Icon.help size={20} stroke={t.fgMuted}/>} title="Contact your home owner" subtitle="They can re-invite you" last/>
          </Card>
        </div>
      </MAuthBg>
    </MPhone>
  );
}

// ─── Blocked ───
function MBlocked({ t }) {
  return (
    <MPhone t={t}>
      <MAuthBg t={t}>
        <div style={{flex:1, padding:'40px 24px 0', display:'flex', flexDirection:'column', alignItems:'center', textAlign:'center', gap:18}}>
          <div style={{
            width:88, height:88, borderRadius:26, background: t.dangerSoftBg, color:t.danger,
            display:'inline-flex', alignItems:'center', justifyContent:'center',
          }}><Icon.lock size={40}/></div>
          <div style={{fontSize:26, fontWeight:800, color:t.fg, letterSpacing:'-0.03em'}}>Account paused</div>
          <div style={{fontSize:14, color:t.fgMuted, lineHeight:1.5}}>
            Your account has been temporarily blocked by an administrator.
            Your data is safe — you just can't sign in until this is resolved.
          </div>
          <Card t={t} style={{padding:14, textAlign:'left', width:'100%'}}>
            <div style={{fontSize:12, color:t.fgMuted}}>Reason</div>
            <div style={{fontSize:14, color:t.fg, fontWeight:600, marginTop:2}}>Payment failed on Pro subscription</div>
            <div style={{fontSize:12, color:t.fgMuted, marginTop:8}}>Reference</div>
            <div style={{fontSize:13, color:t.fg, fontFamily:'ui-monospace, monospace', marginTop:2}}>BLK-2026-04829</div>
          </Card>
          <Button t={t} color="primary" size="lg" fullWidth>Request unblock</Button>
          <Button t={t} variant="light" color="default" size="md" fullWidth>Contact support</Button>
        </div>
      </MAuthBg>
    </MPhone>
  );
}

// ─── Subscribe / pricing ───
function MSubscribe({ t }) {
  const tiers = [
    { name:'Free',    price:'€0',     per:'/forever',  items:'50 items',    color:'default',  current:true },
    { name:'Personal',price:'€4',     per:'/month',    items:'2,000 items', color:'primary',  highlight:true },
    { name:'Pro',     price:'€10',    per:'/month',    items:'Unlimited',   color:'secondary' },
  ];
  return (
    <MPhone t={t}>
      <MAuthBg t={t}>
        <MAppBar t={t} transparent
          leading={<MIconButton t={t}><Icon.x size={22}/></MIconButton>}
          title="Choose a plan"
          trailing={<Button t={t} variant="light" color="primary" size="sm">Restore</Button>}/>

        <div style={{flex:1, overflow:'auto', padding:'4px 18px 24px', display:'flex', flexDirection:'column', gap:14}}>
          <div style={{textAlign:'center', padding:'8px 0'}}>
            <div style={{fontSize:26, fontWeight:800, color:t.fg, letterSpacing:'-0.03em', lineHeight:1.15}}>Make Hoomi grow with your home</div>
            <div style={{fontSize:13, color:t.fgMuted, marginTop:6, lineHeight:1.5}}>
              Cancel any time. All plans include backups, sharing and the web app.
            </div>
          </div>

          <div style={{display:'inline-flex', justifyContent:'center'}}>
            <MSegment t={t} active="year" items={[
              {key:'month', label:'Monthly'},
              {key:'year',  label:'Yearly · save 20%'},
            ]}/>
          </div>

          <div style={{display:'flex', flexDirection:'column', gap:10}}>
            {tiers.map(tier=>(
              <Card key={tier.name} t={t} style={{
                padding:16, position:'relative',
                border: tier.highlight ? '2px solid '+t.primary : '1px solid '+t.border,
                background: tier.highlight ? t.primarySoftBg : t.content1,
              }}>
                {tier.highlight && (
                  <div style={{position:'absolute', top:-10, right:14}}>
                    <Chip t={t} color="primary" variant="solid" size="sm">RECOMMENDED</Chip>
                  </div>
                )}
                <div style={{display:'flex', alignItems:'center', justifyContent:'space-between'}}>
                  <div>
                    <div style={{fontSize:18, fontWeight:800, color: tier.highlight ? t.primarySoftFg : t.fg, letterSpacing:'-0.02em'}}>{tier.name}</div>
                    <div style={{fontSize:12, color: tier.highlight ? t.primarySoftFg : t.fgMuted, opacity: tier.highlight ? 0.8 : 1}}>{tier.items}</div>
                  </div>
                  <div style={{textAlign:'right'}}>
                    <div style={{fontSize:22, fontWeight:800, color: tier.highlight ? t.primarySoftFg : t.fg, letterSpacing:'-0.02em'}}>{tier.price}</div>
                    <div style={{fontSize:11, color: tier.highlight ? t.primarySoftFg : t.fgMuted, opacity: tier.highlight ? 0.8 : 1}}>{tier.per}</div>
                  </div>
                </div>
                {tier.current && <Chip t={t} variant="dot" color="success" size="sm" style={{marginTop:10}}>Current plan</Chip>}
              </Card>
            ))}
          </div>

          <Card t={t}>
            <div style={{fontSize:13, fontWeight:700, color:t.fg, marginBottom:10}}>Everything in Personal</div>
            {['Unlimited photos', 'Insurance reports & PDF export', 'Lending & sharing', 'Maintenance calendar', 'Up to 5 household members'].map(f=>(
              <div key={f} style={{display:'flex', alignItems:'center', gap:8, padding:'5px 0', fontSize:13, color:t.fg}}>
                <Icon.check size={16} stroke={t.success} sw={2.4}/> {f}
              </div>
            ))}
          </Card>
        </div>

        <div style={{padding:'12px 22px 30px', borderTop:'1px solid '+t.divider, background:t.content1}}>
          <Button t={t} color="primary" size="lg" fullWidth rightIcon={<Icon.arrow size={16}/>}>Start 14-day free trial</Button>
        </div>
      </MAuthBg>
    </MPhone>
  );
}

// ─── No collections ───
function MNoCollections({ t }) {
  return (
    <MPhone t={t}>
      <MAuthBg t={t}>
        <MAppBar t={t} transparent leading={<MLogo t={t} size={28}/>}
          trailing={<MIconButton t={t} size={40}><Icon.logout size={20}/></MIconButton>}/>

        <div style={{flex:1, padding:'18px 24px 0', display:'flex', flexDirection:'column', alignItems:'center', textAlign:'center', gap:18, overflow:'auto'}}>
          <ImgPlaceholder t={t} label="empty home illustration" height={180} radius="lg" style={{width:'100%'}}/>

          <div>
            <div style={{fontSize:26, fontWeight:800, color:t.fg, letterSpacing:'-0.03em'}}>Welcome to Hoomi</div>
            <div style={{fontSize:14, color:t.fgMuted, marginTop:8, lineHeight:1.5}}>
              You're not part of any home yet. Start a new one — or paste a join code an owner sent you.
            </div>
          </div>

          <div style={{display:'flex', flexDirection:'column', gap:10, width:'100%'}}>
            <Button t={t} color="primary" size="lg" fullWidth leftIcon={<Icon.plus size={18}/>}>Create my own home</Button>
            <Button t={t} variant="bordered" color="default" size="lg" fullWidth leftIcon={<Icon.users size={18}/>}>Join an existing home</Button>
          </div>

          <div style={{display:'flex', alignItems:'center', gap:10, color:t.fgMuted, fontSize:12, width:'100%'}}>
            <div style={{flex:1, height:1, background:t.divider}}/>
            <span>or paste an invite link</span>
            <div style={{flex:1, height:1, background:t.divider}}/>
          </div>

          <Input t={t} placeholder="hoomi.app/join/abc-123-xyz" size="lg" leftIcon={<Icon.link size={16}/>}/>
        </div>
      </MAuthBg>
    </MPhone>
  );
}

Object.assign(window, {
  MAuthBg, MLogo, MSplash, MOnboarding, MLogin, MRegister, M2FA, MForgot, MBlocked, MSubscribe, MNoCollections,
});
