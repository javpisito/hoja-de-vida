#!/usr/bin/env bash
# Compila la versión web y la publica en la rama gh-pages (GitHub Pages).
# Uso (desde Git Bash, en la carpeta del proyecto):  ./publicar.sh
set -euo pipefail

REPO="https://github.com/javpisito/hoja-de-vida.git"
BASE="/hoja-de-vida/"

# Evita que Git Bash convierta "/hoja-de-vida/" en una ruta de Windows.
MSYS_NO_PATHCONV=1 flutter build web --release --base-href "$BASE"

# Nombres de archivo nuevos en cada publicación para que el navegador
# no use la versión vieja que tenga guardada en caché.
cd build/web
V=$(date +%Y%m%d%H%M%S)
mv main.dart.js "main.$V.js"
[ -f main.dart.js.map ] && rm main.dart.js.map
sed -i "s/\"mainJsPath\":\"main.dart.js\"/\"mainJsPath\":\"main.$V.js\"/" flutter_bootstrap.js
mv flutter_bootstrap.js "flutter_bootstrap.$V.js"
sed -i "s/flutter_bootstrap.js/flutter_bootstrap.$V.js/" index.html
grep -q "main.$V.js" "flutter_bootstrap.$V.js"
grep -q "flutter_bootstrap.$V.js" index.html
touch .nojekyll

# Publica el contenido en gh-pages (reemplaza la versión anterior).
TMP=$(mktemp -d)
git clone -q --branch gh-pages --single-branch "$REPO" "$TMP"
find "$TMP" -mindepth 1 -maxdepth 1 ! -name .git -exec rm -rf {} +
cp -r . "$TMP"/
cd "$TMP"
git add -A
git commit -q -m "Publicar versión $V"
git push -q origin gh-pages
rm -rf "$TMP"
echo "Publicado: https://javpisito.github.io$BASE (versión $V)"
