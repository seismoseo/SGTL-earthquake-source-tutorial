# Your research projects: Suncheon and Sangju

`sgtl new project` copied these files into `project/` once. They are yours now. The tutorial never overwrites
them, and the pre-commit hook lets you commit anything inside `project/`. The templates only ask questions. The
answers, the numbers and the decisions are yours.

한국어: `sgtl new project`가 이 파일들을 `project/`에 한 번 복사했습니다. 이제 내 파일이며, 강의가 덮어쓰지
않습니다. 템플릿은 질문만 합니다. 답, 숫자, 판단은 모두 내가 정합니다.

Both projects are required, and neither has a given answer. Read `docs/suncheon_project.md` and
`docs/sangju_project.md` in the tutorial first.

- Suncheon: what do small earthquakes show about depth groups and fault shape?
- Sangju: how do the depths compare with similar regions, and does activity go on between bursts?

한국어: 두 과제 모두 해야 하며, 정해진 답은 없습니다. 먼저 강의의 `docs/suncheon_project.md`와
`docs/sangju_project.md`를 읽으십시오. 순천: 작은 지진이 깊이 집단과 단층 모양에 대해 무엇을 보여 줍니까? 상주:
깊이가 비슷한 지역과 어떻게 다르고, 활동이 군발 사이에도 이어집니까?

The files in this folder are for Suncheon. Keep their questions and their criteria keys: the M60 check reads
them. The `sangju/` folder holds the Sangju files; start with `sangju/README.md`. After a course update, run
`sgtl new project` again: it adds missing templates and keeps your files.

한국어: 이 폴더의 파일은 순천 과제용입니다. 질문과 기준 항목의 이름은 그대로 두십시오(M60 검사가 읽습니다). 상주
파일은 `sangju/` 폴더에 있으며 `sangju/README.md`부터 읽습니다. 강의가 갱신되면 `sgtl new project`를 다시 실행하십시오.
빠진 템플릿만 더하고 내 파일은 그대로 둡니다.

Both projects need template matching with independent checks. For Suncheon, fill in `TEMPLATE_MATCHING_PLAN.md`
before you look at matching results. If your Suncheon plan is frozen already, add a dated amendment first. Plan
the project work up to about week 16 with your mentor.

한국어: 두 과제 모두 독립적인 확인을 갖춘 템플릿 매칭이 필요합니다. 순천은 매칭 결과를 보기 전에
`TEMPLATE_MATCHING_PLAN.md`를 채웁니다. 순천 계획이 이미 고정되었으면 먼저 날짜를 적은 수정 기록을 남깁니다. 과제
일정(대략 16주차까지)은 지도교수와 함께 정하십시오.

## Suncheon files

| file | what it is for | when |
|---|---|---|
| `ANALYSIS_PLAN.md` | your questions, two hypotheses, tests, what you have seen already, the mentor's sign-off and later dated changes | week 8 (M60); signed and frozen at the end of week 8 |
| `criteria.yaml` | the numbers that decide each test, written before any result | frozen with the plan; its MD5 goes into the plan and the lab book |
| `claims.csv` | the claims of Kwak et al. (2022) as testable sentences; `where` is a section, figure, table or page, or `abstract` | week 8 (M60, task 6) |
| `LABBOOK.md` | a dated diary: what you ran, with which settings, what came out, what surprised you | every working day |
| `TEMPLATE_MATCHING_PLAN.md` | your frozen template bank, the records for tuning and for checking, and the rules for missed events and false alarms | before you look at matching results |
| `REPORT.md` | the written report, with a Korean summary at the top | after the checks; about weeks 15-16 |
| `TALK_OUTLINE.md` | a 15-minute talk on both projects | about week 16 |

M60 writes your data inventory into `inventory/` (task 5).

한국어: 위 표는 순천 파일과 그 쓰임, 쓰는 때입니다. M60 과제 5가 자료 목록을 `inventory/`에 씁니다.

## Rules for the whole project

These rules do not change during the project.

한국어: 아래 규칙은 과제 내내 바뀌지 않습니다.

