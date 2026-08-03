\version "2.24.4"

\header {
  title = "C Major — Three-Octave Scale"
  subtitle = "Galamian turn (1–3–2–1)"
  instrument = "Viola"
  tagline = ##f
}

global = {
  \key c \major
  \time 4/4
  \tempo "Moderato" 4 = 72
}

violaScale = \absolute {
  \global
  \clef alto
  c8( e d c d e f g) |
  a8( b c' d' e' f' g' a') |
  \clef treble
  b'8( c'' d'' e'' f'' g'' a'' b'') |
  c'''8( b'' a'' g'' f'' e'' d'' c'') |
  \clef alto
  b'8( a' g' f' e' d' c' b) |
  a8( g f e d c e d) |
  c1\fermata \bar "|."
}

\score {
  \new Staff \with {
    instrumentName = "Viola"
    midiInstrument = "viola"
  } {
    \violaScale
  }
  \layout { }
  \midi { }
}
