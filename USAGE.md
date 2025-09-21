# Как использовать пакет My Widgets

## Установка

### Локальное использование

1. Скопируйте папку `my_widgets` в ваш проект
2. В `pubspec.yaml` вашего проекта добавьте зависимость:

```yaml
dependencies:
  my_widgets:
    path: ../path/to/my_widgets
```

3. Запустите `flutter pub get`

### Импорт в код

```dart
import 'package:my_widgets/my_widgets.dart';
```

## Доступные виджеты

### 1. AnimatedButton
Анимированная кнопка с эффектами масштабирования и изменения цвета.

```dart
AnimatedButton(
  text: 'Нажми меня!',
  onPressed: () {
    print('Кнопка нажата!');
  },
  backgroundColor: Colors.blue,
  textColor: Colors.white,
)
```

### 2. CustomCard
Настраиваемая карточка с различными стилями.

```dart
CustomCard(
  backgroundColor: Colors.white,
  elevation: 4,
  child: Text('Содержимое карточки'),
)
```

### 3. LoadingOverlay
Оверлей загрузки поверх любого контента.

```dart
LoadingOverlay(
  isLoading: true,
  loadingText: 'Загрузка...',
  child: YourContent(),
)
```

### 4. LoadingButton
Кнопка с состоянием загрузки.

```dart
LoadingButton(
  text: 'Загрузить данные',
  onPressed: () async {
    await Future.delayed(Duration(seconds: 2));
  },
)
```

### 5. ExpandableText
Текст, который можно разворачивать и сворачивать.

```dart
ExpandableText(
  'Длинный текст, который можно развернуть...',
  maxLines: 3,
  expandText: 'Показать больше',
  collapseText: 'Показать меньше',
)
```

### 6. SlideInAnimation
Анимация появления виджета с разных сторон.

```dart
SlideInAnimation(
  direction: SlideDirection.fromLeft,
  child: YourWidget(),
)
```

## Запуск примера

```bash
cd example
flutter run
```

## Структура пакета

```
my_widgets/
├── lib/
│   ├── my_widgets.dart          # Главный файл экспорта
│   └── src/
│       └── widgets/             # Все виджеты
├── example/                     # Пример использования
├── pubspec.yaml                 # Конфигурация пакета
├── README.md                    # Документация
└── CHANGELOG.md                 # История изменений
```

Пакет готов к использованию! Все виджеты полностью настраиваемые и готовы к интеграции в ваши Flutter приложения.
