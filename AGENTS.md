# math_cs_handbook — рабочие правила

Сборка: `typst compile main.typ main.pdf` (Typst 0.15.1); после правок — коммит и `git push origin main` (Pages пересобирает `main.pdf`).

## Обозначения и стиль
- Биномиальные коэффициенты — только `binom(n, k)` (западное обозначение). `C_n^k` не использовать.
- Не путать с `C_n` — числа Каталана (например, в quicksort и производящих функциях), `C_1, C_2, C_i` — константы/время, `C^T` — транспонирование.
- Асимптотическая эквивалентность — `tilde.op`, `approx` только для конкретных чисел.
- Главы (`==`) — отдельные файлы, подключаются в `sections_full/<раздел>.typ` через `#include` + `#pagebreak()`.
- Заголовки разделов нумеруются автоматически (`A.1.`), формулы — по номеру главы.
- Текст — конспект: определения, теоремы (`#theorem[...]`), доказательства (`square` / `square.filled`), «Что спрашивают» в конце главы.

## Код
- Никакого псевдокода. Реализации — только настоящий Python в `algorithms/code/*.py`, в главе — `#codecard("algorithms/code/<file>.py")`.
- Автотесты: `cd algorithms/code && python tests.py` → обновляет `test_report.txt` (вставляется в PDF). После правок кода — прогнать тесты.

## Рисунки
- Схемы графов/массивов — Typst `@preview/fletcher:0.5.8` (`diagram, node, edge`), внутри `#figure(..., caption: [...])`.
- Узлы-вершины: `node(p, [метка], shape: circle, width: 0.62cm, height: 0.62cm, inset: 0pt)`; рёбра — `edge((x1,y1),(x2,y2), "->"/"-", stroke: ...)`. В fletcher ось y растёт вниз.
- Ссылки на рисунки в тексте не нумеровать вручную — ссылаться по смыслу; номера ставит Typst.

## Проверка
- После сборки полезно: `typst eval 'query(heading.where(level: 2)).map(it => (repr(it.body), it.location().page()))' --in main.typ --format json` — карта глав по страницам.
- Вёрстку глазами не проверять без просьбы владельца (правило экономии токенов); при просьбе — рендер `typst compile --pages N main.typ out.png --format png --ppi 85` и `vision_analyze`.
