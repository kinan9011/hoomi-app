// HeroUI design tokens — light + dark
const HU_BLUE = {
  50:'#e6f1fe',100:'#cce3fd',200:'#99c7fb',300:'#66aaf9',400:'#338ef7',
  500:'#006FEE',600:'#005bc4',700:'#004493',800:'#002e62',900:'#001731',
};
const HU_ZINC = {
  50:'#fafafa',100:'#f4f4f5',200:'#e4e4e7',300:'#d4d4d8',400:'#a1a1aa',
  500:'#71717a',600:'#52525b',700:'#3f3f46',800:'#27272a',900:'#18181b',
};
const HU_PURPLE = {
  50:'#f2eafa',100:'#e4d4f4',200:'#c9a9e9',300:'#ae7ede',400:'#9353d3',
  500:'#7828c8',600:'#6020a0',700:'#481878',800:'#301050',900:'#180828',
};
const HU_GREEN = {
  50:'#e8faf0',100:'#d1f4e0',200:'#a2e9c1',300:'#74dfa2',400:'#45d483',
  500:'#17c964',600:'#12a150',700:'#0e793c',800:'#095028',900:'#052814',
};
const HU_YELLOW = {
  50:'#fefce8',100:'#fdedd3',200:'#fbdba7',300:'#f9c97c',400:'#f7b750',
  500:'#f5a524',600:'#c4841d',700:'#936316',800:'#62420e',900:'#312107',
};
const HU_RED = {
  50:'#fee7ef',100:'#fdd0df',200:'#faa0bf',300:'#f871a0',400:'#f54180',
  500:'#f31260',600:'#c20e4d',700:'#920b3a',800:'#610726',900:'#310413',
};
const HU_PINK = {
  50:'#ffedfa',100:'#ffdcf5',200:'#ffb8eb',300:'#ff95e1',400:'#ff71d7',
  500:'#ff4ecd',600:'#cc3ea4',700:'#992f7b',800:'#661f52',900:'#331029',
};

const HU = {
  blue: HU_BLUE, zinc: HU_ZINC, purple: HU_PURPLE,
  green: HU_GREEN, yellow: HU_YELLOW, red: HU_RED, pink: HU_PINK,
};

function buildHU(mode = 'light', accentKey = 'blue') {
  const accent = HU[accentKey] || HU_BLUE;
  if (mode === 'dark') {
    return {
      mode, accent,
      bg: '#000000',
      content1: HU_ZINC[900],
      content2: HU_ZINC[800],
      content3: HU_ZINC[700],
      content4: HU_ZINC[600],
      fg: '#ECEDEE',
      fgMuted: HU_ZINC[400],
      fgDim:   HU_ZINC[500],
      divider: 'rgba(255,255,255,0.15)',
      border:  'rgba(255,255,255,0.12)',
      hover:   'rgba(255,255,255,0.06)',
      primary: accent[500], primaryFg: '#fff',
      primarySoftBg: accent[900], primarySoftFg: accent[300],
      success: HU_GREEN[500], successSoftBg:'#053825', successSoftFg: HU_GREEN[300],
      warning: HU_YELLOW[500], warningSoftBg:'#3a2a06', warningSoftFg: HU_YELLOW[300],
      danger:  HU_RED[500],   dangerSoftBg:'#3a0a1c', dangerSoftFg: HU_RED[300],
      secondary: HU_PURPLE[400], secondarySoftBg:'#2a124a', secondarySoftFg: HU_PURPLE[300],
      shadowSm:'0 1px 0 rgba(255,255,255,0.04), 0 2px 8px rgba(0,0,0,0.5)',
      shadowMd:'0 4px 20px rgba(0,0,0,0.5)',
      ring: accent[500],
    };
  }
  return {
    mode, accent,
    bg: '#FFFFFF',
    content1: '#FFFFFF',
    content2: HU_ZINC[100],
    content3: HU_ZINC[200],
    content4: HU_ZINC[300],
    fg: '#11181C',
    fgMuted: HU_ZINC[600],
    fgDim:   HU_ZINC[500],
    divider: 'rgba(17,17,17,0.10)',
    border:  'rgba(17,17,17,0.08)',
    hover:   'rgba(17,17,17,0.04)',
    primary: accent[500], primaryFg: '#fff',
    primarySoftBg: accent[50], primarySoftFg: accent[700],
    success: HU_GREEN[500], successSoftBg: HU_GREEN[50],  successSoftFg: HU_GREEN[700],
    warning: HU_YELLOW[500], warningSoftBg: HU_YELLOW[50], warningSoftFg: HU_YELLOW[700],
    danger:  HU_RED[500],   dangerSoftBg: HU_RED[50],     dangerSoftFg: HU_RED[700],
    secondary: HU_PURPLE[500], secondarySoftBg: HU_PURPLE[50], secondarySoftFg: HU_PURPLE[700],
    shadowSm:'0 1px 2px rgba(0,0,0,0.04), 0 1px 0 rgba(0,0,0,0.02)',
    shadowMd:'0 8px 24px rgba(0,0,0,0.08), 0 2px 6px rgba(0,0,0,0.04)',
    ring: accent[500],
  };
}

const HU_FONT = '"Inter", "Inter Variable", system-ui, -apple-system, "Segoe UI", Roboto, sans-serif';

Object.assign(window, { HU, buildHU, HU_FONT });
