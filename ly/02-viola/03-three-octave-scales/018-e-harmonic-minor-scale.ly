\version "2.24.4"
\include "ly/shared/three-octave-scale-example.ily"

\score {
  \new Staff \relative e {
    \stemlessScales
    \clef alto
    \key e \minor

    e4 g fis e fis g a b c dis e fis
    \bar "|"
    \clef treble
    g a b c dis e fis g a b c dis
    \bar "|"
    \break
    e dis c b a g fis e dis c b a
    \bar "|"
    \clef alto
    g fis e dis c b a g fis e g fis
    \bar "||"
  }
}
