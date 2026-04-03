# Letroso-APP

Aplicativo Flutter que implementa um jogo de adivinhação de palavras estilo Wordle, com múltiplos níveis de dificuldade e um sistema de pontuação adaptativo. Este repositório contém o código Dart/Flutter e o `pubspec.yaml`.

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)](https://dart.dev/)
[![Material Design](https://img.shields.io/badge/Material_Design-757575?style=flat-square&logo=material-design&logoColor=white)](https://material.io/design)
[![Android](https://img.shields.io/badge/Android-3DDC84?style=flat-square&logo=android&logoColor=white)](https://www.android.com/)

## Funcionalidades

- 🎮 Jogo de adivinhação de palavras com feedback visual por cor
- 🏆 Três níveis de dificuldade (fácil, médio, difícil) com palavras de tamanhos variáveis
- 🎯 Sistema dinâmico de tentativas baseado na dificuldade
- 📊 Suporte a um banco de dados de palavras expansível
- 🎨 Interface intuitiva com Material Design
- 📱 Compatível com Android, iOS e Web

---

## Pré-requisitos

- **Flutter SDK** (versão que suporte Dart >= 3.9.2). Verifique com `flutter --version`.
- **Android SDK + JDK** (Java 11+). Em Linux, configure `ANDROID_SDK_ROOT`.
- Para **iOS** (apenas macOS): Xcode e CocoaPods.
- Dispositivo Android ou emulador/AVD, ou browser para Web.

Observação: o `pubspec.yaml` do projeto requer `environment: sdk: ^3.9.2`, então use um Flutter compatível.

---

## Estrutura do Projeto

```
Letroso_APP/
├── lib/
│   ├── main.dart          # Entrada da aplicação
│   └── home.dart          # Lógica principal do jogo
├── images/
│   └── bg.jpg             # Imagem de fundo
├── pubspec.yaml           # Dependências e configuração
└── README.md              # Este arquivo
```

### Assets esperados (declarados em `pubspec.yaml`)

- `images/bg.jpg` — Imagem de fundo da aplicação

### Dependências principais

```yaml
http: ^1.5.0
cupertino_icons: ^1.0.8
```

---

## Primeira Inicialização (Passo a Passo)

### 1. Verifique a instalação do Flutter

```bash
flutter --version
flutter doctor
```

Se houver problemas, o comando `flutter doctor` indicará o que corrigir.

### 2. Aceite as licenças do Android (se necessário)

```bash
flutter doctor --android-licenses
```

### 3. Navegue até a pasta do projeto e baixe as dependências

```bash
cd /caminho/para/Letroso_APP
flutter pub get
```

### 4. Se o projeto não tiver as pastas de plataforma (`android/`, `ios/`), gere-as

```bash
flutter create .
flutter pub get
```

### 5. Execute o app no dispositivo/emulador padrão

```bash
flutter run
```

**Dica**: Use `flutter run -v` para mais detalhes de execução, útil para debug.

---

## Build & Geração de Executáveis

### Android

#### Gerar APK de Release (otimizado)

```bash
flutter build apk --release
```

O arquivo gerado estará em:

```
build/app/outputs/flutter-apk/app-release.apk
```

#### Instalar em um dispositivo conectado

```bash
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

#### Gerar APK de Debug (mais rápido para testes)

```bash
flutter build apk --debug
```

#### Gerar App Bundle (para Google Play Store)

```bash
flutter build appbundle --release
```

O arquivo estará em:

```
build/app/outputs/bundle/release/app-release.aab
```

### iOS (macOS)

1. Após executar `flutter pub get`, instale as dependências CocoaPods:

```bash
cd ios
pod install
cd ..
```

2. Gere o build:

```bash
flutter build ios --release
```

3. (Opcional) Abra no Xcode para ajustar provisioning profiles:

```bash
open ios/Runner.xcworkspace
```

### Web

```bash
flutter build web --release
```

Os arquivos estáticos estarão em `build/web/`.

---

## Variáveis de Ambiente (Linux)

Se o Flutter não estiver no `PATH`, adicione ao `~/.bashrc` ou `~/.profile`:

```bash
export FLUTTER_HOME="$HOME/flutter"
export ANDROID_SDK_ROOT="$HOME/Android/Sdk"
export PATH="$PATH:$FLUTTER_HOME/bin:$ANDROID_SDK_ROOT/platform-tools"
```

Recarregue o shell:

```bash
source ~/.bashrc
```

---

## Problemas Comuns e Soluções

| Problema                                  | Solução                                                                              |
| ----------------------------------------- | ------------------------------------------------------------------------------------ |
| Erros de dependência nativa               | `flutter clean` e depois `flutter pub get`                                           |
| CocoaPods com erro (iOS)                  | `cd ios && pod install --repo-update && cd ..`                                       |
| Emulador não aparece em `flutter devices` | Inicie o emulador via Android Studio ou `emulator -list-avds` e `emulator -avd nome` |
| Versão Dart/Flutter incompatível          | Confirme com `flutter --version` ou faça `flutter upgrade`                           |
| Porta ocupada em debug                    | Use `flutter run -d <device_id> --debug-port 12345`                                  |

---

## Desenvolvimento

### Executar com hot reload (desenvolvimento)

```bash
flutter run
```

Pressione `r` no terminal para hot reload e `R` para restart completo.

### Analisar código

```bash
flutter analyze
```

### Rodar testes (se houver)

```bash
flutter test
```

---

## Notas para Produção

- Sempre teste em modo release antes de publicar
- Verifique `flutter doctor -v` antes de builds finais
- Para Google Play, siga a [documentação oficial](https://flutter.dev/docs/deployment/android)
- Para App Store (iOS), configure certificados no Xcode
- Considere usar `flutter build` com flags de otimização se necessário

---

## Autor

Projeto desenvolvido como parte de estudos em Flutter e Dart — Pedro Lucas Almeida dos Santos — Ciência da Computação, UFF.
