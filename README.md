# baroque-disco

Three baroque disco instrumentals, generated on a laptop with [ACE Music v1 Flash](https://github.com/ACE-Music/ACE-Music-V1-Flash).

This is the code behind [Generating music with Local AI (Ace Flash)](https://www.alexisbouchez.com/2026/12/29/generating-music-with-local-ai-ace-flash). Click a cover to listen.

| Horloge | Minuit | Laguna |
| --- | --- | --- |
| [![Horloge](covers/horloge.png)](https://youtu.be/Zz8dRKwsQn0) | [![Minuit](covers/minuit.png)](https://youtu.be/JsedV3WDcCQ) | [![Laguna](covers/laguna.png)](https://youtu.be/hYRt5eKZ_3w) |
| Baroque French house | Dark space disco | Italian baroque pop |

## Make the music

Install ACE Music v1 Flash (about 11 GB). The script expects it at `~/.local/bin/acemusic`, where the installer puts it.

```bash
curl -fsSL https://github.com/ACE-Music/ACE-Music-V1-Flash/releases/latest/download/install.sh | sh
```

Then:

```bash
./make.sh              # all three tracks, seed 7
./make.sh 8            # another take
./make.sh 7 horloge    # just one track
```

Each track is 2 minutes long and took 6 to 12 minutes on a MacBook Pro (M4 Pro, 24 GB).

The prompts and the song structures are at the top of `make.sh`.

## Scores

If `TRACK.abc` exists, `make.sh` follows it. If not, the model writes a score first.

| File | What it is |
| --- | --- |
| `horloge.abc` | The score that `make.sh` follows for Horloge |
| `horloge-7.abc`, `minuit-7.abc`, `laguna-7.abc` | The scores saved with the three tracks above |

They're plain text ([ABC notation](https://abcnotation.com)), so you can edit the melody or the chords. To lock the score of a track you like, copy it: `cp minuit-7.abc minuit.abc`.

## Make the videos

`video.sh` turns a track into a 720p video with a cover and a waveform. The covers are drawn in code, in `cover.html`. You need `ffmpeg`, `jq` and Google Chrome (or set `CHROME` to another Chromium).

```bash
./video.sh horloge-7.flac "Horloge" "Baroque French house" clock
./video.sh minuit-7.flac "Minuit" "Dark space disco" moon
./video.sh laguna-7.flac "Laguna" "Italian baroque pop" lagoon
```

Both scripts use zsh and were only tested on macOS.

## License

[Apache 2.0](LICENSE). The model isn't included, and it has [its own license](https://huggingface.co/ACE-Music/ACE-Music-V1-Flash/blob/main/LICENSE).
