# Changelog

All notable changes to the SGTL earthquake source tutorial. Versions follow `vMAJOR.MINOR.PATCH`.
To get a new version into your private copy, run `bin/update-from-upstream` (dry run), then
`bin/update-from-upstream --apply` (see [docs/git_workflow.md](docs/git_workflow.md)).

## v1.8.1 — 2026-12-30 · the installer no longer stops when the USGS server is down

- `bin/sgtl-install tools --apply` stopped at its first download: the USGS server that hosts HYPOINVERSE let its
  security certificate expire on 2026-12-24 and then stopped answering. The installer now takes the same file from
  this tutorial's release v1.8.1 when the USGS server does not answer. Its fingerprint (SHA-256) must match, so it is
  exactly the USGS file. HYPOINVERSE is USGS software, in the public domain.
  (한국어) 미국 지질조사국(USGS) 서버의 보안 인증서가 2026-12-24에 만료되고 서버가 응답하지 않아
  `bin/sgtl-install tools --apply`가 첫 다운로드에서 멈췄습니다. 이제 설치 프로그램은 USGS 서버가 응답하지 않으면
  같은 파일을 이 튜토리얼의 v1.8.1 릴리스에서 받습니다. 파일 지문(SHA-256)이 일치해야 하므로 USGS 파일과 똑같습니다.
- When a website's security certificate cannot be checked (for example, it has expired), the installer downloads
  the file once more without that check and keeps it only if its fingerprint matches.
  (한국어) 웹사이트의 보안 인증서를 확인할 수 없을 때(예: 만료), 인증서 확인 없이 한 번 더 받고 지문이 일치할
  때만 사용합니다.
- If `tools` is already installed, there is nothing to rerun. No change to any lesson, task, check or pass criterion.
  (한국어) `tools`가 이미 설치되어 있다면 다시 실행할 것이 없습니다. 수업, 과제, 점검, 통과 기준은 바뀌지 않았습니다.

## v1.8.0 — 2026-12-17 · sample pictures in M01, M02 and M04, and a map first in M04

- **Sample pictures:** below some demo cells of M01, M02 and M04 you now see the figure that this cell's own code
  drew when the course was built. A script ran the notebook (with the task functions still empty) and saved the
  cell's output; each picture records which code made it, and the build refuses a picture whose code has changed.
  Run the cell and compare; fonts and colors may differ. Only cells that use given data have one, never a task.
  (한국어) M01, M02, M04의 일부 시연 셀 아래에 '예시 그림'이 생겼습니다. 과정을 만들 때 그 셀의 코드가 실제로
  그린 그림을 스크립트가 저장한 것입니다. 셀을 실행해 비교하세요(글꼴과 색은 다를 수 있습니다).
- M04 now starts with a map of the whole KMA catalog, one circle per earthquake.
  (한국어) M04는 이제 기상청 지진 목록 전체의 지도로 시작합니다.
- No change to any task, check or pass criterion.
  (한국어) 과제, 점검, 통과 기준은 바뀌지 않았습니다.

## v1.7.0 — 2026-12-17 · no daily PATH line, an optional M00 task 3, a reason for every convention

- New: `bin/sgtl-install shell --apply`. Run it once (setup, step 7): every new terminal then finds `gh`, the
  course's recent `git` and `jupyter`, without the long `export PATH=...` line each day. `bin/make-private-copy`
  and `bin/update-from-upstream` now always use the course's `git` (some servers have a git from 2013).
  (한국어) 새 명령 `bin/sgtl-install shell --apply`를 한 번 실행하면(설치 안내 7단계), 이후 여는 모든 터미널이
  `gh`, 과정의 최신 `git`, `jupyter`를 찾습니다. 매일 긴 `export PATH=...` 줄을 칠 필요가 없습니다.
- M00 task 3 (now "Reading this kernel's limits") is optional. Nothing later needs it; the M00 gate counts core
  tasks only. Part 4 still explains thread and memory limits.
  (한국어) M00 과제 3은 선택 과제가 되었습니다. 뒤에서 쓰지 않으며, M00 관문은 핵심 과제만 셉니다.
- Every convention now gives its reason: the **figure style** keeps figures consistent and easy to read, the map
  marker formula is the **size formula**, and the head-wave warnings say why Pn and Sn are not used: their times
  depend on the velocity model's poorly known Moho depth. The M02 map check's category is now `figure-style`; what
  it checks is unchanged.
  (한국어) 모든 관례에 이유를 적었습니다: 그림 양식(읽기 쉽고 한결같은 그림을 위한 습관), 크기 공식, 그리고
  선두파(Pn, Sn)를 쓰지 않는 이유(주시가 잘 모르는 모델의 모호면 깊이에 따라 달라짐).
- No change to any task's code, check logic or pass criteria.
  (한국어) 과제 코드, 점검 방법, 통과 기준은 바뀌지 않았습니다.

## v1.6.1 — 2026-12-17 · the tools install on older servers too

- `bin/sgtl-install` downloads with the course environment's own `curl`, which has current certificates; an older
  server's `curl` refused the USGS site for HYPOINVERSE.
  (한국어) 설치 프로그램이 강의 환경의 `curl` 로 내려받습니다. 오래된 서버의 `curl` 은 HYPOINVERSE를 받는 USGS
  사이트를 거부했습니다.
- HypoDD: the lab patch now also fills its date string with spaces. On some systems hypoDD printed a stray byte after
  the date, and the install check failed. If you installed the tools before, run `bin/sgtl-install tools --apply`
  once: it rebuilds HypoDD (about a minute).
  (한국어) HypoDD의 날짜 출력 뒤에 이상한 문자가 붙던 문제를 고쳤습니다. 이미 도구를 설치했다면
  `bin/sgtl-install tools --apply` 를 한 번 실행하세요(HypoDD를 다시 빌드합니다).
