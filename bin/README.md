# bin

Вспомогательные скрипты воркспейса SPC.

Все скрипты ищут корень воркспейса от своего расположения; переменная
`SPC_ROOT` переопределяет корень (используется в проверках на временных
каталогах).

## `new-experiment`

Создаёт самодостаточный каталог эксперимента из `../experiment-template/`:

```bash
bin/new-experiment <repo> <topic>
```

- `<repo>` — каталог репозитория: `spc-prep`, `parametric-charts`,
  `spc-attribute`, `spc-core`, `nonparametric-charts`, `clustering`.
- `<topic>` — kebab-case: `year-clustering`, `construction-roe-k`.

Скрипт копирует шаблон в `<repo>/experiments/<topic>/`, подставляет
`__TOPIC__`, `__SLUG__` и `__DATE__`, делает `run.sh` исполняемым и
печатает следующие шаги. Существующий каталог не перезаписывается.

## Книжные примеры

Отдельная ветка шаблонов для проверки примеров из книг. Итог складывается в
`<repo>/experiments/<book-key>/<номер>_<slug>/`, где `<book-key>` — citation
key вида `chakraborti-2019` или `klyachkin-2021`.

### `new-book`

```bash
bin/new-book <repo> <book-key>
```

Создаёт каталог книги из `../book-experiment-template/`: `BOOK.md`,
`FINDINGS.md`, `INDEX.csv`. Существующий каталог не перезаписывается.

### `new-book-experiment`

```bash
bin/new-book-experiment <repo> <book-key> <example> <slug>
```

Создаёт лист примера из `_leaf-template/`: `README.md`, `findings.md`,
`data/`, `src/verify.py`, `run.sh`, `results/`, `notes/`. `<example>` —
номер из книги (`4.8` или `2.2.1`), `<slug>` — snake_case. Добавляет строку
в `INDEX.csv` книги со статусом `не реализовано`.

Заголовок листа берётся из переменной `TITLE` (по умолчанию — slug):

```bash
TITLE="CUSUM-SN: марковский расчёт длины серии" \
  bin/new-book-experiment nonparametric-charts chakraborti-2019 4.8 cusum_sn_markov
```

### `check-book-experiments`

```bash
bin/check-book-experiments <repo>
```

Проверяет каждый лист:

- на месте обязательные файлы (`README.md`, `findings.md`,
  `data/source.csv`, `data/README.md`, `src/verify.py`, `run.sh`);
- в `findings.md` есть `Статус:` и он из допустимого набора;
- статус в `INDEX.csv` совпадает со статусом в `findings.md`;
- каждый лист на диске есть в `INDEX.csv`, и наоборот — каждая строка
  `INDEX.csv` имеет каталог.

Затем пересобирает `FINDINGS.md` книги. Код возврата `0` — всё
согласовано, `1` — есть расхождения (печатаются в stderr).

## `graphify`

Обёртка над Graphify из локального `.venv-graphify/` (пакет `graphifyy`,
только AST, без LLM). Граф лежит в `graphify-out/` в корне воркспейса:

```bash
bin/graphify def BaseControlChart
bin/graphify outline spc-core/src/spc_core/base.py
bin/graphify query "где реализованы CUSUM-карты"
bin/graphify update .          # после правок кода — инкрементально
```

Правило «сначала граф, потом код» — в `AGENTS.md`. Пересборка с нуля:
`GRAPHIFY_BACKEND=none .venv-graphify/bin/graphify extract . --code-only`,
затем `bin/graphify cluster-only . --no-viz --no-label` и
`bin/graphify export html --node-limit 5000`.