#!/bin/sh
# Java 11 and later do not include JavaFX: set PATH_TO_FX to the lib directory
# of a JavaFX SDK (https://openjfx.io).
jar="$(dirname "$0")/RooflineChart.jar"
if [ -n "${PATH_TO_FX}" ]; then
  exec java --module-path "${PATH_TO_FX}" \
    --add-modules javafx.controls,javafx.swing -jar "${jar}" "$@"
fi
exec java -jar "${jar}" "$@"
