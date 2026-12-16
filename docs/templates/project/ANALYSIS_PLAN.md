# Analysis plan: the Suncheon earthquakes

- Author: [write here]
- Started: {{date}}
- Mentor sign-off: [write here: your mentor's name and the day they signed, as "Name, YYYY-MM-DD"]
- Frozen on: [write here: the day you freeze this plan, YYYY-MM-DD]
- MD5 checksum of `criteria.yaml` at the freeze: [write here: 32 characters, digits and the letters a-f]

How to use this file:

- Answer each question in your own words, on the lines under it. Each answer needs at least 12 words.
- Replace every placeholder: the square brackets that start with "write here".
- Keep the question lines as they are. They start with `>`, and the M60 check looks for them.
- Before the freeze, your mentor reads this plan and `criteria.yaml`. Then they fill in the sign-off line above.
- After the freeze, change nothing above "Amendments". Add a dated amendment instead.

한국어: 질문마다 그 아래 줄에 내 말로 답을 쓰십시오. 답마다 12단어 이상이 필요합니다. "write here"로 시작하는 대괄호
자리를 모두 바꾸십시오. `>`로 시작하는 질문 줄은 그대로 두십시오(M60 검사가 찾습니다). 고정 전에 지도교수가 이
계획서와 `criteria.yaml`을 읽고 위의 승인 서명 줄을 채웁니다. 고정한 뒤에는 "Amendments" 위를 바꾸지 말고, 날짜를
적은 수정 기록을 더하십시오.

## 1. Questions

> **Q1.** Which questions about the Suncheon earthquakes do you want to answer? Write each one so that a number
> with its uncertainty can answer it.
>
> 순천 지진에 대해 어떤 질문에 답하려고 합니까? 각 질문을 불확실성이 있는 숫자로 답할 수 있게 쓰십시오.

[write here]

> **Q2.** Which question comes first, and why? Which one would you drop if time runs short?
>
> 어느 질문을 먼저 다루고, 그 이유는 무엇입니까? 시간이 모자라면 어느 질문을 빼겠습니까?

[write here]

## 2. Prior exposure

> **Q3.** What have you already seen about Suncheon? Think of papers (which sections and figures), catalog plots,
> your M60 inventory and talks. Which of these could shape your hypotheses or your tests?
>
> 순천에 대해 이미 본 것은 무엇입니까? 논문(어느 절과 그림), 카탈로그 그림, M60 자료 목록, 발표를 떠올려 보십시오.
> 그중 무엇이 내 가설이나 검정에 영향을 줄 수 있습니까?

[write here]

## 3. Hypotheses

Each hypothesis starts from a question that a source raises. The source is named under each heading. Write the
hypothesis in your own words, as a statement that your test can support or reject.

한국어: 각 가설은 어떤 자료가 던지는 질문에서 시작합니다. 출처는 제목 아래에 있습니다. 검정으로 지지하거나 기각할
수 있는 진술로, 내 말로 가설을 쓰십시오.

### H1 · Depth groups

Source: the KMA catalog that ships with the course (the subset `suncheon`). Its depths suggest a main group near
10 km and a smaller set at 20 km or deeper. Your M60 inventory prints the counts. The question: are there two
depth populations, and are both real?

한국어: 출처는 강의에 들어 있는 기상청 카탈로그(부분집합 `suncheon`)입니다. 카탈로그 깊이를 보면 10 km 근처의 큰
무리와 20 km 이상의 작은 무리가 있는 듯합니다. M60 자료 목록이 개수를 출력합니다. 질문: 깊이 집단이 둘 있고, 둘 다
실제입니까?

> **Q4.** What does "two populations" mean in numbers: which depths, how many events, how far apart?
>
> "두 집단"은 숫자로 무엇을 뜻합니까? 어느 깊이, 지진 몇 개, 얼마나 떨어져 있어야 합니까?

[write here]

> **Q5.** Which test will you use, on which events, stations and phases? What does the test assume?
>
> 어떤 검정을 어느 지진, 관측소, 위상에 쓰겠습니까? 그 검정은 무엇을 가정합니까?

[write here]

> **Q6.** Which result would support H1, and which would make you reject it? Write the numbers into
> `criteria.yaml`.
>
> 어떤 결과가 H1을 지지하고, 어떤 결과가 나오면 H1을 기각하겠습니까? 그 숫자를 `criteria.yaml`에 쓰십시오.

[write here]

> **Q7.** What else could make two depth groups appear when there is only one? What could hide a real second
> group? How will you tell these apart?
>
> 실제로는 한 집단인데 두 집단처럼 보이게 할 수 있는 다른 원인은 무엇입니까? 실제 두 번째 집단을 가릴 수 있는 것은
> 무엇입니까? 어떻게 구별하겠습니까?

[write here]

### H2 · The shape of the persistent cluster

Source: the KMA catalog of the course, and Kwak et al. (2022), reference key `kwak2022`. Its claims go into
`claims.csv`. The question: is the persistent cluster about 10 km west-northwest of Suncheon one plane? If so, what
are its strike and dip?

한국어: 출처는 강의의 기상청 카탈로그와 Kwak et al. (2022)(참고문헌 키 `kwak2022`)입니다. 이 논문의 주장은
`claims.csv`에 씁니다. 질문: 순천 서북서쪽 약 10 km의 지속적인 클러스터는 한 면 위에 있습니까? 그렇다면 그 주향과
경사는 얼마입니까?

> **Q8.** How will you choose the events of the cluster, before you look at relocated positions?
>
> 재결정 위치를 보기 전에, 클러스터에 속하는 지진을 어떻게 고르겠습니까?

[write here]

> **Q9.** How will you measure whether the events lie on one plane, and its strike and dip? Which method, and
> which uncertainty?
>
> 지진들이 한 면 위에 있는지, 그 면의 주향과 경사가 얼마인지 어떻게 재겠습니까? 어떤 방법과 어떤 불확실성을
> 쓰겠습니까?

[write here]

> **Q10.** Which result would support one plane, and which would make you reject it? Write the numbers into
> `criteria.yaml`.
>
> 어떤 결과가 한 면을 지지하고, 어떤 결과가 나오면 기각하겠습니까? 그 숫자를 `criteria.yaml`에 쓰십시오.

[write here]

> **Q11.** What else could make a cluster look like one plane, or not like one? What could tilt the fitted
> plane? How will you tell these apart?
>
> 클러스터가 한 면처럼 보이게, 또는 아니게 할 수 있는 다른 원인은 무엇입니까? 맞춘 면을 기울게 할 수 있는 것은
> 무엇입니까? 어떻게 구별하겠습니까?

[write here]

## 4. Data

> **Q12.** Which events, years, stations and phases will you use? Give the numbers of your M60 inventory.
>
> 어느 지진, 연도, 관측소, 위상을 쓰겠습니까? M60 자료 목록의 숫자를 쓰십시오.

[write here]

> **Q13.** Which velocity model will you use? For your deepest event, compute the crossover distance of P and of
> S for each boundary below the source (your `head_wave` of M30). Write the numbers here. Does your locator
> predict the direct wave only, or the first arrival (M32)? Which stations does that leave?
>
> 어느 속도 구조 모델을 쓰겠습니까? 가장 깊은 지진에 대해, 진원 아래의 경계마다 P와 S의 교차 거리(crossover
> distance)를 계산해(M30의 내 `head_wave`) 여기에 쓰십시오. 내 위치 결정 프로그램은 직접파만 예측합니까, 최초
> 도달파를 예측합니까(M32)? 그러면 어느 관측소가 남습니까?

[write here]

> **Q14.** What does the station coverage of each period allow, and what does it not allow?
>
> 시기마다 관측소 분포로 무엇을 할 수 있고, 무엇을 할 수 없습니까?

[write here]

## 5. Methods and order of the work

> **Q15.** Which steps will you take, in which order, with which tools and settings? How will you check each step
> on its own?
>
> 어떤 단계를 어떤 순서로, 어떤 도구와 설정으로 하겠습니까? 단계마다 따로 어떻게 확인하겠습니까?

[write here]

> **Q16.** What will you run first on synthetic data with a known answer?
>
> 정답을 아는 합성 자료로 무엇을 먼저 돌리겠습니까?

[write here]

## 6. Tests and criteria

> **Q17.** For each hypothesis, give the test, the number it gives, the threshold and the decision rule. They
> must match `criteria.yaml`.
>
> 가설마다 검정, 검정이 내는 숫자, 기준값, 판정 규칙을 쓰십시오. `criteria.yaml`의 항목과 같아야 합니다.

[write here]

## 7. What would change the conclusion

> **Q18.** Which single result, setting or data problem would change your conclusion about H1? Which one about
> H2?
>
> 결과, 설정, 자료 문제 중 어떤 하나가 H1에 대한 결론을 바꾸겠습니까? H2에 대해서는 무엇입니까?

[write here]

> **Q19.** Which settings will you change one at a time, to see whether the conclusion holds?
>
> 결론이 유지되는지 보려고 어떤 설정을 하나씩 바꾸겠습니까?

[write here]

## 8. Risks and fallbacks

> **Q20.** What could stop the plan: data, tools or time? What will you do then?
>
> 무엇이 계획을 멈출 수 있습니까(자료, 도구, 시간)? 그때 어떻게 하겠습니까?

[write here]

## Amendments

Add one row for every change after the freeze. Never delete a row.

한국어: 고정한 뒤 바꾼 것마다 한 행을 더하십시오. 행을 지우면 안 됩니다.

| date (YYYY-MM-DD) | what changed | why | had you seen results that bear on it? |
|---|---|---|---|
