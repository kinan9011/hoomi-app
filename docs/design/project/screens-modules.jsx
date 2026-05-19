// Screens — Inventory, Item detail, Add, Scanner, Locations, Pantry,
// Shopping, Recipes, 3D Printing, Subscriptions, Chores, Equipment,
// Notifications, Search.

// ─────────────────────────────────────────────────────────────
// Inventory list
// ─────────────────────────────────────────────────────────────
function ScreenInventory({ theme, data, navVariant }) {
  return (
    <Phone theme={theme}>
      <TopBar theme={theme} leading={<IconBtn theme={theme}><Icon.menu size={20}/></IconBtn>} title="Inventory" subtitle={`${data.inventory.length} of ${data.pulse.itemsTotal} shown`} large
        trailing={<><IconBtn theme={theme}><Icon.scan size={20}/></IconBtn><IconBtn theme={theme}><Icon.plus size={22}/></IconBtn></>}/>
      <div style={{ padding: '4px 18px 0', display: 'flex', flexDirection: 'column', gap: 8 }}>
        {/* search */}
        <div style={{
          display: 'flex', alignItems: 'center', gap: 8, padding: '10px 14px',
          background: theme.surfaceAlt, borderRadius: 99, border: `1px solid ${theme.hairlineSoft}`,
        }}>
          <Icon.search size={18} stroke={theme.inkMuted}/>
          <span style={{ flex: 1, fontSize: 13, color: theme.inkMuted }}>Search items, tags, locations</span>
          <Icon.filter size={18} stroke={theme.inkSoft}/>
        </div>
        {/* chips */}
        <div style={{ display: 'flex', gap: 6, overflow: 'auto', paddingBottom: 2 }}>
          <Chip theme={theme} label="All" active size="sm"/>
          <Chip theme={theme} label="Smart Home" size="sm"/>
          <Chip theme={theme} label="Tools" size="sm"/>
          <Chip theme={theme} label="Appliances" size="sm"/>
          <Chip theme={theme} label="Kitchen" size="sm"/>
        </div>
      </div>
      <div style={{ flex: 1, overflow: 'auto', padding: '8px 14px 14px', display: 'flex', flexDirection: 'column', gap: 8 }}>
        {data.inventory.map((it, i) => (
          <Card key={i} theme={theme} padding={12}>
            <div style={{ display: 'flex', gap: 12, alignItems: 'center' }}>
              <div style={{ width: 56, height: 56, borderRadius: 14, overflow: 'hidden', flexShrink: 0 }}>
                <Placeholder theme={theme} label="IMG" height={56} radius={14}/>
              </div>
              <div style={{ flex: 1, minWidth: 0 }}>
                <div style={{ fontSize: 14, fontWeight: 700, color: theme.ink, letterSpacing: -0.2 }}>{it.name}</div>
                <div style={{ marginTop: 2, fontSize: 11.5, color: theme.inkSoft, display: 'flex', gap: 6, alignItems: 'center' }}>
                  <Icon.pin size={11}/> {it.loc} · qty {it.qty}
                </div>
                <div style={{ marginTop: 6, display: 'flex', gap: 5 }}>
                  <Chip theme={theme} label={it.tag} size="sm"/>
                  {it.cond && <Chip theme={theme} label={it.cond} size="sm" tone="success"/>}
                </div>
              </div>
              <div style={{ textAlign: 'right' }}>
                <div style={{ fontSize: 14, fontWeight: 800, color: theme.ink, fontFamily: '"JetBrains Mono", monospace' }}>{data.home.currency}{it.value.toFixed(2)}</div>
                <div style={{ fontSize: 10, color: theme.inkMuted, marginTop: 2 }}>warr. {it.warranty}</div>
              </div>
            </div>
          </Card>
        ))}
      </div>
      <BottomNav theme={theme} active="inventory" variant={navVariant}/>
    </Phone>
  );
}

