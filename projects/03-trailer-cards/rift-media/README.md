# Rift

An eight-second end card for an imaginary film. December 18 is a sample release date. Both shots show Kīlauea on January 16, 2025.

[Download the Studio project](../beat-synced-only-in-theaters-slate.heddlepack?raw=true) or [read the scene](../beat-synced-only-in-theaters-slate.heddle).

## Cut on the drum

Count four bars of four at 120 BPM. The first bar shows one fountain with its location in the dark part of the frame. The second reveals the other vent. Four black frames let the roar drop away before the third bar. The lava comes back inside the title, and the last bar gives the audience time to read the release date.

| Frame | Time | What to watch |
| --- | --- | --- |
| 0 | 0 s | A close crop from the west rim opens on the first kick. |
| 48 | 2 s | The south view reveals the two fountains together. |
| 96 | 4 s | The drum pattern doubles its kick rate. The title lands over a new section of the west view. |
| 108 | 4.5 s | The theater line comes up. The kick envelope gives it a small pulse. |
| 120 | 5 s | The date appears under the line. |
| 168 | 7 s | Picture and sound begin to fall away. |

To see how the rhythm works, temporarily change `s("bd*4")` to `s("bd ~ bd ~")` and mute the field recording. Compare the weight of the second half at the two kick rates. The cuts stay on the same frames.

## Put the eruption inside the type

The layer named `stencil` gives the moving image its shape. Underneath, `hotType` holds a warm color in the dark parts of the footage. Change both text layers together. The tracking opens gradually in English. Persian uses connected forms, zero tracking and a different baseline. The summit label stays on the right in both versions so the photograph can keep its original direction.

Open the pack in Studio or export from this directory with Heddle 0.52.0 and FFmpeg.

```sh
heddle export ../beat-synced-only-in-theaters-slate.heddlepack --lang en -o Rift-en.mp4
heddle export ../beat-synced-only-in-theaters-slate.heddlepack --lang fa -o Rift-fa.mp4
```

## Credits

- Both angles and the sound of the vents come from [M. Zoeller, USGS Hawaiian Volcano Observatory](https://www.usgs.gov/media/videos/january-16-2025-kilauea-fountaining). The [source clips](../../06-vfx-and-3d-elements/vent-media/) are shared with Ember Fire. This edit crops, retimes and grades them. The field recording runs independently of the cuts.
- The orchestral bass drum, low tom and bowed double bass are recordings by Versilian Studios, distributed as Heddle Signal instruments under [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/).
- The percussion arrangement, bass line, text animation and mix were made in Heddle.
