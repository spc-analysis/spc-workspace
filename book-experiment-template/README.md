# book-experiment-template

Шаблон книжного эксперимента: один пример книги = один лист с данными,
прогоном и выводами. Генераторы — в `../bin/`.

```text
book-experiment-template/
├── BOOK.md              # библиография, ссылка на PDF, правило страниц
├── FINDINGS.md          # сводка выводов (пересобирается check-book-experiments)
├── INDEX.csv            # реестр: пример, лист, статус, вердикт
└── _leaf-template/      # заготовка листа; копируется new-book-experiment
    ├── README.md        # что проверяется + якорь в книге
    ├── findings.md      # ГЛАВНЫЙ артефакт: что совпало, что нет, почему
    ├── run.sh           # запуск, лог в results/console.log
    ├── data/
    │   ├── README.md    # откуда числа: страница и таблица книги
    │   └── source.csv   # числа из книги, только чтение
    ├── src/verify.py    # обёртка над проверкой примера
    ├── results/         # console.log, values.csv, figures/ — в git
    └── notes/           # цитаты, расшифровка обозначений
```

Итог живёт в репозитории:

```text
<repo>/experiments/<book-key>/<номер>_<slug>/
```

`<book-key>` — citation key (`chakraborti-2019`, `klyachkin-2021`,
`efimov-2006`), `<номер>` — как в книге (`4.8`, `2.2.1`), `<slug>` —
snake_case латиницей.

## Создание

```bash
../bin/new-book <repo> <book-key>
TITLE="CUSUM-SN: марковский расчёт длины серии" \
  ../bin/new-book-experiment <repo> <book-key> 4.8 cusum_sn_markov
../bin/check-book-experiments <repo>
```

## Что подключается в репозитории

1. **Обёртка проверки.** По умолчанию `src/verify.py` запускает
   `examples/example_<номер>_<slug>.py` подпроцессом. Если проверки живут в
   `tests/`, замените тело `main()` на прямой вызов — контракт тот же:
   `results/console.log`, `results/values.csv`, `results/figures/`.
2. **Перенаправление графиков.** В `nonparametric-charts` это переменная
   `NPC_EXAMPLES_RESULTS` в `examples/_common.py`. В других репозиториях —
   аналогичный параметр функции сохранения фигуры.
3. **Исключения в `.gitignore`.** В репозиториях, где `results/**`, `*.png`
   и `*.log` игнорируются, добавьте:

   ```gitignore
   !experiments/*/*/results/
   !experiments/*/*/results/**
   !experiments/*/*/results/figures/
   ```

   Иначе `findings.md` нечем подтвердить: лог, таблица и график не попадут
   в git.
4. **Зона записи.** В `.opencode/rules/repo-scope.md` должен быть
   `experiments/**`.
5. **Правило воспроизводимости.** Раздел «Книжные примеры» в
   `.opencode/rules/reproducibility.md` — эталон в
   `nonparametric-charts/.opencode/rules/reproducibility.md`.

## Статусы

`findings.md` начинается со строки `Статус: ...`, допустимые значения:

- `совпадает полностью`
- `совпадает частично`
- `расхождение`
- `не реализовано`

`check-book-experiments` сверяет статус листа со статусом в `INDEX.csv` и
пересобирает `FINDINGS.md`.

## Проверка, что книжное число реально сверяется

`bin/check-book-experiments` сверяет `data/source.csv` с `results/values.csv`:
каждый `name` строки `category=expected` должен найтись среди проверок
прогона. Это ловит главный соблазн — записать в CSV «книжное» число,
которое на самом деле никто не сверяет (или сверить выдуманное значение
под видом книжного).

Если величина сверяется по формуле, а не по печатному числу (книга дала
только формулу), в CSV её не кладут в `expected`: она проверяется в
`verify.py` и оговаривается в `findings.md`.


## Что считается результатом

- `findings.md` листа — единственное место вывода по примеру.
- `INDEX.csv` — машинный реестр книги.
- `FINDINGS.md` — сводка по книге (генерируется).
- Скрипт в `examples/`/`tests/` остаётся регрессией и не переписывается.