# Your Sangju project

This project is required, together with the Suncheon project in the parent `project/` folder. These files are
yours to complete. They hold questions and empty tables, with no research answer and no chosen threshold.
`sgtl new project` adds new templates and keeps your files.

한국어: 이 과제는 상위 `project/` 폴더의 순천 과제와 함께 반드시 해야 합니다. 이 파일들은 내가 채웁니다. 질문과 빈
표만 있고, 연구의 답이나 정해진 기준값은 없습니다. `sgtl new project`는 새 템플릿만 더하고 내 파일은 그대로 둡니다.

Read the tutorial's `docs/sangju_project.md` before you write the plan. The public KMA event report and the course
project page give the source of the main earthquake. Treat catalog depths and reports of ongoing activity as
things to test with your own measurements. One reported event cannot show a regional depth pattern or lasting
activity. You will choose a regional history, measure how well depth is known, and compare detections over the
time the stations recorded, with regions of similar recording quality.

한국어: 계획을 쓰기 전에 강의의 `docs/sangju_project.md`를 읽으십시오. 주 지진의 출처는 기상청의 공개 지진 보고서와
강의의 과제 페이지입니다. 카탈로그 깊이와 활동이 이어진다는 보고는 내 측정으로 검정할 대상입니다. 보고된 지진
하나로는 지역의 깊이 양상이나 지속적인 활동을 보일 수 없습니다. 지역의 지진 이력을 고르고, 깊이를 얼마나 잘 아는지
재고, 관측소가 기록한 시간 동안의 검출을 기록 품질이 비슷한 지역과 비교합니다.

| File | Your task |
|---|---|
| `ANALYSIS_PLAN.md` | rules for choosing events and comparison regions, hypotheses, tests and other explanations; what you have seen; the mentor's sign-off |
| `criteria.yaml` | the numbers for quality, decisions and detection checks, written before any research result |
| `DATA_PLAN.md` | the frozen requests, groups, request method and resource limits; a list of what arrived |
| `data/event_inventory.csv` | events from the sources, the rules for keeping or leaving them out, and their groups |
| `data/reference_regions.csv` | comparison regions, chosen by data quality before any result |
| `data/template_bank.csv` | the templates and where their event, channel and window come from |
| `data/search_windows.csv` | requested and usable recording times, gaps and groups |
| `data/stp_datasets.yaml` | a draft request file; fill it from the signed plan and use it only after review |
| `LABBOOK.md` | daily commands, settings, fingerprints, observations, failures and amendments |
| `REPORT.md` | the measurements, uncertainties, checks and comparison with Suncheon, also what stays open |

한국어: 위 표는 파일마다 할 일입니다.

Only small tables belong in `data/` here. Keep waveforms and large products in your course data folder, outside
the repository. Keep their fingerprints and the scripts that make the tables.

한국어: `data/`에는 작은 표만 둡니다. 파형과 큰 결과물은 저장소 밖의 강의 자료 폴더에 두고, 그 지문과 표를 만드는
스크립트를 남기십시오.

Reuse your own tested functions. Write down what you have seen: public reports, talks and the Sangju 2019 teaching
examples. Get the research records through your own documented requests. Make the picks, locations, detections
and figures with your checked code. Keep source versions and file fingerprints. Choose tests before you see their
results; never tune them to repeat an earlier interpretation.

한국어: 내가 시험한 함수를 다시 쓰십시오. 이미 본 것(공개 보고서, 발표, 상주 2019 강의 예제)을 적으십시오. 연구 기록은
내가 기록을 남긴 요청으로 얻고, 피킹, 위치, 검출, 그림은 확인된 내 코드로 만듭니다. 원본의 판과 파일 지문을
남기십시오. 검정은 결과를 보기 전에 정하고, 이전 해석을 되풀이하도록 조정하지 마십시오.

Before you look at research results: finish the plan and the data request, get the mentor's signature, fill and
date the criteria, and write the SHA-256 fingerprints into the plan and the lab book. A later change needs a dated
amendment that says what you had already seen. Keep these decisions apart from the Suncheon criteria; the M60
check covers only the Suncheon plan.

한국어: 연구 결과를 보기 전에 계획과 자료 요청을 마치고, 지도교수의 서명을 받고, 기준을 채워 날짜를 넣고, SHA-256
지문을 계획서와 연구 노트에 쓰십시오. 나중에 바꾸려면 이미 본 것을 적은 날짜 있는 수정 기록이 필요합니다. 이
결정은 순천 기준과 따로 두십시오. M60 검사는 순천 계획만 봅니다.

The Sangju review checks:

- a selection from the sources that others can repeat, your own measurements and a full record of what you had seen;
- comparison regions matched for recording and measurement quality, with frozen rules;
- the depth uncertainty and how it changes with station layout, velocity model, missing phases and starting values;
- the usable recording time, completeness and a test that tells background activity from bursts;
- a frozen template bank, records kept aside from tuning, recovery of added signals, noise-only tests and merged repeats;
- run records that others can repeat, a report with uncertainties and a comparison with the Suncheon project.

한국어: 상주 검토 항목: 다른 사람이 다시 할 수 있는 선택, 내 측정, 이미 본 것의 완전한 기록; 고정된 규칙으로 기록과
측정 품질을 맞춘 비교 지역; 깊이 불확실성과 그것이 관측소 배치, 속도 구조 모델, 빠진 위상, 시작값에 따라 어떻게
바뀌는지; 쓸 수 있는 기록 시간, 완전성, 배경 활동과 군발을 구별하는 검정; 고정된 템플릿 모음, 조정에서 뺀 기록,
넣은 신호 다시 찾기, 잡음만 있는 시험, 겹친 검출 합치기; 다시 할 수 있는 실행 기록, 불확실성을 담은 보고서, 순천
과제와의 비교.

The mentor checks the evidence for each item. A passing Suncheon audit does not complete the Sangju review.

한국어: 지도교수가 항목마다 근거를 확인합니다. 순천 점검을 통과해도 상주 검토가 끝나지는 않습니다.

Credit for the templates: Minseong Seo (SGTL, Seoul National University). CC BY 4.0.
