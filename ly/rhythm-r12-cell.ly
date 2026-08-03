\version "2.24.4"
\include "ly/common.ily"
\score {
  \new RhythmicStaff \with {
    \remove "Staff_symbol_engraver"
    \remove "Clef_engraver"
    \remove "Time_signature_engraver"
    \remove "Bar_engraver"
  } {
    \cadenzaOn
    \stemUp
    c'4
    c'8[ c'8]
    \tuplet 3/2 { c'8[ c'8 c'8] }
    \tuplet 6/4 { c'16[ c'16 c'16 c'16 c'16 c'16] }
  }
}
