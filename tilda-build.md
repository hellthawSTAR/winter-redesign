# Как собрать этот сайт в Tilda

Дизайн из `preview.html` собирается в Tilda в два слоя:

1. **Zero Block (T396)** — вся сетка, типографика, фото, формы. Даёт точную раскладку и острые углы.
2. **HTML-код (T123)** — только то, что Tilda не умеет визуально: маркиза, зерно, контурный текст, горизонтальные ленты, кладка фото.

Стандартные блоки (T537, T585) используем там, где важна удобная редактируемость: мастера и FAQ.

> Нужен тариф Tilda с доступом к блоку «HTML-код» и формам (Personal/Business). На бесплатном тарифе часть эффектов и свой домен недоступны.

---

## 0. Что подготовить заранее

- 3 шрифта: **Oswald** (500/600), **Inter** (400/500), **JetBrains Mono** (400).
- Логотип WINTER (SVG или PNG с прозрачностью), фавикон.
- 12–15 фото работ (лучше 3:4 и 4:5, до 300 КБ каждое).
- 5 фото мастеров (3:4, один свет, один фон).
- 6–8 **скриншотов отзывов** с Яндекс Карт / 2ГИС / VK.
- Один рабочий телефон.
- Тексты из `plan.md` (можно копировать).

---

## 1. Подготовка проекта

1. **Дублируйте страницу.** В списке страниц Tilda: «…» → «Дублировать». Старую оставьте как бэкап.
2. **Шрифты.** Настройки сайта → Шрифты → добавьте Google Fonts: `Oswald`, `Inter`, `JetBrains Mono`.
3. **SEO.** Настройки страницы: Title, Description, OG-картинка 1200×630. Favicon — в настройках сайта.
4. **Глобальный CSS.** Создайте блок **«Другое» → «HTML-код» (T123)** и вставьте код из раздела 4.1. Поставьте его первым блоком страницы — стили применятся ко всей странице. Сам блок визуально пустой.

---

## 2. Схема страницы

| Секция | Чем собирать | Почему |
|---|---|---|
| Шапка | Блок «Меню» + CSS, либо T396 + закрепление | Нужен sticky и прозрачность |
| Hero | **T396** | Точная раскладка, контурный заголовок, форма |
| Маркиза | **T123** | CSS-анимация |
| О студии | **T396** | 2 колонки, смещённые фото |
| Услуги | **T396** (строки-группы) | Линии, ховер, крупные названия |
| Работы | **T396** (кладка) | Разные пропорции без подписей |
| Мастера | **T537** + CSS или **T123** лента | Фото + имя поверх |
| Отзывы | **T123** лента или **T396** | Скриншоты в ряд |
| FAQ | **T585** + CSS | Аккордеон из коробки |
| Контакты | **T396** | Гигантский адрес + карта |
| Запись | **T396** Form | Форма на акцентном фоне |
| Футер | **T396** + **T123** | Контурное слово WINTER |

---

## 3. Сборка по секциям

### 3.1. Шапка

**Вариант А (проще):** блок из категории «Меню» (шапка сайта). В настройках включите **«Закрепить»** и прозрачный фон. Через CSS уберите скругления и задайте шрифты.

**Вариант Б (точнее):** T396 высотой 76 px, закрепите блок (иконка «pin» / «Закрепить блок» в меню блока). Внутри:
- логотип текстом `WINTER` (Oswald, letter-spacing 0.4em) + подпись `TATTOO STUDIO · OMSK`;
- 5 ссылок-якорей;
- телефон;
- кнопка `Записаться` (прямоугольник без радиуса).

При скролле шапка должна получать фон. В Zero Block это делается двумя состояниями сложно, поэтому проще: шапка всегда с полупрозрачным фоном `#E9F0F2` и нижней линией. Либо используйте готовый fixed-блок меню.

Якоря: у каждой секции поставьте блок **T215** («Якорь») с именем `works`, `masters`, `reviews`, `faq`, `contacts`, `zapis`. Ссылки в меню — `#works` и т.д.

### 3.2. Hero (T396)

Размеры для сетки 1200 px (в Zero Block база 1200, не 1320 — это нормально):