// ─────────────────────────────────────────────────────────────
// Item detail
// ─────────────────────────────────────────────────────────────
function ScreenItemDetail({ theme, data, navVariant }) {
  const it = data.inventory[0];
  return (
    <Phone theme={theme} statusBarStyle="light">
      {/* hero image */}
      <div style={{ position: 'absolute', top: 0, left: 0, right: 0, height: 240, zIndex: 0 }}>
        <Placeholder theme={theme} label="HERO PHOTO · ITEM" height={240} radius={0} accent/>
      </div>
      <div style={{ position: 'relative', zIndex: 1, padding: '6px 14px', display: 'flex', justifyContent: 'space-between' }}>
        <IconBtn theme={theme} size={36}><div style={{ background: 'rgba(0,0,0,.35)', width: 36, height: 36, borderRadius: 18, display: 'flex', alignItems: 'center', justifyContent: 'center', color: '#fff' }}><Icon.back size={18}/></div></IconBtn>
        <div style={{ display: 'flex', gap: 8 }}>
          <IconBtn theme={theme} size={36}><div style={{ background: 'rgba(0,0,0,.35)', width: 36, height: 36, borderRadius: 18, display: 'flex', alignItems: 'center', justifyContent: 'center', color: '#fff' }}><Icon.share size={18}/></div></IconBtn>
          <IconBtn theme={theme} size={36}><div style={{ background: 'rgba(0,0,0,.35)', width: 36, height: 36, borderRadius: 18, display: 'flex', alignItems: 'center', justifyContent: 'center', color: '#fff' }}><Icon.more size={18}/></div></IconBtn>
        </div>
      </div>
      {/* sheet */}
      <div style={{
        position: 'relative', zIndex: 1, marginTop: 160, flex: 1,
        borderTopLeftRadius: 28, borderTopRightRadius: 28, background: theme.bg,
        padding: '18px 18px 14px', display: 'flex', flexDirection: 'column', gap: 12,
        overflow: 'auto',
      }}>
        <div style={{ display: 'flex', alignItems: 'flex-start', justifyContent: 'space-between', gap: 12 }}>
          <div style={{ flex: 1, minWidth: 0 }}>
            <div style={{ display: 'flex', gap: 6, marginBottom: 6 }}>
              <Chip theme={theme} label={it.tag} tone="accent" size="sm"/>
              <Chip theme={theme} label={it.cond} tone="success" size="sm"/>
            </div>
            <div style={{ fontSize: 22, fontWeight: 800, color: theme.ink, letterSpacing: -0.6, lineHeight: 1.15 }}>{it.name}</div>
            <div style={{ marginTop: 4, fontSize: 12, color: theme.inkSoft }}>Entry · purchased Mar 2025 · #A-2031</div>
          </div>
          <div style={{ textAlign: 'right' }}>
            <div style={{ fontSize: 22, fontWeight: 800, color: theme.ink, fontFamily: '"JetBrains Mono", monospace' }}>{data.home.currency}{it.value}</div>
            <div style={{ fontSize: 10.5, color: theme.inkMuted, marginTop: 2 }}>insured</div>
          </div>
        </div>

        <div style={{ display: 'flex', gap: 8 }}>
          <Button theme={theme} kind="primary" label="Lend" icon={<Icon.share size={16}/>} full/>
          <Button theme={theme} kind="soft" label="Move" icon={<Icon.pin size={16}/>} full/>
          <Button theme={theme} kind="outlined" label="QR" icon={<Icon.qr size={16}/>}/>
        </div>

        <Card theme={theme} padding={0}>
          {[
            { l: 'Location', v: it.loc, ic: Icon.pin },
            { l: 'Quantity', v: `${it.qty} pcs`, ic: Icon.box },
            { l: 'Warranty until', v: it.warranty, ic: Icon.shield },
            { l: 'Lent to', v: '—', ic: Icon.user },
          ].map((row, i, a) => (
            <div key={i} style={{ display: 'flex', alignItems: 'center', gap: 12, padding: '12px 14px',
              borderBottom: i < a.length - 1 ? `1px solid ${theme.hairlineSoft}` : 'none',
            }}>
              <div style={{ width: 30, height: 30, borderRadius: 9, background: theme.surfaceAlt, color: theme.inkSoft, display: 'flex', alignItems: 'center', justifyContent: 'center' }}><row.ic size={16}/></div>
              <div style={{ flex: 1, fontSize: 12.5, color: theme.inkSoft }}>{row.l}</div>
              <div style={{ fontSize: 13, fontWeight: 700, color: theme.ink }}>{row.v}</div>
            </div>
          ))}
        </Card>

        <SectionHeader theme={theme} title="Attachments" action="Add"/>
        <div style={{ display: 'flex', gap: 8 }}>
          <Card theme={theme} padding={10} style={{ flex: 1, display: 'flex', flexDirection: 'column', gap: 6 }}>
            <Icon.receipt size={18} stroke={theme.accent}/>
            <div style={{ fontSize: 11, fontWeight: 700, color: theme.ink }}>receipt.pdf</div>
            <div style={{ fontSize: 10, color: theme.inkMuted }}>248 KB</div>
          </Card>
          <Card theme={theme} padding={10} style={{ flex: 1, display: 'flex', flexDirection: 'column', gap: 6 }}>
            <Icon.book size={18} stroke={theme.accent}/>
            <div style={{ fontSize: 11, fontWeight: 700, color: theme.ink }}>manual.pdf</div>
            <div style={{ fontSize: 10, color: theme.inkMuted }}>2.1 MB</div>
          </Card>
          <Card theme={theme} padding={10} style={{ flex: 1, display: 'flex', flexDirection: 'column', gap: 6 }}>
            <Icon.shield size={18} stroke={theme.accent}/>
            <div style={{ fontSize: 11, fontWeight: 700, color: theme.ink }}>warranty</div>
            <div style={{ fontSize: 10, color: theme.inkMuted }}>JPG</div>
          </Card>
        </div>
      </div>
    </Phone>
  );
}

