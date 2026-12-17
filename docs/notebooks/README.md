# Lesson guide

**한국어:** 이 문서는 수업 순서, 수업마다 먼저 끝낼 것, 1주차 계획을 알려 줍니다. 1주차 계획은
[아래](#week-1-in-sittings)에 한국어로도 있습니다.

Follow this order. Module numbers are labels: M04 comes before M03, because M03 uses your catalog skills from M04.
M22 follows M30, because its event associator uses your travel-time function.

To start a lesson, run `bin/sgtl new MXX` in the JupyterLab terminal (in `~/sgtl/tutorial`). Open the copy in
`work/MXX_name/` with the **SGTL (Python 3.12)** kernel and run it from the top. The links below show the original
lessons. First visit: the [setup guide](../setup.md) ([한국어](../setup_ko.md)).

## Before each lesson

**Finish first** lists the modules named in the notebook's header. **Prepare** lists what to install, fetch or do by
hand. Install and fetch commands are dry runs: read the plan, then repeat the command with `--apply`, one at a time.
`doctor`, `pq check` and `data verify` only look and need no `--apply`.

| Week | Lesson | Finish first | Prepare |
|---|---|---|---|
| 1 | [M00 · Start here](M00_start_here/M00_start_here.ipynb) | the [setup guide](../setup.md) | your server account |
| 1 | [M01 · Python and catalogs](M01_python_catalogs/M01_python_catalogs.ipynb) | M00 | |
| 1 | [M02 · Figures and maps](M02_figures_maps/M02_figures_maps.ipynb) | M01 | |
| 1 | [M04 · Earthquake catalogs](M04_earthquake_catalogs/M04_earthquake_catalogs.ipynb) | M01, M02 | |
| 2 | [M05 · Statistical seismology](M05_statistical_seismology/M05_statistical_seismology.ipynb) | M01, M02, M04 | |
| 2 | [M03 · Getting seismic data](M03_getting_data/M03_getting_data.ipynb) | M01, M02, M04 | `bin/sgtl-install tools metadata`; your STP client and credentials in `~/.sgtl/` as M03 Part 1 shows; `bin/sgtl data fetch sangju2019`. Check: `bin/sgtl pq check`, `bin/sgtl data verify sangju2019` |
| 2-3 | [SeisComP GUI workshop](../seiscomp_gui.md) | your first M03 download | |
| 2 | [M10 · Seismograms](M10_seismograms/M10_seismograms.ipynb) | M01, M02, M03 | |
| 3 | [M20 · Picking arrivals](M20_picking/M20_picking.ipynb) | M03, M10 | the SeisComP workshop, or the notebook picker E2 in M20. Learn E2 either way: M31 uses it |
| 3 | [M21 · Deep-learning pickers](M21_dl_pickers/M21_dl_pickers.ipynb) | M10, M20 | your M20 picks; `bin/sgtl-install seisbench`. Check: `bin/sgtl doctor` reports the PhaseNet weights |
| 3 | [M30 · Travel times](M30_travel_times/M30_travel_times.ipynb) | M10, M20 | your M20 picks; the hand exercise NMSOP-2 EX 11.1 |
| 3-4 | [M22 · Detection and template matching](M22_detection/M22_detection.ipynb) | M20, M21, M30 | `bin/sgtl data fetch sangju2019_hours`. Check: `bin/sgtl data verify sangju2019_hours` |
| 4 | [M31 · Earthquake location](M31_location/M31_location.ipynb) | M20, M30 | your M20 picks and M30 functions; about 40 min of picking one small event with the M20 picker E2 |
| 4 | [M32 · HYPOINVERSE](M32_hypoinverse/M32_hypoinverse.ipynb) | M21, M30, M31 | your M21 cluster; `work/M31_location/results/M31_hypoinverse_runs.csv` (M31, task 6) |
| 5 | [M41 · Relative relocation](M41_relative_relocation/M41_relative_relocation.ipynb) | M21, M30, M31, M32 | the cluster `sangju_m21` after M32 |
| 6 | [M50 · The focal sphere](M50_focal_sphere/M50_focal_sphere.ipynb) | M20, M30, M31 | your M20 first motions; NMSOP-2 EX 3.2 and EX 3.3 on the [printable net](../figures/equal_area_net.pdf) |
| 6 | [M51 · First-motion mechanisms](M51_first_motions/M51_first_motions.ipynb) | M21, M32, M50 | the `sangju_m21` cluster |
| 6 | [M52 · Synthetic seismograms](M52_synthetics/M52_synthetics.ipynb) | M10, M41, M50 | `bin/sgtl-install pyfk` |
| 7 | [M53 · Moment tensor inversion](M53_mt_inversion/M53_mt_inversion.ipynb) | M20, M41, M50, M51, M52 | `work/M51_first_motions/results/M51_skhash_first/mechanisms.csv` (M51, task 5); `bin/sgtl-install mt` |
| 7 | [M54 · Coulomb stress](M54_coulomb/M54_coulomb.ipynb) | M04, M50, M52 | `bin/sgtl-install coulomb`; internet on the first run |
| 8 | [M60 · Full run and project plan](M60_full_run/M60_full_run.ipynb) | M01, M03, M21, M30, M31, M32, M41, M51 | `bin/sgtl data fetch gokseong2018`. Check: `bin/sgtl data verify gokseong2018` |
| 9-16 | [Suncheon](../suncheon_project.md) and [Sangju](../sangju_project.md), both required | M60 | the [project overview](../project.md) |

Your M20 picks, `work/picks/M20_manual_picks.csv`, feed M21, M22, M30, M31, M50 and M53. Keep the names and folders
that `bin/sgtl new` creates; if yours differ, change them in the parameters cell. If a file is missing, finish the
named lesson: never replace it with an invented file. A fetch that reports STOP needs its prerequisite fixed first.

Before you move on, [save and submit](../how_this_tutorial_works.md#save-and-submit) the lesson.

## Week 1 in sittings

A **sitting** is one session of work at your desk, 60-90 minutes at the stated pace. Each Part of M00, M01, M02 and
M04 is one sitting; M04 Part 4 is two. End every sitting at its **Stop point**: save (Ctrl+S) and, from M00 Part 5
on, commit ([Git workflow](../git_workflow.md)). Take a break between sittings. Do the optional stretch Parts only
after the core sittings.

**한국어:** **공부 시간(sitting)**은 책상에 앉아 한 번에 하는 작업이며, 적힌 속도로 60-90분입니다. M00, M01, M02,
M04의 부(Part) 하나가 공부 시간 하나이고, M04의 4부만 둘입니다. 공부 시간마다 **멈춤 지점(Stop point)**에서
끝냅니다. 저장(Ctrl+S)하고, M00 5부부터는 커밋도 하세요([Git 작업 방식](../git_workflow.md)). 공부 시간 사이에는
쉬세요. 선택 심화(stretch) 부는 핵심 공부 시간을 모두 마친 뒤에만 합니다.

| Day | Sitting | Module · Part | Core task | Stated time | 한국어 |
|---|---|---|---|---|---|
| 1 | 0 | [Setup](../setup.md), with your mentor | | 2-3 h | 멘토와 함께 설치 |
| 1 | 1 | M00 · Part 1 · Where your code runs | | 60 min | 서버, 셀, 커널 |
| 1 | 2 | M00 · Part 2 · The terminal | M00-T1 | 90 min | 터미널 명령과 경로 |
| 2 | 3 | M00 · Part 3 · Questions to a real catalog | M00-T2 | 90 min | 셸 명령으로 지진 목록 파일 읽기 |
| 2 | 4 | M00 · Part 4 · Sharing the server | (M00-T3 is optional) | 30 min (+30 optional) | 공유 서버의 스레드와 메모리 제한(과제 3은 선택) |
| 2 | 5 | M00 · Part 5 · Git and your private copy | M00-T4 | 90 min | git과 비공개 사본 저장소 |
| 3 | 6 | M00 · Part 6 · AI and the AI log; then submit M00 | M00-T5 | 75 min | AI 사용 기록과 첫 커밋, M00 제출 |
| 3 | 7 | M01 · Part 1 · Python basics | | 65 min | Python 기초 |
| 3 | 8 | M01 · Part 2 · NumPy arrays | | 40 min | NumPy 배열 |
| 3 | 9 | M01 · Part 3 · Great-circle distance | M01-T1 | 100 min | 대원 거리 |
| 4 | 10 | M01 · Part 4 · Dates and time zones | M01-T2 | 90 min | 날짜와 시간대(KST, UTC) |
| 4 | 11 | M01 · Part 5 · pandas tables | | 55 min | pandas 표 |
| 4 | 12 | M01 · Part 6 · A colleague's catalog file | M01-T3 | 120 min | 동료의 지진 목록 파일 읽기 |
| 5 | 13 | M01 · Part 7 · Events near a place | M01-T4 | 60 min | 한 지점 근처의 지진 고르기 |
| 5 | 14 | M01 · Part 8 · A one-hour mystery; then submit M01 | M01-T5 | 60 min | 옛 기록의 한 시간 차이, M01 제출 |
| 5 | 15 | M02 · Part 1 · Figures and marker sizes | M02-T1 | 80 min | 그림과 기호 크기 |
| 5 | 16 | M02 · Part 2 · Counting events per year | M02-T2 | 65 min | 해마다 지진 세기 |
| 6 | 17 | M02 · Part 3 · A time-magnitude figure | M02-T3 | 95 min | 시간-규모 그림 |
| 6 | 18 | M02 · Part 4 · Maps with PyGMT; then submit M02 | M02-T4 | 110 min | PyGMT 지도, M02 제출 |
| 6 | 19 | M04 · Part 1 · What a catalog holds | | 70 min | 지진 목록의 내용과 정밀도 |
| 7 | 20 | M04 · Part 2 · The frequency-magnitude distribution | M04-T1 | 80 min | 규모-빈도 분포 |
| 7 | 21 | M04 · Part 3 · Sequences and time zero | M04-T2 | 75 min | 지진 시퀀스와 기준 시각 |
| 7 | 22-23 | M04 · Part 4 · One earthquake, two catalogs (two sittings) | M04-T3 | 130 min | 두 지진 목록 대조(두 번에 나눠서) |
| 8 | 24 | M04 · Part 5 · Completeness by network epoch | M04-T4 | 50 min | 관측망 시기별 완전성 |
| 8 | 25 | M04 · Part 6 · Something odd near one magnitude; then submit M04 | M04-T5 | 65 min | 한 규모 근처의 이상한 점, M04 제출 |

The stated times add up to the module headers: 7.8 h (M00), 9.8 h (M01), 5.8 h (M02) and 7.8 h (M04). At 1.5 times
that pace, a day of about 7 hours holds three or four sittings, so week 1 takes seven or eight working days: M04
usually moves into week 2. The light week 5 is where you catch up ([curriculum](../curriculum.md)). Sittings 12 and 18 are the longest
(2-3 hours at a beginner's pace): take a short break in the middle.

**한국어:** 적힌 시간을 더하면 모듈 머리말의 시간과 같습니다: M00 7.8시간, M01 9.8시간, M02 5.8시간, M04 7.8시간.
그 1.5배 속도라면 약 7시간의 하루에 공부 시간 서너 개가 들어가므로 1주차에 7-8일이 걸립니다. M04는 보통 2주차로
넘어갑니다. 가벼운 5주차에 따라잡습니다([교육 과정](../curriculum_ko.md)). 12번과 18번 공부 시간이 가장 깁니다(처음
배우는 사람에게 2-3시간). 중간에 잠깐 쉬세요.