- Высота артборда: `calc(100vh - 76px)`, минимум 640.
- Фон: `#E9F0F2`.
- Левая колонка: x 0–760.
- Фото: x 760–1200, высота на всю артборд, `object-fit: cover`, ч/б.
- H1: 110–120 px (Oswald 500), ширина ~600, line-height 0.92.
- Слово «перекрывать» — в отдельном текстовом элементе с классом `outline` (см. 4.3). В Zero Block класс задаётся в настройках элемента → «Дополнительный класс» (если опции нет — сделайте заголовок в T123).
- Подзаголовок: 16 px Inter, ширина 440.
- Две кнопки: тёмная и текстовая ссылка с подчёркиванием.
- Внизу — **отдельный артборд-строка** высотой 64 px: подпись + 2 поля + кнопка. Форма — элемент **Form** внутри Zero Block.

**Экран 960:** фото 340 px справа, H1 84.
**Экран 640:** одна колонка, фото сверху 56vh, H1 56, форма в 1 колонку.
**Экран 480/320:** H1 42/38, отступы 18.

Форма:
- Поля: Имя, Телефон.
- Тип поля «Телефон» + маска.
- Чекбокс согласия — обязательно (тип поля Checkbox, required).
- Кнопка `Узнать стоимость`.
- В настройках формы: страница «Спасибо» → `https://wintertattoo.ru/spasibo`.

### 3.3. Маркиза (T123)

Вставьте код из раздела 4.2. Высота получится ~66 px. Поставьте блок сразу после Hero.

### 3.4. О студии (T396)

- Слева: лейбл `01 / О СТУДИИ` (JetBrains Mono 10 px), H2 72 px (2 строки), крупная цитата 56 px, два абзаца 16 px, список из 3 пунктов с линиями.
- Справа: две фотографии. Первая 3:4, вторая меньше и смещена вниз на 40 px. Между ними 10 px.
- Все линии — элементы Shape высотой 1 px цветом `rgba(14,27,32,.18)`.

Список удобно собрать группой: текст + линия снизу, продублировать 3 раза.

### 3.5. Услуги (T396)

Каждая услуга — **группа** из 5 элементов:
1. номер `01` (Mono 10 px);
2. название (Oswald 34 px);
3. описание (Inter 13 px, ширина 380);
4. цена (Mono 11 px);
5. стрелка `↗`.

Под группой — линия 1 px. Сгруппируйте и продублируйте 4 раза. Ховер: в настройках группы включите анимацию при наведении — смена цвета фона на `#0E1B20` и текста на светлый. Если ховер группы недоступен, сделайте проще: при наведении стрелка поворачивается и меняет цвет.

Альтернатива без возни: блок T123 с HTML-строками (см. 4.5). Тогда текст правится в коде, зато внешний вид точный.

### 3.6. Работы (T396)

Это **чистая фотогалерея**: без имён, подписей, номеров и отзывов.

Два способа:

**Способ 1 — руками в Zero Block (рекомендую).**
- 3 колонки шириной ~396 px, зазор 6 px.
- Фото ставите с разной высотой: 3:4, 4:5, 1:1 — чтобы получилась кладка.
- У всех элементов: радиус 0, без рамок и теней.
- Включите «Зум» (лайтбокс) в настройках изображения.
- 12–15 фото. Ничего поверх них не размещайте.

**Способ 2 — T123 с CSS-колонками** (быстро, но фото меняются в коде, см. 4.6).

Под галереей — только одна строка-ссылка `Ещё 200+ работ в VK`, без подписей к фото.

### 3.7. Мастера

**Вариант А — T537 + CSS (удобно редактировать).**
- 6 персон, фото 3:4.
- Через CSS: убрать скругления, сделать ч/б, имя поверх фото, скрыть лишние отступы.
- Стили — в разделе 4.7, замените `RECID` на номер блока.
- Горизонтальную прокрутку T537 не даёт; если нужна именно лента — вариант Б.

**Вариант Б — T123 лента (как в макете).**
Код в разделе 4.4. Плюс: точный вид и свайп. Минус: имена и фото меняются в коде.

Компромисс: на десктопе — лента в T123, на мобиле — та же лента, она уже свайпается.

### 3.8. Отзывы

