# The Last Ford · The Far Bank

![Rider at sunset on the cover of The Far Bank](cover.jpg)

[Download the Studio project](The-Last-Ford.heddlepack?raw=true) · [Seven-track MIDI](The-Far-Bank.mid?raw=true) · [Read the score](#full-score)

A rider pauses in the river current. A melody from home returns, first intact and then a little changed. At the far bank the last three notes of the harp float above an open D.

This is an original 85-second score in D major for seven sampled instruments. One classical guitar picks the pulse. A grand piano has the melody. Cellos, violas, violins and a bowed double bass gather behind it. The concert harp answers in the gaps.

## Follow the melody

| Start | What changes |
| --- | --- |
| 0:00 | The guitar sets two beats to the bar. A piano answers over an open D. |
| 0:10 | The piano steps up a fourth, then a second. The answering notes descend. |
| 0:30 | The same shape starts a third lower, over B minor. |
| 0:40 | The lower strings begin to gather. The guitar leaves a space before the reprise. |
| 0:50 | The opening melody returns. The violins pick out its longer notes. |
| 1:00 | The piano reaches its highest A. The violins take the next high note over G major. The bass steps down to A. |
| 1:10 | The opening guitar and the piano remain in the foreground. |
| 1:17.5 | The piano comes to rest. The harp plays the last three notes and the room dies away. |

## Play and edit

Open the pack in Heddle Studio 0.53.0. The image is still cover art. Open Audio to work with the seven parts. The wood bus joins the guitar and piano in a small chamber. The air bus puts harp and strings in a hall.

The score is in 6/8. Count two groups of three. Each bar takes 2.5 seconds, with 48 dotted-quarter beats to the minute. In the source each pattern uses the same three quarter notes at 72 per minute. Every step in the outer angle brackets is a bar. In a six-part bar, a note with @3 lasts half the bar.

## Tuning the ensemble

The cello takes the low A and C sharp while the guitar stays on the upper strings. Each pitch is written for the included recording. For instance, `g3-12` lowers a viola G by twelve cents, and `d3+6` raises the guitar D by six. These corrections are for these samples. When you change instruments, start with plain notes and tune them against the piano.

Listen to the piano at 0:36 as F sharp moves up to G. With `.pedal()` the dampers clear the previous note. On the guitar `.pedal("1 1")` keeps the three notes of each group ringing together. The accompanying MIDI uses standard note numbers so another instrument can supply its own tuning.

Try muting the strings from 50 seconds and bringing them back at 60 seconds. The same piano phrase changes character without any change in tempo. Dynamics come from note velocities and gain keys. Every part uses `.humanize(0)` so that Heddle plays the written pulse and touch. On the quiet guitar D at 0:18, the same fingering now stays in tune with the much louder open D at the start. Keep the setting on if you edit the tempo.

[Pattern notation](https://heddle.hiradnikoo.com/docs/?p=patterns) · [Heddle signal instruments](https://heddle.hiradnikoo.com/docs/?p=sound) · [Studio mixer](https://heddle.hiradnikoo.com/docs/?p=studio-05-sound-and-video#the-mixer)

The MIDI file combines the seven Heddle parts into a single 6/8 timeline. It preserves their original notes, velocities, onset times and note lengths. Your MIDI player supplies its own instruments. Use the Studio pack to hear the recorded instruments, hall and chamber mixes and gain automation.

## Credits

Original composition, arrangement and stereo mix made in Heddle. The jacket uses the AI-generated landscape from The Last Ford. Cormorant Garamond is included with its SIL Open Font License in art/OFL.txt. Heddle provides the caption type.

The seven light instrument databases in the pack are marked CC0 1.0. The individual recordings are credited below.

- Cellos, by Versilian Studios
- Classical guitar, by FreePats
- Concert harp, by Versilian Studios
- Double bass, bowed, by Versilian Studios
- Grand piano, by Versilian Studios
- Violas, by Versilian Studios
- Violins, by Versilian Studios

## Full score

The Studio pack includes this source and all seven signal instruments.

```heddle
// The Last Ford · The Far Bank
// A single tempo. Each outer step lasts one 6/8 bar.
// 72 quarter notes per minute = 48 dotted quarters per minute.
// Six equal eighths in each bar. Two long beats, on one and four.
// Art and instrument credits are in README.md.
scene "The Last Ford · The Far Bank" {
  canvas: 1920x804
  fps: 24
  duration: 85s
  seed: 1872
  background: "#0a0f14"
  audio {
    rate: 48000; channels: 2
    bus "wood" { fx: [space(room: "chamber", mix: 0.22)] }
    bus "air" { fx: [space(room: "hall", mix: 0.25)] }
    master { loudness: -17LUFS; truePeak: -2dBTP; limiter: true }
  }
  mark trail at 0s
  mark memory at 10s
  mark bend at 30s
  mark crossing at 50s
  mark crest at 60s
  mark bank at 70s
  mark stillWater at 77.5s
  layer canyon: image { at: center; w: 1920; h: 804; fit: cover; src: "art/rider.png" }
  layer title: text {
    content: "The Last Ford"; font: "art/CormorantGaramond.ttf"
    at: center; size: 118; weight: 600; tracking: 2; fill: "#ffe3b4"
    transform: { x: -480; y: -22 }
  }
  layer imprint: text {
    content: "THE   FAR   BANK"; font: body
    at: center; size: 20; weight: 500; tracking: 9; fill: "#d8ac7b"
    transform: { x: -480; y: 73 }
  }

  // Thumb on the first beat. The fingers answer on the fourth eighth.
  // The cello takes the low A and C sharp. Keep the open D across four shapes.
  // The small numbers after the octave trim the pitch of these recordings in cents.
  layer guitar: audio {
    sounds: { cedar: "classical-guitar.hsignal" }
    bus: "wood"; pan: -0.21
    gain: keys {
      0s: -14dB; 7s: -15dB; 10s: -16dB; 26s: -16dB
      30s: -16dB; 43s: -14dB; 49s: -16dB
      52s: -15dB; 62s: -16dB; 69s: -18dB; 70s: -17dB; 78s: -19dB; 81s: -27dB
    }
    sequence: note("""
      <
        [d3+6 a3 d4 fs4 d4 a3] [d3+6 b3 d4 g4 d4 b3]
        [d3+6 a3 d4 fs4 e4 a3] [d3+6 b3 d4 g4 e4 b3]

        [d3+6 a3 d4 fs4 d4 a3] [e3+5 a3 cs4 e4 cs4 a3]
        [b2 fs3+2 b3 d4 b3 fs3+2] [g2+4 d3+6 a3 b3 a3 d3+6]
        [fs2+3 d3+6 a3 d4 a3 d3+6] [e2 b2 g3+4 b3 g3+4 b2]
        [b2 g3+4 b3 d4 b3 g3+4] [e3+5 a3 e4 cs4 e3+5 ~]

        [b2 fs3+2 b3 d4 b3 fs3+2] [a3 fs3+2 a3 cs4 a3 fs3+2]
        [g2+4 d3+6 b3 d4 b3 d3+6] [fs2+3 d3+6 a3 d4 a3 d3+6]
        [e2 b2 g3+4 d4 g3+4 b2] [d3+6 fs3+2 b3 d4 b3 fs3+2]
        [g2+4 d3+6 b3 e4 b3 d3+6] [e3+5 a3 e4 cs4@2 ~]

        [d3+6 a3 d4 fs4 d4 a3] [e3+5 a3 cs4 e4 cs4 a3]
        [b2 fs3+2 b3 d4 b3 fs3+2] [g2+4 d3+6 a3 b3 a3 d3+6]
        [fs2+3 d3+6 a3 d4 a3 d3+6] [b2 g3+4 b3 d4 b3 g3+4]
        [a3 fs3+2 a3 d4 a3 fs3+2] [e3+5 a3 e4 cs4@2 ~]

        [g2+4 d3+6 b3 d4 b3 d3+6] [g2+4 d3+6 b3 d4 b3 d3+6]
        [d3+6 a3 d4 fs4 d4 a3] [d3+6 a3 d4 e4@3] ~ ~
      >
    """).s("cedar").velocity("0.63 0.41 0.37 0.41 0.34 0.36").pedal("1 1").channel(1).humanize(0).bpm(72,3)
    fx: [highpass(72), lowpass(freq: 2350)]
  }

  // Let the dampers catch each step of the tune.
  // A rising fourth and a step up. The answering phrase falls back to A.
  // It starts on A, returns on F sharp, then takes the high A only once.
  layer piano: audio {
    sounds: { felt: { src: "grand-piano.hsignal"; set: { strike: 0.83 } } }
    bus: "wood"; pan: 0.09
    gain: keys{
      0s: -6dB; 7s: -6dB; 10s: -3dB; 15.2s: -4dB; 21s: -1dB; 24s: -1dB; 29s: -5dB
      32s: -3dB; 35s: -5dB; 41s: -1dB; 45s: 0dB; 49s: -3dB; 53s: -1dB; 55s: -3dB
      61s: 1dB; 66s: -1dB; 70s: -4dB; 77s: -5dB; 80s: -6dB; 84s: -32dB
    }
    sequence: note("""
      <
        ~ ~ [~@3 d5@2 e5] [b4@3 ~@3]

        [a4@3 d5@2 e5] [cs5@3 b4 a4@2]
        [fs4@2 a4 b4@2 d5] [a4@3 g4@2 ~]
        [a4@3 d5@2 e5] [fs5-4@3 e5@2 d5]
        [b4@2 a4 g4@3] [a4@4 ~@2]

        [fs4@3 b4@2 cs5] [a4@3 fs4@3]
        [d4@2 fs4 g4@2 a4] [fs4@5 ~]
        [g4@2 b4 e5@2 d5] [cs5@2 b4 fs4@2 a4]
        [g4@2 b4 e5@2 d5] [cs5@3 ~@3]

        [a4@3 d5@2 e5] [cs5@3 b4 a4@2]
        [fs4@2 a4 b4@2 d5] [e5@3 d5@2 ~]
        [a4@2 d5 fs5-4@2 a5-4] [g5-4@3 e5@2 d5]
        [a4@3 b4@2 d5] [cs5@3 ~@3]

        [b4@3 d5@2 a4] [b4@3 g4@3]
        [fs4@2 a4 e4@3] d4 ~ ~
      >
    """).s("felt").velocity("""
      < ~ ~ [0.44 0.44 0.44 0.46 0.45 0.38] 0.4
        [0.55 0.49 0.46 0.57 0.41 0.44] [0.55 0.51 0.5 0.46 0.39 0.46]
        [0.46 0.5 0.47 0.59 0.51 0.46] [0.52 0.44 0.47 0.43 0.4 0.4]
        [0.5 0.4 0.4 0.59 0.5 0.51] [0.64 0.56 0.48 0.53 0.42 0.48]
        [0.55 0.39 0.41 0.45 0.41 0.4] 0.46
        [0.46 0.41 0.4 0.54 0.43 0.44] [0.51 0.41 0.42 0.39 0.37 0.42]
        [0.39 0.4 0.51 0.51 0.46 0.4] 0.45
        [0.45 0.5 0.48 0.6 0.45 0.49] [0.58 0.45 0.47 0.52 0.44 0.46]
        [0.46 0.5 0.54 0.59 0.47 0.47] 0.52
        [0.58 0.4 0.51 0.6 0.5 0.49] [0.56 0.48 0.46 0.49 0.43 0.41]
        [0.49 0.5 0.52 0.58 0.54 0.54] [0.59 0.52 0.49 0.5 0.49 0.45]
        [0.55 0.5 0.59 0.65 0.59 0.57] [0.66 0.5 0.51 0.56 0.45 0.47]
        [0.48 0.44 0.46 0.51 0.42 0.43] 0.44
        [0.4 0.39 0.4 0.46 0.39 0.31] [0.47 0.41 0.39 0.38 0.4 0.4]
        [0.41 0.35 0.35 0.34 0.3 0.31] 0.39 ~ ~ >
    """).pedal().channel(2).humanize(0).bpm(72,3)
    fx: [highpass(85), eq(mid: -1.5dB, midFreq: 1880), lowpass(4050), reverb(size: 0.8, mix: 0.15)]
  }

  // Low strings change only on the downbeat. Listen for the walking bass
  // under the same three notes when the call comes back.
  layer cello: audio {
    sounds: { low: "cellos.hsignal" }
    bus: "air"; pan: 0.20
    gain: keys {
      0s: -32dB; 7.5s: -25dB; 12.5s: -17dB; 18s: -16dB
      23s: -14dB; 29s: -18dB; 35s: -16dB; 43s: -14dB
      48s: -12dB; 49.6s: -22dB; 52s: -11dB; 56s: -12dB; 61.5s: -7dB; 64s: -7dB
      67.5s: -13dB; 69.7s: -23dB; 73s: -21dB; 77.5s: -18dB; 80s: -34dB
    }
    sequence: note("""
      <
        ~ ~ ~ d3
        d3 cs3 b2 g2 fs2 e2-6 b2 a2
        b2 a2 g2 fs2 e2-6 d3 g2 [a2@4 ~@2]
        d3 cs3 b2 g2 fs2 b2 a2 [a2@4 ~@2]
        g2 g2 d3 d2 ~ ~
      >
    """).s("low").velocity(0.67).channel(3).humanize(0).bpm(72,3)
    fx: [highpass(48), lowpass(2200)]
  }

  // The lower viola recordings lean sharp. Tune each against the piano.
  layer violas: audio {
    sounds: { mid: "violas.hsignal" }
    bus: "air"; pan: -0.33
    gain: keys {
      0s: -37dB; 18s: -25dB; 23s: -19dB; 27s: -18dB; 30s: -23dB
      38s: -19dB; 46s: -15dB; 49.6s: -26dB; 53s: -14dB; 56s: -16dB; 60s: -11dB
      63s: -8dB; 69s: -20dB; 70s: -28dB; 75s: -24dB; 79.9s: -42dB
    }
    sequence: note("""
      <
        ~ ~ ~ ~  ~ ~ ~ b3+2
        a3-9 g3-12 g3-12 [e3@4 ~@2]
        fs3-6 fs3-6 g3-12 a3-9 b3+2 b3+2 g3-12 [e3@4 ~@2]
        [a3-9,d4+2] [a3-9,cs4+2] [fs3-6,d4+2] [g3-12,b3+2]
        [a3-9,d4+2] [g3-12,d4+2] [fs3-6,d4+2] [[e3,cs4+2]@4 ~@2]
        d4+2 d4+2 a3-9 fs3-6 ~ ~
      >
    """).s("mid").velocity(0.58).channel(4).humanize(0).bpm(72,3)
    fx: [highpass(126), lowpass(3200)]
  }

  // One swell. Double only the long intervals, leaving the piano to finish each phrase.
  layer violins: audio {
    sounds: { high: "violins.hsignal" }
    bus: "air"; pan: -0.12
    gain: keys{
      0s: -40dB; 39.9s: -27dB; 46s: -18dB; 49s: -26dB
      50s: -19dB; 54s: -14dB; 57s: -15dB; 60s: -11dB; 61.8s: -6dB; 63s: -5dB
      66s: -14dB; 69.6s: -31dB; 70s: -50dB
    }
    sequence: note("""
      <
        ~!16
        [g4-5 b4] [a4 fs4-5] [g4-5 e5] [e5@3 ~@3]
        [a4 d5] [cs5 a4] [fs4-5 b4] [b4 d5]
        [d5 fs5] [g5 e5] [d5 fs4-5] [e4@4 ~@2]
        ~!6
      >
    """).s("high").velocity(0.59).channel(5).humanize(0).bpm(72,3)
    fx: [highpass(180), lowpass(3900)]
  }

  // Below the crossing, only the roots. Cut away before the piano comes home.
  layer doubleBass: audio {
    sounds: { dark: "double-bass-bowed.hsignal" }
    bus: "air"; pan: 0.02
    gain: keys{ 0s: -55dB; 39.9s: -27dB; 47s: -19dB; 49.2s: -29dB; 51s: -18dB; 60s: -14dB; 63s: -12dB; 66s: -17dB; 69.6s: -40dB }
    sequence: note("<~!16 e2 d2 g1 [a1@4 ~@2] d2 cs2 b1 g1 fs1 b1 a1 [a1@4 ~@2] ~!6>").s("dark").velocity(0.62).channel(7).humanize(0).bpm(72,3)
    fx: [highpass(32), lowpass(600)]
  }

  // A few high reflections. They only sound at the ends of phrases.
  layer harp: audio {
    sounds: { glint: "concert-harp.hsignal" }
    bus: "air"; pan: 0.37; gain: keys{ 0s: -5dB; 28s: -4dB; 46s: -3dB; 59s: -2dB; 67s: -2dB; 77s: -6dB; 80s: -8dB }; fadeOut: 4s
    sequence: note("""
      <
        ~ [~@3 b4 d5 a5] ~ ~
        ~ ~ ~ [~@4 d5 a5]
        ~ ~ ~ [~@4 e5 a5]
        ~ ~ ~ [~@3 a4 d5 fs5]
        ~ ~ [~@3 g4 b4 e5] ~
        ~ ~ ~ [~@3 b4 d5 g5]
        ~ ~ [~@3 a4 d5 fs5] ~
        ~ ~ ~ [~@3 a4 e5 fs5] ~ ~
      >
    """).s("glint").velocity("0.42 0.48 0.38").pedal().channel(6).humanize(0).bpm(72,3)
    fx: [highpass(350), lowpass(5400)]
  }
}
```
