# Heddle Hollywood Cinema

A public library of Hollywood-style motion graphics written in [Heddle](https://heddle.hiradnikoo.com): title sequences, studio idents, trailer cards, FUI/HUDs, lower thirds, VFX/3D elements, transitions, end credits, and procedural sound.

Every picture is a `.heddle` text file. Validate it, then render it with the `heddle` CLI.

The library currently holds **136 projects** across nine categories, plus the 5 shared components and six flagship showcases: **The Pale Archive**, **Totality**, **Ringfall**, **Night Fare**, **The Waking** and **Fathom**. The full index lives in [`CATALOG.md`](CATALOG.md).

## Requirements

- [`heddle`](https://heddle.hiradnikoo.com/install/) 0.47 or newer
- `ffmpeg` on `PATH` (needed for video export)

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

# every .heddle file in the repo
./scripts/validate-all.sh

# rebuild the catalog after adding scenes
python3 scripts/generate-catalog.py
```

`heddle live scene.heddle` opens a preview window that reloads on save. Heddle Studio can also open any `.heddle` file for live preview and editing.

All 136 projects, the components, and the showcase pass `heddle validate` with 0 errors and 0 warnings on Heddle 0.48.0.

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
| `projects/09-sound-and-beat-sync/` | Procedural stingers, risers, sub-drops, beat-reactive pictures |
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
| Ringfall | [showcase/ringfall/ringfall.heddle](showcase/ringfall/ringfall.heddle) | 1920x804 · 24 fps | 10s | One shot over the night side of a ringed planet: a small ship crosses the shadow, and the sun breaks over the edge. Planet, rings and shadows are worked out per pixel from three simple shapes. |
| Night Fare | [showcase/night-fare/night-fare.heddle](showcase/night-fare/night-fare.heddle) | 1920x804 · 24 fps | 10s | A taxi in the rain. The car stops at a red light, a woman watches the street, and it turns green. Every drop on the glass bends the city behind it and shows it upside down. |
| The Waking | [showcase/the-waking/the-waking.heddle](showcase/the-waking/the-waking.heddle) | 1920x804 · 24 fps | 10s | A wall of scales in the firelight, until it opens. The skin is one height function, and the torch lights its slopes. |
| Fathom | [showcase/fathom/fathom.heddle](showcase/fathom/fathom.heddle) | 1920x804 · 24 fps | 15s | Humpback whales, from the deep to the surface. Three clips share one color and one set of light shafts, with a score and whale voices made in Heddle. The footage is licensed and **not included**: put your own copies in `showcase/fathom/media`, under the names at the top of the file. |

Ringfall, Night Fare and The Waking also have a `.heddlepack` next to the scene: one file that every `heddle` command and Heddle Studio opens.