Только **скриншоты**, никаких текстовых карточек.

1. Сделайте скриншоты 6–8 отзывов с телефона, обрежьте 4:5.
2. Загрузите в Tilda («Библиотека файлов») и скопируйте ссылки.
3. Соберите ленту через T123 (раздел 4.4) или T396 в один ряд с горизонтальной прокруткой.
4. Каждый скриншот — в белой «фотографии» с рамкой и лёгким наклоном, подпись `Скрин отзыва`.

Если скриншотов пока нет — временно оставьте эту секцию пустой или скройте её. Придуманные отзывы не использовать.

### 3.9. FAQ (T585)

1. Добавьте блок T585, 7 вопросов, первый раскрыт.
2. Вставьте CSS из раздела 4.7 (нумерация, шрифты, линии).
3. Уберите дубль вопроса.
4. Первый вопрос оставьте открытым в настройках блока.

### 3.10. Контакты (T396)

- Фон `#0E1B20`, текст светлый.
- Гигантский адрес `ЛЕНИНА 47` — Oswald 110 px, «47» — контурным (класс `outline`).
- Ниже 4 строки: адрес, телефон, часы, соцсети. Разделители — линии `rgba(255,255,255,.15)`.
- Справа — карта: элемент **HTML** внутри Zero Block, вставьте iframe Яндекс Карт:

```html
<iframe src="https://yandex.ru/map-widget/v1/?z=16&ol=biz&oid=199775944686"
        width="100%" height="100%" frameborder="0" style="filter:grayscale(1) contrast(1.05) brightness(.85)"></iframe>
```

- Добавьте строку «как найти».

### 3.11. Запись (T396)

- Фон `#D9683A`.
- Слева H2 110 px, справа форма.
- Поля — **линии**, не рамки. CSS в разделе 4.7.
- Поля: Имя, Телефон, способ связи (Select), идея (Textarea), чекбокс согласия.
- Кнопка тёмная, на всю ширину.
- Страница «Спасибо» + цель в Метрике.

### 3.12. Футер (T396)

- Фон `#0E1B20`, 4 колонки.
- Внизу гигантское контурное `WINTER` (T123, раздел 4.8), обрезанное по нижнему краю.
- Строка: `© 2026`, политика, `18+`.
- Никакого «Tilda Publishing».

---

## 4. Готовые сниппеты

### 4.1. Глобальный CSS + зерно

Блок T123, первым на странице:

```html
<style>
:root{
  --paper:#E9F0F2; --ink:#0E1B20; --deep:#16323A;
  --mid:#4C6971; --accent:#D9683A; --line:rgba(14,27,32,.18);
}
body{background:var(--paper);color:var(--ink);font-family:Inter,Arial,sans-serif}

/* острые углы у стандартных блоков */
.t-btn,.t-submit,.t-input,.t-area,.t-form__inputsbox input,
.t-form__inputsbox textarea,.t537__bgimg,.t585__header,.t-card{border-radius:0!important}

/* заголовки стандартных блоков */
.t-title,.t-name,.t-uptitle{font-family:Oswald,Arial,sans-serif!important;letter-spacing:.01em}

/* выделение */
::selection{background:var(--ink);color:var(--paper)}

/* зерно */
.t-grain{
  position:fixed;inset:0;z-index:9999;pointer-events:none;opacity:.05;
  background:url('https://static.tildacdn.com/tild3664-3661-4261-b735-656632336433/noise.gif') repeat;
  mix-blend-mode:multiply;
}
</style>
<div class="t-grain" aria-hidden="true"></div>
```

Если зерно мешает формам визуально — уменьшите `opacity` до `.03` или уберите блок.

### 4.2. Маркиза

