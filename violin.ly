\version "2.24.4"

\header {
  title = "C Major — Three-Octave Scale"
  subtitle = "Galamian turn (1–3–2–1)"
  instrument = "Violin"
  tagline = ##f
}

global = {
  \key c \major
  \time 4/4
  \tempo "Moderato" 4 = 72
}

violinScale = \absolute {
  \global
  \clef treble
  c'8( e' d' c' d' e' f' g') |
  a'8( b' c'' d'' e'' f'' g'' a'') |
  b''8( c''' d''' e''' f''' g''' a''' b''') |
  c''''8( b''' a''' g''' f''' e''' d''' c''') |
  b''8( a'' g'' f'' e'' d'' c'' b') |
  a'8( g' f' e' d' c' e' d') |
  c'1\fermata \bar "|."
}

\score {
  \new Staff \with {
    instrumentName = "Violin"
    midiInstrument = "violin"
  } {
    \violinScale
  }
  \layout { }
  \midi { }
}