- No change to the modules, tasks, checks or pass criteria.
  (한국어) 모듈, 과제, 점검, 통과 기준은 바뀌지 않았습니다.

## v1.6.0 — 2026-12-17 · every notebook shorter and easier to follow, with Korean where you act

- Every notebook is shorter and easier to follow, now also M50 to M60. Each Part starts with its goal and ends at
  a **Stop point**: save and commit there. A **What to see** line after a cell says what a correct result looks
  like.
  (한국어) 모든 노트북이 더 짧고 따라가기 쉬워졌습니다(M50-M60 포함). 부(Part)마다 목표로 시작해 '멈춤 지점'에서 끝나며, 그곳에서 저장하고 커밋합니다. 셀 뒤의 '여기서 볼 것'이 올바른 결과를 알려 줍니다.
- Korean where you act: a Korean line under every Part, the full task instructions, the prediction, Explain and
  Watch-out lines, and the check messages and hints. You may answer predictions and Explain questions in Korean.
  (한국어) 직접 하는 곳에는 한국어가 있습니다: 부마다 한국어 요약, 과제 안내 전체, 예측·설명·주의 문장, 점검 메시지와 힌트. 예측과 설명은 한국어로 답해도 됩니다.
- New Korean course pages: the curriculum and troubleshooting. The lesson guide splits week 1 into sittings.
  (한국어) 교육 과정과 문제 해결 페이지의 한국어판이 생겼고, 수업 안내가 1주차를 공부 시간 단위로 나눕니다.
- Setup step 5 checks the free space first and shows how to keep `~/sgtl` on a bigger disk; `bin/sgtl doctor` now
  measures the disk that `~/sgtl` really lives on.
  (한국어) 설치 5단계에서 먼저 남은 공간을 확인하고, `~/sgtl` 을 큰 디스크에 두는 방법을 보여 줍니다. `bin/sgtl doctor` 는
  `~/sgtl` 이 실제로 있는 디스크의 공간을 잽니다.
- No change to the tasks, the checks or the pass criteria. A task that passed still passes.
  (한국어) 과제, 점검, 통과 기준은 바뀌지 않았습니다. 통과한 과제는 계속 통과합니다.
- A module that you copied earlier with `bin/sgtl new` stays as it is. To get the new version of a module that you
  have not started yet, rename your old copy and run `bin/sgtl new` again (see v1.4.0 below).
  (한국어) 이미 `bin/sgtl new`로 복사한 모듈은 그대로 남습니다. 아직 시작하지 않은 모듈의 새 판은 옛 사본의 이름을 바꾼 뒤 `bin/sgtl new`를 다시 실행하면 받습니다(아래 v1.4.0 참고).

## v1.5.1 — 2026-12-17 · installing on servers with a small home disk or an older system

- `bin/sgtl-install` refuses to start when the install folder has too little space, and says how to put `~/sgtl` on a
  bigger disk: `cd ~ && mkdir -p /DATA2/$USER && mv ~/sgtl /DATA2/$USER/ && ln -s /DATA2/$USER/sgtl ~/sgtl` (on some lab servers the big disk
  is /DATA2). Before, it only warned and then failed half-way.
  (한국어) 설치 폴더의 공간이 부족하면 설치 프로그램이 시작하지 않고, `~/sgtl` 을 큰 디스크로 옮기는 방법을 알려 줍니다.
- The course environment now also installs on older Linux servers (for example CentOS 7): three packages
  (statsmodels, geopandas, pyogrio) now come from conda instead of pip.
  (한국어) CentOS 7 같은 오래된 리눅스 서버에서도 강의 환경이 설치됩니다.
- No change to the modules, tasks, checks or pass criteria.

## v1.5.0 — 2026-11-27 · shorter week-1 notebooks

- The week-1 notebooks are short now: M00, M01, M02 and M04. As in v1.4.0, each part starts with a few sentences
  and a cell to run, each task gives one example, and each Explain asks one question.
- The notebooks of weeks 6-8 (M50 to M60) become short in a later version.
- `bin/sgtl-install` retries a dropped download by itself: when creating the course environment fails once, it tries
  again with the packages it already has.
- The tasks, the checks and the pass criteria did not change. A task that passed still passes.
- A module that you copied earlier with `bin/sgtl new` stays as it is; v1.4.0 below says how to get the short
  version of a module that you have not started yet.

## v1.4.1 — 2026-11-27 · no AI-tool settings in the repository

- The repository no longer contains settings files for AI tools, and the command `bin/sgtl setup-ai` is gone.
  The rules for using AI are in [docs/ai_policy.md](docs/ai_policy.md): tell your AI tool those rules yourself.
- No change to the modules, tasks, checks or pass criteria.

## v1.4.0 — 2026-11-27 · shorter notebooks and course pages

- Ten notebooks are much shorter and easier to follow: M03, M05, M10, M20, M21, M22, M30, M31, M32 and M41. Each
  part starts with a few sentences and a cell to run. Each task says what to write and gives one example; the
  details are in its code cell (the docstring or the comments). Each Explain asks one question. The other
  notebooks follow later.
- The course pages are shorter too: setup, how the course works, the curriculum, the lesson guide, the Git
  workflow, troubleshooting, the SeisComP workshop and the project guides.
- A notebook's header now names the hand exercise to do first, with a link: NMSOP-2 EX 11.1 before M30, and
  EX 3.2 and EX 3.3 before M50.
