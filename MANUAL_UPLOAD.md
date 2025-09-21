# Ручная загрузка на GitHub

## Проблема с аутентификацией
Git не может автоматически аутентифицироваться. Вот несколько способов решения:

## Способ 1: Personal Access Token (рекомендуется)

### 1. Создайте токен на GitHub
1. Перейдите в **Settings** → **Developer settings** → **Personal access tokens** → **Tokens (classic)**
2. Нажмите **"Generate new token (classic)"**
3. Выберите scopes: **`repo`** (полный доступ к репозиториям)
4. Скопируйте токен (он показывается только один раз!)

### 2. Используйте токен для push
```bash
git push -u origin main
```
При запросе:
- **Username**: `idriss019`
- **Password**: вставьте токен (НЕ пароль от аккаунта)

## Способ 2: GitHub CLI

### 1. Установите GitHub CLI
```bash
# Ubuntu/Debian
sudo apt install gh

# Или через snap
sudo snap install gh
```

### 2. Авторизуйтесь
```bash
gh auth login
```

### 3. Создайте и загрузите репозиторий
```bash
gh repo create idriss019/my_widgets --public --source=. --remote=origin --push
```

## Способ 3: Ручная загрузка через веб-интерфейс

### 1. Создайте репозиторий на GitHub
- Название: `my_widgets`
- НЕ добавляйте README, .gitignore, лицензию

### 2. Загрузите файлы через веб-интерфейс
1. Нажмите **"uploading an existing file"**
2. Перетащите все файлы из папки `my_widgets` (кроме `.git`)
3. Добавьте коммит: "Initial commit: Flutter widgets package"
4. Нажмите **"Commit changes"**

## Способ 4: Настройка SSH (если хотите)

### 1. Добавьте SSH ключ в GitHub
1. GitHub → Settings → SSH and GPG keys
2. New SSH key
3. Скопируйте содержимое `~/.ssh/id_rsa.pub`

### 2. Измените remote URL
```bash
git remote set-url origin git@github.com:idriss019/my_widgets.git
git push -u origin main
```

## Рекомендация

**Самый простой способ** - использовать **Personal Access Token** (Способ 1).

После успешной загрузки ваш репозиторий будет доступен по адресу:
**https://github.com/idriss019/my_widgets**
