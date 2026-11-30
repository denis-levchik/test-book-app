# README

Приложение на Rails 8.1 с базой данных PostgreSQL.

## Требования

* Ruby (см. `.ruby-version`)
* PostgreSQL 12+

## Установка PostgreSQL (macOS / Homebrew)

```bash
brew install postgresql@18
brew services start postgresql@18
```

Если `psql` не найден в `PATH`, добавьте PostgreSQL в окружение:

```bash
echo 'export PATH="/opt/homebrew/opt/postgresql@18/bin:$PATH"' >> ~/.zshrc
```

## Настройка

```bash
bin/setup
```

Скрипт установит gem-зависимости и подготовит базы данных.

## Подключение к базе

Параметры подключения задаются в `config/database.yml` и могут быть
переопределены переменными окружения:

| Переменная    | По умолчанию              |
| ------------- | ------------------------- |
| `DB_HOST`     | `localhost`               |
| `DB_PORT`     | `5432`                    |
| `DB_USER`     | текущий пользователь ОС   |
| `DB_PASSWORD` | —                         |
| `DB_NAME`     | `test_book_app_production` (только production) |

В production также можно передать полный `DATABASE_URL` — он имеет приоритет
над настройками из `config/database.yml`.

## Базы данных

```bash
bin/rails db:create    # создать базы
bin/rails db:migrate   # применить миграции
bin/rails db:seed      # заполнить данными
bin/rails db:prepare   # создать/мигрировать/засеять при необходимости
```

## Тесты

Тесты на RSpec (`rspec-rails`), фабрики — `factory_bot_rails`.

```bash
bundle exec rspec              # все тесты
bundle exec rspec spec/models  # конкретная директория
bundle exec rspec spec/models/book_spec.rb:12  # конкретный пример
bundle exec rspec spec/system  # системные тесты (Capybara)
```

Генераторы Rails сразу создают спеки и фабрики:

```bash
bin/rails g model Book title:string   # spec/models/book_spec.rb + spec/factories/books.rb
```

## Деплой

Деплой настроен через Kamal. PostgreSQL запускается как accessory-сервис
(см. `accessories.db` в `config/deploy.yml`). Перед деплоем задайте пароль
базы данных:

```bash
export DB_PASSWORD="..."
bin/kamal setup
```
