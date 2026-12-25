# Umbra • 26 seconds at 24 fps

Open [the portable edition](../umbra.heddlepack) in Heddle Studio, or edit [the scene](../umbra.heddle) beside this directory. Run `heddle doctor` first to check the video decoder. Choose English or Persian in Studio, or export both from the repository root.

```sh
heddle export projects/01-title-sequences/umbra.heddle --lang all -o umbra.mp4
```

## Follow the edit

The first five shots bring the viewer closer to the Sun. The blue flare interrupts the warm palette for two seconds. At frame 396 the view pulls back to the disk. At frame 456 the eclipse continues inside a text matte. To see how the handoff works, compare the source offsets of `ingress` and `egress`. They meet at the same dark frame of `transit.mp4`.

The rumble drops out just before totality. A quieter passage of solar data returns before the title is legible. Listen to the gap on headphones, then solo each audio layer. The stereo master targets −17 LUFS.

## Picture sources

These are trimmed, silent extracts from [NASA Goddard’s SDO Video Toolkit](https://science.nasa.gov/svs/sdo-video-toolkit/). Producer Scott Wiessinger, visualization by Tom Bridgman. The montage combines observations from different events. Playback speed, framing and color have been changed for this film.

| File | Original clip | Source in | Handle length |
| --- | --- | ---: | ---: |
| arc.mp4 | Helios_Second_Shot_MkIII | 112 s | 9 s |
| ballet.mp4 | 4038_Solar_Ballet_CU_mk_II | 8 s | 9 s |
| rain.mp4 | 171-304-June_21_PE | 7 s | 7 s |
| flux.mp4 | 171-131_Blue_Blend_flux_rope_sharpened | 7 s | 7 s |
| trebuchet.mp4 | New_Trebuchet_mkII | 0 s | 6 s |
| transit.mp4 | Eclipse_Masked | 4 s | 12 s |

## Sound sources

- `soho.flac` contains the first 32 seconds of [Sun Sonification](https://www.nasa.gov/solar-system/sounds-of-the-sun/) by A. Kosovichev, Stanford Experimental Physics Lab. Courtesy of SOHO/MDI consortium. SOHO is a project of international cooperation between ESA and NASA. This educational sample uses the data under the [SOHO attribution notice](https://soho.nascom.nasa.gov/data/summary/copyright.html). Review the source terms before other uses.
- `rim.flac` is an excerpt from the first camera position in [Kīlauea fountaining, January 16, 2025](https://www.usgs.gov/media/videos/january-16-2025-kilauea-fountaining), M. Zoeller, USGS Hawaiian Volcano Observatory, public domain. The volcanic rumble is an editorial sound effect.

The sources retain their own terms. This independent film has no agency endorsement.
