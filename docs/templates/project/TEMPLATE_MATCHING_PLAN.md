# Suncheon template-matching plan

- Author: [write here]
- Started: {{date}}
- Mentor sign-off: [write here: name and YYYY-MM-DD]
- Frozen on: [write here: YYYY-MM-DD]
- SHA-256 fingerprints of the frozen bank, request and split: [write here]

Write this plan next to the Suncheon `ANALYSIS_PLAN.md` and `criteria.yaml`, and refer to it from the analysis
plan. Do not change the questions or criteria keys of those two files: the M60 check reads them. If the analysis
plan is frozen already, add an amendment before you look at new matching results, and say what you have seen.
Write this file's final SHA-256 fingerprint into `LABBOOK.md`.

한국어: 이 계획서는 순천 `ANALYSIS_PLAN.md`, `criteria.yaml`과 함께 쓰고, 분석 계획서에서 이 파일을 언급하십시오. 두
파일의 질문과 기준 항목 이름은 바꾸지 마십시오(M60 검사가 읽습니다). 분석 계획서가 이미 고정되었으면 새 매칭 결과를
보기 전에 수정 기록을 더하고, 이미 본 것을 적으십시오. 이 파일의 최종 SHA-256 지문을 `LABBOOK.md`에 쓰십시오.

## 1. Events and recording time

> Which Suncheon events can become templates, and by which rule? Which continuous records, stations and channels
> will you search? How will gaps and station dates decide the time that counts?
>
> 어느 순천 지진을 어떤 규칙으로 템플릿으로 쓰겠습니까? 어느 연속 기록, 관측소, 채널을 검색하겠습니까? 기록이 빈
> 구간과 관측소 운영 날짜로 쓸 수 있는 시간을 어떻게 정하겠습니까?

[write here]

## 2. The frozen template bank and processing

> Where is your list of templates: event, family, source fingerprint, stations and channels, band and window? How
> will you choose templates without choosing the result you hope for? How will you measure the bias of the bank?
>
> 템플릿 목록(지진, 무리, 원본 지문, 관측소와 채널, 주파수 대역, 시간 창)은 어디에 있습니까? 바라는 결과를 고르지
> 않으면서 템플릿을 어떻게 고르겠습니까? 템플릿 모음(template bank)의 치우침을 어떻게 재겠습니까?

[write here]

> Which thresholds, station-count rules, time tolerances and rules for merging repeated detections will you
> freeze? How will other stations and phases decide which candidates are confirmed and which stay uncertain?
>
> 어떤 기준값, 관측소 수 규칙, 시간 허용 범위, 겹친 검출을 합치는 규칙을 고정하겠습니까? 다른 관측소와 위상으로
> 어느 후보를 확인된 것으로, 어느 후보를 불확실한 것으로 두겠습니까?

[write here]

## 3. Tuning and independent checks

> Which records or events tune the detector, and which stay aside for checking? How will you stop copies of one
> signal, or one event family, from appearing in both groups?
>
> 어느 기록이나 지진으로 검출기를 조정하고, 어느 것을 확인용으로 따로 두겠습니까? 한 신호나 한 지진 무리의
> 복사본이 두 묶음에 함께 들어가지 않게 어떻게 하겠습니까?

[write here]

> How will you add known signals to real noise and gaps, keep the missed ones, and measure how many you recover
> (by size, station and template family)? Which noise-only windows will measure false detections?
>
> 실제 잡음과 빈 구간에 알려진 신호를 넣고(신호 주입 및 회수), 놓친 것도 남기며, 크기, 관측소, 템플릿 무리별로 얼마나 다시 찾는지
> 어떻게 재겠습니까? 잡음만 있는 어느 구간으로 오검출(false detection)을 재겠습니까?

[write here]

Write the numbers that decide each test before you see the checking results.

한국어: 확인 결과를 보기 전에 각 시험의 판정 숫자를 쓰십시오.

| test | measure and unit | threshold | result that means revise, or leave the claim open |
|---|---|---|---|
| held-out real events | [write here] | [write here] | [write here] |
| recovery of added signals | [write here] | [write here] | [write here] |
| false detections in noise only | [write here] | [write here] | [write here] |
| effect of the template bank | [write here] | [write here] | [write here] |
| merging repeats and checking candidates | [write here] | [write here] | [write here] |

## 4. What the results can and cannot say

> Which events does your check cover, and which might the detector miss? How will false detections, missed
> events, completeness and recording time enter the uncertainty of your result?
>
> 확인이 어떤 지진을 다루고, 검출기가 어떤 지진을 놓칠 수 있습니까? 오검출, 놓친 지진, 완전성, 기록 시간이
> 결과의 불확실성에 어떻게 들어가겠습니까?

[write here]

> What can you compare with the Sangju detector, given their different records, banks and stations? Which scripts
> and run records will repeat the comparison?
>
> 기록, 템플릿 모음, 관측소가 다른 상주 검출기와 무엇을 비교할 수 있습니까? 어느 스크립트와 실행 기록으로 그 비교를
> 다시 할 수 있습니까?

[write here]

## Amendments

Add one row for every change after the freeze. Never delete a row.

한국어: 고정한 뒤 바꾼 것마다 한 행을 더하십시오. 행을 지우면 안 됩니다.

| date (YYYY-MM-DD) | what changed | why | results already seen that bear on it |
|---|---|---|---|
