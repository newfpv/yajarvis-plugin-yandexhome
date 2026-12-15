<p align="center">
  <a href="https://github.com/newfpv/yajarvis-plugin-yandexhome/releases/latest"><img src="assets/hero.png" alt="Яндекс Умный дом — официальный плагин YaJarvis. Управление устройствами Яндекса и все показания датчиков — с единицами и временем обновления." width="100%"></a>
</p>

<p align="center">
  <a href="#установка"><img src="assets/btn-install.png" height="44" alt="Установить из панели"></a>&nbsp;&nbsp;
  <a href="https://github.com/newfpv/yajarvis-plugin-yandexhome/releases/latest"><img src="assets/btn-release.png" height="44" alt="Последний релиз"></a>&nbsp;&nbsp;
  <a href="https://docs.neewfpv.com/yajarvis/"><img src="assets/btn-wiki.png" height="44" alt="Открыть Вики"></a>
</p>

<p align="center">
  <a href="https://github.com/newfpv/yajarvis-plugin-yandexhome/releases/latest"><img src="https://img.shields.io/github/v/release/newfpv/yajarvis-plugin-yandexhome?style=flat-square&amp;label=release&amp;color=23232e&amp;labelColor=14141b" alt="Последний релиз"></a>
  <a href="https://github.com/newfpv/yajarvis-plugin-yandexhome/actions/workflows/release.yml"><img src="https://img.shields.io/github/actions/workflow/status/newfpv/yajarvis-plugin-yandexhome/release.yml?style=flat-square&amp;label=build&amp;color=23232e&amp;labelColor=14141b" alt="Сборка"></a>
  <a href="https://github.com/newfpv/yajarvis-plugin-yandexhome/stargazers"><img src="https://img.shields.io/github/stars/newfpv/yajarvis-plugin-yandexhome?style=flat-square&amp;color=23232e&amp;labelColor=14141b" alt="Звёзды"></a>
  <img src="https://img.shields.io/badge/Lua_5.4-23232e?style=flat-square&amp;labelColor=14141b" alt="Lua">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-23232e?style=flat-square&amp;labelColor=14141b" alt="Лицензия MIT"></a>
</p>

<br>

<p align="center">
  <img src="assets/features.png" alt="Возможности плагина «Яндекс Умный дом»" width="100%">
</p>

## Возможности

- Управление устройствами Яндекс Умного дома голосом и из ассистента.
- Показания всех датчиков с единицами и временем обновления.
- Команды без комнаты относятся к комнате колонки, «весь дом» — ко всему дому.
- Работает через официальный API Яндекс IoT.

## Установка

1. Откройте панель колонки с [YaJarvis](https://github.com/newfpv/YaJarvis) 0.10.0 или новее.
2. «Плагины» → «Каталог» → «Яндекс Умный дом» → «Установить».

Колонка сама скачает архив из [последнего релиза](https://github.com/newfpv/yajarvis-plugin-yandexhome/releases/latest), сверит контрольную сумму
и будет обновлять плагин, когда выйдет новая версия.

## Настройки

Настройки плагина — на его странице в панели колонки: «Плагины» → «Яндекс Умный дом». Там же вход в аккаунт, если он нужен.

## Для разработчиков

```sh
luac -p main.lua                  # проверка синтаксиса (Lua 5.4)
```

Выпуск версии: поднимите `version` в `plugin.json`, поставьте тег `v<версия>` и отправьте его —
GitHub Actions соберёт архив, `SHA256SUMS` и опубликует релиз. Каталог плагинов берёт версию из
[`plugins/index.json`](https://github.com/newfpv/YaJarvis/blob/main/plugins/index.json) ядра — обновите её там же.

<p align="center"><sub>Официальный плагин <a href="https://github.com/newfpv/YaJarvis">YaJarvis</a> · MIT</sub></p>
