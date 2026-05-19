// HeroUI-flavor primitives.
const HU_RADIUS = { sm: 8, md: 12, lg: 16, xl: 20, full: 9999 };

function Button({ variant='solid', color='primary', size='md', radius='md', children, t, leftIcon, rightIcon, fullWidth, disabled, style, onClick }) {
  const cBase = t[color] || t.primary;
  const soft  = t[color+'SoftBg'] || t.primarySoftBg;
  const softFg= t[color+'SoftFg'] || t.primarySoftFg;
  const fgOn = t[color+'Fg'] || t.primaryFg;
  const sizes = {
    sm: { h:32, px:12, fs:13, gap:6, ic:14 },
    md: { h:40, px:16, fs:14, gap:8, ic:16 },
    lg: { h:48, px:24, fs:16, gap:8, ic:18 },
  }[size];
  const variants = {
    solid:    { bg:cBase, color:fgOn, border:'1px solid '+cBase },
    flat:     { bg:soft,  color:softFg, border:'1px solid transparent' },
    bordered: { bg:'transparent', color:cBase, border:'2px solid '+cBase },
    light:    { bg:'transparent', color:cBase, border:'1px solid transparent' },
    faded:    { bg:t.content2, color:t.fg, border:'1px solid '+t.border },
    ghost:    { bg:'transparent', color:t.fg, border:'1px solid '+t.border },
    shadow:   { bg:cBase, color:fgOn, border:'1px solid '+cBase, boxShadow:`0 4px 14px ${cBase}55` },
  }[variant];
  return (
    <button onClick={onClick} disabled={disabled}
      style={{
        height:sizes.h, padding:`0 ${sizes.px}px`, fontSize:sizes.fs, fontWeight:600,
        gap:sizes.gap, display:'inline-flex', alignItems:'center', justifyContent:'center',
        borderRadius: HU_RADIUS[radius], cursor:'pointer', fontFamily:'inherit',
        width: fullWidth ? '100%' : undefined, letterSpacing:'-0.01em',
        opacity: disabled ? 0.5 : 1,
        ...variants, ...style,
      }}>
      {leftIcon && React.cloneElement(leftIcon, { size: sizes.ic })}
      {children}
      {rightIcon && React.cloneElement(rightIcon, { size: sizes.ic })}
    </button>
  );
}

function IconButton({ t, color='default', variant='light', size='md', children, style, onClick, title }) {
  const dims = { sm:32, md:36, lg:40 }[size];
  return (
    <Button t={t} color={color} variant={variant} size={size}
      onClick={onClick}
      style={{ width:dims, height:dims, padding:0, ...style }}>
      <span title={title} style={{display:'inline-flex'}}>{children}</span>
    </Button>
  );
}

function Card({ t, children, radius='lg', shadow='sm', style, padded=true, hoverable }) {
  return (
    <div style={{
      background: t.content1,
      borderRadius: HU_RADIUS[radius],
      boxShadow: shadow === 'md' ? t.shadowMd : (shadow === 'sm' ? t.shadowSm : 'none'),
      border: shadow === 'none' ? '1px solid '+t.border : '1px solid '+t.border,
      padding: padded ? 20 : 0,
      ...style,
    }}>{children}</div>
  );
}

function CardHeader({ t, title, subtitle, action, style, leading }) {
  return (
    <div style={{ display:'flex', alignItems:'flex-start', gap:12, marginBottom:16, ...style }}>
      {leading}
      <div style={{flex:1, minWidth:0}}>
        <div style={{fontSize:16, fontWeight:700, color:t.fg, letterSpacing:'-0.01em'}}>{title}</div>
        {subtitle && <div style={{fontSize:13, color:t.fgMuted, marginTop:2}}>{subtitle}</div>}
      </div>
      {action}
    </div>
  );
}

