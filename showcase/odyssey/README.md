# Odyssey

A 64 second trailer, after Homer. Penelope weaves by day and undoes it by night, and one gold thread runs through
the whole film: it leaves her hand, it is pulled out of the cloth, it is tied to the arrow, and it is woven through the title.

Everything is made with Heddle: the people, the ship, the sea, the horse, the god, the light, the fog, the rain, the music and
the sounds. The one recording is the voice of the sea, a real humpback whale.

| File | What it is |
| --- | --- |
| `odyssey.heddle` | **the film**: which shot plays when, and how loud each part of the sound is |
| `parts.heddle` | the things that appear in more than one shot: Penelope, the ship, the horse, Poseidon, the arrow, the axes |
| `loom`, `weft`, `horse`, `crossing`, `cyclops`, `river`, `storm`, `deck`, `archer`, `flight`, `title` | one shot each |
| `cut-*.heddle` | the half-second shots before the arrow |
| `cards.heddle` | the captions; the words are a list at the top |
| `score.heddle`, `world.heddle`, `hits.heddle` | the music, the sounds of the places, the hits |
| `tapestry`, `sail`, `folds`, `waves`, `iris` | drawings that are laid on the 3D shapes: the cloth, the sail, the folds, the waves, the eye |

## Look and render

```bash
heddle render odyssey.heddle --time 41 -o frame.png          # one picture
heddle export deck.heddle -o deck.mp4                        # one shot, two seconds
heddle export odyssey.heddle -o odyssey.mp4 --chunk 4s       # the film; it can be stopped and started again
```

The materials and the fog need a Heddle newer than 0.48.0. Every frame is path traced on the processor, so the whole film takes
hours on a small computer. For a quick look, write `samples: 1` under `render: realtime` in a shot.

After a change in a sound file, make its sound again:

```bash
heddle export score.heddle -o score.wav && ffmpeg -y -i score.wav assets/sound/score.flac
```

## Where the parts come from

- Human bodies: made with `heddle rig export` (from MakeHuman's CC0 body).
- Whale: recorded by the US National Park Service at Glacier Bay, public domain.
- Letters: Cormorant Garamond, SIL Open Font License.