```html
<style>
.mq{overflow:hidden;background:#0E1B20;color:#E9F0F2;border-bottom:1px solid rgba(255,255,255,.14)}
.mq__t{display:flex;width:max-content;animation:mq 34s linear infinite}
.mq span{font-family:Oswald,Arial,sans-serif;font-size:40px;text-transform:uppercase;line-height:1;padding:13px 0;white-space:nowrap}
.mq i{font-style:normal;color:#D9683A;padding:0 22px}
@keyframes mq{to{transform:translateX(-50%)}}
@media(max-width:640px){.mq span{font-size:26px}}
@media(prefers-reduced-motion:reduce){.mq__t{animation:none}}
</style>
<div class="mq" aria-hidden="true">
  <div class="mq__t">
    <span>Тату <i>/</i> Пирсинг <i>/</i> Перекрытие <i>/</i> Исправление <i>/</i> Эскиз <i>/</i></span>
    <span>Тату <i>/</i> Пирсинг <i>/</i> Перекрытие <i>/</i> Исправление <i>/</i> Эскиз <i>/</i></span>
  </div>
</div>
```

### 4.3. Контурный текст

Если в Zero Block нельзя задать класс, сделайте заголовок в T123:

```html
<style>
.outline{color:transparent;-webkit-text-stroke:1.5px #E9F0F2}
</style>
<h1 style="font-family:Oswald,Arial,sans-serif;font-size:clamp(42px,8vw,120px);
line-height:.92;text-transform:uppercase;color:#E9F0F2;margin:0">
  Тату, которое не хочется<br><span class="outline">перекрывать</span>
</h1>
```

Для светлого фона обводка `#0E1B20`, для тёмного — `#E9F0F2`.

**Важно:** H1 должен быть один на странице. Если визуальный заголовок сделан в T123 — он и есть H1.

### 4.4. Горизонтальная лента (мастера и отзывы)

```html
<style>
.hstrip{display:flex;gap:12px;overflow-x:auto;scroll-snap-type:x mandatory;
  scrollbar-width:none;padding-bottom:6px}
.hstrip::-webkit-scrollbar{display:none}
.hstrip>*{flex:0 0 clamp(240px,24vw,320px);scroll-snap-align:start}

/* мастера */
.pcard{position:relative;aspect-ratio:3/4;overflow:hidden;background:#25424A}
.pcard img{width:100%;height:100%;object-fit:cover;filter:grayscale(1);transition:.4s}
.pcard:hover img{filter:grayscale(0)}
.pcard__b{position:absolute;left:0;right:0;bottom:0;padding:18px;
  background:linear-gradient(0deg,rgba(9,22,27,.9),transparent);color:#fff}
.pcard__b b{display:block;font-family:Oswald,Arial,sans-serif;font-size:32px;
  text-transform:uppercase;line-height:.95;font-weight:500}
.pcard__b span{display:block;font-family:'JetBrains Mono',monospace;font-size:9px;
  letter-spacing:.14em;text-transform:uppercase;opacity:.7;margin-top:6px}

/* отзывы */
.rcard{flex-basis:clamp(210px,20vw,270px);background:#fff;padding:12px;
  border:1px solid rgba(14,27,32,.08);box-shadow:0 10px 26px rgba(14,27,32,.08);
  transform:rotate(-.7deg)}
.rcard:nth-child(even){transform:rotate(.8deg)}
.rcard img{width:100%;aspect-ratio:4/5;object-fit:cover;display:block}
</style>

<div class="hstrip">
  <figure class="pcard"><img src="ФОТО1" alt="Владислав, тату-мастер">
    <div class="pcard__b"><b>Владислав</b><span>Тату и пирсинг</span></div></figure>
  <figure class="pcard"><img src="ФОТО2" alt="Настя, тату-мастер">
    <div class="pcard__b"><b>Настя</b><span>Минимализм</span></div></figure>
  <!-- ещё 4 -->
</div>
```

Замените `ФОТО1…` на ссылки из библиотеки Tilda.

### 4.5. Услуги-строки (альтернатива Zero Block)