function Chip({ t, color='default', variant='flat', children, size='md', leftIcon, onClose, style }) {
  const cBase = t[color] || t.fgMuted;
  const soft  = t[color+'SoftBg'] || t.content2;
  const softFg= t[color+'SoftFg'] || t.fg;
  const fgOn = t[color+'Fg'] || '#fff';
  const sizes = {
    sm:{ h:22, px:8, fs:11, gap:4 },
    md:{ h:26, px:10, fs:12, gap:6 },
    lg:{ h:32, px:12, fs:13, gap:6 },
  }[size];
  const variants = {
    solid:    { background:cBase, color:fgOn },
    flat:     { background:soft,  color:softFg },
    bordered: { background:'transparent', color:cBase, border:'1.5px solid '+cBase },
    dot:      { background:t.content2, color:t.fg, border:'1px solid '+t.border },
  }[variant];
  return (
    <span style={{
      display:'inline-flex', alignItems:'center', gap:sizes.gap, fontWeight:600,
      borderRadius: HU_RADIUS.full, height:sizes.h, padding:`0 ${sizes.px}px`,
      fontSize:sizes.fs, letterSpacing:'-0.005em', ...variants, ...style,
    }}>
      {variant==='dot' && <span style={{width:6,height:6,borderRadius:99,background:cBase}}/>}
      {leftIcon}
      {children}
      {onClose && <button onClick={onClose} style={{background:'none',border:0,color:'inherit',cursor:'pointer',padding:0,display:'inline-flex'}}><Icon.x size={sizes.fs+2}/></button>}
    </span>
  );
}

function Input({ t, label, placeholder, value, type='text', leftIcon, rightIcon, size='md', radius='md', variant='flat', description, error, fullWidth=true, style, onChange, readOnly, ...rest }) {
  const sizes = {
    sm:{ h:36, fs:13, lp: 10 },
    md:{ h:44, fs:14, lp: 12 },
    lg:{ h:52, fs:15, lp: 12 },
  }[size];
  const variants = {
    flat:     { background:t.content2, border:'2px solid transparent' },
    bordered: { background:'transparent', border:'2px solid '+t.border },
    faded:    { background:t.content2, border:'2px solid '+t.border },
    underlined:{ background:'transparent', border:'0', borderBottom:'2px solid '+t.border, borderRadius:0 },
  }[variant];
  return (
    <div style={{display:'flex', flexDirection:'column', gap:6, width: fullWidth?'100%':undefined, ...style}}>
      {label && <label style={{fontSize:13, fontWeight:600, color:t.fg, letterSpacing:'-0.005em'}}>{label}</label>}
      <div style={{
        display:'flex', alignItems:'center', gap:8, height:sizes.h, padding:`0 ${sizes.lp+2}px`,
        borderRadius: HU_RADIUS[radius], color:t.fg, ...variants,
      }}>
        {leftIcon && <span style={{color:t.fgMuted, display:'inline-flex'}}>{leftIcon}</span>}
        <input value={value} placeholder={placeholder} type={type} onChange={onChange} readOnly={readOnly || !onChange} {...rest}
          style={{
            flex:1, border:0, background:'transparent', outline:'none',
            color:t.fg, fontSize:sizes.fs, fontFamily:'inherit', minWidth:0,
          }}/>
        {rightIcon && <span style={{color:t.fgMuted, display:'inline-flex'}}>{rightIcon}</span>}
      </div>
      {description && <div style={{fontSize:12, color:t.fgMuted}}>{description}</div>}
      {error && <div style={{fontSize:12, color:t.danger}}>{error}</div>}
    </div>
  );
}

function Textarea({ t, label, placeholder, rows=4, value, style }) {
  return (
    <div style={{display:'flex', flexDirection:'column', gap:6, ...style}}>
      {label && <label style={{fontSize:13, fontWeight:600, color:t.fg}}>{label}</label>}
      <textarea defaultValue={value} placeholder={placeholder} rows={rows}
        style={{
          background:t.content2, border:'2px solid transparent',
          borderRadius:HU_RADIUS.md, padding:'10px 12px', color:t.fg,
          fontSize:14, fontFamily:'inherit', resize:'vertical', outline:'none',
        }}/>
    </div>
  );
}

