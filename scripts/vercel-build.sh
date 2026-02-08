#!/bin/bash
set -e

# Instalar Flutter si no existe (en el mismo paso que el build)
if [ ! -d "flutter" ]; then
  echo "Clonando Flutter SDK..."
  git clone https://github.com/flutter/flutter.git --depth 1
fi

export PATH="$PATH:$(pwd)/flutter/bin"
flutter config --enable-web
flutter pub get
flutter build web --release

echo "Build listo en build/web"
