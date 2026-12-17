# 이 튜토리얼의 진행 방식

**English:** [how_this_tutorial_works.md](how_this_tutorial_works.md)

M00을 마친 뒤 이 문서를 읽으세요. 모든 노트북의 구성, 과제의 다섯 단계, 제출 방법을 설명합니다.

## 모듈

과정은 M00부터 M60까지 이어지는 **모듈**로 이루어집니다. 모듈 하나가 Jupyter 노트북 하나입니다.
`bin/sgtl new MXX`는 모듈을 `work/MXX_slug/`에 한 번 복사합니다. 작업은 이 복사본에서만 합니다. `docs/notebooks/`의
원본은 튜토리얼 소유이며 업데이트 때 바뀝니다. 순서와 미리 준비할 것은 [수업 안내](notebooks/README.md)에 있습니다.

노트북은 머리말(걸리는 시간, 먼저 끝낼 모듈, 새 용어)로 시작합니다. 먼저 실행할 셀이 둘 있습니다.

- **Parameters** 셀은 바꿔도 되는 값을 두는 유일한 곳입니다.
- **Setup** 셀은 `S = st.init("MXX")`를 실행합니다. 서버를 공정하게 나눠 쓰도록 스레드와 메모리를 제한합니다.

## 부(Part)와 한 번의 공부 시간(sitting)

모듈은 여러 **부(Part)**로 나뉩니다. 부 하나가 대략 **한 번 앉아서 하는 공부(sitting)**, 곧 60-90분의 작업이며
핵심 과제는 많아야 하나입니다. 각 부는 영어 **Goal** 줄과 한국어(**한국어**) 줄로 시작합니다. 무엇을 만들고 왜 만드는지 알려 줍니다.

부 안에서는 다음 줄을 찾으세요.

- 시연 셀 위의 짧은 줄은 그 셀을 어떻게 다룰지 알려 줍니다. 실행하고 결과만 보면 되는지, 과제에서 그 코드를 다시
  쓰므로 자세히 읽어야 하는지입니다.
- 시연 셀 아래의 **What to see**(**여기서 볼 것**): 무엇을 봐야 하는지, 올바른 그림이나 숫자가 어떤 모습인지
  알려 줍니다.
- 일부 시연 셀 아래의 **Sample picture**(**예시 그림**): 과정을 만들 때 그 셀의 코드가 실제로 그린 그림을 스크립트가
  저장한 것입니다. 셀을 실행해 비교하세요. 글꼴과 색은 다를 수 있습니다. 주어진 데이터만 쓰는 셀에만 있고, 과제에는 없습니다.
- **Watch out**(**주의**): 사람들이 시간을 많이 잃는 함정입니다.
- **Stop point**(**멈춤 지점**): 한 번의 공부가 끝나는 곳입니다. 저장(Ctrl+S)하고 커밋하세요.

모듈은 **What you learned**(배운 것) 표와 두세 개의 자가 점검 질문으로 끝납니다. 자가 점검은 채점하지 않습니다.

## 과제는 다섯 단계

모든 과제(`MXX-Tn`)는 같은 다섯 단계를 이 순서로 밟습니다. 어떤 과제에는 단계 사이에 셀이 하나 더 있습니다. 예를
들어 설명(Explain) 질문이 쓰는 숫자를 출력하는 시연 셀입니다. 아래 예는 M05의 과제를 줄인 것입니다.

```text
### M05-T3 · Completeness from the peak of the histogram · core · about 60 min

Write `mc_maxc(mags, dm, correction=0.2)`: the center of the bin with the most events, plus `correction`.

Example: 1.0, 1.1, 1.1, 1.2 with `dm` = 0.1 give 1.1 + 0.2 = 1.3.

Not allowed: SeismoStats or `sgtl_tutorial` inside your function.

> **과제 (한국어):** `mc_maxc(mags, dm, correction=0.2)`를 작성하세요. 사건이 가장 많은 구간의 중심에
> `correction`을 더한 값을 돌려줍니다. ...
```

