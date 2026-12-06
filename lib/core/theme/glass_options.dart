/// Glass appearance axes from the redesign (`hoomi-core.jsx` settings, Look &
/// feel in `hoomi-screens2.jsx:262`). Persisted by enum `name`.
library;

/// App background behind the glass: animated blobs, a diagonal gradient, or
/// a flat tint.
enum HoomiBgStyle { blobs, gradient, plain }

/// Card surface look. Replaces the old flat / outlined / elevated styles
/// (migrated flat→solid, outlined→outline, elevated→glass).
enum HoomiCardStyle { glass, solid, outline }

/// Bottom bar placement. Replaces the old notched / flat / liquidGlass styles
/// (migrated notched, liquidGlass→floating, flat→docked).
enum HoomiBarStyle { floating, docked }

/// Glass fill colour: near-white/near-black, or tinted with the accent hue.
enum HoomiGlassTint { neutral, accent }

/// Design text size; [scale] multiplies every type size.
enum HoomiTextSize {
  standard(1.0),
  large(1.12),
  xl(1.25);

  const HoomiTextSize(this.scale);
  final double scale;
}

/// One-tap looks from `HPRESETS` (`hoomi-core.jsx:25`).
enum HoomiPreset { frost, aurora, daylight }