- The tasks, the checks and the pass criteria did not change. A task that passed still passes.
- A module that you copied earlier with `bin/sgtl new` stays as it is: sgtl never overwrites your work.
  `bin/sgtl diff MXX` tells you whether module MXX changed since you copied it, and how to compare the two.
- To get the short version of a module that you have not started yet, rename your old copy, then run
  `bin/sgtl new` again. For example: `mv work/M31_location/M31_location.ipynb work/M31_location/old_M31_location.ipynb`,
  then `bin/sgtl new M31`.
- You do not need to run `bin/sgtl-install` again.

## v1.3.0 — 2026-11-26 · SeisComP visual exploration and manual picks

- Added an illustrated SeisComP workshop after M03, alongside M10/M20: a synthetic rehearsal, offline waveform
  inspection, event/station geometry, P/S picks, uncertainty and polarity. The SAC program is not a prerequisite.
- Added a verified native GUI installer for Rocky/RHEL 8 x86_64, separate from the Python environment, with
  an explicit route for a mentor-provided GUI installation on other platforms. X11 forwarding is explained.
- `sgtl gui` prepares local SAC/MiniSEED and StationXML/SCML sessions without copying reference picks, starts
  offline viewers, and imports reviewed manual picks into the existing M20 CSV with provenance and validation.
- Both research guides include visual review of records, depths and template-matching candidates. The default
  GUI location model does not replace the course's checked crustal calculations.
- Added a separately executed instructor GUI-workflow supplement and versioned evidence. The 20 scientific
  lessons retain their clearly labeled v1.2.0 execution receipts; their earlier evidence is not relabeled.

## v1.2.0 — 2026-11-26 · scientific figures and project context

- Executed instructor notebooks now retain static scientific figures in their cells. The reference runner uses
  the inline backend, and archives distinguish scientific figures from optional explorer snapshots. Readable
  numerical tables retain their layout; figure and table coverage is recorded by cell.
- Added visual explanations and interpretation questions for catalog geometry, picker thresholds, mechanism
  ambiguity, moment-tensor uncertainty, Coulomb stress components and sensitivity, and the full analysis.
- Reworked the Suncheon and Sangju introductions around the observations, scientific motivation, open questions,
  methods and expected evidence. Project names use normal course language throughout.
- The full instructor course is re-executed for this release, with versioned notebooks and checksummed evidence.
  Public student notebooks remain blank working templates; instructor outputs remain private.

## v1.1.0 — 2026-11-23 · two research tracks and required template matching

- Keep the Suncheon project and add a required Sangju study centered on the public 17 November 2026
  ML 3.6 earthquake report. Each track has its own frozen plan, data choices, validation and report. Sangju tests
  depth and continuing activity against comparable regions without importing preliminary lab results.
- M22 is now required after M30: its tasks are core and use normal submission. The added task merges candidates
  across templates and records a validation protocol. Both projects require held-out, injection/recovery and
  false-alarm tests before interpreting detections and rates.
- Research templates include separate Sangju inventories, template-bank/search-window records and a draft STP
  request manifest. `sgtl data list`, `fetch` and `verify` accept `--manifest PATH` for independently frozen
  requests, as does `sgtl pq stage`; changed requests require a new dataset name. Request lists are validated
  before use and disk estimates scale with the requested duration. Teaching datasets keep their definitions.
- The public Sangju context explicitly distinguishes the 2019 teaching data and the catalog snapshot ending
  6 November 2026 from the new research target. Plan for a phased two-track project, initially weeks 9–16.

After updating, run `bin/sgtl new project` to add missing templates; existing project files are kept. Read
[the project guide](docs/project.md) and [the Sangju guide](docs/sangju_project.md). Existing M22 working copies
are also kept: save your work and review `bin/sgtl diff M22` with your mentor before adopting the added task.
Record amendments to any signed plan before applying the new matching requirements. No additional teaching
waveform download is needed for M22 beyond `sangju2019_hours`.

## v1.0.0 — 2026-11-23 · complete course and research-project handoff

The first complete release contains all 20 modules, from M00 through M60, and the research-project templates.
The M53, M54 and M60 additions described below are included in this release; v0.6.0 was an unreleased development
version. Students updating from v0.5.0 should follow the component and dataset instructions below, then restart
their kernel. A fresh installation follows [docs/setup.md](docs/setup.md).

- A shorter home page links directly to every lesson in teaching order. The first-day route, help, notebook
  index and project guide are under `docs/`; lessons are now in `docs/notebooks/`. Your existing `work/` copies
  stay in place. `bin/sgtl new` supports both the new layout and older course copies.
- Checker metadata and frozen criteria now live under `.sgtl/`; glossary and reference sources are grouped
  under `docs/resources/`, and project templates under `docs/templates/project/`.
- Submission runs core tasks by default. Add `--include-optional` to include stretch and research tasks (required
  for the optional M22 module). Every selected task must produce a fresh PASS during the submission run; the
  original notebook is preserved.
- The setup and Git guides now spell out installation stages, data and earlier-file requirements, progress-log
  commits and the difference between a submission branch and your working branch.
- An optional documentation build provides lesson navigation without executing notebooks. Use the separate
  documentation environment described in `docs/requirements.txt`; the course environment does not need it.
- Fixed Python 3.10 release-config parsing and synchronization of executable script permissions.

### New modules included in v1.0.0

**After updating, install two course components and fetch one more dataset, each once:**
- MTUQ, for module M53: `bin/sgtl-install mt` (dry run: the plan), then `bin/sgtl-install mt --apply`. M53 also
  runs PyFK in the small environment that you installed for v0.5.0 (`bin/sgtl-install pyfk --apply`).