1. Write down what you have already seen: papers, teaching examples, talks. Make your own picks, locations and
   detections from documented inputs. Keep the code and the source of every product.
   - 한국어: 이미 본 것(논문, 강의 예제, 발표)을 적으십시오. 피킹, 위치, 검출은 기록된 입력으로 직접 만듭니다.
     모든 결과물의 코드와 출처를 남기십시오.
2. Freeze `criteria.yaml` before you look at results, after your mentor has signed the plan. A later change is
   allowed only as a dated amendment: what changed, why, and whether you had seen results.
   - 한국어: 지도교수가 계획서에 승인 서명을 한 뒤, 결과를 보기 전에 `criteria.yaml`을 고정합니다. 나중에 바꾸려면
     날짜를 적은 수정 기록(무엇을, 왜, 결과를 이미 보았는지)을 남깁니다.
3. Locate with direct P and S within about 100 km. Never use the Moho head waves Pn or Sn.
   - 한국어: 약 100 km 안의 직접 P파와 S파로 위치를 결정합니다. 모호면 선두파 Pn, Sn은 쓰지 않습니다.
4. Before you choose stations, compute the crossover distance of P and of S for your deepest event, for each
   boundary below it (M30, task 2). Write the numbers into section 4 of the plan. HYPOINVERSE predicts the first
   arrival (M32), which can be a head wave inside the crust even within 100 km. Name those stations in the plan and
   compare such results with the direct-wave result.
   - 한국어: 관측소를 고르기 전에 가장 깊은 지진에 대해 진원 아래 경계마다 P와 S의 교차 거리(crossover distance)를
     계산해(M30 과제 2) 계획서 4절에 쓰십시오. HYPOINVERSE는 최초 도달파를 예측하므로(M32) 100 km 안에서도 지각
     안의 선두파일 수 있습니다. 그런 관측소를 계획서에 적고, 그 결과를 직접파 결과와 따로 비교하십시오.
5. Picks for a focal mechanism need a polarity read from the record itself. A negative gain in the station
   metadata is not a polarity flag.
   - 한국어: 단층면해에 쓰는 피킹의 극성은 기록 자체에서 읽습니다. 관측소 메타데이터의 음의 이득은 극성 표시가
     아닙니다.
6. A zero-phase (two-pass) filter can put energy before the true onset and move picks early. Measure this with your
   own picker and filter, as in M20.
   - 한국어: 영위상(양방향) 필터는 실제 시작 전에 에너지를 만들어 피킹을 앞당길 수 있습니다. M20처럼 내 피커와
     필터로 그 효과를 재십시오.
7. Every number in a report comes from a notebook or script in `project/` or `work/` that prints it.
   - 한국어: 보고서의 모든 숫자는 그것을 출력하는 `project/`나 `work/`의 노트북 또는 스크립트에서 나와야 합니다.
8. Template matching: freeze the template bank and the split into tuning and checking records. Test on held-out
   events, injected signals and noise only. Merge repeated detections and count missed events and false alarms.
   Compare rates only over time when the stations recorded, with a stated completeness limit.
   - 한국어: 템플릿 매칭: 템플릿 모음과 조정용/확인용 기록의 구분을 고정합니다. 따로 둔 지진, 넣은 신호, 잡음만
     있는 구간으로 시험합니다. 겹친 검출을 합치고, 놓친 지진과 오검출을 셉니다. 발생률은 관측소가 기록한
     시간만으로, 완전성 한계를 밝혀 비교합니다.
9. Shared server: at most 4 cores and 16 GB, thread caps, `nice`, one heavy run at a time.
   - 한국어: 공용 서버에서는 코어 4개, 메모리 16 GB까지, 스레드 제한, `nice`, 무거운 계산은 한 번에 하나만.
10. Credit the station metadata of Byeong-Seok Ahn (Pukyong National University) when you use instrument
    responses, and the KMA catalog (KOGL Type 1) when you use its events.
    - 한국어: 기기 응답을 쓰면 안병석(부경대학교)의 관측소 메타데이터를, 기상청 카탈로그의 지진을 쓰면 그
      카탈로그(공공누리 제1유형)를 밝히십시오.

Credit for the templates: Minseong Seo (SGTL, Seoul National University). CC BY 4.0.
