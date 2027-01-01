# Heddle Hollywood Cinema

A public library of Hollywood-style motion graphics written in [Heddle](https://heddle.hiradnikoo.com): title sequences, studio idents, trailer cards, FUI/HUDs, lower thirds, VFX/3D elements, transitions, end credits, and procedural sound.

Every picture is a `.heddle` text file. Validate it, then render it with the `heddle` CLI.

The library holds **141 scenes** across nine categories, a standalone score, five shared components and two flagship showcases, **The Pale Archive** and **Totality**. The full index lives in [`CATALOG.md`](CATALOG.md).

## Films to open in Studio

[Freefall](projects/03-trailer-cards/countdown-five.heddlepack?raw=true) counts down from a passing aircraft to the last step off the ramp. In the [fifteen-second scene](projects/03-trailer-cards/countdown-five.heddle), the engine drops away just before the jump. [Edit the five cuts, score and bilingual titles](projects/03-trailer-cards/five-media/).

[First Bloom](projects/03-trailer-cards/coming-soon-date.heddlepack?raw=true) follows a shaft of sunlight from a snowy canyon rim to a bee at the heart of a cactus flower. In the [fifteen-second scene](projects/03-trailer-cards/coming-soon-date.heddle), a soft matte brings the snowy rim back beneath the date. [Edit the English and Persian lettering](projects/03-trailer-cards/march-media/).

[Iron Horizon · The Ascent](projects/03-trailer-cards/beat-synced-slate.heddlepack?raw=true) follows the sparks beneath a rocket to the edge of Earth. The [English and Persian scene](projects/03-trailer-cards/beat-synced-slate.heddle) uses four bars of drums and three recorded instruments. [Follow the cuts at 96 BPM](projects/03-trailer-cards/horizon-media/).

[Rift](projects/03-trailer-cards/beat-synced-only-in-theaters-slate.heddlepack?raw=true) cuts from one lava fountain to two, then brings the eruption back inside the letters of a film title. Compare the two drum patterns in the [eight-second English and Persian timeline](projects/03-trailer-cards/beat-synced-only-in-theaters-slate.heddle) or try the [beat and matte exercise](projects/03-trailer-cards/rift-media/).

[The Stain](projects/07-transitions-and-mattes/ink-matte.heddlepack) follows a letter from a rainy crossing to a reader in lamplight. Watch the ink run through the handwriting and expose the title. Open the [English and Persian timeline](projects/07-transitions-and-mattes/ink-matte.heddle) or follow the [matte exercise and credits](projects/07-transitions-and-mattes/stain-media/README.md). The cut runs 21 seconds with stereo field sound.

[Across the Bay](projects/06-vfx-and-3d-elements/crane-shot-city.heddlepack) follows a crossing from San Francisco to Oakland after the 1906 earthquake. As the camera lifts, three moving film prints give way to a view from a kite. Study the [camera and sound edit](projects/06-vfx-and-3d-elements/crane-shot-city.heddle) or open the [shot guide and credits](projects/06-vfx-and-3d-elements/market-media/README.md). The 36-second film has English and Persian editions.

[Afterlight](projects/04-scifi-huds-and-fui/biometric-scanner.heddlepack) follows a rescue monitor as it recovers a lost signal. Watch the scan pass over the pilot’s eyes, then listen for the first heartbeat. Open the [timeline](projects/04-scifi-huds-and-fui/biometric-scanner.heddle) or follow the [shot guide and credits](projects/04-scifi-huds-and-fui/afterlight-media/README.md). The monitor and title are available in English and Persian.

[Umbra](projects/01-title-sequences/umbra.heddlepack) is a 26-second edit of six Solar Dynamics Observatory clips. Listen for the sound to fall away at the eclipse, then watch the Sun reappear inside the title. The [editable timeline](projects/01-title-sequences/umbra.heddle) and [shot notes and credits](projects/01-title-sequences/umbra-media/README.md) explain the cut. Choose English or Persian in Studio.

[Ember Fire](projects/06-vfx-and-3d-elements/matter-fire-ember.heddlepack) opens on a still of Kīlauea that breaks into hot grains. In the [scene](projects/06-vfx-and-3d-elements/matter-fire-ember.heddle), solo the fire layer to see how the grains drift over the opening angle. The two views and the field recording come from [M. Zoeller, USGS Hawaiian Volcano Observatory](https://www.usgs.gov/media/videos/january-16-2025-kilauea-fountaining). The edited sound bridges the shots.

[Kin · Silver Bank](projects/01-title-sequences/kin.heddlepack) follows a pair of humpbacks through a 28-second underwater sequence. Compare the [picture cut](projects/01-title-sequences/kin.heddle) with the three overlapping sound clips. [NOAA Fisheries footage and National Park Service audio](projects/01-title-sequences/kin-media/README.md) are credited separately.

## Music to open in Studio

[The Last Ford · The Far Bank](projects/09-sound-and-beat-sync/the-last-ford/The-Last-Ford.heddlepack?raw=true) is an 85-second Western score. A grand piano carries a single melody over a classical guitar in 6/8. Strings rise at the crossing and a harp plays the last three notes. [Read the score or download the seven-track MIDI](projects/09-sound-and-beat-sync/the-last-ford/). The standalone Heddle 0.52.0 pack contains all seven instruments and is separate from the scenes in the catalog.

## Requirements

- [`heddle`](https://heddle.hiradnikoo.com/install/) 0.47 or newer
- FFmpeg on `PATH` or a working `HEDDLE_FFMPEG` path for footage playback and video export

The official site download asks for a Nixosoft account. The same Linux and Windows builds are published on GitHub:

```bash
# Linux x86_64 example
curl -L -o heddle.tar.gz \
  https://github.com/Nixosoft/setup-releases/releases/download/heddle-v0.47.0/heddle-0.47.0-linux-x86_64.tar.gz
tar -xzf heddle.tar.gz
# put the extracted `heddle` binary and its fonts/ folder on your PATH
heddle --version
heddle doctor
```

## Validate and render

```bash
# one scene
heddle validate projects/01-title-sequences/obsidian-horizon-main-title.heddle
heddle info     projects/01-title-sequences/obsidian-horizon-main-title.heddle
heddle render   projects/01-title-sequences/obsidian-horizon-main-title.heddle --time 4.0 -o frame.png
heddle export   projects/01-title-sequences/obsidian-horizon-main-title.heddle -o title.mp4
heddle audio-report projects/01-title-sequences/obsidian-horizon-main-title.heddle

# Equinox in English, Persian, Arabic and Hebrew
heddle export projects/02-studio-idents/equinox.heddle --lang all -o equinox.mp4

# Below the Ice in English and Persian
heddle export projects/01-title-sequences/below-the-ice.heddle --lang all -o below-the-ice.mp4

# every .heddle file in the repo
./scripts/validate-all.sh

# rebuild the catalog after adding scenes
python3 scripts/generate-catalog.py
```

`heddle live scene.heddle` opens a preview window that reloads on save. Heddle Studio can also open any `.heddle` file for live preview and editing.

All 141 scenes, the components, both showcases and the standalone score pack pass `heddle validate` without errors or warnings on Heddle 0.53.0.

In [Equinox](projects/02-studio-idents/equinox.heddle), a camera pulls back from three brass hoops. Follow the `profile` points to see how the lathe cuts the bevels, then compare the keyframes on each hoop. The title stays fixed on screen while the camera moves. Use `--lang fa` to see how line height and spacing change for Persian.

## Directory guide

| Path | What it holds |
| --- | --- |
| `projects/01-title-sequences/` | Genre title sequences: action, sci-fi, neo-noir, horror, thriller, fantasy, prestige drama, western, espionage, documentary, cyberpunk, space opera |
| `projects/02-studio-idents/` | Studio logos: extrusion, glass, light sweeps, monoliths, celluloid idents |
| `projects/03-trailer-cards/` | Trailer slates, critic quotes, date cards, rating-band homages, countdowns |
| `projects/04-scifi-huds-and-fui/` | Cockpit HUDs, telemetry, radar, scanners, reticles, holographic terminals |
| `projects/05-lower-thirds-and-locators/` | Location stamps, documentary chyrons, news, multilingual `tr{}` cards |
| `projects/06-vfx-and-3d-elements/` | Camera moves, lighting, `matter`, voxels, path-traced glass, rigs |
| `projects/07-transitions-and-mattes/` | Glitch cuts, track mattes, anamorphic wipes, shutter flashes, light leaks |
| `projects/08-end-credits-and-crawls/` | Vertical crawls, split cast cards, stylized closers |
| `projects/09-sound-and-beat-sync/` | Film scores, stingers, risers, sub-drops, beat-reactive pictures |
| `showcase/` | Flagship contemporary Hollywood cinema pieces, one folder per project |
| `components/` | Reusable parameterized components (`FilmLook`, `ScopeMask`, `TitleCard`, `StageLights`, `CinemaLower`) |
| `assets/plates/` | Procedural stills used by `matter` shots |
| `assets/rigs/` | Heddle character BVH / GLB poses used by rig scenes |
| `scripts/validate-all.sh` | Runs `heddle validate` on every `.heddle` file and reports pass/fail counts |
| `scripts/generate-catalog.py` | Rebuilds `CATALOG.md` from scene headers and leading comments |
| `CATALOG.md` | Index of every project: category, canvas, fps, duration, features, description |
| `heddle.project` | Optional project manifest for batch preview renders |

## How batches are organized

Scenes live in the nine `projects/` folders above. Later batches keep the same folders and add files; they do not reshuffle earlier work. File names are kebab-case and unique across the library.

The 28 scenes that landed on `main` sit beside the 108 Batch 1 scenes. Catalog comments are optional. Batch 1 scenes start with:

```heddle
// @category 01-title-sequences
// @features 3D, text3d, expressions, film-look
// @description Forged title assembling out of iron shards over a slow push-in.
```

Scenes without those tags still appear in `CATALOG.md`; the generator falls back to the folder name, the `scene` title, and the leading `#` comment.

Shared finishing is imported, not copied:

```heddle
using "@/components/film-look.heddle"
// ...
use FilmLook()
```

`@/` resolves from the repository root because `heddle.project` is present.

## Scene conventions

- Theatrical timing: **24 fps** unless a HUD or news sting needs 30.
- Common canvases: scope `1920x804` or `2560x1072`, HD `1920x1080`, 4:3 `1440x1080`, occasional 4K `3840x2160`.
- Original titles and studio names. Rating-band cards are homage slates, not real MPAA artwork.
- Prefer Heddle features over fake stand-ins: `parent`, expressions of `t`, `keys{}`, `text3d`, `mesh`, `matter`, `voxel`, `raytrace`, `sequence:`, `tr{}`, track mattes, and components.
- All titles, studios, critics, and people named in these scenes are fictional.

## License

Scene source in this repository is original work for the Heddle Hollywood Cinema library. Heddle itself is a Nixosoft project; see [heddle.hiradnikoo.com](https://heddle.hiradnikoo.com).

## Showcase

| Project | Scene | Format | Length | Description |
| --- | --- | --- | --- | --- |
| The Pale Archive | [showcase/the-pale-archive/the-pale-archive.heddle](showcase/the-pale-archive/the-pale-archive.heddle) | 1920x804 · 24 fps | 11s | Prestige architectural sci-fi title: a cold-open credit between hairlines, a hard cut into a brutalist records atrium in one-point perspective with a slow push-in, pilasters, drifting dust and corner micro-telemetry, then a hard cut to the lockup and a resolve to pure black. Procedural score with impacts on both cuts. |
| Totality | [showcase/totality/totality.heddle](showcase/totality/totality.heddle) | 1920x804 · 24 fps | 30s | A short film: someone crosses the dunes alone as the moon covers the sun, lights a lantern in the dark, and the whole desert answers. The desert is one height function walked per pixel in a shader, with a procedural score. A full export takes hours on a small computer; set `detail = 3` at the top for a quick look. |
