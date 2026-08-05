\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative fis {
    \stemlessScales
    \clef alto
    \key fis \major

    fis4 ais gis fis gis ais b cis dis eis fis gis
    \bar "|"
    \clef treble
    ais b cis dis eis fis gis ais b cis dis eis
    \bar "|"
    \break
    fis eis dis cis b ais gis fis eis dis cis b
    \bar "|"
    \clef alto
    ais gis fis eis dis cis b ais gis fis ais gis
    \bar "||"
  }
}
