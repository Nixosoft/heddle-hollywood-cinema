# The Last Ford

![The Last Ford, an original Western score](cover.jpg)

[Download the Studio project](The-Last-Ford.heddlepack?raw=true) · [Read the score](#full-score)

An original Western cue in E minor, 87 seconds at 80 beats per minute. A rider crosses the river at sunset. The first four notes of the call travel from archtop guitar to harmonica to brass. Hear the minor third turn major as the rider makes the far bank.

## Listen through the crossing

| Start | Scene | Listen for |
| --- | --- | --- |
| 0:00 | Trail | Steel strings leave gaps for the archtop guitar to answer on the right. |
| 0:12 | Call | The harmonica enters just before the bar. The cellos take the low notes. |
| 0:24 | Hoofbeats | Muted drum strikes fall between the bass notes. |
| 0:36 | Ride | A six-string banjo picks up speed while the tempo holds. The A major chord in the third bar of the ride brings in C sharp. |
| 0:48 | Crossing | Horn and trumpet take up the harmonica call. Listen for the cymbal at the change of scale. |
| 1:00 | High water | The trumpet climbs over violins and low brass. The rhythm stops just before the return. |
| 1:12 | Home | The harmonica comes back over a new chord. |
| 1:21 | Last chord | G sharp changes the sound of home. An empty bar leaves the room to decay. |

## Edit in Heddle Studio

Open The-Last-Ford.heddlepack in Heddle Studio 0.52.0 or later. The text score, artwork, font and sixteen light instruments travel together. Heddle supplies the steel-string guitar. The title is a still album cover.

The Audio tab has 14 editable parts. The **saddle** bus carries both guitars, the banjo and upright bass. **mesa** holds the harmonica, strings, brass and cymbal. **river** carries the drums and shaker. For a smaller arrangement, pull back the mesa fader during the crossing and bring it up again for the final chord.

Heddle plays the notes directly. Every step inside the outer angle brackets is one bar. Marker names follow the crossing. A held note uses @ followed by the number of subdivisions. The call starts before the 12-second marker and its brass reply starts before the 48-second marker. Changing the tempo also requires moving the markers, gain keys and duration.

[Heddle patterns](https://heddle.hiradnikoo.com/docs/?p=patterns) · [Signal instruments](https://heddle.hiradnikoo.com/docs/?p=sound) · [The mixer](https://heddle.hiradnikoo.com/docs/?p=studio-05-sound-and-video#the-mixer)

## Credits

The score, arrangement and mix were created for this project in Heddle. The landscape is an original AI-generated illustration. Cormorant Garamond is supplied under the SIL Open Font License in art/OFL.txt. Heddle supplies the small caption type and steel-string guitar.

The instrument files below carry the CC0 1.0 designation in their Heddle metadata. The players supply separate notes and drum strokes. No recorded song is used.

- Archtop guitar, by Karoryfer Lecolds
- Cellos, by Versilian Studios
- Clash cymbals, by Versilian Studios
- Double bass, plucked, by Karoryfer Lecolds
- Frame drum, by Versilian Studios
- French horn, by Versilian Studios
- Harmonica, by Versilian Studios
- Low tom, by Versilian Studios
- Orchestral bass drum, by Versilian Studios
- Shaker, by Versilian Studios
- Six-string banjo, by itsclipping
- Snare drum, by Versilian Studios
- Trombone, by Versilian Studios
- Trumpet, by Versilian Studios
- Violas, by Versilian Studios
- Violins, by Versilian Studios

## Full score

The Studio pack includes this source and all sixteen signal files. The text below lets you read the parts without downloading the instruments.

```heddle
// The Last Ford  ·  Original Western cue
// Each outer step is a bar of four. At 80 bpm a bar lasts three seconds.
// The final empty bar lets the instruments and the room decay independently.
scene "The Last Ford" {
  canvas: 1920x804
  fps: 24
  duration: 87s
  seed: 1872
  background: "#0a0f14"
  audio {
    rate: 48000; channels: 2
    bus "saddle" { fx: [reverb(size: 0.64, damping: 0.47, mix: 0.17)] }
    bus "mesa" { fx: [reverb(size: 0.83, damping: 0.47, mix: 0.26)] }
    bus "river" { fx: [reverb(size: 0.76, damping: 0.54, mix: 0.18)] }
    master { loudness: -17LUFS; truePeak: -1.8dBTP; limiter: true }
  }
  mark trail at 0s
  mark call at 12s
  mark hoofbeats at 24s
  mark ride at 36s
  mark crossing at 48s
  mark highWater at 60s
  mark home at 72s
  mark lastChord at 81s

  // Jacket art. No audio is embedded in the image.
  layer canyon: image {
    at: center; w: 1920; h: 804; fit: cover; src: "art/rider.png"
  }
  layer title: text {
    content: "The Last Ford"; font: "art/CormorantGaramond.ttf"
    at: center; size: 118; weight: 600; tracking: 2; fill: "#ffe3b4"
    transform: { x: -480; y: -22 }
  }
  layer imprint: text {
    content: "ORIGINAL   WESTERN   SCORE"; font: body
    at: center; size: 19; weight: 500; tracking: 7; fill: "#d8ac7b"
    transform: { x: -480; y: 73 }
  }

  // I. The low E rings under the first call. Keep the thumb close and the high strings loose.
  layer steel: audio {
    bus: "saddle"; pan: -0.26; fadeOut: 3.2s
    gain: keys { 0s: -12dB; 9s: -10dB; 13s: -14dB; 33s: -14dB; 42s: -12dB; 48s: -15dB; 69s: -15dB; 72s: -12dB; 83s: -14dB }
    fx: [lowpass(freq: 2920), eq(high: -2dB)]
    sequence: note("""
      <
        [e2@2 b2 e3 [g3,b3]@2 fs3 b2] [c3@2 g3 d4 e4@2 b3 g3]
        [b2 d3 g3 a3 b3@2 d4 g3] [fs2 a2 d3 fs3 b2@2 ds3 fs3]
        [e2 b2 [g3,b3] e3 b2 fs3 g3 b3] [c3 g3 [b3,e4] g3 e3 g3 d4 b3]
        [g2 d3 [g3,b3] d3 b2 d3 a3 b3] [d3 a3 [d4,fs4] a3 fs3 a3 e4 d4]
        [a2 e3 [a3,c4] e3 c3 e3 b3 a3] [g2 b2 [e3,b3] g3 b2 e3 g3 fs3]
        [c3 e3 g3 d4 e4 d4 b3 g3] [b2 fs3 [a3,e4] fs3 [a3,ds4]@2 ~@2]
        [e2 [b2 e3] [g3,b3] ~ b2 e3 fs3 g3] [g2 [d3 g3] [b3,d4] ~ b2 d3 a3 b3]
        [a2 [e3 a3] [cs4,e4] ~ e3 a3 b3 cs4] [c3 g3 b3 e4 b2 fs3 a3 ds4]
        [c3 g3 e4 b3 g3 d4 e4 g3] [b2 d3 g3 b3 d4 g3 a3 b3]
        [d3 a3 g4 a3 d3 fs4 e4 a3] [e2 b2 e3 g3 b3 fs4 e4 b3]
        [c3 e3 g3 b3 d4 g3 e4 b3] [a2 e3 c4 e3 a2 e3 e4 c4]
        [d3 a3 d4 e4 fs4 d4 a3 fs3] [b2 fs3 a3 e4 [ds4,fs4] ~@3]
        [c3@2 g3 e4 b3@2 d4 g3] [b2@2 d3 g3 b3@2 a3 g3]
        [a2 e3 c4 e4 b2 fs3 ds4 a3] [[e2,b2,e3] [gs3,b3] [e4,fs4]@6] ~
      >
    """).s("steelstring").velocity("0.82 0.52 0.68 0.49 0.71 0.50 0.58 0.47").pedal("1 1:.48").humanize(0.62, 4).bpm(80)
  }

  // The close guitar answers its own high fifth before the harmonica enters.
  layer archtop: audio {
    bus: "saddle"; pan: 0.35; gain: -7dB; fadeOut: 3s
    sounds: { hollow: "archtop-guitar.hsignal" }
    sequence: note("""
      <
        [~@5 b3 e4 fs4] [g4@3 e4 d4@2 ~@2] [~@3 b3 a3@2 g3@2] [fs3@3 e3 ds3@2 ~@2]
        ~ [~@5 g3 b3 d4] ~ [~@4 a3 d4 fs4 a4]
        ~ [~@4 b3 e4 g4 fs4] ~ [~@5 fs3 a3 b3]
        [e4@3 b3 g3@2 fs3 e3] [d4@3 b3 a3@2 g3@2] [cs4@3 a3 e4@2 cs4 a3] [g3@2 e3 g3 fs3@2 ~@2]
        ~ ~ ~ ~  ~ ~ ~ ~
        [~@5 b3 e4 fs4] [g4@2 d4 b3 a3@2 ~@2] [e4@3 c4 b3@2 fs3 ds3] [e3@4 b3@4] ~
      >
    """).s("hollow").velocity(0.69).pedal("1 1").humanize(0.67).bpm(80)
    fx: [highpass(100), lowpass(3800), delay(time: 398ms, feedback: 0.23, mix: 0.16)]
  }

  // II. A rising fourth from the pickup. The last note of the call is left unanswered until the bridge.
  layer harmonica: audio {
    bus: "mesa"; pan: 0.08; fadeOut: 3.4s
    sounds: { reed: "harmonica.hsignal" }
    gain: keys{ 0s: -9dB; 19s: -8dB; 27s: -7dB; 36s: -10dB; 72s: -9dB; 82s: -12dB }
    sequence: note("""
      <
        ~ ~ ~ [~@7 b3]
        [e4@3 fs4 g4@2 b4@2] [a4@3 g4 e4@2 ~@2]
        [d4@2 g4 a4 b4@3 g4] [fs4@4 ~@3 e4]
        [a4@3 b4 c5@2 a4@2] [g4@3 fs4 e4@2 ~@2]
        [~ e4 g4@2 d5@2 c5 b4] [a4@2 fs4@2 ds4@2 ~@2]
        ~ ~ ~ ~  ~ ~ ~ ~  ~ ~ ~ [~@7 b3]
        [e4@3 fs4 g4@2 b4@2] [a4@2 g4 d4 ~@4]
        [~@2 c4 e4 ds4@2 fs4@2] [e4@5 ~@3] ~
      >
    """).s("reed").velocity("<0.56 0.67 0.62 0.54>").humanize(0.52).bpm(80)
    fx: [highpass(165), lowpass(freq: 5250), delay(time: 560ms, feedback: 0.17, mix: 0.10)]
  }

  // Bowed bass line. The minor sixth rises to C sharp for the ride through open country.
  layer cellos: audio {
    sounds: { bows: "cellos.hsignal" }
    bus: "mesa"; pan: 0.21; fadeOut: 3s
    gain: keys{ 0s: -19dB; 6s: -17dB; 11s: -11dB; 18s: -12dB; 30s: -8dB; 36s: -8dB; 47s: -6dB; 55s: -7dB; 67s: -5dB; 71s: -8dB; 73s: -15dB; 81s: -9dB; 84s: -19dB }
    sequence: note("""
      <
        ~ [~@2 c3@2] b2 [d3@2 b2@2]
        e2 [c3@3 b2] [g2@2 b2@2] [d3@2 a2@2]
        [a2@3 c3] [b2@2 e3 d3] [c3@2 g2@2] [b2@3 ~]
        [e2 b2 e3 fs3] [g3 d3 b2 d3] [a2 e3 a3 b3] [c4 g3 fs3 ds3]
        [c3@3 d3] [g2@2 b2@2] [d3@2 a2 fs2] [e2@2 b2@2]
        [c3@2 e3 g3] [a3@2 e3 c3] [d3 a2 d3 fs3] [b2@2 ds3 ~]
        [c3@3 e3] [b2@3 g2] [a2@2 b2@2] [e2,b2] ~
      >
    """).s("bows").velocity(0.69).humanize(0.42).bpm(80)
    fx: [highpass(48)]
  }
  layer violins: audio {
    sounds: { highbows: "violins.hsignal" }
    bus: "mesa"; pan: -0.39; fadeOut: 4s
    gain: keys{ 0s: -22dB; 18s: -22dB; 24s: -17dB; 32s: -13dB; 35s: -16dB; 39s: -13dB; 46s: -9dB; 52s: -13dB; 57s: -10dB; 64s: -8dB; 68s: -7dB; 71.2s: -11dB; 72s: -18dB; 82s: -16dB; 84s: -35dB }
    sequence: note("""
      <
        ~ ~ ~ ~  ~ ~ [~ g4] [a4 fs4]
        [e4 a4] [b4 g4] [g4 e4] [fs4@3 ~]
        [b3 e4 g4@2] [a4 b4 d5@2] [e5@2 cs5 b4] [c5 b4 a4 fs4]
        [g4@2 b4 c5] [d5@3 b4] [a4@2 d5 fs5] [e5@3 b4]
        [g5@2 e5 d5] [e5 c5 b4 a4] [a4 d5 e5 fs5] [fs5@2 ds5 ~]
        [e5@3 d5] [b4@2 g4@2] [a4 fs4] [gs4,b4] ~
      >
    """).s("highbows").velocity(0.61).humanize(0.4).bpm(80)
    fx: [highpass(170), lowpass(freq: 6400)]
  }
  layer innerStrings: audio {
    bus: "mesa"; pan: 0.43; gain: -15dB
    sounds: { middle: "violas.hsignal" }
    sequence: note("""
      <
        ~ ~ ~ ~  ~ ~ ~ ~  ~ ~ [~ d4] [e4@2 ds4 ~]
        [g3 b3] [b3 d4] [cs4 e4] [e4 ds4]
        [e4,g4] [d4,g4] [[d4,g4] [d4,fs4]] [b3,e4]
        [c4,e4] [c4,e4] [a3,d4] [[a3,ds4]@3 ~]
        [c4,e4] [b3,d4] [c4 ds4] [b3,e4] ~
      >
    """).s("middle").velocity(0.58).humanize(0.57).bpm(80)
  }

  // III. The plucked bass keeps its downbeats while a banjo slips in between them.
  layer upright: audio {
    bus: "saddle"; pan: -0.04; gain: keys{ 0s: -21dB; 18s: -17dB; 24s: -14dB; 36s: -12dB; 48s: -10dB; 70s: -10dB; 81s: -15dB }
    sounds: { gut: "double-bass-plucked.hsignal" }
    sequence: note("""
      <
        ~ ~ ~ ~  ~ ~ [g2 d2] [d2 a1]
        [a1 e2] [g1 b1] [c2 g1] [b1@2 fs2 ~]
        [e1 b1] [g1 d2] [a1 e2] [c2 b1]
        [c2 g1] [b1 d2] [d2 a1] [e1 b1]
        [c2 g1] [a1 e2] [d2 a1] [b1@3 ~]
        ~ ~ ~ e1 ~
      >
    """).s("gut").velocity("0.84 0.65").humanize(0.29).bpm(80)
  }
  layer banjo: audio {
    sounds: { roll: "six-string-banjo.hsignal" }
    bus: "saddle"; pan: 0.49
    gain: keys{ 0s: -16dB; 31s: -15dB; 36s: -9dB; 44s: -10dB; 48s: -14dB; 55s: -16dB; 62s: -13dB; 68s: -14dB }
    sequence: note("""
      <
        ~ ~ ~ ~  ~ ~ ~ ~  ~ [~@6 b3 d4] [e4 ~ g3 b3 d4 g3 e4 b3] [~ fs3 a3 ds4 ~@4]
        [~ b3 [e4 g4] b3 ~ e4 g4 fs4] [~ d4 [g4 b4] d4 ~ b3 d4 g4]
        [~ cs4 [e4 a4] cs4 ~ e4 cs4 a3] [g3 c4 e4 g4 fs4 ds4 b3 fs3]
        [~ g3 c4 e4 g4 ~ e4 b3] [~ g3 d4 b3 g4 d4 ~ b3]
        [~ a3 d4 g4 fs4 d4 a3 fs3] [~ b3 e4 g4 b4 g4 e4 b3]
        [c4 g3 e4 b3 g4 d4 e4 b3] [a3 e4 c4 a3 e4 a4 e4 c4]
        [d4 fs4 a4 d4 fs4 e4 d4 a3] [b3 fs4 ds4 a3 b3 ~@3]
        ~ ~ ~ ~ ~
      >
    """).s("roll").velocity("0.61 0.54 0.7 0.52 0.66 0.43 0.71 0.48").humanize(0.58).bpm(80)
    fx: [highpass(190), lowpass(freq: 5100)]
  }

  // IV. A muted double stroke, then the full skin. Leave the downbeat after the break open.
  layer hooves: audio {
    sounds: { hide: "frame-drum.hsignal"; rim: "snare-drum.hsignal"; brush: "shaker.hsignal" }
    bus: "river"; pan: 0.13
    gain: keys{ 0s: -14dB; 24s: -10dB; 32s: -7dB; 36s: -2dB; 47s: -1dB; 49s: -6dB; 57s: -4dB; 64s: -2dB; 70s: -1dB }
    sequence: stack(
      s("""
        <
          ~ ~ ~ ~  ~ ~ ~ [~@6 hide:1 hide:3]
          [hide ~ ~ [hide:1 hide:3] hide:2 ~ ~ ~] [hide ~ ~ [hide:1 hide:3] hide:2 ~ hide:1 ~]
          [hide ~ ~ [hide:1 hide:3] hide:2 ~ ~ hide:3] [hide ~ hide:1 hide:2 hide ~@3]
          [hide ~ hide:1 [~ hide:3] hide ~ ~ [hide:1 hide:3]] [hide ~ ~ [hide:1 hide:3] hide ~ hide:1 hide:3]
          [hide ~ hide:1 [~ hide:3] hide ~ ~ [hide:1 hide:3]] [hide ~ hide:2 hide:1 hide ~ hide:1 hide:3]
          [hide ~ ~ [hide:1 hide:3] hide:2 ~ ~ ~] [hide ~ ~ [hide:1 hide:3] hide:2 ~ hide:1 hide:3]
          [hide ~ ~ [hide:1 hide:3] hide:2 ~ ~ hide:3] [hide ~ ~ [hide:1 hide:3] hide:2 ~ hide:1 hide:3]
          [hide ~ hide:1 [~ hide:3] hide ~ ~ [hide:1 hide:3]] [hide ~ ~ [hide:1 hide:3] hide ~ hide:1 hide:3]
          [hide ~ hide:1 [~ hide:3] hide ~ hide:1 hide:3] [hide ~ hide:2 hide:1 hide ~@3]
          ~ ~ ~ ~ ~
        >
      """).velocity("0.85 0.47 0.58 0.46 0.75 0.4 0.49 0.34"),
      s("<~!12 [~ rim:0 ~ rim:0]!4 [~ rim:0 ~ ~]!4 [~ rim:1 ~ rim:0]!3 [~ rim:1 ~ ~] ~!5>").velocity(0.5).gain(0.65),
      s("<~!12 [[brush:0 brush:1]*4]!11 [brush:0 brush:1 brush:0 brush:1 ~@4] ~!5>").velocity("0.49 0.25 0.39 0.25").gain(0.57)
    ).humanize(0.41).bpm(80)
  }
  layer thunder: audio {
    sounds: { boom: "orchestral-bass-drum.hsignal"; skins: "low-tom.hsignal" }
    bus: "river"; gain: keys{ 0s: -12dB; 24s: -10dB; 36s: -7dB; 47s: -6dB; 68s: -5dB; 81s: -15dB }
    sequence: stack(
      s("<~!8 boom ~ ~ [boom ~@3] boom ~ ~ [~ ~ boom ~] boom ~ ~ boom boom ~ [boom ~ boom ~] [boom ~ boom ~] ~ ~ ~ boom ~>").velocity(0.82),
      s("<~!11 [~@6 skins skins] [skins ~ ~ ~] ~ ~ [skins ~ ~ skins] ~ ~ [~@3 skins] ~ ~ [~@3 skins] [skins ~ skins ~] [skins skins ~@2] ~!5>").velocity(0.55)
    ).humanize(0.20).bpm(80)
  }

  layer spray: audio {
    sounds: { bronze: "clash-cymbals.hsignal" }
    bus: "mesa"; gain: -12dB; pan: -0.25
    sequence: s("<~!16 bronze ~!3 bronze ~!8>").velocity(0.62).bpm(80)
    fx: [highpass(250), lowpass(8500)]
  }

  // V. The brass takes the call one valley farther. The major third waits until the last chord.
  layer horn: audio {
    sounds: { hornSection: "french-horn.hsignal" }
    bus: "mesa"; pan: -0.16; fadeOut: 4s
    gain: keys{ 0s: -16dB; 31s: -15dB; 38s: -11dB; 47s: -9dB; 49s: -7dB; 59s: -8dB; 65s: -6dB; 70s: -8dB; 79s: -14dB; 84s: -21dB }
    sequence: note("""
      <
        ~ ~ ~ ~  ~ ~ ~ ~  ~ ~ [~ g3] [fs3@2 b2 ~]
        [e3@3 b3] [d4@2 b3@2] [e4@3 cs4] [c4 b3 a3 fs3]
        [e4@3 fs4 g4@2 b4@2] [a4@3 g4 d4@2 b3@2]
        [a3@2 d4 e4 fs4@3 a4] [g4@4 e4@2 ~@2]
        [c4@3 e4 g4@2 b4@2] [a4@2 e4@2 c4@3 e4]
        [d4@2 a3 d4 fs4@2 a4@2] [b4@2 a4 fs4 ds4@2 ~@2]
        ~ ~ [~ b2] [e3,gs3] ~
      >
    """).s("hornSection").velocity(0.74).humanize(0.36).bpm(80)
    fx: [highpass(90), lowpass(freq: 4800)]
  }
  layer lowBrass: audio {
    sounds: { slide: "trombone.hsignal" }
    bus: "mesa"; pan: 0.25
    gain: keys { 0s: -20dB; 47s: -17dB; 59s: -12dB; 67s: -10dB; 71s: -14dB }
    sequence: note("""
      <
        ~!16 [c3 g3] [b2@3 d3] [d3 a2] [e3@3 b2]
        [c3@2 g3@2] [a2@2 e3@2] [d3 a3] [b2@3 ~] ~!5
      >
    """).s("slide").velocity(0.72).humanize(0.41).bpm(80)
    fx: [highpass(65)]
  }
  layer trumpet: audio {
    sounds: { callBrass: "trumpet.hsignal" }
    bus: "mesa"; pan: 0.17
    gain: keys{ 0s: -14dB; 46s: -13dB; 50s: -11dB; 56s: -10dB; 63s: -9dB; 67s: -6dB; 71s: -11dB }
    sequence: note("""
      <
        ~ ~ ~ ~  ~ ~ ~ ~  ~ ~ ~ ~  ~ ~ ~ [~@7 b3]
        [e4@3 fs4 g4@2 b4@2] [a4@3 g4 d4@2 ~@2]
        [~@2 a4 b4 d5@2 fs5@2] [e5@4 b4@2 ~@2]
        [g4@2 c5 d5 e5@3 g5] [e5@2 c5 a4 c5@2 e5@2]
        [fs5@3 e5 d5@2 a4@2] [b4@2 a4 fs4 b4@2 ~@2]
        ~ ~ ~ ~ ~
      >
    """).s("callBrass").velocity(0.68).humanize(0.43).bpm(80)
    fx: [lowpass(freq: 5200)]
  }
}
```