```html
<style>
.srows{border-top:1px solid rgba(14,27,32,.18)}
.srow{display:grid;grid-template-columns:64px 1.1fr 1.4fr auto 32px;gap:24px;
  align-items:center;padding:24px 0;border-bottom:1px solid rgba(14,27,32,.18);
  text-decoration:none;color:#0E1B20;transition:.22s}
.srow:hover{background:#0E1B20;color:#E9F0F2;padding-left:18px;padding-right:18px}
.srow:hover .srow__d,.srow:hover .srow__n{color:rgba(255,255,255,.6)}
.srow__n{font-family:'JetBrains Mono',monospace;font-size:10px;color:#4C6971}
.srow__t{font-family:Oswald,Arial,sans-serif;font-size:34px;text-transform:uppercase;line-height:1}
.srow__d{font-size:13px;color:#4C6971;line-height:1.45}
.srow__p{font-family:'JetBrains Mono',monospace;font-size:11px;white-space:nowrap}
.srow__a{font-size:20px;color:#4C6971}
@media(max-width:760px){
  .srow{grid-template-columns:34px 1fr auto;gap:12px}
  .srow__d,.srow__a{display:none}
}
</style>

<div class="srows">
  <a class="srow" href="#zapis"><span class="srow__n">01</span><span class="srow__t">Татуировки</span>
    <span class="srow__d">Любой стиль — от минимализма до реализма.</span>
    <span class="srow__p">от 2 000 ₽</span><span class="srow__a">↗</span></a>
  <a class="srow" href="#zapis"><span class="srow__n">02</span><span class="srow__t">Перекрытие</span>
    <span class="srow__d">Закроем старую работу с учётом пигмента.</span>
    <span class="srow__p">индивидуально</span><span class="srow__a">↗</span></a>
</div>
```

### 4.6. Кладка фото (masonry)

```html
<style>
.wgrid{columns:3;column-gap:6px}
.wgrid img{width:100%;height:auto;display:block;margin-bottom:6px;break-inside:avoid}
@media(max-width:900px){.wgrid{columns:2}}
@media(max-width:480px){.wgrid{columns:2;column-gap:4px}.wgrid img{margin-bottom:4px}}
</style>
<div class="wgrid">
  <img src="РАБОТА1" alt="Татуировка студии Winter">
  <img src="РАБОТА2" alt="Татуировка студии Winter">
  <!-- 12–15 работ -->
</div>
```

Минус: фото меняются в коде. Плюс: идеальная кладка и нулевые отступы.

Если нужна визуальная правка — делайте кладку в T396, как в 3.6.

### 4.7. Точечные стили под Tilda

Замените `RECID` на номер своего блока (виден в адресе страницы при выделении блока: `#rec165000000000`).

**FAQ (T585):**

```html
<style>
#recRECID .t585{counter-reset:qa}
#recRECID .t585__accordion{counter-increment:qa}
#recRECID .t585__title{font-family:Oswald,Arial,sans-serif!important;text-transform:uppercase;
  font-size:22px!important;line-height:1.1;letter-spacing:.01em}
#recRECID .t585__title::before{content:counter(qa,decimal-leading-zero);
  font-family:'JetBrains Mono',monospace;font-size:10px;color:#4C6971;margin-right:18px}
#recRECID .t585__text{font-family:Inter,Arial,sans-serif;font-size:14px;line-height:1.65;color:#4C6971}
#recRECID .t585__header{border-color:rgba(14,27,32,.18)!important}
</style>
```

**Поля-линии (форма в Zero Block или стандартная):**

```html
<style>
#recRECID .t-input,#recRECID .t-area,#recRECID input,#recRECID textarea{
  border:0!important;border-bottom:1px solid rgba(14,27,32,.4)!important;
  border-radius:0!important;background:transparent!important;
  padding-left:0!important;box-shadow:none!important}
#recRECID .t-input:focus,#recRECID .t-area:focus,#recRECID input:focus,#recRECID textarea:focus{
  border-bottom-color:#0E1B20!important}
/* тёмная секция */
#recRECID.dark .t-input,#recRECID.dark .t-area,#recRECID.dark input,#recRECID.dark textarea{
  color:#fff!important;border-bottom-color:rgba(255,255,255,.45)!important}
#recRECID.dark .t-input::placeholder,#recRECID.dark input::placeholder,#recRECID.dark textarea::placeholder{
  color:rgba(255,255,255,.55)!important}
</style>
```

**Мастера (T537):**

```html
<style>
#recRECID .t537__bgimg{border-radius:0!important;filter:grayscale(1);transition:.4s}
#recRECID .t537__col:hover .t537__bgimg{filter:grayscale(0)}
#recRECID .t537__persname{font-family:Oswald,Arial,sans-serif!important;
  text-transform:uppercase;font-size:30px;line-height:1}
#recRECID .t537__persdescr{font-family:'JetBrains Mono',monospace;
  font-size:10px;letter-spacing:.12em;text-transform:uppercase;color:#4C6971}
</style>
```

