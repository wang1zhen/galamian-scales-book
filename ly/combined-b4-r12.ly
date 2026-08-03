\version "2.24.4"
\include "ly/common.ily"
\score {
  \new Staff \relative c' {
    \clef treble
    \key g \major
    \time 4/4
    \stemUp
    \slurDown
    g4( b8 a)
    \tuplet 3/2 { g8-- a( b }
    \tuplet 6/4 { c16) d-- e( fis g) a-- }
    \bar "|"
  }
}
