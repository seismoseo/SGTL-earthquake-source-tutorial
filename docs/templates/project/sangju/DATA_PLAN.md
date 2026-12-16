# Sangju data plan

- Author: [write here]
- Started: {{date}}
- Mentor sign-off: [write here: name and YYYY-MM-DD]
- Frozen on: [write here: YYYY-MM-DD]
- Fingerprint of the project definition you started from: [write here]

Keep waveforms outside the repository. This file and the small tables in `data/` describe what you choose and
request, where it comes from, the gaps, and the split into groups. Never put passwords, STP settings or private
server paths here.

한국어: 파형은 저장소 밖에 두십시오. 이 파일과 `data/`의 작은 표에는 무엇을 고르고 요청하는지, 출처, 빈 구간,
묶음 나누기를 적습니다. 비밀번호, STP 설정, 개인 서버 경로는 여기에 절대 쓰지 마십시오.

## 1. Sources and selection

> Which catalog version and cutoff date, and which public report of the main event, do you use? Where are the
> fingerprints of these inputs? Which script applies your frozen rules for area, time, magnitude and quality,
> without filtering for the depth or activity result you hope for?
>
> 어떤 카탈로그 판과 마감 날짜, 그리고 주 지진의 어떤 공개 보고서를 씁니까? 이 입력의 지문은 어디에 있습니까?
> 바라는 깊이나 활동 결과로 거르지 않고, 지역, 기간, 규모, 품질의 고정된 규칙을 적용하는 스크립트는 무엇입니까?

[write here]

> How do you keep the source IDs, mark events without an ID, handle repeated catalog entries, and record
> exclusions in `data/event_inventory.csv`?
>
> `data/event_inventory.csv`에서 원본 지진 번호를 어떻게 유지하고, 번호 없는 지진을 어떻게 표시하고, 겹친
> 카탈로그 항목을 어떻게 다루고, 뺀 지진을 어떻게 기록합니까?

[write here]

## 2. Comparison regions

> Which rule, fixed before any comparison of results, chooses the comparison regions? Describe their records and
> the matching measures in `data/reference_regions.csv`. What will you do if their coverage is too poor?
>
> 결과를 비교하기 전에 정한 어떤 규칙으로 비교 지역을 고릅니까? 그 기록과 맞추는 척도를
> `data/reference_regions.csv`에 적으십시오. 관측 범위가 너무 나쁘면 어떻게 하겠습니까?

[write here]

## 3. Requested records and recording time

> Which short event windows and which continuous search windows do you need? Before any request, fill
> `data/search_windows.csv` with UTC start and end times, the region, the station and channel rules, and the group
> of each window (building, tuning or checking).
>
> 어떤 짧은 지진 구간과 어떤 연속 검색 구간이 필요합니까? 요청 전에 `data/search_windows.csv`에 UTC 시작과 끝
> 시각, 지역, 관측소와 채널 규칙, 각 구간의 묶음(만들기, 조정, 확인)을 채우십시오.

[write here]

> Which supported request method, command and private request file will you use with your own STP account? How
> will you preview the size, record a fingerprint of the request and keep the waveforms outside the repository?
>
> 내 STP 계정으로 어떤 지원되는 요청 방법, 명령, 개인 요청 파일을 쓰겠습니까? 크기를 미리 보고, 요청의 지문을
> 기록하고, 파형을 저장소 밖에 어떻게 두겠습니까?

[write here]

> How will you record station dates, missing channels, gaps, clipped records and usable seconds per window? How
> will these losses enter the rate and completeness comparison, so that they never count as quiet time?
>
> 구간마다 관측소 운영 날짜, 없는 채널, 빈 구간, 잘린 기록, 쓸 수 있는 초를 어떻게 기록하겠습니까? 이런 손실을
> 발생률과 완전성 비교에 어떻게 넣어, 조용한 시간으로 세지 않게 하겠습니까?

[write here]

## 4. Templates and checks

> Which events that you obtained yourself may become templates, by which quality rule? Fill
> `data/template_bank.csv` with their source fingerprints, families, channels, bands and windows. Which real
> events or windows stay aside for checking?
>
> 내가 직접 얻은 어느 지진을 어떤 품질 규칙으로 템플릿으로 쓰겠습니까? `data/template_bank.csv`에 원본 지문, 무리,
> 채널, 대역, 시간 창을 채우십시오. 어느 실제 지진이나 구간을 확인용으로 따로 둡니까?

[write here]

> Which noise conditions and gap masks will you use for added signals and noise-only tests? How will you stop
> template building or threshold tuning from using the results of the independent checks?
>
> 넣는 신호와 잡음만 있는 시험에 어떤 잡음 조건과 빈 구간 표시를 쓰겠습니까? 템플릿 만들기나 기준값 조정이 독립
> 확인의 결과를 쓰지 않게 어떻게 하겠습니까?

[write here]

## 5. Trial, resources and what arrived

> Which small trial will check the request format, availability and size? Write down what it showed before the
> freeze. What are your limits on cores, memory, disk and time, and in which order will you request and run?
>
> 요청 형식, 자료 유무, 크기를 어떤 작은 시험으로 확인하겠습니까? 고정 전에 그 시험이 보여 준 것을 적으십시오.
> 코어, 메모리, 디스크, 시간의 한도는 무엇이고, 어떤 순서로 요청하고 돌리겠습니까?

[write here]

> Which file list and SHA-256 record will show the files you received and the missing times? How will you
> compare what you requested with what you can use, and record any change from this signed plan?
>
> 어떤 파일 목록과 SHA-256 기록이 받은 파일과 빠진 시간을 보여 줍니까? 요청한 것과 쓸 수 있는 것을 어떻게 비교하고,
> 서명된 이 계획과 달라진 점을 어떻게 기록하겠습니까?

[write here]

## Amendments

Add one row for every change after the freeze. Never delete a row.

한국어: 고정한 뒤 바꾼 것마다 한 행을 더하십시오. 행을 지우면 안 됩니다.

| date (YYYY-MM-DD) | request or selection change | why | data or results already seen |
|---|---|---|---|
