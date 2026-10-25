#!/bin/sh
# OpenWhispr state for waybar, read from PipeWire: a capture stream from OpenWhispr
# on a sink monitor means a meeting, on the mic only means dictation.
# --meeting / --dictation toggle through OpenWhispr's D-Bus interface first.
ow="dbus-send --session --type=method_call --dest=com.openwhispr.App /com/openwhispr/App com.openwhispr.App"

case "$1" in
    --meeting) $ow.ToggleMeeting; sleep 0.5 ;;
    --dictation) $ow.Toggle; sleep 0.5 ;;
esac

if ! pgrep -x open-whispr-app >/dev/null; then
    echo '{"alt":"off","class":"off","tooltip":"OpenWhispr not running"}'
    exit 0
fi

state=$(pw-dump 2>/dev/null | jq -r '
    [ .[] | select(.type == "PipeWire:Interface:Node")
          | .info.props
          | select(."media.class" == "Stream/Input/Audio")
          | select(((."application.name" // "") + " " + (."application.process.binary" // ""))
                   | test("whispr|system-audio-helper|meeting-aec"; "i")) ]
    | if length == 0 then "idle"
      elif any(.[]; ."stream.capture.sink" == "true" or ."stream.capture.sink" == true
                    or ((."target.object" // "") | tostring | endswith(".monitor"))
                    or ((."application.process.binary" // "") | test("system-audio-helper")))
      then "meeting"
      else "dictation" end')

case "$state" in
    meeting) echo '{"alt":"meeting","class":"meeting","tooltip":"OpenWhispr: recording meeting (click to stop)"}' ;;
    dictation) echo '{"alt":"dictation","class":"dictation","tooltip":"OpenWhispr: dictating"}' ;;
    *) echo '{"alt":"idle","class":"idle","tooltip":"OpenWhispr: idle (click: meeting, right-click: dictation)"}' ;;
esac