- Elastic_stresses_py, for module M54: `bin/sgtl-install coulomb`, then `bin/sgtl-install coulomb --apply`. The
  first run of M54's Part 6 asks the USGS and ISC earthquake services for the Gyeongju mechanisms over the internet
  and keeps their answers in a file, so a rerun needs no network.
- The Gokseong records, for module M60: `bin/sgtl data fetch gokseong2018` (dry run: the plan), then the same with
  `--apply` (about 340 MB with your own STP account: seven earthquakes of 8 March 2018 UTC), then
  `bin/sgtl data verify gokseong2018`.

`bin/sgtl doctor` and `bin/sgtl pq check` show whether everything is in place. Then restart the Jupyter kernel
"SGTL (Python 3.12)" so that it loads the new version of the course package.

### Added
- Module M53 (moment-tensor inversion): a weighted least-squares inversion for a moment tensor with data gaps and a
  deviatoric constraint, tested over many noise draws on a made-up network; a misfit budget under the L2, L1 and
  hybrid norms that shows which traces write the answer; the best time shift within a bound; lune coordinates and
  the double-couple planes of a tensor; an amplitude check of the PyFK Green's functions against the Sangju
  records, then your least-squares tensor of the Sangju mainshock; and MTUQ run for the same earthquake with
  windows from your own picks: once, again unchanged, then with another misfit norm, compared with KIGAM's
  mechanism, your SKHASH result of M51 and your least squares, and judged by stated rules.
  MTUQ runs on one core, without MPI.
- Module M54 (Coulomb stress transfer): a stress change resolved onto a receiver fault (shear, normal stress, pore
  pressure and the Coulomb change) with the definitions of Elastic_stresses_py; one rectangular fault written in
  that program's input format and in pyrocko's Okada code, which use different reference points and argument
  orders, and the stress of the two compared; fault size and slip from the moment and a stress drop next to an
  empirical scaling relation; a rotation test for the share of aftershocks in areas where the Coulomb change is
  positive; and the 2016 Gyeongju foreshock and mainshock in Elastic_stresses_py with the KMA aftershocks, run
  again unchanged, then with another friction. Part 7 asks, with numbers, whether the method can be used for the
  small Suncheon earthquakes.
- Module M60 (a full run and your project plan): a preflight check that you write and test on made-up folders; the
  whole chain (staging, picking, location, relocation and mechanisms) through `bin/sgtl pq` on the Gokseong
  earthquakes, each heavy step after a dry run and a passed preflight (about 15 minutes on 3 cores; never more
  than 4 cores on the shared server); one table of results with the uncertainty of every location and the quality
  of every mechanism; an unchanged rerun and one changed setting; and the start of your research project on the
  Suncheon earthquakes: a data inventory, testable claims from the published Suncheon study, and an analysis plan
  with frozen criteria.
- All three are delivered unexecuted; start them with `bin/sgtl new M53` and so on. M53 reads your Sangju
  download of M03, your manual picks of M20 (task 5) and your SKHASH run of M51 (task 5), and asks you to paste
  your `moment_tensor` and `magnitude_moment` of M52 and your `kagan_angle` of M51 into its notebook; M54 asks for
  your `fault_vectors` of M50 and your `magnitude_moment` of M52; M60 asks for your `EARTH_RADIUS_KM`,
  `haversine_km` and `kst_to_utc_id` of M01. When something a module reads is missing, it stops with a message that
  says what to finish first.
- `bin/sgtl new project`: copies the research-project templates of `templates/project/` (README, analysis plan,
  criteria, claims table, lab book, report and talk outline) into `project/`. It never overwrites a file that is
  already there, and it records the SHA-256 fingerprint of each copied template in `project/.sgtl/templates.json`.
  M60 task 6 starts from this folder.
- Two optional explorers: E14 in M53 (`st.widgets.mt_norm_explorer`) runs a small moment-tensor grid search on
  made-up records while you change one station's gain, the misfit norm or leave that station out, and shows each
  station's share of the misfit with your own budget function; E10 in M54 (`st.widgets.coulomb_explorer`) maps
  your own shear, normal and Coulomb stress changes around a slipping rectangle for the rake, slip, receiver fault,
  friction and Skempton coefficient under the sliders. As before, an explorer never does a task for you.
- Glossary terms and references for M53, M54 and M60.

### Changed
- M00 task 4 now accepts a remote address of the form `ssh://git@ssh.github.com:443/owner/name.git` (ssh over
  port 443, for networks that block port 22). It reads addresses with the same code as `bin/sgtl submit`.
- The course map in `README.md` and `docs/curriculum.md` now describes M53, M54 and M60 as they are, and the list of
  explorers names E10 and E14.

## v0.5.0 — the focal sphere, mechanisms from first motions and synthetic seismograms

**After updating, install the PyFK environment once** (module M52 needs it): `bin/sgtl-install pyfk` (dry run: the
plan), then `bin/sgtl-install pyfk --apply` (about a minute). It makes the small Python 3.9 environment
`~/sgtl/envs/sgtl-pyfk` in which PyFK runs; it is not a Jupyter kernel, and the course environment is unchanged.
Module M51 runs SKHASH from the course tools that you installed for v0.4.0 (`bin/sgtl-install tools`);
`bin/sgtl pq check` shows whether they are in place. Then restart the Jupyter kernel "SGTL (Python 3.12)" so that it
loads the new version of the course package. There is nothing new to fetch: the three new modules use your Sangju
download of M03.

