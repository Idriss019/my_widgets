# Настройка SSH для GitHub

## Ваш SSH ключ

Скопируйте этот ключ и добавьте его в GitHub:

```
ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCosedP7IMgzTsjNyoN0EcpfnyqKq5eC/88LIxhioEeoLuBsuAMr1JyLFCgai0pfKQrIG/ht8pBr/6tQdgovlkMOgzUChxamG9U5coR5H8131UZh5b9qLWnbvZwmiFFn1Wr2rZoLJf07qidOJjhKVl5Bqy0yuYiVc9Csdxrc4Aw24DQtrf+JFEbN/hnk2Z8+bCTXdjw+cxcePAxZpMTzLVBkgQ2waKA7AOcb5Et+krRuDEy47h7XrxqN9138du8gGNFrXNTEQZM5F0UZ2vA7ZVXESJpLaaTMvJwPBPctrWPufL5+QMdDQN7udLR0y+iw9ns/Rt3GciTsifTouUSCBbtj16khoXCqxBGJKri+ZZUO/aGDnrmxSsoO2Cg8KmaBjMBxkzIBq/4D7gNT7toHw2PJO3DBqjf8JEE7y86cU0TkJor1Y1Y73brdOCCeRVc7aJezwsjwxZbSCfIOuNLJQg2hzeJClO9E/3VC7Cw6/7tiqVlkWgZfWujJh0iFQaCg6SEqxWLTX1uyRMpSkrTCnMaXbBu1sFzNhVGE9rTgeL0/DKlu2Djkx33iUPvo6Q+uV2M/VTt2HE0luOtfeOd9kBEz8LaVXd5u0vp8mdmad3hQv2Yvkxvk7cMRDBpW/UAb+dSvrtzup8/4bb3MgHKGNpKkMJd+lDUqtq88QzAQHyEXw== ваш_email@example.com
```

## Пошаговая инструкция

### 1. Создайте репозиторий на GitHub

1. Перейдите на https://github.com/idriss019
2. Нажмите "New" или "+" → "New repository"
3. Заполните:
   - **Name**: `my_widgets`
   - **Description**: `A collection of useful Flutter widgets`
   - **Public** или **Private** (на ваш выбор)
   - **НЕ** добавляйте README, .gitignore, лицензию
4. Нажмите "Create repository"

### 2. Добавьте SSH ключ в GitHub

1. Перейдите в **Settings** (настройки вашего профиля)
2. В левом меню выберите **SSH and GPG keys**
3. Нажмите **New SSH key**
4. Заполните:
   - **Title**: `My Linux Machine` (или любое название)
   - **Key**: Вставьте ключ выше (весь текст от `ssh-rsa` до `example.com`)
5. Нажмите **Add SSH key**

### 3. Проверьте подключение

```bash
ssh -T git@github.com
```

Должно появиться сообщение: `Hi idriss019! You've successfully authenticated...`

### 4. Отправьте код

```bash
git push -u origin main
```

## Альтернативный способ (HTTPS с токеном)

Если SSH не работает, используйте Personal Access Token:

1. GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Generate new token (classic)
3. Выберите scopes: `repo`
4. Скопируйте токен
5. Измените remote URL:
   ```bash
   git remote set-url origin https://github.com/idriss019/my_widgets.git
   ```
6. При push используйте токен вместо пароля

## После успешной загрузки

Ваш репозиторий будет доступен по адресу:
**https://github.com/idriss019/my_widgets**

## Текущий статус

✅ Локальный репозиторий готов  
✅ SSH ключ найден  
✅ Remote URL настроен  
⏳ Ожидается создание репозитория на GitHub  
⏳ Ожидается добавление SSH ключа  
