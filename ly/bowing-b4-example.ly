\version "2.24.4"
\include "ly/common.ily"
\score {
  \new Staff \with {
    \remove "Staff_symbol_engraver"
    \remove "Clef_engraver"
    \remove "Time_signature_engraver"
    \remove "Bar_engraver"
  } \relative c' {
    \cadenzaOn
    \slurUp
    \omit Stem
    \omit Flag
    c4( c c) c^\tenuto c( c c) c^\tenuto
  }
}