### Added
- Module M50 (the focal sphere): strike, dip and rake turned into the fault normal and the slip vector in
  north-east-down coordinates, and how the up-south-east order of the Global CMT catalog and ObsPy differs; the
  auxiliary plane and the P and T axes, tested against ObsPy and Pyrocko; rays on a lower-hemisphere equal-area net,
  with upward rays at the opposite point; takeoff angles from your own ray tracing of M30, first arrivals that are
  head waves included; your Sangju first motions of M20 on the net next to KIGAM's published mechanism; and ObsPy's
  beachball drawn unchanged, then with the other nodal plane. Before you code, you solve two hand exercises of the
  NMSOP-2 manual on a printed net: `docs/figures/equal_area_net.pdf` (print it on A4 at 100 %, without scaling).
- Module M51 (mechanisms from first motions): the polarities that a mechanism predicts and a weighted polarity
  misfit; a grid search over strike, dip and rake that returns the best and the acceptable mechanisms, tested on
  made-up polarities with some readings flipped; the Kagan angle between two mechanisms; families of acceptable
  mechanisms; SKHASH run through `sgtl pq` (a dry run first) on the PocketQuake cluster of your M21 picks, next to
  your grid search on the same polarities and to KIGAM's mechanism of the mainshock; and an unchanged rerun, then
  polarities only, with a measurement of what the S/P amplitude ratios that PocketQuake hands to SKHASH contain.
  Its SKHASH runs use one core and up to about 9 GB of memory for a few minutes each.
- Module M52 (synthetic seismograms): the moment tensor of a double couple in north-east-down and up-south-east
  coordinates; seismic moment M0 and moment magnitude Mw both ways; the P, SV and SH radiation patterns; a
  far-field synthetic in a whole space, compared with PyFK at several distances; a colleague's PyFK call to predict,
  measure and test against PyFK's code; and PyFK synthetics of the 2019 Sangju mainshock from KIGAM's mechanism next
  to your response-corrected, band-passed records (shape, time shift and amplitude ratio, also as a change of moment
  magnitude), rerun unchanged, then with velocity model kim2011. The notebook runs PyFK in its own environment through the course package
  (`sgtl_tutorial.pyfk_runner`): plain numbers go in, plain files come back, each checked by its SHA-256
  fingerprint. It runs on one core.
- All three are delivered unexecuted; start them with `bin/sgtl new M50` and so on, in order. M50 reads your M20
  first motions and uses your M30 and M31 results; M51 starts from your M21 PocketQuake cluster and your M32
  locations and asks you to paste your `fault_vectors` of M50 into its notebook; M52 asks you to paste your
  `equal_area` of M50 and your `xcorr_lag` of M41 into its notebook. When something a module reads is missing, it
  stops with a message that says what to finish first.
- Three optional explorers: E13 in M50 (`st.widgets.focal_sphere_fitter`) lets you fit a fault plane to first
  motions by hand, with your own net, agreement, P and T axes and auxiliary plane; E8 in M51
  (`st.widgets.beachball_explorer`) shades a beachball under strike, dip and rake sliders with your own predicted
  polarities and shows your misfit and the stations it gets wrong; E12 in M52 (`st.widgets.radiation_explorer`)
  draws your P, SV and SH radiation patterns for the mechanism under the sliders. All three place points with your
  `equal_area` of M50 (pass it as `project=`); as before, an explorer never does a task for you.
- `bin/sgtl submit MXX`: hands in a finished module. It is a dry run by default; with `--apply` it runs your work
  notebook from the first cell to the last (one core, low priority, at most 120 minutes), records the run with the
  SHA-256 fingerprints of what it wrote, commits it on a new branch of your private copy and opens a pull request
  for your mentor. It pushes only to a private copy: it stops before the run unless every address that `origin`
  pushes to is a GitHub repository that GitHub reports as private (it asks with `gh`, so log in with
  `gh auth login` first), and it never pushes to the public course repository, however its address is written.
  Your own branch and files stay as they are, and a run that fails commits nothing. Details:
  [docs/how_this_tutorial_works.md](docs/how_this_tutorial_works.md).
- `bin/sgtl oral [MXX] --salt WORD`: picks three code cells of tasks you have passed for the weekly oral check
  ("explain this cell"), seeded by the date, your name and a word your mentor says at the meeting (required, at
  least 6 characters, so nobody can know the cells in advance), and logs the choice in `work/.sgtl/oral.jsonl`
  with a fingerprint of the word.
- Glossary terms for M50, M51 and M52.

### Changed
- Two report values are now checked from file fingerprints: M21 task 4 and M32 task 4 take `fingerprints` (the
  SHA-256 of every file of the first run and of the rerun) in place of `identical`, and the check works out itself
  which files are the same. M32 task 4 is now checked with `st.check("M32-T4", answer=rerun_report)`, with your
  function under `differ`. If you have already started M21 or M32, `bin/sgtl diff M21` and `bin/sgtl diff M32` show
  the change.
- M21: the examples in task 2's Contract and in two check messages now use a made-up station code and a made-up
  event id.
- The course map in `README.md` and `docs/curriculum.md` now describes M50, M51 and M52 as they are, and the list of
  explorers names E8, E12 and E13. `docs/git_workflow.md` and `docs/how_this_tutorial_works.md` describe
  `sgtl submit` and `sgtl oral`.
- "How to cite" in `README.md` names version 0.5.0.

## v0.4.0 — locating earthquakes, HYPOINVERSE, relative relocation and detection

**After updating, there is nothing new to install** if you set up v0.3.0: the new modules use the course tools
(`bin/sgtl-install tools`: PocketQuake, HYPOINVERSE and HypoDD) and the PhaseNet weights
(`bin/sgtl-install seisbench`), and the course environment is unchanged. `bin/sgtl pq check` shows whether the tools
are in place (HYPOINVERSE, ph2dt and hypoDD among them) and `bin/sgtl doctor` whether the weights are; then restart
the Jupyter kernel "SGTL (Python 3.12)" so that it loads the new version of the course package. For module M22
only, fetch the three hours of records `sangju2019_hours` with your STP account:
`bin/sgtl data fetch sangju2019_hours` (dry run: the plan), then the same command with `--apply`.

