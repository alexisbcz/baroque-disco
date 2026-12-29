#!/bin/zsh
# Three original baroque-disco instrumentals. Usage: ./make.sh [seed] [track ...]
# Tracks: horloge minuit laguna (default: all)
cd "${0:A:h}"
seed=${1:-7}; shift 2>/dev/null
tracks=("$@"); (( $#tracks )) || tracks=(horloge minuit laguna)

typeset -A style form
style[horloge]="Instrumental. Hypnotic baroque French house at 107 BPM in a minor key. A soft, rounded analog synth lead, flute-like and slightly detuned, plays a simple melancholic melody in descending sequences over a circle-of-fifths progression. Warm mono synth bass, gentle four-on-the-floor kick, crisp closed hi-hats, soft claps, harpsichord-like arpeggios and slow analog string pads. Nostalgic, elegant, nocturnal, patient; layers enter one by one. Warm vintage mix, light tape saturation. No vocals."
form[horloge]="[Intro - Solo Soft Synth Melody, String Pad]

[Theme A - Kick and Warm Synth Bass Enter, Synth Lead Melody]

[Theme B - Harpsichord Arpeggios, Hi-Hats and Claps]

[Breakdown - Drums Drop Out, Synth Lead and Analog Strings]

[Theme A - Full Groove, Counter-Melody on Second Synth]

[Outro - Layers Leave, Solo Synth Melody]"

style[minuit]="Instrumental. Dark 1970s European space disco at 118 BPM in a minor key. Pulsing sequenced analog synth bass in octaves, relentless live disco drums with four-on-the-floor kick and open hi-hats on the offbeat, ominous unison synth lead riff, dramatic minor-key disco strings, congas and phaser sweeps. Sinister, cinematic, sensual, driving. Punchy dry vintage analog mix. No vocals."
form[minuit]="[Intro - Pulsing Sequenced Synth Bass, Phaser Sweep]

[Groove A - Live Disco Drums Enter, Congas]

[Main Theme - Ominous Unison Synth Lead Riff]

[String Theme - Dramatic Disco Strings Answer the Synth]

[Drum Break - Drums, Congas and Bass Only]

[Main Theme - Synth Lead and Full Strings, Peak Energy]

[Outro - Sequenced Bass and Sweeps Fade]"

style[laguna]="Instrumental. Early 1980s Italian baroque pop at 112 BPM in a minor key. A chamber orchestra of bright violins, violas and cellos with a lyrical solo oboe, solo flute and harpsichord, playing galant eighteenth-century themes over a modern rhythm section of electric bass and tight disco-pop drums. Graceful, romantic, theatrical, Venetian; call and response between oboe and strings. Clear, lush, polished mix. No vocals."
form[laguna]="[Intro - Harpsichord and Pizzicato Strings]

[Theme A - Violins Carry the Melody, Drums and Electric Bass Enter]

[Theme B - Solo Oboe Melody, Harpsichord Accompaniment]

[Bridge - Descending String Sequences, Flute]

[Theme A - Full Orchestra and Disco-Pop Drums]

[Outro - Final Orchestral Cadence]"

for t in $tracks; do
  [[ -n ${style[$t]} ]] || { echo "unknown track: $t"; exit 1 }
  start=$SECONDS
  # Follow TRACK.abc when it exists; otherwise let the model write a score first.
  score=(--abc); [[ -f $t.abc ]] && score=(--score $t.abc)
  ~/.local/bin/acemusic run "${style[$t]}" --lyrics "${form[$t]}" --duration 120 \
    --seed $seed $score --plan-caption "${style[$t]}" -o "$t-$seed.flac" 2>&1 | tr '\r' '\n' | grep -E 'Plan|rror|flac' | tail -5
  echo "== $t: $((SECONDS-start))s"
done