function Select({ t, label, value, options=[], size='md', variant='flat', radius='md' }) {
  const sizes = { sm:36, md:44, lg:52 }[size];
  const variants = {
    flat:     { background:t.content2, border:'2px solid transparent' },
    bordered: { background:'transparent', border:'2px solid '+t.border },
    faded:    { background:t.content2, border:'2px solid '+t.border },
  }[variant];
  return (
    <div style={{display:'flex', flexDirection:'column', gap:6}}>
      {label && <label style={{fontSize:13, fontWeight:600, color:t.fg}}>{label}</label>}
      <div style={{
        display:'flex', alignItems:'center', gap:8, height:sizes, padding:'0 12px',
        borderRadius:HU_RADIUS[radius], color:t.fg, fontSize:14, ...variants,
      }}>
        <span style={{flex:1}}>{value}</span>
        <Icon.chevDown size={16} stroke={t.fgMuted}/>
      </div>
    </div>
  );
}

function Switch({ t, checked, label, size='md', color='primary' }) {
  const w = { sm:36, md:44, lg:52 }[size];
  const h = { sm:20, md:24, lg:28 }[size];
  const d = h-4;
  const bg = checked ? (t[color] || t.primary) : t.content4;
  return (
    <label style={{display:'inline-flex', alignItems:'center', gap:10, cursor:'pointer'}}>
      <span style={{
        width:w, height:h, background:bg, borderRadius:9999, position:'relative',
        transition:'background .15s',
      }}>
        <span style={{
          position:'absolute', top:2, left: checked ? w-d-2 : 2,
          width:d, height:d, background:'#fff', borderRadius:9999,
          boxShadow:'0 1px 3px rgba(0,0,0,0.2)',
        }}/>
      </span>
      {label && <span style={{fontSize:14, color:t.fg}}>{label}</span>}
    </label>
  );
}

function Checkbox({ t, checked, label, color='primary', radius='sm' }) {
  const bg = checked ? (t[color]||t.primary) : 'transparent';
  return (
    <label style={{display:'inline-flex', alignItems:'center', gap:8, cursor:'pointer'}}>
      <span style={{
        width:20, height:20, borderRadius:HU_RADIUS[radius], background:bg,
        border: checked ? '0' : '2px solid '+t.border,
        display:'inline-flex', alignItems:'center', justifyContent:'center', color:'#fff',
      }}>
        {checked && <Icon.check size={14} stroke="#fff" sw={3}/>}
      </span>
      {label && <span style={{fontSize:14, color:t.fg}}>{label}</span>}
    </label>
  );
}

function Avatar({ name='?', size=36, src, t, color='primary', radius='full', square }) {
  const initials = name.split(' ').map(s=>s[0]).slice(0,2).join('').toUpperCase();
  const bg = t ? (t[color+'SoftBg'] || t.content2) : '#eee';
  const fg = t ? (t[color+'SoftFg'] || t.fg) : '#111';
  return (
    <div style={{
      width:size, height:size, borderRadius: square ? HU_RADIUS.md : HU_RADIUS[radius],
      background:bg, color:fg, display:'inline-flex', alignItems:'center', justifyContent:'center',
      fontWeight:700, fontSize: size*0.38, overflow:'hidden', flexShrink:0,
    }}>
      {src ? <img src={src} alt="" style={{width:'100%',height:'100%',objectFit:'cover'}}/> : initials}
    </div>
  );
}

function Divider({ t, vertical, style }) {
  return <div style={{
    background:t.divider,
    ...(vertical ? {width:1, alignSelf:'stretch'} : {height:1, width:'100%'}),
    ...style,
  }}/>;
}

