\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative dis {
    \stemlessScales
    \clef alto
    \key dis \minor

    dis4 fis eis dis eis fis gis ais bis cisis dis eis
    \bar "|"
    \clef treble
    fis gis ais bis cisis dis eis fis gis ais bis cisis
    \bar "|"
    \break
    dis cis b ais gis fis eis dis cis b ais gis
    \bar "|"
    \clef alto
    fis eis dis cis b ais gis fis eis dis fis eis
    \bar "||"
  }
}