// ─────────────────────────────────────────────────────────────
// Add item
// ─────────────────────────────────────────────────────────────
function ScreenAddItem({ theme }) {
  return (
    <Phone theme={theme}>
      <TopBar theme={theme} title="New item" onBack={() => {}} trailing={<span style={{ fontSize: 13, fontWeight: 700, color: theme.accent, padding: '4px 10px' }}>Save</span>}/>
      <div style={{ padding: '6px 18px 14px', display: 'flex', flexDirection: 'column', gap: 12, overflow: 'auto', flex: 1 }}>
        <Placeholder theme={theme} label="TAP TO ADD PHOTO" height={150} accent/>
        <FieldGroup theme={theme} label="Name" value="Bosch 18V Drill Kit"/>
        <div style={{ display: 'flex', gap: 10 }}>
          <div style={{ flex: 1 }}><FieldGroup theme={theme} label="Quantity" value="1"/></div>
          <div style={{ flex: 1 }}><FieldGroup theme={theme} label="Value" value="€189.00"/></div>
        </div>
        <FieldGroup theme={theme} label="Location" value="Garage › Workbench" trailing={<Icon.chev size={16} stroke={theme.inkMuted}/>}/>
        <div>
          <SectionHeader theme={theme} title="Tags"/>
          <div style={{ display: 'flex', gap: 6, flexWrap: 'wrap' }}>
            <Chip theme={theme} label="Tools" tone="accent" active size="sm"/>
            <Chip theme={theme} label="Cordless" tone="accent" active size="sm"/>
            <Chip theme={theme} label="+ add tag" size="sm"/>
          </div>
        </div>
        <Card theme={theme}>
          <div style={{ display: 'flex', alignItems: 'center', gap: 10 }}>
            <div style={{ width: 36, height: 36, borderRadius: 10, background: theme.accentSoft, color: theme.accent, display: 'flex', alignItems: 'center', justifyContent: 'center' }}><Icon.scan size={18}/></div>
            <div style={{ flex: 1 }}>
              <div style={{ fontSize: 13, fontWeight: 700, color: theme.ink }}>Scan a barcode</div>
              <div style={{ fontSize: 11, color: theme.inkSoft }}>Auto-fill name, brand & photo</div>
            </div>
            <Icon.chev size={16} stroke={theme.inkMuted}/>
          </div>
        </Card>
        <FieldGroup theme={theme} label="Warranty until" value="Jan 2028" trailing={<Icon.calendar size={16} stroke={theme.inkMuted}/>}/>
        <FieldGroup theme={theme} label="Notes" value="Comes with 2 batteries + impact driver. Receipt attached."/>
      </div>
    </Phone>
  );
}