function Tabs({ t, items=[], active, color='primary', variant='underlined', size='md', fullWidth, onChange, style }) {
  const sizes = { sm:{h:36,fs:13}, md:{h:40,fs:14}, lg:{h:48,fs:15} }[size];
  const isUL = variant==='underlined';
  const isSolid = variant==='solid';
  const isBordered = variant==='bordered';
  return (
    <div style={{
      display:'inline-flex', gap: isUL?0:4,
      background: isSolid ? t.content2 : (isBordered ? 'transparent' : 'transparent'),
      border: isBordered ? '1px solid '+t.border : '0',
      borderRadius: isSolid||isBordered ? HU_RADIUS.md : 0,
      padding: isSolid||isBordered ? 4 : 0,
      borderBottom: isUL ? '1px solid '+t.divider : undefined,
      width: fullWidth?'100%':undefined,
      ...style,
    }}>
      {items.map(it => {
        const isActive = active === it.key;
        return (
          <button key={it.key} onClick={()=>onChange&&onChange(it.key)}
            style={{
              background: !isUL && isActive ? t.content1 : 'transparent',
              border:0, padding:`0 12px`, height:sizes.h,
              color: isActive ? t.fg : t.fgMuted,
              fontWeight:600, fontSize:sizes.fs, cursor:'pointer',
              borderRadius: !isUL ? HU_RADIUS.sm : 0,
              borderBottom: isUL ? (isActive ? '2px solid '+(t[color]||t.primary) : '2px solid transparent') : 'none',
              marginBottom: isUL ? -1 : 0,
              boxShadow: !isUL && isActive ? t.shadowSm : 'none',
              display:'inline-flex', alignItems:'center', gap:6,
              flex: fullWidth ? 1 : undefined,
              justifyContent:'center',
              fontFamily:'inherit',
            }}>
            {it.icon}
            {it.label}
            {it.count!=null && <Chip t={t} size="sm" variant="flat" color={isActive?color:'default'}>{it.count}</Chip>}
          </button>
        );
      })}
    </div>
  );
}

function Progress({ t, value=0, color='primary', label, valueLabel, size='md' }) {
  const h = { sm:4, md:6, lg:10 }[size];
  return (
    <div style={{display:'flex', flexDirection:'column', gap:6, width:'100%'}}>
      {(label || valueLabel) && <div style={{display:'flex', justifyContent:'space-between', fontSize:13, color:t.fg, fontWeight:500}}>
        <span>{label}</span>
        <span style={{color:t.fgMuted}}>{valueLabel}</span>
      </div>}
      <div style={{height:h, background:t.content3, borderRadius:99, overflow:'hidden'}}>
        <div style={{width:value+'%', height:'100%', background:t[color]||t.primary, borderRadius:99}}/>
      </div>
    </div>
  );
}

function Badge({ t, count, color='danger', children, dotOnly, placement='top-right' }) {
  const offsets = {
    'top-right':    { top:-4, right:-4 },
    'top-left':     { top:-4, left:-4 },
    'bottom-right': { bottom:-4, right:-4 },
  }[placement];
  return (
    <span style={{position:'relative', display:'inline-flex'}}>
      {children}
      <span style={{
        position:'absolute', ...offsets,
        minWidth: dotOnly?10:18, height: dotOnly?10:18, padding: dotOnly?0:'0 4px',
        background: t[color]||t.danger, color:'#fff', borderRadius:99,
        fontSize:11, fontWeight:700, display:'inline-flex', alignItems:'center', justifyContent:'center',
        border:'2px solid '+t.content1,
      }}>{!dotOnly && count}</span>
    </span>
  );
}

function Alert({ t, color='primary', title, description, icon, action, style }) {
  const soft = t[color+'SoftBg'] || t.primarySoftBg;
  const fg = t[color+'SoftFg'] || t.primarySoftFg;
  return (
    <div style={{
      background:soft, borderRadius:HU_RADIUS.md, padding:'12px 16px',
      display:'flex', alignItems:'flex-start', gap:12, color:fg,
      ...style,
    }}>
      <div style={{marginTop:2, opacity:0.9}}>{icon}</div>
      <div style={{flex:1, minWidth:0}}>
        {title && <div style={{fontSize:14, fontWeight:700, letterSpacing:'-0.005em'}}>{title}</div>}
        {description && <div style={{fontSize:13, marginTop:title?2:0, opacity:0.9}}>{description}</div>}
      </div>
      {action}
    </div>
  );
}

