# Результаты эксперимента `__TOPIC__`

Каждый запуск пишет отдельный каталог:

```text
results/
├── runs/
│   └── <YYYYMMDD-HHMMSS>/
│       ├── manifest.json   # команда, seed, версии, SHA-256 входов и выходов
│       ├── logs/
│       │   ├── stdout.log  # в git не идёт
│       │   └── stderr.log  # в git не идёт
│       ├── tables/
│       │   └── *.csv
│       └── figures/
│           └── *.svg|pdf|png
└── latest -> runs/<YYYYMMDD-HHMMSS>
```

## Правила

- `manifest.json`, `tables/*.csv`, `figures/*` и `report.pdf` хранятся в git:
  иначе отчёт нечем подтвердить.
- `logs/` пересоздаются командой `bash run.sh` и в git не идут.
- `latest` — относительная ссылка на последний прогон; отчёты ссылаются на неё.
- Не редактируйте файлы в `runs/` руками: меняйте `src/` и запускайте заново.
- Старые прогоны не удаляются без явного разрешения.
