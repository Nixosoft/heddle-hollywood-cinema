# Odyssey

A 64 second trailer, after Homer. Penelope weaves a shroud and undoes it by night, and one gold thread runs through
the whole film: it leaves her hand, it is pulled out of the cloth, it flies behind the arrow, and it is woven through the title.

Everything is made with Heddle: the people, the ship, the sea, the horse, the god, the light, the fog, the rain, the music and
the sounds. The one recording is the voice of the sea, a whale. Two things come from outside the language: the poses of the
people, and the flat grid that the waves lift.

| File | What it is |
| --- | --- |
| `odyssey.heddle` | **the film**: which shot plays when, and how loud each part of the sound is |
| `parts.heddle` | the things that appear in more than one shot: Penelope, Odysseus, the ship, the horse, Poseidon, the arrow, the axes, the hall |
| `loom`, `weft`, `horse`, `crossing`, `cyclops`, `river`, `storm`, `deck`, `archer`, `flight`, `title` | one shot each; the lines above every scene say what to change |
| `cut-*.heddle` | the fast shots before the arrow: half a second each, the trident one second |
| `cards.heddle` | the captions; the words are a list at the top |
| `score.heddle`, `world.heddle`, `hits.heddle` | the music, the sounds of the places, the hits |
| `tapestry`, `sail`, `folds`, `waves`, `iris`, `ply`, `crew` | drawings that are laid on the 3D shapes: the cloth, the sail, the folds of the dresses, the waves, the eye, the yarn, the hair and clothes of the rowers |
| `assets/sheet.obj` | a flat sheet with very many points; `waves.png` lifts it into a sea |

## Look and render

```bash
heddle render odyssey.heddle --time 41 -o frame.png          # one picture
heddle export deck.heddle -o deck.mp4                        # one shot, two seconds
heddle export odyssey.heddle -o odyssey.mp4 --chunk 4s       # the film; it can be stopped and started again
```

The materials and the fog need a Heddle newer than 0.48.0. Every frame is path traced. With a graphics card, build Heddle with
`--features gpu` and set `HEDDLE_BACKEND=gpu`; on the processor alone the whole film takes many hours. For a quick look, change
`samples: 24` to `samples: 1` in a shot.

The film plays finished pictures and sounds. After a change in a drawing or in a sound file, make it again:

```bash
heddle render tapestry.heddle -o assets/tapestry.png
heddle export score.heddle -o score.wav && ffmpeg -y -i score.wav assets/sound/score.flac
```

## Where the parts come from

- Human bodies: made with `heddle rig export` (from MakeHuman's CC0 body).
- Whale: a clip of June 22, 2020, "vocals 6_22_20 snip1" (humpback whales and a harbor seal), recorded by the US National Park
  Service in Glacier Bay: [Underwater Sounds Recorded in Glacier Bay](https://www.nps.gov/glba/learn/nature/soundclips.htm). A work of
  the US government, in the public domain in the United States.
- Letters: Cormorant Garamond, SIL Open Font License (`assets/CormorantGaramond-OFL.txt`).
