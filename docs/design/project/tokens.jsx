// Hoomi mobile — design tokens
// ───────────────────────────────────────────
// Accent palette by hue family. Lightness/chroma are matched so swapping
// an accent doesn't change the visual weight of the UI.
const HOOMI_ACCENTS = {
  terracotta: {
    name: 'Terracotta',
    base: 'oklch(0.65 0.14 38)',
    soft: 'oklch(0.93 0.04 50)',
    softDark: 'oklch(0.32 0.06 38)',
    ink: 'oklch(0.98 0.01 60)',
    deep: 'oklch(0.42 0.10 35)',
  },
  forest: {
    name: 'Forest',
    base: 'oklch(0.55 0.10 160)',
    soft: 'oklch(0.93 0.03 160)',
    softDark: 'oklch(0.30 0.05 160)',
    ink: 'oklch(0.98 0.01 160)',
    deep: 'oklch(0.38 0.08 160)',
  },
  indigo: {
    name: 'Indigo',
    base: 'oklch(0.55 0.13 275)',
    soft: 'oklch(0.93 0.03 275)',
    softDark: 'oklch(0.30 0.06 275)',
    ink: 'oklch(0.98 0.01 275)',
    deep: 'oklch(0.40 0.10 275)',
  },
  graphite: {
    name: 'Graphite',
    base: 'oklch(0.30 0.02 60)',
    soft: 'oklch(0.94 0.01 60)',
    softDark: 'oklch(0.28 0.01 60)',
    ink: 'oklch(0.98 0.005 60)',
    deep: 'oklch(0.20 0.01 60)',
  },
  tan: {
    name: 'Tan',
    base: 'oklch(0.58 0.09 65)',
    soft: 'oklch(0.94 0.03 65)',
    softDark: 'oklch(0.30 0.04 65)',
    ink: 'oklch(0.98 0.01 65)',
    deep: 'oklch(0.40 0.07 65)',
  },
};

// Light / dark themes share structure so components can read one shape.
function buildTheme({ accent = 'terracotta', mode = 'light', cardStyle = 'elevated' }) {
  const a = HOOMI_ACCENTS[accent] || HOOMI_ACCENTS.terracotta;
  if (mode === 'dark') {
    return {
      mode, cardStyle, accentKey: accent,
      bg: 'oklch(0.18 0.008 50)',
      bgRaised: 'oklch(0.22 0.01 50)',
      surface: 'oklch(0.24 0.012 50)',
      surfaceAlt: 'oklch(0.27 0.013 50)',
      ink: 'oklch(0.97 0.005 60)',
      inkSoft: 'oklch(0.78 0.01 60)',
      inkMuted: 'oklch(0.58 0.01 60)',
      hairline: 'oklch(0.32 0.01 50)',
      hairlineSoft: 'oklch(0.28 0.008 50)',
      accent: a.base,
      accentSoft: a.softDark,
      accentInk: a.ink,
      accentDeep: a.base,
      success: 'oklch(0.70 0.13 150)',
      warning: 'oklch(0.78 0.14 75)',
      danger: 'oklch(0.66 0.18 25)',
      info: 'oklch(0.68 0.10 230)',
      shadow: '0 1px 2px rgba(0,0,0,.4), 0 8px 24px rgba(0,0,0,.35)',
      shadowSm: '0 1px 1px rgba(0,0,0,.4)',
    };
  }
  return {
    mode, cardStyle, accentKey: accent,
    bg: 'oklch(0.985 0.006 60)',          // warm off-white app bg
    bgRaised: 'oklch(0.995 0.004 60)',
    surface: 'oklch(1 0 0)',
    surfaceAlt: 'oklch(0.965 0.008 60)',
    ink: 'oklch(0.18 0.01 50)',
    inkSoft: 'oklch(0.38 0.01 50)',
    inkMuted: 'oklch(0.58 0.008 50)',
    hairline: 'oklch(0.91 0.008 60)',
    hairlineSoft: 'oklch(0.95 0.006 60)',
    accent: a.base,
    accentSoft: a.soft,
    accentInk: a.ink,
    accentDeep: a.deep,
    success: 'oklch(0.55 0.13 150)',
    warning: 'oklch(0.70 0.15 75)',
    danger: 'oklch(0.55 0.20 25)',
    info: 'oklch(0.55 0.13 230)',
    shadow: '0 1px 2px rgba(40,30,20,.04), 0 12px 28px rgba(40,30,20,.06)',
    shadowSm: '0 1px 2px rgba(40,30,20,.04)',
  };
}

// Density scales padding, list-item heights, etc.
const DENSITIES = {
  compact:     { rowPad: 10, cardPad: 12, gap: 10, listH: 56, fontShift: -1 },
  comfortable: { rowPad: 14, cardPad: 16, gap: 14, listH: 64, fontShift: 0  },
  cozy:        { rowPad: 18, cardPad: 20, gap: 18, listH: 72, fontShift: 1  },
};

// Card style: flat / outlined / elevated
function cardStyleFor(theme) {
  if (theme.cardStyle === 'flat') {
    return { background: theme.surfaceAlt, border: '1px solid transparent', boxShadow: 'none' };
  }
  if (theme.cardStyle === 'outlined') {
    return { background: theme.surface, border: `1px solid ${theme.hairline}`, boxShadow: 'none' };
  }
  // elevated
  return { background: theme.surface, border: `1px solid ${theme.hairlineSoft}`, boxShadow: theme.shadow };
}

window.HOOMI_ACCENTS = HOOMI_ACCENTS;
window.buildTheme = buildTheme;
window.DENSITIES = DENSITIES;
window.cardStyleFor = cardStyleFor;
