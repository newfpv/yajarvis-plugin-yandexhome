# Яндекс Умный дом

**Официальный плагин [YaJarvis](https://github.com/newfpv/YaJarvis)** · Lua · v1.2.0

Управление устройствами Яндекса и все показания датчиков — с единицами и временем обновления.

[![release](https://img.shields.io/github/v/release/newfpv/yajarvis-plugin-yandexhome?color=23232e&labelColor=14141b&style=flat-square)](https://github.com/newfpv/yajarvis-plugin-yandexhome/releases/latest)
[![build](https://img.shields.io/github/actions/workflow/status/newfpv/yajarvis-plugin-yandexhome/release.yml?label=build&color=23232e&labelColor=14141b&style=flat-square)](https://github.com/newfpv/yajarvis-plugin-yandexhome/actions)
[![license](https://img.shields.io/badge/license-MIT-23232e?color=23232e&labelColor=14141b&style=flat-square)](LICENSE)

## Что умеет

- Управление устройствами Яндекс Умного дома голосом и из ассистента.
- Показания всех датчиков с единицами и временем обновления.
- Команды без комнаты относятся к комнате колонки, «весь дом» — ко всему дому.
- Работает через официальный API Яндекс IoT.

## Примеры

| Скажите | Что будет |
|---|---|
| «Выключи свет» | Свет в этой комнате выключен |
| «Какая влажность в спальне?» | 45%, обновлено 2 мин назад |
| «Включи кондиционер» | Готово |

## Установка

1. Откройте панель колонки с YaJarvis 0.10.0 или новее.
2. **Плагины → Каталог → Яндекс Умный дом → Установить.**

Колонка скачает архив из [последнего релиза](https://github.com/newfpv/yajarvis-plugin-yandexhome/releases/latest), сверит `SHA256SUMS` и дальше будет обновлять плагин сама.

## Настройки

Настраивается на странице плагина в панели: «Плагины» → «Яндекс Умный дом». Там же вход в аккаунт, если он нужен.

## Доступ

- Права: `network` — доступ в интернет, `tools` — инструменты для ИИ.
- Сеть только к: `api.iot.yandex.net`.

## Как устроен

```
plugin.json      манифест: id, версия, права, настройки
main.lua         код плагина (Lua 5.4)
.github/         сборка и релиз по тегу
```

## Разработка

```sh
luac -p main.lua   # проверить синтаксис (Lua 5.4)
```

**Выпуск версии.** Поднимите `version` в `plugin.json` и отправьте тег:

```sh
git tag v1.2.3 && git push origin v1.2.3
```

GitHub Actions соберёт архив и `SHA256SUMS` и опубликует релиз. Версию в каталоге обновите в
[`plugins/index.json`](https://github.com/newfpv/YaJarvis/blob/main/plugins/index.json) ядра.

Свой плагин можно начать с этого репозитория — как писать плагины, рассказано в [PLUGIN-AGENT.md](https://github.com/newfpv/YaJarvis/blob/main/docs/PLUGIN-AGENT.md).

## Лицензия

MIT
