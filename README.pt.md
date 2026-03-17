# 🧘 FitTrack

🌐 [Read in English](README.md)

Aplicação Flutter multiplataforma (Mobile, Desktop e Web) para acompanhamento diário de saúde, humor e exercícios. Oferece uma experiência premium com design responsivo, animações suaves e armazenamento local persistente.

## 📸 Capturas de Tela

|                    Dashboard                    |                   Registro                    |                   Histórico                   |
| :---------------------------------------------: | :-------------------------------------------: | :-------------------------------------------: |
| ![Dashboard](docs/screenshots/dashboard_pt.png) | ![Registro](docs/screenshots/register_pt.png) | ![Histórico](docs/screenshots/history_pt.png) |

## �📱 Funcionalidades

- **Dashboard** — Resumo do dia atual com barras de progresso das metas e acesso rápido a configurações de debug (apenas em modo debug).
- **Registro Diário** — Interface otimizada para registro de humor, consumo de água, tempo de sono e lista personalizada de exercícios. Exibe um banner informativo quando já existe um registro para o dia atual.
- **Histórico** — Lista de registros com cards detalhados por dia.

## 🏗️ Arquitetura

O projeto segue o padrão **MVVM (Model-View-ViewModel)** com organização Clean Architecture simplificada:

```text
lib/
├── main.dart                  # Ponto de entrada (inicialização mínima)
├── src/
│   ├── app.dart               # Configuração do MaterialApp e Localizations
│   ├── core/                  # Regras globais, temas e roteamento
│   ├── l10n/                  # Localização e Internacionalização
│   ├── models/                # Entidades e Adaptadores de Dados
│   ├── services/              # Persistência e Integrações Externas
│   ├── viewmodels/            # Lógica de negócio e gestão de estado
│   ├── views/                 # Telas e Layouts Adaptativos
│   └── widgets/               # Componentes de UI reutilizáveis
```

## 🔄 Gerenciamento de Estado

Utiliza **`ChangeNotifier`** com **`ListenableBuilder`** — solução nativa do Flutter que não depende de pacotes externos.

### Por que ChangeNotifier?

- **Nativo do Flutter** — sem dependências adicionais
- **Escalável** — adequado para a complexidade desta aplicação
- **Testável** — ViewModels são classes puras Dart injetadas via construtor
- **Separação clara** — estado vive nos ViewModels, UI apenas observa e reage

Os ViewModels são instanciados no `app_router.dart` (em `src/core`) e injetados nas telas via parâmetros do construtor (injeção de dependência manual).

## 💾 Armazenamento Local

Utiliza **Hive CE (Community Edition)** — banco de dados NoSQL chave-valor otimizado para Flutter. Armazena objetos complexos como `DailyRecord` de forma eficiente via `TypeAdapter`, sem dependências nativas e com excelente performance.

## 🧭 Roteamento

Utiliza **`go_router`** com `ShellRoute` para navegação declarativa com barra inferior persistente:

- `/` — Dashboard
- `/register` — Registro diário
- `/history` — Histórico

## 🎨 Design

- **Material 3** com `ColorScheme.fromSeed` (seed: deep violet `#6C63FF`)
- **Tema claro e escuro** — segue a preferência do sistema
- **Tipografia** — Google Fonts Inter
- **Animações** — micro-interações em botões, seletor de humor e indicador de progresso
- **Componentes** — cards com sombras múltiplas, gradientes, bordas dinâmicas
- **Layout responsivo** — design adaptativo em todas as telas, alternando entre `NavigationBar` e `NavigationRail` conforme o tamanho da tela

## 🌐 Internacionalização (i18n)

Utiliza **`gen_l10n`** — o sistema nativo de localização do Flutter.

### Como funciona?

1. As strings são definidas em arquivos ARB (`app_pt.arb`, `app_en.arb`)
2. O `flutter gen-l10n` gera a classe `AppLocalizations` automaticamente
3. As telas acessam as strings via `AppLocalizations.of(context)!.chave`

### Idiomas disponíveis

| Idioma             | Arquivo      |
| ------------------ | ------------ |
| Português (padrão) | `app_pt.arb` |
| English            | `app_en.arb` |

### Como adicionar um novo idioma

1. Copie `lib/src/l10n/app_pt.arb` para `lib/src/l10n/app_XX.arb` (onde XX é o código do idioma)
2. Traduza todos os valores
3. Execute `flutter gen-l10n`
4. O novo idioma estará disponível automaticamente

## 🚀 Como Executar

### Pré-requisitos

- Flutter SDK 3.41.4 ou superior
- Dart SDK 3.10.0 ou superior
- Android Studio / Xcode (para emuladores)

### Passos

1. Clone o repositório e navegue até o diretório do projeto:

```bash
cd fit_track
```

1. Instale as dependências:

```bash
flutter pub get
```

1. Execute a análise estática (opcional):

```bash
flutter analyze
```

1. Execute o aplicativo:

```bash
flutter run
```

## 🧪 Testes

O projeto possui testes unitários cobrindo as camadas de **Models**, **Services** e **ViewModels**.

### Estrutura

```text
test/
├── helpers/
│   └── fake_box.dart
├── models/
│   ├── daily_record_test.dart
│   └── exercise_entry_test.dart
├── services/
│   └── daily_record_service_test.dart
└── viewmodels/
    ├── dashboard_viewmodel_test.dart
    ├── history_viewmodel_test.dart
    └── registration_viewmodel_test.dart
```

### Executar os testes

```bash
flutter test
```

## 📦 Dependências

| Pacote                  | Versão  | Uso                            |
| ----------------------- | ------- | ------------------------------ |
| `go_router`             | ^17.1.0 | Roteamento declarativo         |
| `hive_ce`               | ^2.19.3 | Armazenamento local NoSQL      |
| `hive_ce_flutter`       | ^2.3.4  | Integração Hive com Flutter    |
| `google_fonts`          | ^8.0.2  | Tipografia personalizada       |
| `intl`                  | ^0.20.2 | Formatação de datas e i18n     |
| `uuid`                  | ^4.5.3  | Geração de IDs únicos          |
| `flutter_localizations` | SDK     | Localização Material/Cupertino |

## 📄 Sobre

Este projeto foi desenvolvido como parte do curso POSTECH — FIAP.
