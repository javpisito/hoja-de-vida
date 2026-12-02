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

```
flutter build web --release --base-href /hoja-de-vida/
```

Después se sube el contenido de `build/web` a la rama `gh-pages`.