// ─────────────────────────────────────────────────────────────
// Scanner
// ─────────────────────────────────────────────────────────────
function ScreenScanner({ theme }) {
  return (
    <Phone theme={theme} statusBarStyle="light">
      <div style={{ position: 'absolute', inset: 0, background: '#0c0a08' }}>
        {/* Simulated camera feed */}
        <div style={{
          position: 'absolute', inset: 0,
          background: `radial-gradient(circle at 50% 38%, oklch(0.32 0.04 50), oklch(0.10 0.01 50))`,
        }}/>
        {/* Scan box */}
        <div style={{
          position: 'absolute', left: '50%', top: '38%', transform: 'translate(-50%, -50%)',
          width: 240, height: 240, borderRadius: 24,
        }}>
          {[
            { t: 0,   l: 0,   r: 'M0 24V4a4 4 0 0 1 4-4h20' },
            { t: 0,   r: 0,   r2: 'M24 0H4a4 4 0 0 0-4 4v20', flip: 'scaleX(-1)' },
            { b: 0,   l: 0,   r3: 'M0 0v20a4 4 0 0 0 4 4h20', flip: 'scaleY(-1)' },
            { b: 0,   r: 0,   r4: 'M24 0v20a4 4 0 0 1-4 4H0', flip: 'scale(-1,-1)' },
          ].map((c, i) => (
            <svg key={i} width="28" height="28" viewBox="0 0 28 28" style={{ position: 'absolute',
              top: c.t === 0 ? -2 : undefined, bottom: c.b === 0 ? -2 : undefined,
              left: c.l === 0 ? -2 : undefined, right: c.r === 0 ? -2 : undefined,
              transform: c.flip,
            }}>
              <path d="M2 28V6a4 4 0 0 1 4-4h22" fill="none" stroke={theme.accent} strokeWidth="3.5" strokeLinecap="round"/>
            </svg>
          ))}
          {/* scanning line */}
          <div style={{
            position: 'absolute', left: 16, right: 16, top: '50%',
            height: 2, background: theme.accent, opacity: 0.85,
            boxShadow: `0 0 12px ${theme.accent}`,
          }}/>
        </div>

        {/* mode chips */}
        <div style={{
          position: 'absolute', left: 0, right: 0, top: 60, display: 'flex', justifyContent: 'center', gap: 6,
        }}>
          <Chip theme={theme} label="Barcode" active size="sm"/>
          <Chip theme={theme} label="QR label" size="sm"/>
          <Chip theme={theme} label="OCR" size="sm"/>
        </div>

        {/* bottom sheet */}
        <div style={{
          position: 'absolute', left: 12, right: 12, bottom: 24,
          padding: 16, borderRadius: 22, background: theme.surface,
          border: `1px solid ${theme.hairlineSoft}`,
          boxShadow: theme.shadow,
        }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
            <div style={{ width: 48, height: 48, borderRadius: 12, background: theme.accentSoft, color: theme.accent, display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
              <Icon.bolt size={22}/>
            </div>
            <div style={{ flex: 1 }}>
              <div style={{ fontSize: 11, fontWeight: 700, textTransform: 'uppercase', letterSpacing: 0.6, color: theme.accent }}>Match found</div>
              <div style={{ fontSize: 14, fontWeight: 800, color: theme.ink, letterSpacing: -0.2 }}>San Marzano Pelati 400g</div>
              <div style={{ fontSize: 11, color: theme.inkSoft }}>Open Food Facts · 2 cans in pantry</div>
            </div>
          </div>
          <div style={{ marginTop: 12, display: 'flex', gap: 8 }}>
            <Button theme={theme} kind="outlined" label="Edit" full/>
            <Button theme={theme} kind="primary"  label="Add to pantry" full/>
          </div>
        </div>

        {/* close */}
        <div style={{
          position: 'absolute', top: 12, left: 12, width: 40, height: 40, borderRadius: 20,
          background: 'rgba(255,255,255,.15)', display: 'flex', alignItems: 'center', justifyContent: 'center',
          color: '#fff',
        }}><Icon.x size={20}/></div>
        <div style={{
          position: 'absolute', top: 12, right: 12, width: 40, height: 40, borderRadius: 20,
          background: 'rgba(255,255,255,.15)', display: 'flex', alignItems: 'center', justifyContent: 'center',
          color: '#fff',
        }}><Icon.bolt size={20}/></div>
      </div>
    </Phone>
  );
}

// ─────────────────────────────────────────────────────────────
// Locations
// ─────────────────────────────────────────────────────────────
function ScreenLocations({ theme, data, navVariant }) {
  return (
    <Phone theme={theme}>
      <TopBar theme={theme} leading={<IconBtn theme={theme}><Icon.menu size={20}/></IconBtn>} title="Locations" subtitle="Where things live" large
        trailing={<><IconBtn theme={theme}><Icon.grid size={20}/></IconBtn><IconBtn theme={theme}><Icon.plus size={22}/></IconBtn></>}/>
      <div style={{ padding: '6px 18px 14px', display: 'flex', flexDirection: 'column', gap: 8, flex: 1, overflow: 'auto' }}>
        {data.locations.map((l, i) => (
          <Card key={i} theme={theme} padding={12}>
            <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
              <div style={{ width: 44, height: 44, borderRadius: 12, background: theme.accentSoft, display: 'flex', alignItems: 'center', justifyContent: 'center', fontSize: 20 }}>
                {l.emoji}
              </div>
              <div style={{ flex: 1 }}>
                <div style={{ fontSize: 14, fontWeight: 700, color: theme.ink }}>{l.name}</div>
                <div style={{ fontSize: 11, color: theme.inkSoft }}>{l.items} items</div>
              </div>
              <Icon.chev size={16} stroke={theme.inkMuted}/>
            </div>
          </Card>
        ))}
      </div>
      <BottomNav theme={theme} active="inventory" variant={navVariant}/>
    </Phone>
  );
}

// ─────────────────────────────────────────────────────────────
// Pantry
// ─────────────────────────────────────────────────────────────
function ScreenPantry({ theme, data, navVariant }) {
  return (
    <Phone theme={theme}>
      <TopBar theme={theme} leading={<IconBtn theme={theme}><Icon.menu size={20}/></IconBtn>} title="Pantry" subtitle="Food & freshness" large
        trailing={<><IconBtn theme={theme}><Icon.scan size={20}/></IconBtn><IconBtn theme={theme}><Icon.plus size={22}/></IconBtn></>}/>
      <div style={{ padding: '4px 18px 0', display: 'flex', gap: 8 }}>
        <Stat theme={theme} label="Items" value={data.pantry.length} hint="in stock"/>
        <Stat theme={theme} label="Expiring" value={data.pantry.filter(p => p.tone === 'danger').length} hint="≤ 2 days" tone="danger"/>
        <Stat theme={theme} label="Health" value="92%" hint="freshness" tone="success"/>
      </div>
      <div style={{ padding: '10px 18px 4px', display: 'flex', gap: 6, overflow: 'auto' }}>
        {['All', 'Produce', 'Dairy', 'Snacks', 'Canned', 'Bakery'].map((t, i) => <Chip key={t} theme={theme} label={t} active={i === 0} size="sm"/>)}
      </div>
      <div style={{ flex: 1, overflow: 'auto', padding: '6px 14px 14px', display: 'flex', flexDirection: 'column', gap: 8 }}>
        {data.pantry.map((p, i) => (
          <Card key={i} theme={theme} padding={12}>
            <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
              <ExpiryRing theme={theme} days={p.expIn}/>
              <div style={{ flex: 1, minWidth: 0 }}>
                <div style={{ fontSize: 13.5, fontWeight: 700, color: theme.ink }}>{p.name}</div>
                <div style={{ fontSize: 11, color: theme.inkSoft }}>{p.cat} · {p.loc} · {p.qty}</div>
              </div>
              <Chip theme={theme} label={p.expIn === 1 ? '1 day' : p.expIn < 30 ? `${p.expIn} d` : `${Math.floor(p.expIn/30)} mo`} tone={p.tone} size="sm"/>
            </div>
          </Card>
        ))}
      </div>
      <BottomNav theme={theme} active="inventory" variant={navVariant}/>
    </Phone>
  );
}

function ExpiryRing({ theme, days }) {
  const max = 30;
  const pct = Math.max(0.05, Math.min(1, days / max));
  const tone = days <= 2 ? theme.danger : days <= 7 ? theme.warning : theme.success;
  const r = 18, c = 2 * Math.PI * r;
  return (
    <div style={{ position: 'relative', width: 44, height: 44 }}>
      <svg width="44" height="44" viewBox="0 0 44 44">
        <circle cx="22" cy="22" r={r} fill="none" stroke={theme.hairline} strokeWidth="3"/>
        <circle cx="22" cy="22" r={r} fill="none" stroke={tone} strokeWidth="3" strokeDasharray={`${pct*c} ${c}`} strokeDashoffset={c*0.25} transform="rotate(-90 22 22)" strokeLinecap="round"/>
      </svg>
      <div style={{ position: 'absolute', inset: 0, display: 'flex', alignItems: 'center', justifyContent: 'center', fontSize: 11, fontWeight: 800, color: tone }}>
        {days < 100 ? days : '∞'}
      </div>
    </div>
  );
}

// ─────────────────────────────────────────────────────────────
// Shopping list
// ─────────────────────────────────────────────────────────────
function ScreenShopping({ theme, data, navVariant }) {
  const groups = {};
  data.shoppingItems.forEach(s => { (groups[s.cat] ??= []).push(s); });
  return (
    <Phone theme={theme}>
      <TopBar theme={theme} title="Weekly Run" subtitle="Migros · 11 items · due Sat" large onBack={() => {}}
        trailing={<><IconBtn theme={theme}><Icon.share size={20}/></IconBtn><IconBtn theme={theme}><Icon.more size={20}/></IconBtn></>}/>
      <div style={{ padding: '0 18px' }}>
        <div style={{
          display: 'flex', alignItems: 'center', gap: 10,
          padding: '12px 14px', borderRadius: 16, background: theme.accentSoft, color: theme.accent,
        }}>
          <Icon.cart size={18}/>
          <div style={{ flex: 1, fontSize: 12.5, fontWeight: 700 }}>2 of 6 done</div>
          <Progress theme={theme} value={33} color={theme.accent} height={5}/>
          <div style={{ width: 36 }}/>
        </div>
      </div>
      <div style={{ flex: 1, overflow: 'auto', padding: '10px 14px 14px', display: 'flex', flexDirection: 'column', gap: 10 }}>
        {Object.entries(groups).map(([cat, items]) => (
          <div key={cat}>
            <SectionHeader theme={theme} title={cat}/>
            <Card theme={theme} padding={0}>
              {items.map((s, i, a) => (
                <div key={i} style={{ display: 'flex', alignItems: 'center', gap: 12, padding: '12px 14px',
                  borderBottom: i < a.length - 1 ? `1px solid ${theme.hairlineSoft}` : 'none',
                }}>
                  <div style={{
                    width: 22, height: 22, borderRadius: 7, border: `2px solid ${s.done ? theme.accent : theme.hairline}`,
                    background: s.done ? theme.accent : 'transparent', color: theme.accentInk,
                    display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0,
                  }}>{s.done && <Icon.check size={14} sw={3}/>}</div>
                  <div style={{ flex: 1, fontSize: 13.5, fontWeight: 600, color: s.done ? theme.inkMuted : theme.ink, textDecoration: s.done ? 'line-through' : 'none' }}>{s.name}</div>
                  <div style={{ fontSize: 12, color: theme.inkSoft, fontFamily: '"JetBrains Mono", monospace' }}>{s.qty}</div>
                </div>
              ))}
            </Card>
          </div>
        ))}
      </div>
      {/* quick add */}
      <div style={{ padding: '0 14px 12px' }}>
        <div style={{
          display: 'flex', alignItems: 'center', gap: 10, padding: '10px 14px',
          background: theme.surfaceAlt, borderRadius: 99, border: `1px solid ${theme.hairlineSoft}`,
        }}>
          <Icon.plus size={18} stroke={theme.accent}/>
          <span style={{ flex: 1, fontSize: 13, color: theme.inkMuted }}>Quick add an item…</span>
          <Icon.scan size={18} stroke={theme.inkSoft}/>
        </div>
      </div>
      <BottomNav theme={theme} active="inventory" variant={navVariant}/>
    </Phone>
  );
}

// ─────────────────────────────────────────────────────────────
// Recipes list
// ─────────────────────────────────────────────────────────────
function ScreenRecipes({ theme, data, navVariant }) {
  return (
    <Phone theme={theme}>
      <TopBar theme={theme} leading={<IconBtn theme={theme}><Icon.menu size={20}/></IconBtn>} title="Recipes" subtitle="Linked to your pantry" large
        trailing={<><IconBtn theme={theme}><Icon.search size={20}/></IconBtn><IconBtn theme={theme}><Icon.plus size={22}/></IconBtn></>}/>
      <div style={{ padding: '4px 18px 0', display: 'flex', gap: 6, overflow: 'auto' }}>
        {['All', 'Ready to cook', 'Italian', 'Vegetarian', 'Quick', '< 30m'].map((t, i) => <Chip key={t} theme={theme} label={t} active={i === 0} size="sm"/>)}
      </div>
      <div style={{ flex: 1, overflow: 'auto', padding: '10px 14px 14px', display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 10, alignContent: 'start' }}>
        {data.recipes.map((r, i) => (
          <Card key={i} theme={theme} padding={0} radius={18}>
            <Placeholder theme={theme} label={"DISH " + (i + 1)} height={110} radius={0} accent/>
            <div style={{ padding: 12 }}>
              <div style={{ fontSize: 12.5, fontWeight: 800, color: theme.ink, letterSpacing: -0.1, lineHeight: 1.2 }}>{r.name}</div>
              <div style={{ marginTop: 4, fontSize: 10.5, color: theme.inkSoft, display: 'flex', gap: 4, alignItems: 'center' }}>
                <Icon.clock size={11}/> {r.time}m · {r.servings} svg
              </div>
              <div style={{ marginTop: 8 }}>
                <div style={{ fontSize: 9.5, fontWeight: 700, color: theme.inkMuted, textTransform: 'uppercase', letterSpacing: 0.5 }}>Pantry ready</div>
                <div style={{ marginTop: 4, display: 'flex', alignItems: 'center', gap: 6 }}>
                  <Progress theme={theme} value={r.ready * 100} color={r.ready > 0.7 ? theme.success : r.ready > 0.4 ? theme.warning : theme.danger} height={5}/>
                  <span style={{ fontSize: 10, fontWeight: 700, color: theme.ink, fontFamily: '"JetBrains Mono", monospace' }}>{Math.round(r.ready * 100)}%</span>
                </div>
              </div>
            </div>
          </Card>
        ))}
      </div>
      <BottomNav theme={theme} active="inventory" variant={navVariant}/>
    </Phone>
  );
}

// ─────────────────────────────────────────────────────────────
// Recipe detail (Spaghetti alla Norma)
// ─────────────────────────────────────────────────────────────
function ScreenRecipeDetail({ theme, data }) {
  return (
    <Phone theme={theme} statusBarStyle="light">
      <div style={{ position: 'absolute', top: 0, left: 0, right: 0, height: 280, zIndex: 0 }}>
        <Placeholder theme={theme} label="DISH HERO · SPAGHETTI ALLA NORMA" height={280} radius={0} accent/>
        <div style={{ position: 'absolute', inset: 0, background: 'linear-gradient(to bottom, rgba(0,0,0,.25) 0%, transparent 40%, rgba(0,0,0,.35) 100%)' }}/>
      </div>
      <div style={{ position: 'relative', zIndex: 1, padding: '6px 14px', display: 'flex', justifyContent: 'space-between' }}>
        <div style={{ background: 'rgba(0,0,0,.35)', width: 36, height: 36, borderRadius: 18, display: 'flex', alignItems: 'center', justifyContent: 'center', color: '#fff' }}><Icon.back size={18}/></div>
        <div style={{ display: 'flex', gap: 8 }}>
          <div style={{ background: 'rgba(0,0,0,.35)', width: 36, height: 36, borderRadius: 18, display: 'flex', alignItems: 'center', justifyContent: 'center', color: '#fff' }}><Icon.heart size={18}/></div>
          <div style={{ background: 'rgba(0,0,0,.35)', width: 36, height: 36, borderRadius: 18, display: 'flex', alignItems: 'center', justifyContent: 'center', color: '#fff' }}><Icon.share size={18}/></div>
        </div>
      </div>
      <div style={{ position: 'relative', zIndex: 1, marginTop: 200, flex: 1,
        borderTopLeftRadius: 28, borderTopRightRadius: 28, background: theme.bg,
        padding: '18px 18px 14px', display: 'flex', flexDirection: 'column', gap: 14, overflow: 'auto',
      }}>
        <div>
          <div style={{ display: 'flex', gap: 6, marginBottom: 6 }}>
            <Chip theme={theme} label="Italian" tone="accent" size="sm"/>
            <Chip theme={theme} label="Vegetarian" tone="success" size="sm"/>
          </div>
          <div style={{ fontSize: 24, fontWeight: 800, color: theme.ink, letterSpacing: -0.6, lineHeight: 1.15 }}>Spaghetti alla Norma</div>
          <div style={{ marginTop: 4, fontSize: 12, color: theme.inkSoft }}>By Buona · 35 min · 4 servings</div>
        </div>
        <div style={{ display: 'flex', gap: 8 }}>
          <Stat theme={theme} label="Pantry" value="60%" hint="6 / 10 ready" tone="warning"/>
          <Stat theme={theme} label="Time" value="35m" hint="Hands-on 15m"/>
          <Stat theme={theme} label="Cost" value="€7.40" hint="est. per batch" tone="success"/>
        </div>
        <div>
          <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between' }}>
            <SectionHeader theme={theme} title="Ingredients (10)"/>
            <Chip theme={theme} label="Add missing to list" tone="accent" size="sm" icon={<Icon.cart size={11}/>}/>
          </div>
          <Card theme={theme} padding={0}>
            {[
              { n: "Spaghetti",          q: "500 g",  ok: true },
              { n: "Eggplant",           q: "2",      ok: false },
              { n: "Pelati (canned)",    q: "2 cans", ok: true },
              { n: "Ricotta Salata",     q: "150 g",  ok: true },
              { n: "Basil",              q: "1 bunch", ok: false },
            ].map((ing, i, a) => (
              <div key={i} style={{ display: 'flex', alignItems: 'center', gap: 12, padding: '12px 14px',
                borderBottom: i < a.length - 1 ? `1px solid ${theme.hairlineSoft}` : 'none',
              }}>
                <div style={{ width: 24, height: 24, borderRadius: 8, background: ing.ok ? tint(theme.success, theme.mode) : tint(theme.danger, theme.mode), color: ing.ok ? theme.success : theme.danger, display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
                  {ing.ok ? <Icon.check size={14} sw={3}/> : <Icon.x size={14} sw={3}/>}
                </div>
                <div style={{ flex: 1, fontSize: 13.5, fontWeight: 600, color: theme.ink }}>{ing.n}</div>
                <div style={{ fontSize: 12, color: theme.inkSoft, fontFamily: '"JetBrains Mono", monospace' }}>{ing.q}</div>
              </div>
            ))}
          </Card>
        </div>
        <Button theme={theme} kind="primary" full size="lg" label="Start cooking" iconRight={<Icon.arrow size={18}/>}/>
      </div>
    </Phone>
  );
}

Object.assign(window, {
  ScreenInventory, ScreenItemDetail, ScreenAddItem, ScreenScanner,
  ScreenLocations, ScreenPantry, ScreenShopping, ScreenRecipes, ScreenRecipeDetail,
  ExpiryRing,
});
