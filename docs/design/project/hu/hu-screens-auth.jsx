// Auth + public pages

function AuthFrame({ t, children, width=1280, height=820, dark }) {
  const bg = t.mode === 'dark' ? '#09090b' : t.content2;
  return (
    <ScreenFrame t={t} width={width} height={height}>
      <div style={{
        flex:1, display:'flex', alignItems:'stretch', background:bg,
      }}>
        {/* Left brand pane */}
        <div style={{
          flex:1, padding:'48px 56px', display:'flex', flexDirection:'column',
          background: dark
            ? `linear-gradient(160deg, ${t.primary} 0%, ${t.accent[700]} 55%, ${t.accent[900]} 100%)`
            : `linear-gradient(160deg, ${t.accent[50]} 0%, ${t.accent[100]} 70%)`,
          color: dark ? '#fff' : t.fg,
          position:'relative', overflow:'hidden',
        }}>
          <HoomiLogo t={dark ? {...t, fg:'#fff'} : t}/>
          <div style={{marginTop:'auto', position:'relative', zIndex:1}}>
            <div style={{fontSize:36, fontWeight:800, letterSpacing:'-0.03em', lineHeight:1.05, maxWidth:420}}>
              The inventory your house actually deserves.
            </div>
            <div style={{fontSize:15, marginTop:14, maxWidth:420, opacity:0.85, lineHeight:1.5}}>
              Track every item, warranty, and chore. Scan, lend, maintain. Share with family. One workspace per home.
            </div>
            <div style={{marginTop:24, display:'flex', gap:24, opacity:0.85, fontSize:13}}>
              <div><div style={{fontSize:24, fontWeight:800}}>1,247</div>items tracked</div>
              <div><div style={{fontSize:24, fontWeight:800}}>4</div>collections</div>
              <div><div style={{fontSize:24, fontWeight:800}}>27</div>warranties active</div>
            </div>
          </div>
          {/* decorative circle */}
          <div style={{
            position:'absolute', right:-120, top:-100, width:360, height:360, borderRadius:'50%',
            background: dark ? 'rgba(255,255,255,0.08)' : t.accent[200], opacity:0.5,
          }}/>
        </div>
        {/* Right form pane */}
        <div style={{
          flex:1, display:'flex', alignItems:'center', justifyContent:'center', padding:48,
          background: t.bg,
        }}>
          <div style={{width:'100%', maxWidth:380}}>{children}</div>
        </div>
      </div>
    </ScreenFrame>
  );
}

