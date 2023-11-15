#!/usr/bin/env bash

if [ "$XDG_SESSION_TYPE" != "wayland" ]
then
    echo "ERROR: This session is running ${XDG_SESSION_TYPE}"
    exit 1
fi

AOC_U3277WB="DP-1"
SAMSUNG_U28E590="DP-2"
IIYAMA_PL2875UH="DP-3"

if [ "$1" == "tv-only" ]
then
    kscreen-doctor \
        output."${AOC_U3277WB}".enable \
        output."${AOC_U3277WB}".primary \
        output."${AOC_U3277WB}".position.0,0 \
        output."${AOC_U3277WB}".scale.3 \
        output."${IIYAMA_PL2875UH}".disable \
        output."${SAMSUNG_U28E590}".disable

    AUDIO_ID=$(pw-dump | jq '.[] | select(.type == "PipeWire:Interface:Node" and .info.props."alsa.card_name" == "HDA NVidia" and .info.props."media.class" == "Audio/Sink") | .id')

    wpctl set-default "${AUDIO_ID}"
elif [ "$1" == "no-tv" ]
then
    kscreen-doctor \
        output."${IIYAMA_PL2875UH}".enable \
        output."${IIYAMA_PL2875UH}".primary \
        output."${IIYAMA_PL2875UH}".position.0,0 \
        output."${IIYAMA_PL2875UH}".scale.1.5 \
        output."${SAMSUNG_U28E590}".enable \
        output."${SAMSUNG_U28E590}".position.2560,0 \
        output."${SAMSUNG_U28E590}".scale.1.5 \
        output."${AOC_U3277WB}".disable

    AUDIO_ID=$(pw-dump | jq '.[] | select(.type == "PipeWire:Interface:Node" and .info.props."alsa.card_name" == "HDA Intel PCH" and .info.props."media.class" == "Audio/Sink") | .id')

    wpctl set-default "${AUDIO_ID}"
else
    echo "ERROR: invalid parameter!"
    exit 1
fi

