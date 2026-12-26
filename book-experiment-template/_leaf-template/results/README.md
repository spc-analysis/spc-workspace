# Прогоны примера `__EXAMPLE__`

```
results/
├── console.log    # полный вывод проверки
├── values.csv     # получено vs книга, по строкам [OK]/[FAIL]
└── figures/       # графики примера
```

- `console.log` и `values.csv` пересоздаются `bash run.sh`.
- Графики пишутся в `figures/`. Если в репозитории есть общий приём
  перенаправления (в `nonparametric-charts` — переменная
  `NPC_EXAMPLES_RESULTS`, см. `examples/_common.py`), `src/verify.py`
  выставляет её сам; иначе `verify.py` сохраняет фигуры напрямую.
- Артефакты прогона хранятся в git: иначе `findings.md` нечем подтвердить.
- Не редактируйте файлы здесь вручную: меняйте `src/verify.py` и
  запускайте заново.
