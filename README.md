# Health For All (HFA)

App Flutter baseado nos slides "Health For All".

## Como rodar
```
flutter pub get
flutter run            # celular/emulador
flutter run -d chrome  # navegador
```
Precisa de internet (vídeos do YouTube e fonte Open Sans via google_fonts).

## Onde editar
- Vídeos de meditação/respiração: `lib/core/data/breathing_videos.dart` (troque o `youtubeId`)
- Treino de academia e exercícios sugeridos: `lib/core/data/workouts.dart`
- Telas: `lib/presentation/pages/hfa/`
- Fundos dos slides: `assets/bg/`

## Gerar o APK para instalar no celular Android

### Opção A – sem instalar nada (GitHub)
1. Crie uma conta e um repositório novo em https://github.com.
2. Envie **o conteúdo desta pasta** (não a pasta em si) para o repositório
   (botão "Add file > Upload files", arrastando tudo, inclusive a pasta `.github`).
3. Abra a aba **Actions**, escolha "Gerar APK" e clique em **Run workflow**.
4. Em cerca de 5–10 min, abra a execução concluída e baixe **health-for-all-apk**
   (arquivo zip com `app-release.apk`).
5. Passe o `.apk` para o celular, toque nele e permita "instalar de fontes desconhecidas".

### Opção B – no seu computador
```
flutter pub get
flutter build apk --release
```
O arquivo fica em `build/app/outputs/flutter-apk/app-release.apk`.
Com o celular conectado por USB (depuração USB ativada): `flutter install`.