### 4.8. Гигантское слово в футере

```html
<style>
.bigword{background:#0E1B20;padding:0 20px;overflow:hidden;line-height:0}
.bigword span{display:block;font-family:Oswald,Arial,sans-serif;font-size:20.5vw;
  line-height:.72;text-transform:uppercase;letter-spacing:.01em;
  color:transparent;-webkit-text-stroke:1px rgba(255,255,255,.17);white-space:nowrap}
</style>
<div class="bigword"><span>WINTER</span></div>
```

Поставьте блок T123 сразу под футером — фон совпадёт, слово «прилипнет» к низу.

---

## 5. Мобильная версия

В Zero Block переключайтесь по экранам **960 / 640 / 480 / 320** и правьте каждый отдельно. Не надейтесь на автоподстройку.

- Hero: фото сверху 56vh, текст ниже, форма в одну колонку.
- H1: 42–48 px.
- Услуги: скрыть описания и стрелки, оставить номер, название, цену.
- Работы: 2 колонки, зазор 4 px.
- Мастера и отзывы: свайп-ленты (T123 уже адаптивны).
- Липкая нижняя панель: два блока-кнопки, `position: fixed; bottom: 0` (через T123 или Zero Block с закреплением).
- Зерно и маркизу на мобиле можно оставить — они лёгкие.

---

## 6. Формы, цели, заявки

1. В каждой форме: Имя, Телефон (обязательное), чекбокс согласия (обязательный), страница «Спасибо».
2. В настройках формы включите уведомления на почту и в Telegram (Интеграции → Telegram).
3. Проверьте тестовой заявкой — она должна реально прийти.
4. Цели: в настройках формы включите «Цель», подключите Яндекс.Метрику, проверьте достижение.
5. Антиспам — встроенный.

---

## 7. Публикация

1. Проверьте на телефоне: меню, звонок, карта, формы, лайтбокс.
2. Прогоните PageSpeed — фото должны быть WebP и до 300 КБ.
3. Проверьте Title/Description, H1 (один), alt у фото.
4. Назначьте страницу главной: Настройки страницы → «Сделать главной».
5. Старую страницу оставьте скрытой как бэкап.
6. Домен `wintertattoo.ru` уже привязан — публикация не потребует переноса.

---

## 8. Ограничения Tilda и обходы

| Хочется | В Tilda | Обход |
|---|---|---|
| Автоматическая masonry-кладка | Нет в Zero Block | Ручная раскладка или CSS `columns` в T123 |
| Ховер всей строки | Ограниченно | T123-таблица или анимации элементов |
| Контурный текст | Нет в редакторе | T123 + `-webkit-text-stroke` |
| Бегущая строка | Нет | T123 + CSS |
| Горизонтальная лента | Нет в Zero Block | T123 + `overflow-x` / T537 на мобиле |
| Fixed-шапка в Zero Block | Зависит от блока | Стандартный блок «Меню» с закреплением |
| Зерно | Нет | T123 fixed-слой |

---

## 9. Чек-лист

- [ ] Шрифты Oswald / Inter / JetBrains Mono подключены
- [ ] Global CSS + зерно добавлены
- [ ] Шапка закреплена, якоря работают
- [ ] Hero: H1 один, контурное слово, форма с чекбоксом
- [ ] Маркиза без дёрганья
- [ ] Услуги: 4 строки, цены
- [ ] Работы: только фото, без подписей
- [ ] Мастера: 5 человек, стили
- [ ] Отзывы: только скриншоты
- [ ] FAQ: 7 вопросов, без дубля
- [ ] Контакты: один телефон, карта, «как найти»
- [ ] Запись: страница «Спасибо», цель в Метрике
- [ ] Футер: контурное WINTER, политика, 18+
- [ ] Мобильная версия проверена на телефоне

---

## 10. Сколько это займёт

- Первый запуск по этой инструкции: **1–2 рабочих дня**.
- Если делаете впервые в Zero Block — заложите **3–4 дня**.
- Самое трудоёмкое: hero, кладка работ, мобильные экраны.
