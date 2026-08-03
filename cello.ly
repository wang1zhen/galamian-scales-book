\version "2.24.4"

\header {
  title = "C Major — Three-Octave Scale"
  subtitle = "Galamian turn (1–3–2–1)"
  instrument = "Cello"
  tagline = ##f
}

global = {
  \key c \major
  \time 4/4
  \tempo "Moderato" 4 = 72
}

celloScale = \absolute {
  \global
  \clef bass
  c,8( e, d, c, d, e, f, g,) |
  a,8( b, c d e f g a) |
  \clef tenor
  b8( c' d' e' f' g' a' b') |
  c''8( b' a' g' f' e' d' c') |
  \clef bass
  b8( a g f e d c b,) |
  a,8( g, f, e, d, c, e, d,) |
  c,1\fermata \bar "|."
}

\score {
  \new Staff \with {
    instrumentName = "Cello"
    midiInstrument = "cello"
  } {
    \celloScale
  }
  \layout { }
  \midi { }
}