### Added
- Module M31 (locating an earthquake): a grid search over the hypocenter and Geiger's method (damped least squares
  with the Jacobian of the travel times), both tested on a made-up earthquake whose position you know; the
  covariance matrix, the standard errors and the correlation of depth and origin time, confirmed with a Monte
  Carlo test of your own locator; the Sangju mainshock of 21 July 2019 located from your own M20 picks with the
  first arrivals of your M30 functions (never the Moho head waves Pn and Sn), next to the KMA catalog; a depth
  scan of the 2018 Sangju earthquake with and without the station nearest to it; and phase lines that you write
  for HYPOINVERSE, which you run with the commands of PocketQuake's location stage (printed next to PocketQuake's
  own), rerun unchanged, and then run with one setting changed.
- Module M32 (HYPOINVERSE through PocketQuake): PocketQuake's location stage run through `sgtl pq` (a dry run
  first) on the cluster of your M21 picks, and the SHA-256 fingerprints of the run log that show which files a run
  wrote; HYPOINVERSE's archive file read by its fixed columns, checked against its summary file; its locations
  matched with the KMA catalog and with your M31 location; an unchanged rerun, then velocity model kim2011 in
  place of kim1983; and stations whose residuals are early or late, and what a station delay can and cannot hold.
- Module M41 (relative relocation): catalog differential times for pairs of earthquakes, checked against HypoDD's
  file `dt.ct`; the lag between two waveforms by cross-correlation, to a fraction of a sample, and your
  differential times on the Sangju records next to PocketQuake's; the double-difference system G m = d, solved
  with damping and a fixed centroid and iterated to convergence; the Sangju earthquakes relocated with your own
  functions, each phase only at the stations inside its crossover distance for the deepest earthquake above the
  boundary at 15 km (from your M30 functions), and with HypoDD through PocketQuake; an unchanged rerun, a bootstrap of HypoDD's result with two
  seeds, and how to tell from the run log which run wrote a result file. Its PocketQuake runs use 3 cores (never
  more than 4 on the shared server); the longest, the cross-correlation stage, takes about 8 minutes.
- Module M22 (detecting earthquakes, a stretch module): network coincidence of per-station triggers, a normalized
  cross-correlation, a detection threshold from the median absolute deviation (MAD), a relative magnitude from
  amplitude ratios, template matching on the three hours `sangju2019_hours` with a null test, and an associator
  that groups the picks of a pretrained PhaseNet into earthquakes (an unchanged rerun, then one setting changed).
  It runs on one core. Its practice records with known answers come from the new course module
  `sgtl_tutorial.synth_detect`.
- All four are delivered unexecuted; start them with `bin/sgtl new M31` and so on. Do them in order: M31 reads your
  M20 picks and your M30 travel-time functions; M32 locates the PocketQuake cluster of your M21 picks and reads
  your M31 results; M41 starts from the locations of M32 and uses your M30 travel-time functions. M22 reads your M20 picks and uses your M21 and M30
  functions. When something a module reads is missing, it stops with a message that says what to finish or fetch
  first.
- Four optional explorers: E5 in M31 (`st.widgets.misfit_explorer`) draws the misfit of your own grid search in map
  view and in a depth section, with stations left out as you choose, and your Wadati line; E6 in M41
  (`st.widgets.lag_explorer`) makes a wavelet and a shifted copy under a filter band and noise, and shows the lag
  that your cross-correlation finds next to the true shift; E7 in M41 (`st.widgets.dd_toy`) puts a made-up cluster
  under pick errors and station delays and shows absolute positions next to the relative positions from your own
  double-difference functions; E11 in M22 (`st.widgets.detection_explorer`) shows your threshold and detections on
  the network cross-correlation next to the peaks on the null records. As before, an explorer never does a task
  for you.
- Glossary terms and references for M22, M31, M32 and M41.

### Changed
- The course map in `README.md` and `docs/curriculum.md` now describe M22, M31, M32 and M41 as they are, and the
  list of explorers names E5, E6, E7 and E11.
- "How to cite" in `README.md` names version 0.4.0.

## v0.3.0 — picking arrivals, deep-learning pickers and travel times

**After updating, update the course environment and add the PhaseNet weights once:**
`bin/sgtl-install env seisbench --apply`. The environment moves to SeisBench 0.11.7 (see Changed), and the new
component `seisbench` puts the weights that module M21 needs into `~/sgtl/seisbench`. Then restart the Jupyter kernel
"SGTL (Python 3.12)". No rebuild is needed.

### Added
- Module M20 (picking arrivals: an STA/LTA ratio and a two-threshold trigger, onset times with the Akaike
  information criterion, how band-pass filters move automatic picks, P and S picks by hand with an uncertainty and
  a first-motion polarity, the signs of each station's gains next to your polarities in a table by azimuth, your
  automatic picker against your own picks over a grid of settings, and ObsPy's `pk_baer` picker as a production
  tool: what each setting does, an unchanged rerun, then one setting changed), module M21 (deep-learning pickers:
  picks from a probability curve, two pretrained PhaseNet models in SeisBench, PocketQuake's picking stage run
  through `sgtl pq`, and a table of first motions for focal mechanisms) and module M30 (travel times in a layered
  crust: direct waves by shooting, head waves as a travel-time idea that is never used for locating, the Wadati
  diagram from your own picks, residuals of two published velocity models against each model's first arrival, the
  earliest of the direct wave and the head waves, and TauP as a production tool). All three work on the Sangju
  earthquake of 21 July 2019 from your M03 download and are delivered unexecuted; start them with
  `bin/sgtl new M20` and so on. Do M20 first: M21 and M30 read your M20 picks (`work/picks/M20_manual_picks.csv`).
  M21 runs PocketQuake on one CPU core and needs the components `tools` and `seisbench`.