```python
# Before you code: will MAXC + 0.2 be above or below the magnitude where detection is really complete?
# 코딩 전에: MAXC + 0.2는 탐지가 실제로 완전해지는 규모보다 클까요, 작을까요?
st.predict("M05-T3", """

""")
```

```python
def mc_maxc(mags, dm, correction=0.2):
    """Maximum-curvature magnitude of completeness plus a correction.

    mags       : numpy array of rounded magnitudes
    dm         : float, bin width
    correction : float, added to the peak bin
    returns    : float, magnitude of completeness
    """
    # Step 1: ...
    # YOUR CODE HERE
    raise NotImplementedError("M05-T3: write your code here")
```

```python
st.check("M05-T3", func=mc_maxc)
```

```text
**Explain:** <one short question about numbers printed above it> Answer in 1-3 sentences, in English or Korean.
**설명:** <the same question in Korean>
```

1. **읽기.** 과제 설명과 **독스트링(docstring)**, 곧 `def` 아래 따옴표 세 개 안의 글을 읽습니다. 입력, 출력,
   단위가 적혀 있습니다. 한국어 과제 줄은 영어와 같은 내용입니다.
2. **예측.** `Before you code` 질문의 답을 `st.predict`의 따옴표 안에 적고 셀을 실행합니다. 예측이 틀려도
   괜찮습니다. 예측과 결과의 차이에서 배웁니다. 예측을 저장해야 점검이 실행됩니다.
3. **코드 작성.** `# YOUR CODE HERE` 아래의 `raise` 줄 자리에 코드를 씁니다. `# Step` 주석을 따라가세요. 함수
   이름, 인수, 독스트링은 그대로 둡니다. 과제 함수 안에서는 강의 패키지(`st`, `sgtl_tutorial`)나 과제가 금지한
   라이브러리를 쓰지 않습니다. 점검이 이를 거부합니다.
4. **점검.** `st.check` 셀을 실행합니다. 이 셀은 절대 고치지 않습니다. 답을 아는 사례로 함수를 시험해 PASS를,
   또는 이유와 함께 FAIL을 출력합니다.
5. **설명.** Explain 질문 하나에 내 말로 1-3문장으로 답합니다. 숫자는 노트북이 출력한 값을 씁니다.

**힌트.** `st.hint("MXX-Tn", 1)`은 언제든지 다음에 할 구체적인 행동을 알려 줍니다. 2단계 힌트는 점검에 한 번,
3단계는 두 번 실패한 뒤에 열립니다. 힌트를 써도 불이익은 없습니다. `st.reroll("MXX-Tn")`은 새 연습 자료를 뽑습니다.

PASS는 이 사례들에서 내 함수가 기준과 일치한다는 뜻일 뿐, 방법을 이해했다는 증명은 아닙니다. 이해는 설명 답과
매주 구두 점검으로 확인합니다.

## 혼자 공부할 때

- **시간.** 적힌 시간은 영어를 잘 읽는 사람 기준입니다. 1.5배가 걸려도 정상입니다.
- **막히면.** 한 문제에서 30분이 지나면 힌트 1을 실행하세요. 그래도 막히면 멘토에게 물어보세요.
- **한국어로 써도 됩니다.** 예측과 설명 답은 한국어로 써도 됩니다.
- **번역은 허용됩니다.** 과정의 글을 AI 도구로 번역해도 됩니다. 용어는 [용어집](glossary.md)을 기준으로 합니다
  ([AI 사용 규칙](ai_policy_ko.md)).

## 과제 등급과 관문

과제는 **core**(필수), **stretch**(core 다음에 더 깊이), **research**(열린 질문, 점검이 없는 것도 있음)로
나뉩니다. 탐색 도구(explorer)와 *optional* 표시가 있는 셀은 필수가 아닙니다.

