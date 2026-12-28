# The Stain

A reader remembers a promise. A line of handwriting survives the rain. The crossing on the bridge returns in the double exposure just before the ink closes over it.

[Open the Studio pack](../ink-matte.heddlepack) or read [the editable timeline](../ink-matte.heddle). Select English or Persian. The film runs 21 seconds at 24 fps in a 1920 × 804 frame with stereo sound.

## Follow the ink

| Time | What to watch |
| --- | --- |
| 0–4.5 s | The river camera tilts from a raft to the runners. Two particle emitters add rain to the fine lines already in the woodblock. One rides with the camera and one passes close to the lens. A flash leads the thunder. |
| 4.5–9 s | A hard cut takes us inside. Listen for the change in the high frequencies. A moving shadow crosses the net and leaves a place for the reader’s words. |
| 9–12 s | The lens follows the fold. Watch the small, dark fibers appear before the broader pools of red. |
| 12–15 s | The second reader’s eyes fill the screen. The bridge comes back in a double exposure. The image and the dotted ink impression move together against the portrait. |
| 15–21 s | The black wash covers the eyes. The title emerges along that same edge. Only the English letters open out. The Persian forms stay joined. |

## Try a different reveal

Scrub to 15.3 seconds and select `wash`. A Heddle `gradientWipe` converts the values in the grayscale sheet into changing transparency. Its last argument reverses the order so the darkest fibers appear first. The `pigment` and `title` layers share `matte: wash`. The first layer colors the sheet. The second prints the letters wherever the sheet is wet.

In a copy, change the 3.2-second key on the wash from 0.41 to 0.59. Watch the dark ground and letters advance together. The wash begins at 12 seconds, so that key belongs to 15.2 seconds on the film timeline. The opening red stain uses its own timing and multiplies the pigment into the handwriting.

## Picture credits

The Metropolitan Museum of Art, New York, Open Access. These three public-domain prints are separate works. The connection between the readers and the line of dialogue are fictional. The dialogue is not a translation of the calligraphy.

- Utagawa Hiroshige, [Sudden Shower over Shin-Ōhashi Bridge and Atake](https://www.metmuseum.org/art/collection/search/37094), 1857, JP644. Purchase, Joseph Pulitzer Bequest, 1918.
- Kitagawa Utamaro, [Woman Reading a Letter under a Mosquito Net](https://www.metmuseum.org/art/collection/search/55434), ca. 1798, JP1659. H. O. Havemeyer Collection, Bequest of Mrs. H. O. Havemeyer, 1929.
- Kitagawa Utamaro, [The Courtesan Hanazuma Reading a Letter](https://www.metmuseum.org/art/collection/search/56793), 1790s, JP2813. Henry L. Phillips Collection, Bequest of Henry L. Phillips, 1939.

The grayscale sheet in `flood.png` is an AI-generated texture. The matte animation, particle rain, ink rendering, lighting, camera moves and edit are built in Heddle. Cormorant Garamond by the Cormorant Project Authors is supplied under the [SIL Open Font License](OFL.txt). Heddle provides Noto Sans Arabic for Persian.

## Sound credits

Jennifer Jerrett, National Park Service, Yellowstone Sound Library. The soundtrack uses ten layers from three modern field recordings. This is a fictional sound design.

- [Thunder and American robin](https://www.nps.gov/yell/learn/photosmultimedia/sounds-thunder.htm). The 18-second rain clip begins at 2.1 seconds and the 13-second roll at 115 seconds.
- [Maple Fire at 10 a.m.](https://www.nps.gov/yell/learn/photosmultimedia/sounds-fire.htm). Five seconds from 7 seconds supply both the lamp and a short filtered crackle for the fold.
- [Singing Lake](https://www.nps.gov/yell/learn/photosmultimedia/sounds-singinglake.htm). The ten seconds starting at 4 seconds supply the drop and the low shifting sound beneath the wash.

Independent project. No museum or agency endorsement is implied.