- Three optional explorers: E2 in M20 (`st.widgets.phase_picker`) is a picker for P and S: click on a record (or
  type a time), give the uncertainty and the polarity, and "Save" writes your picks to the file that M21 and M30
  read; E3 in M20 (`st.widgets.stalta_tuner`) shows your STA/LTA ratio and your triggers under sliders; E4 in M30
  (`st.widgets.traveltime_explorer`) draws your direct-wave and head-wave travel times while you change the layers
  and the source depth. As before, an explorer never does a task for you, and the picker never chooses a pick.
- Installer component `seisbench` (`bin/sgtl-install seisbench`): the PhaseNet weights `stead` and `original`
  (version 2) for SeisBench, every file pinned by its SHA-256 checksum in `install/checksums.txt`, in
  `~/sgtl/seisbench` (about 2 MB). It sets `SEISBENCH_CACHE_ROOT` in `~/sgtl/tools/env.sh` and in the Jupyter
  kernel, so SeisBench reads these files and downloads nothing by itself, and its check-up runs both models on a
  made-up record. Like the other components, it is a dry run without `--apply` (details: `install/README.md`).
- `bin/sgtl doctor` has a new line, "SeisBench PhaseNet weights": PASS when the four files are in place and match
  their checksums, otherwise WARN with the command that fixes it.
- A new check result, `runtime-name`: a function fails when it builds the name of a module or an attribute while it
  runs, runs code given as text (`eval`, `exec`, `compile`), looks names up with `globals()`, `vars()`, `__dict__`
  or `sys.modules`, changes where imports come from or loads code from a file or from data (`sys.path`, `pickle`,
  `yaml.load`), or was itself made with `exec`. The message asks you to write the names out in full.
- Glossary terms and references for M20, M21 and M30.
- Dataset `sangju2019_hours` in `data/manifests/stp_datasets.yaml`: three hours of continuous records (one hour
  before to two hours after the Sangju ML 3.9 earthquake of 21 July 2019) from the broadband and short-period
  stations within 50 km, about 100 MB. The detection module M22 uses it; it arrives in a later version.

### Changed
- `bin/sgtl data fetch`: the size estimate of the dry run now grows with the length of the records, so long records
  are no longer underestimated.
- M03 Part 6 said that a negative stage gain in the station metadata means that the channel records the ground
  motion upside down. For the Sangju records this is not so. Eleven broadband channels of the Sangju ML 3.9
  earthquake have a negative first-stage gain, yet the same files store a positive overall sensitivity. On all
  eleven the first motion goes the same way as on the accelerometer at the same site (whose gains are positive)
  and on neighbouring stations at nearly the same azimuth, and the same way that KIGAM's published mechanism
  predicts. M03 now shows this disagreement and lets the records decide: take first-motion polarities from the
  counts. If you have already started M03, `bin/sgtl diff M03` shows the change.
- The library check of `st.check` (the part that refuses a ready-made function where a task asks you to write your
  own) also catches the same step done another way: a method such as `Trace.trigger`, a twin such as
  `np.ma.polyfit`, a module reached through another name, a list or a helper function. M01 tasks 1 and 4 now also
  refuse `obspy.taup` and `pyrocko`.
- M10 task 1: the example in the Contract is now a made-up file, with a made-up date and pick time. The rule it
  shows is the same: `a` counts from the reference time. `bin/sgtl diff M10` shows the change.
- The course environment pins SeisBench 0.11.7 instead of 0.11.0: with 0.11.0, `import seisbench.models` failed
  unless the extra package xdas was installed.
- The Jupyter kernel also sets `SEISBENCH_CACHE_ROOT=~/sgtl/seisbench`, and `bin/sgtl-install tools` writes the
  same line into `~/sgtl/tools/env.sh`.
- The glossary's "Terms by module" and the reading list now list every term and reference that a module's header
  names; some terms of M03 and M10 were missing.
- `st.data.velocity_model` (and `src/sgtl_tutorial/data.py`): the documentation now names the columns as they are in
  the files (`top_km`, `vp`, `vs`).

## v0.2.0 — waveform data, seismograms, earthquake catalogs and statistical seismology

**After updating, rebuild the course environment once:** `bin/sgtl-install env --apply --rebuild`. PyTorch now
comes from conda-forge instead of the pip wheel (see Changed), and a rebuild is the clean way to swap it; it also
rewrites the Jupyter kernel with one new setting.

### Added
- Module M03 (getting seismic data: STP, stations, time windows, responses) and module M10 (seismograms: reading,
  filtering, spectra, record sections), both on the Sangju earthquakes that you fetch from STP with your own
  account, and module M04 (earthquake catalogs: read, clean, look) and module M05 (statistical seismology: b-value,
  completeness, aftershock decay). All are delivered unexecuted; start them with `bin/sgtl new M03` and so on.
  M04's two optional downloads from USGS ComCat need the internet; without it the notebook says so and goes on.
  Where a check uses real data (M03 task 5, M04 task 4, M10 task 5), you hand in your functions together with your
  answer: the check first runs them again on made-up cases, then works with what your own functions give on the
  real records, and it never shows a value of its own. M05 task 6 takes your own choices of `mc`, `dmc`,
  `t_start` and `t_end` (there are no defaults).