function ScreenLogin({ t }) {
  return (
    <AuthFrame t={t} dark>
      <div style={{fontSize:28, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>Welcome back</div>
      <div style={{fontSize:14, color:t.fgMuted, marginTop:6}}>Sign in to your Hoomi account.</div>
      <div style={{marginTop:28, display:'flex', flexDirection:'column', gap:14}}>
        <Input t={t} label="Email"    placeholder="you@example.com"  leftIcon={<Icon.mail size={16}/>}/>
        <Input t={t} label="Password" placeholder="••••••••"          type="password" leftIcon={<Icon.lock size={16}/>} rightIcon={<Icon.eye size={16}/>}/>
        <div style={{display:'flex', justifyContent:'space-between', alignItems:'center', fontSize:13}}>
          <Checkbox t={t} label="Remember me"/>
          <a style={{color:t.primary, fontWeight:600}}>Forgot password?</a>
        </div>
        <Button t={t} fullWidth color="primary" size="lg">Sign in</Button>
        <div style={{display:'flex', alignItems:'center', gap:10, color:t.fgDim, fontSize:12, margin:'6px 0'}}>
          <Divider t={t}/><span>OR CONTINUE WITH</span><Divider t={t}/>
        </div>
        <div style={{display:'grid', gridTemplateColumns:'1fr 1fr', gap:8}}>
          <Button t={t} variant="bordered" color="default">Google</Button>
          <Button t={t} variant="bordered" color="default">GitHub</Button>
        </div>
        <div style={{textAlign:'center', fontSize:13, color:t.fgMuted, marginTop:6}}>
          New to Hoomi? <a style={{color:t.primary, fontWeight:600}}>Create an account</a>
        </div>
      </div>
    </AuthFrame>
  );
}

function ScreenRegister({ t }) {
  return (
    <AuthFrame t={t} dark>
      <div style={{fontSize:28, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>Create your account</div>
      <div style={{fontSize:14, color:t.fgMuted, marginTop:6}}>Start tracking your home in minutes.</div>
      <div style={{marginTop:28, display:'flex', flexDirection:'column', gap:14}}>
        <Input t={t} label="Full name"  placeholder="Jordan Smith"     leftIcon={<Icon.user size={16}/>}/>
        <Input t={t} label="Email"      placeholder="you@example.com"  leftIcon={<Icon.mail size={16}/>}/>
        <Input t={t} label="Password"   placeholder="At least 8 chars"  type="password" leftIcon={<Icon.lock size={16}/>}/>
        <Input t={t} label="Invitation token" description="Optional · paste from email" leftIcon={<Icon.key size={16}/>} placeholder="abc-123…"/>
        <Button t={t} fullWidth color="primary" size="lg">Create account</Button>
        <div style={{textAlign:'center', fontSize:13, color:t.fgMuted}}>
          Already have one? <a style={{color:t.primary, fontWeight:600}}>Sign in</a>
        </div>
      </div>
    </AuthFrame>
  );
}

function ScreenForgot({ t }) {
  return (
    <AuthFrame t={t} dark>
      <div style={{fontSize:28, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>Reset password</div>
      <div style={{fontSize:14, color:t.fgMuted, marginTop:6}}>We'll send a recovery link to your inbox.</div>
      <div style={{marginTop:28, display:'flex', flexDirection:'column', gap:14}}>
        <Input t={t} label="Email" placeholder="you@example.com" leftIcon={<Icon.mail size={16}/>}/>
        <Button t={t} fullWidth color="primary" size="lg">Send recovery link</Button>
        <a style={{color:t.primary, fontWeight:600, fontSize:13, marginTop:4}}>← Back to sign in</a>
      </div>
    </AuthFrame>
  );
}

function Screen2FA({ t }) {
  const [tab, setTab] = React.useState('totp');
  return (
    <AuthFrame t={t} dark>
      <div style={{fontSize:28, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>Two-factor verification</div>
      <div style={{fontSize:14, color:t.fgMuted, marginTop:6}}>Open your authenticator app and enter the 6-digit code.</div>
      <div style={{marginTop:22}}>
        <Tabs t={t} variant="solid" fullWidth active={tab} onChange={setTab}
          items={[{key:'totp', label:'TOTP code'},{key:'recovery', label:'Recovery code'}]}/>
        <div style={{marginTop:18, display:'flex', flexDirection:'column', gap:14}}>
          {tab==='totp' ? (
            <div style={{display:'grid', gridTemplateColumns:'repeat(6,1fr)', gap:8}}>
              {['1','2','9','4','3','_'].map((d,i)=>(
                <div key={i} style={{
                  height:54, borderRadius:HU_RADIUS.md, background:t.content2,
                  display:'flex', alignItems:'center', justifyContent:'center', fontSize:22, fontWeight:700, color:t.fg,
                  border:`2px solid ${i===5 ? t.primary : 'transparent'}`,
                }}>{d==='_'?'':d}</div>
              ))}
            </div>
          ) : (
            <Input t={t} label="Recovery code" placeholder="xxxx-xxxx-xxxx-xxxx" leftIcon={<Icon.key size={16}/>}/>
          )}
          <Button t={t} fullWidth color="primary" size="lg">Verify and continue</Button>
          <a style={{color:t.primary, fontWeight:600, fontSize:13, marginTop:4}}>← Back to sign in</a>
        </div>
      </div>
    </AuthFrame>
  );
}

function ScreenBlocked({ t }) {
  return (
    <AuthFrame t={t}>
      <div style={{display:'flex', alignItems:'center', gap:12}}>
        <div style={{
          width:48,height:48,borderRadius:HU_RADIUS.lg, background:t.warningSoftBg, color:t.warningSoftFg,
          display:'inline-flex',alignItems:'center',justifyContent:'center',
        }}><Icon.alert size={22}/></div>
        <div>
          <div style={{fontSize:22, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>Account on hold</div>
          <Chip t={t} color="warning" variant="flat" size="sm">Review pending</Chip>
        </div>
      </div>
      <div style={{fontSize:14, color:t.fgMuted, marginTop:14, lineHeight:1.6}}>
        Your account has been temporarily blocked. Send a note to the instance admins to request a review.
      </div>
      <div style={{marginTop:18, display:'flex', flexDirection:'column', gap:14}}>
        <Textarea t={t} label="Why should we unblock you?" placeholder="A brief explanation helps reviewers." rows={4}/>
        <Button t={t} fullWidth color="primary">Submit unblock request</Button>
        <Button t={t} fullWidth variant="light" color="default" leftIcon={<Icon.logout/>}>Sign out</Button>
      </div>
    </AuthFrame>
  );
}

function PricingCard({ t, plan, price, perMonth, features=[], featured, cta='Choose plan' }) {
  return (
    <div style={{
      flex:1, borderRadius:HU_RADIUS.lg,
      background: featured ? t.primary : t.content1,
      color: featured ? '#fff' : t.fg,
      padding:'28px 24px', border: featured ? '1px solid '+t.primary : '1px solid '+t.border,
      boxShadow: featured ? `0 16px 40px ${t.primary}33` : t.shadowSm,
      display:'flex', flexDirection:'column', gap:14, position:'relative',
    }}>
      {featured && <Chip t={t} color="warning" size="sm" style={{position:'absolute', top:-12, right:18}}>Most popular</Chip>}
      <div style={{fontSize:13, fontWeight:700, opacity:0.85, letterSpacing:'.06em', textTransform:'uppercase'}}>{plan}</div>
      <div style={{display:'flex', alignItems:'baseline', gap:6}}>
        <div style={{fontSize:42, fontWeight:800, letterSpacing:'-0.03em'}}>{price}</div>
        <div style={{fontSize:13, opacity:0.7}}>{perMonth}</div>
      </div>
      <div style={{display:'flex', flexDirection:'column', gap:8, margin:'8px 0', fontSize:13.5}}>
        {features.map((f,i)=>(
          <div key={i} style={{display:'flex', alignItems:'center', gap:8, opacity:0.92}}>
            <Icon.check size={16} stroke={featured?'#fff':t.success} sw={2.4}/>{f}
          </div>
        ))}
      </div>
      <Button t={t} fullWidth color={featured?'default':'primary'} variant={featured?'solid':'flat'}
        style={featured ? {background:'#fff', color:t.primary, border:'1px solid #fff'} : undefined}>{cta}</Button>
    </div>
  );
}

function ScreenSubscribe({ t }) {
  return (
    <ScreenFrame t={t}>
      <div style={{
        flex:1, background:t.content2, overflow:'auto', padding:'48px 56px',
      }}>
        <div style={{display:'flex', alignItems:'center', justifyContent:'space-between', marginBottom:30}}>
          <HoomiLogo t={t}/>
          <Button t={t} variant="light" leftIcon={<Icon.logout size={16}/>}>Sign out</Button>
        </div>
        <div style={{textAlign:'center', marginBottom:32}}>
          <Chip t={t} color="primary" variant="flat">Pricing</Chip>
          <div style={{fontSize:42, fontWeight:800, color:t.fg, letterSpacing:'-0.03em', marginTop:10}}>
            Pick the plan that fits your house.
          </div>
          <div style={{fontSize:15, color:t.fgMuted, marginTop:6, maxWidth:520, margin:'6px auto 0'}}>
            Start free. Upgrade for more storage, members, AI, and modules. Cancel anytime.
          </div>
        </div>
        <div style={{display:'flex', gap:18, maxWidth:980, margin:'0 auto'}}>
          <PricingCard t={t} plan="Free" price="$0" perMonth="/ month"
            features={['1 collection','100 items','1 member','Manual inventory','Community support']}
            cta="Stay on Free"/>
          <PricingCard t={t} plan="Pro" price="$9" perMonth="/ month" featured
            features={['Unlimited items','3 collections · 6 members','Maintenance & lending','OCR + barcode scanner','10 GB storage']}
            cta="Upgrade to Pro"/>
          <PricingCard t={t} plan="Household" price="$19" perMonth="/ month"
            features={['Unlimited collections','Unlimited members + guests','AI / MCP access','Backups & schedules','Priority support']}
            cta="Choose Household"/>
        </div>
        <div style={{textAlign:'center', marginTop:32, color:t.fgMuted, fontSize:13}}>
          Billing is handled by Stripe. VAT/tax shown at checkout.
        </div>
      </div>
    </ScreenFrame>
  );
}

function ScreenNoCollections({ t }) {
  return (
    <ScreenFrame t={t}>
      <div style={{flex:1, display:'flex', flexDirection:'column'}}>
        <header style={{display:'flex', alignItems:'center', justifyContent:'space-between', padding:'18px 28px', borderBottom:'1px solid '+t.divider, background:t.content1}}>
          <HoomiLogo t={t}/>
          <Avatar t={t} name="Jordan Smith"/>
        </header>
        <div style={{flex:1, background:t.content2, display:'flex', alignItems:'center', justifyContent:'center', padding:32}}>
          <Card t={t} style={{maxWidth:580, width:'100%', padding:36, textAlign:'center'}}>
            <div style={{
              width:64,height:64,borderRadius:HU_RADIUS.lg, background:t.primarySoftBg, color:t.primarySoftFg,
              display:'inline-flex',alignItems:'center',justifyContent:'center', margin:'0 auto 18px',
            }}><Icon.home size={28}/></div>
            <div style={{fontSize:24, fontWeight:800, color:t.fg, letterSpacing:'-0.02em'}}>No collections yet</div>
            <div style={{fontSize:14, color:t.fgMuted, marginTop:6}}>Create your own home or join an existing one with an invite link.</div>
            <div style={{display:'flex', gap:10, justifyContent:'center', marginTop:24}}>
              <Button t={t} color="primary" leftIcon={<Icon.plus/>}>Create collection</Button>
              <Button t={t} variant="bordered" color="default" leftIcon={<Icon.link/>}>Join by invitation</Button>
            </div>
          </Card>
        </div>
      </div>
    </ScreenFrame>
  );
}

Object.assign(window, {
  AuthFrame, ScreenLogin, ScreenRegister, ScreenForgot, Screen2FA, ScreenBlocked,
  PricingCard, ScreenSubscribe, ScreenNoCollections,
});
