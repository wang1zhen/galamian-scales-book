\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative f {
    \stemlessScales
    \clef alto
    \key f \minor

    f4 aes g f g aes bes c d e f g
    \bar "|"
    \clef treble
    aes bes c d e f g aes bes c d e
    \bar "|"
    \break
    f ees des c bes aes g f ees des c bes
    \bar "|"
    \clef alto
    aes g f ees des c bes aes g f aes g
    \bar "||"
  }
}