function Kbd({ t, children, style }) {
  return <span style={{
    display:'inline-flex', alignItems:'center', justifyContent:'center', padding:'1px 6px',
    fontSize:11, fontWeight:600, fontFamily:'ui-monospace, SFMono-Regular, Menlo, monospace',
    background:t.content2, color:t.fgMuted, borderRadius:6, border:'1px solid '+t.border,
    minWidth:18, height:18, ...style,
  }}>{children}</span>;
}

function Pagination({ t, page=1, total=12, color='primary' }) {
  const pages = [];
  for (let i=1; i<=Math.min(total,7); i++) pages.push(i);
  return (
    <div style={{display:'inline-flex', gap:4, alignItems:'center'}}>
      <IconButton t={t} variant="light" size="sm"><Icon.chevLeft/></IconButton>
      {pages.map(p => (
        <button key={p} style={{
          width:32, height:32, borderRadius:HU_RADIUS.sm,
          background: p===page ? (t[color]||t.primary) : 'transparent',
          color: p===page ? '#fff' : t.fg,
          border:0, cursor:'pointer', fontWeight:600, fontSize:13, fontFamily:'inherit',
        }}>{p}</button>
      ))}
      <IconButton t={t} variant="light" size="sm"><Icon.chevRight/></IconButton>
    </div>
  );
}

// HeroUI signature: striped placeholder image
function ImgPlaceholder({ label='photo', t, width='100%', height=140, radius='md', style }) {
  const stripe = t.mode==='dark'
    ? 'repeating-linear-gradient(135deg, #1a1a1d 0 14px, #232327 14px 28px)'
    : 'repeating-linear-gradient(135deg, #f4f4f5 0 14px, #e8e8eb 14px 28px)';
  return (
    <div style={{
      width, height, background: stripe, borderRadius: HU_RADIUS[radius],
      display:'flex', alignItems:'center', justifyContent:'center',
      color:t.fgMuted, fontSize:11, fontFamily:'ui-monospace, SFMono-Regular, Menlo, monospace',
      letterSpacing:'.05em', border:'1px solid '+t.border, ...style,
    }}>{label}</div>
  );
}

function ColorDot({ color, size=14, style }) {
  return <span style={{width:size,height:size,borderRadius:99,background:color,display:'inline-block',flexShrink:0,...style}}/>;
}

function Table({ t, columns, rows, selectable, dense }) {
  const padY = dense ? 8 : 12;
  return (
    <div style={{width:'100%', overflowX:'auto'}}>
      <table style={{width:'100%', borderCollapse:'collapse', fontSize:13}}>
        <thead>
          <tr style={{background:t.content2}}>
            {selectable && <th style={{padding:`${padY}px 16px`, textAlign:'left', width:36}}><Checkbox t={t}/></th>}
            {columns.map((c,i) => (
              <th key={i} style={{
                textAlign:c.align||'left', padding:`${padY}px 16px`,
                color:t.fgMuted, fontWeight:600, fontSize:12,
                letterSpacing:'.04em', textTransform:'uppercase',
                whiteSpace:'nowrap',
                borderTopLeftRadius: i===0 && !selectable ? HU_RADIUS.md : 0,
                borderTopRightRadius: i===columns.length-1 ? HU_RADIUS.md : 0,
              }}>{c.title}</th>
            ))}
          </tr>
        </thead>
        <tbody>
          {rows.map((r,ri) => (
            <tr key={ri} style={{borderBottom:'1px solid '+t.divider}}>
              {selectable && <td style={{padding:`${padY}px 16px`}}><Checkbox t={t} checked={ri===1}/></td>}
              {columns.map((c,i) => (
                <td key={i} style={{padding:`${padY}px 16px`, textAlign:c.align||'left', color:t.fg, verticalAlign:'middle'}}>
                  {c.render ? c.render(r) : r[c.key]}
                </td>
              ))}
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}

Object.assign(window, {
  HU_RADIUS, Button, IconButton, Card, CardHeader, Chip, Input, Textarea, Select, Switch,
  Checkbox, Avatar, Divider, Tabs, Progress, Badge, Alert, Kbd, Pagination,
  ImgPlaceholder, ColorDot, Table,
});
