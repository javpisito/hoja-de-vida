# Hoja de vida – Jordan Vásquez

Hoja de vida hecha con Flutter y Dart (Desarrollo móvil, UNIAJC).

**Ver en línea:** https://javpisito.github.io/hoja-de-vida/

## Cómo ejecutarla

```
flutter pub get
flutter run -d chrome
```

Los datos están al final de `lib/main.dart`.

## Cómo volver a publicarla

Desde Git Bash, en la carpeta del proyecto:

```
./publicar.sh
```

El script compila la versión web, cambia los nombres de los archivos en cada publicación para que el navegador no muestre una versión vieja guardada en caché, y sube el resultado a la rama `gh-pages`.