- `bin/sgtl data` (`list`, `fetch`, `verify`): the STP waveform datasets of `data/manifests/stp_datasets.yaml`,
  fetched into `~/sgtl/data/` with your STP account and the STP program from your mentor (kept in `~/.sgtl/`,
  never in the repository). `fetch` is a dry run unless you add `--apply`; `verify` checks file counts, damaged
  files and SHA-256 fingerprints. The large dataset of the research project also needs `--large`. The STP program
  gets only a short list of environment variables, so Perl or loader settings in your shell (`PERL5OPT`,
  `PERL5LIB`, `LD_PRELOAD`) never reach it.
- Two optional explorers (sliders over a figure, not checked): E9 in M05 (`st.widgets.fmd_explorer`) draws the
  frequency-magnitude distribution for the Mc and bin width you choose, and E1 in M10 (`st.widgets.filter_bench`)
  is a filter bench that shows a record and its amplitude spectrum as you change the corners, the order and
  zero-phase or causal. An explorer never does a task for you: the counts, b-value, Mc and spectrum it shows come
  from your own functions.
- `bin/sgtl doctor` has a new line, "numpy + PyTorch + PyGMT in one process": it loads the three together in a
  separate test process and draws a small map, so a clash of math libraries shows up as a FAIL with its fix
  instead of a notebook kernel that dies.
- `bin/sgtl pq` (`check`, `stage`, `run`, `bootstrap`): PocketQuake on a dataset you fetched; `stage`, `run` and
  `bootstrap` are dry runs unless you add `--apply`.
- Installer components `tools` (HYPOINVERSE, HypoDD with the lab patch, PocketQuake v1.16.1, EQNet with PhaseNet+
  weights, SKHASH), `metadata` (KS and KG station metadata from StationMetadata by Byeong-Seok Ahn, PKNU), `data`
  (your STP files and the course's waveform datasets), `pyfk` (the PyFK environment), `mt` (MTUQ, with seisgen
  and seisclient, two small packages that MTUQ's `open_db` imports for every Green's-function format) and `coulomb`
  (Elastic_stresses_py). Each is a dry run without `--apply` and ends with a short check-up. M03 and M10 need
  `metadata` and `data` (and `tools`, which `data` uses to download); install the others when a module asks you
  to (details and disk sizes: `install/README.md`).
- Glossary terms and references for M03, M04, M05 and M10.

### Changed
- The course environment takes PyTorch 2.6 from conda-forge (the CPU build with OpenBLAS) instead of the pip
  wheel, which loaded the system's C++ library and then clashed with conda's.
- The course environment no longer installs nbmake: nothing in the course uses it, and its package pulled in an
  old pydantic and a `pip check` complaint. The rebuild above removes it.
- The Jupyter kernel also sets `NUMBA_NUM_THREADS=1` (one CPU core for numba, which MTUQ uses).
- A check must judge your own work: `st.check` now gives FAIL (`checker-internals`) for every kind of task,
  including those where you hand in a number, a table or a figure, when your notebook session imported, called
  or copied the checkers' own code (`sgtl_tutorial.checkers`), or read one of its files. The message says where;
  delete that code, restart the kernel, run your cells again from the top and check again. Checks on real data
  never show an expected value or the size of your error. If a check says ERROR because its guard could not
  start, nothing was counted: restart the kernel and run your cells again.
- Hints 2 and 3 open as before (after one and two failed checks). `st.checks.task_spec` now shows only the hints
  you have opened and the failure messages your checks have reported, and `checks/checks.json` keeps the others
  encoded.
- M01 task 5: the note after the Explain prompt gave the cause of the one-hour mystery away. It is gone from the
  notebook; talk it over with your mentor after you have written your answer (`bin/sgtl diff M01` shows the
  change if you have already started M01).
- M02 task 5: on the real catalog the check now tests properties of your own counts (every year once, whole
  numbers, never fewer events inside a larger circle) instead of counting the catalog itself; the made-up catalog
  with events at known distances is unchanged.
- `data/catalogs/README.md`: the section on magnitudes near ML 2.0 now points to module M04 instead of giving the
  result away.
- `data/manifests/stp_datasets.yaml` is no longer a placeholder: it lists the datasets that `bin/sgtl data` fetches,
  with what a complete download looks like.
- `st.synth.gr_magnitudes` draws its made-up magnitudes in a different way (same distribution), so practice data
  in M01 and M02 checks differ from v0.1.0. Checks you passed stay in your progress record.
- `bin/sgtl-install --help` and `install/README.md` list every component as available.

## v0.1.0 — first release

### Added
- Modules M00 (start here: server, terminal, git, install), M01 (Python for earthquake catalogs) and
  M02 (figures and maps), delivered unexecuted. Later modules arrive in later releases.
- The `sgtl_tutorial` helper package: predictions, checks, hints, progress, server-safe defaults and house style.
- `bin/sgtl` (`doctor`, `new`, `status`, `diff`), `bin/sgtl-install` (course environment),
  `bin/sgtl-lab` (JupyterLab on the shared server), `bin/make-private-copy` and `bin/update-from-upstream`.
  The tools that install software, start or stop JupyterLab, change your git setup or copy files into your home
  folder are dry runs unless you add `--apply`; `bin/sgtl new` acts at once, because it only copies a module into
  `work/` and never overwrites a file.
- Student documents in `docs/`: setup (English and Korean), how the tutorial works, AI-use policy, git workflow,
  server manners, data policy, troubleshooting, curriculum, reading list and glossary.
- Glossary of technical terms with Korean equivalents (`glossary/glossary.csv`) and a verified reference list
  (`references/references.yaml`).
- Licenses: MIT for code, CC BY 4.0 for text and figures; KMA catalog subsets under KOGL Type 1.
