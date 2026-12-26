# Правила воркспейса SPC

## Границы подпроектов

- Изменения делаются только в каталоге целевого подпроекта.
- Общие изменения (корневой `AGENTS.md`, `.opencode/`) согласуются отдельно.
- Зависимости между подпроектами направлены от прикладных карт к ядру:
  `parametric-charts`, `nonparametric-charts`, `spc-attribute`,
  `spc-rl-design`, `clustering` → `spc-core`. Обратные зависимости
  запрещены.

## Навигация

- Перед чтением исходников — граф (`bin/graphify`) и карты
  `.opencode/state/REPO_MAP.md`, `<repo>/.opencode/state/REPO_MAP.md`.
- После правок кода — `bin/graphify update .` (с `PYTHONHASHSEED=0`, чтобы
  кластеризация была воспроизводимой).
- Git-хук `post-commit` обновляет карты (`scripts/update_repomap.sh`) и граф
  после каждого коммита; правки графа и карт коммитятся вместе с кодом.

## Данные

- Не открывать `data/*.xlsx` и CSV целиком: реестр — `data/sources.json`,
  очистка и выбросы — `data/csv/*.meta.json`, структура CSV — `head -n 5`.
- Исходные файлы в `data/` только для чтения; производные кладутся в
  `data/derived/` эксперимента или в `results/`.

## Эксперименты и `bin/`

- Новые эксперименты — `bin/new-experiment <repo> <topic>`; книжные —
  `bin/new-book <repo> <book-key>` и
  `bin/new-book-experiment <repo> <book-key> <example> <slug>`.
- После правок книжных листьев — `bin/check-book-experiments <repo>`.
- Параметры только в `configs/*.toml`, `seed` обязателен и попадает в
  `manifest.json`; в коде параметры не дублируются.
- `data/source.csv` книжного листа не правится под результат; вывод по
  примеру — только `findings.md`, сводка `FINDINGS.md` генерируется.
- Тяжёлый прогон — сначала smoke-тест на малом `N` и подтверждение.
- `bin/` не содержит секретов и не ходит в сеть; переменная `SPC_ROOT`
  переопределяет корень воркспейса в проверках.

## Стиль графиков

- Единая точка внешнего вида — `spc-style/spc_style`: цвета и размеры брать
  только из ролей (`INK`, `ACCENT`, `ALERT`, `CENTER`, `LIMIT`, `WARNING`,
  `ZONE_LINE`, `ZONE_FILL`, `GRID`, `PALETTE`), не из строк вида
  `'red'`/`'crimson'`.
- `spc-style/spc_style/style.py` — копия `spc-core/src/spc_core/style.py`.
  Менять сначала канонический файл, затем синхронизировать копию; правка
  копии в обход канона — расхождение.
- Подключение без установки пакета — `PYTHONPATH=<воркспейс>/style`.
- Документация стиля — `spc-style/docs/08 Стиль графиков (LaTeX).md`.

## Скрипты

- `./scripts/build_tex.sh <путь_к_tex>` — сборка LaTeX через `latexmk`,
  лог в `/tmp/opencode/tex_build.log`.
- `./scripts/update_repomap.sh` — пересборка `.opencode/state/REPO_MAP.md`.

## Команды

- Тесты Python: `pytest -q --tb=short`.
- Сборка LaTeX: `./scripts/build_tex.sh <путь_к_tex>` (обёртка над
  `latexmk`, по умолчанию `paper/main.tex`) или `make -C reports report`.
- Карта кода: `./scripts/update_repomap.sh` — обновляет
  `.opencode/state/REPO_MAP.md` по `src/` и `paper/`.
- Тяжёлые симуляции: сначала smoke-тест на малом `N`, seed обязателен.
