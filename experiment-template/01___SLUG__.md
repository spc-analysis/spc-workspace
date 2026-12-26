# Инструкция: как воспроизвести `__TOPIC__`

## 1. Подготовка

```bash
cd <корень репозитория>
# установка окружения — см. 00_ENVIRONMENT.md
```

Проверьте, что входные данные на месте и совпадают по SHA-256 с
`data/README.md`.

## 2. Полный прогон

```bash
cd experiments/__TOPIC__
bash run.sh
```

Ожидаемое время: ... минут на одном ядре.

## 3. Быстрая проверка

```bash
bash run.sh configs/quick.toml
```

Числа быстрого режима не предназначены для отчёта.

## 4. Что должно получиться

| Артефакт | Ожидание |
|---|---|
| `results/latest/manifest.json` | `seed`, `command`, `inputs`, `outputs` заполнены |
| `results/latest/tables/summary.csv` | ... |
| `results/latest/figures/...` | ... |

Ключевые числа при `seed = ...`:

- ...

## 5. Как проверить успех

Откройте `results/latest/manifest.json` и `results/latest/tables/summary.csv`.
Повторный запуск с тем же seed даёт те же числа.

## 6. Как перезапустить иначе

| Параметр (`configs/default.toml`) | Что меняет | Разумный диапазон |
|---|---|---|
| `seed` | ... | любое целое |
| `run.repeats` | ... | ... |

## 7. Частые сбои

| Симптом | Причина | Что делать |
|---|---|---|
| `data/raw/... not found` | данные не скопированы | положить файл по пути из `data/README.md` |
| `ModuleNotFoundError` | окружение не активировано | активировать `.venv` |
| числа отличаются | другой seed или версия пакета | сверить `manifest.json` |

## 8. Журнал

После значимого прогона допишите строку в `01___SLUG__.log.txt`:

```text
__DATE__ | bash run.sh | seed=... | OK | results/runs/<id>/
```
