\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative d {
    \stemlessScales
    \clef alto
    \key d \minor

    d4 f e d e f g a b cis d e
    \bar "|"
    \clef treble
    f g a b cis d e f g a b cis
    \bar "|"
    \break
    d c bes a g f e d c bes a g
    \bar "|"
    \clef alto
    f e d c bes a g f e d f e
    \bar "||"
  }
}