**관문(gate)**은 한 주를 마칠 때의 검토입니다. 그 주의 핵심 과제 점검을 모두 통과하고, AI 기록이 빠짐없고, 멘토의
평가 기준표를 채우면 통과합니다. 관문, 평가 기준표, 구두 점검은 [교육 과정](curriculum_ko.md#gates)에, 다른 점검
메시지는 [문제 해결](troubleshooting_ko.md#checks)에 있습니다.

## 커널 재시작, Run All, 선택 셀

커널을 다시 시작하면(Kernel → Restart Kernel) 모든 변수가 지워집니다. 그다음 parameters 셀과 setup 셀을 실행하고,
끝낸 셀을 순서대로 다시 실행하세요. **Kernel → Restart Kernel and Run All Cells**는 선택 셀까지 실행하므로, 선택
셀도 준비되었을 때만 씁니다. 노트북끼리는 변수를 나누지 않습니다. 이전 함수를 붙여 넣으라는 셀에는 점검을 통과한
내 함수를 그 함수가 쓰는 가져오기·상수·도우미와 함께 붙여 넣고 실행합니다.

## AI 기록

AI는 오류, 공식, 개념을 설명하고 과정의 글을 번역해 줄 수 있습니다. 과제 함수, 예측, 설명 답을 AI가 대신 써서는
안 됩니다([AI 사용 규칙](ai_policy_ko.md)). AI를 쓸 때마다 `work/ai_log/MXX.md`에 적습니다. 예측, 점검, 힌트, 다시
뽑기는 `work/.sgtl/progress.jsonl`에 기록되고, `st.progress()`가 이를 표로 보여 줍니다. 멘토는 두 기록을 모두
읽습니다.

## 저장과 제출

Ctrl+S(Mac은 Cmd+S)로 저장하고 멈춤 지점마다 커밋합니다([Git 작업 방식](git_workflow.md)). 핵심 과제의 점검을 모두
통과하고 설명 답과 AI 기록을 다 썼으면 서버 터미널에서 실행합니다.

```bash
bin/sgtl submit M04            # 드라이 런: 내 사본을 점검하고 계획만 보여 줌. 아무것도 실행하지 않음
bin/sgtl submit M04 --apply    # 핵심 과제를 실행하고 기록한 뒤 멘토에게 풀 리퀘스트를 엶
bin/sgtl submit M04 --include-optional    # 심화·연구 과제도 선택함. 계획을 읽은 뒤 --apply 추가
```

`--apply`는 내 노트북의 사본을 **papermill**(브라우저 없이 노트북을 실행하는 프로그램)로 처음부터 실행합니다.
코어 하나로 최대 120분 동안 실행합니다(`--timeout 분`으로 바꿀 수 있음). 끝내지 않은 선택 과제가 있어도 핵심
과제 제출은 막히지 않습니다. 선택된 점검은 이번 실행에서 모두 PASS여야 하며, 예전 PASS는 인정되지 않습니다. 내
노트북 파일은 바뀌지 않습니다.

실행된 사본, 실행 기록, `submission.json`은 `work/submissions/M04/<UTC 시각>/`에 저장됩니다. `submission.json`에는
파일의 **SHA-256 지문**(파일이 1바이트만 바뀌어도 달라지는 코드)이 들어 있습니다. 이 파일들은 내 비공개 사본의 새
브랜치 `submit/M04-<UTC 시각>`에 커밋됩니다. 그다음 **풀 리퀘스트**가 멘토에게 검토를 요청합니다. 셀이 오류로
멈추거나 점검에 실패하거나 시간 제한에 걸리면 아무것도 커밋하지 않습니다. 실행 기록을 읽고 노트북을 고친 뒤 다시
제출하세요.

`bin/sgtl submit`은 비공개 GitHub 사본에만 올리고 공개 강의 저장소에는 절대 올리지 않습니다. `gh auth status`에
로그인되어 있어야 합니다([비공개 사본](git_workflow.md)).
