# 문제 해결

**English:** [troubleshooting.md](troubleshooting.md)

먼저 `bin/sgtl doctor`를 실행하세요. 환경, 커널, 스레드 제한, 폴더를 점검하고 문제마다 할 일을 알려 줍니다. 한
문제에서 30분 동안 막혔나요? 과제라면 먼저 힌트 1(`st.hint("MXX-Tn", 1)`)을 실행하세요. 그래도 막히면 멘토에게
묻거나 **불편 보고(friction report)**를 여세요(GitHub → Issues → New issue → Friction report). 비밀번호, 토큰,
토큰이 붙은 JupyterLab 주소는 절대 붙여 넣지 마세요. SeisComP 창의 문제는
[따로 정리되어 있습니다](seiscomp_gui.md#when-something-goes-wrong).

## 접속

**Windows에서 `ssh`를 "인식할 수 없다"고 하나요?** OpenSSH 클라이언트를 설치합니다: 설정 → 시스템 → 선택적 기능
([설치 안내](setup_ko.md) 1단계).

**`Connection timed out` 또는 `Connection refused`가 나오나요?** 주소가 틀렸거나, 서버가 받아 주는 네트워크 밖에
있습니다. 주소를 확인하고, 학교 VPN이 필요한지 멘토에게 물어보세요.

**`Permission denied (publickey,password)`가 나오나요?** 사용자 이름이나 비밀번호가 틀렸습니다. 비밀번호는
대소문자를 구분하며 입력하는 동안 보이지 않습니다.

**`WARNING: REMOTE HOST IDENTIFICATION HAS CHANGED`가 나오나요?** 멈추세요. 계속하지 말고 멘토에게 알리세요.

## 설치

**`bin/sgtl-install: No such file or directory`가 나오나요?** 저장소 폴더 안에 있지 않습니다: `cd ~/sgtl/tutorial`.

**`bin/` 스크립트를 실행할 때 `Permission denied`가 나오나요?** bash로 실행합니다: `bash bin/sgtl-install`.

**내려받기가 실패하나요?** 같은 명령을 다시 실행합니다. 같은 단계에서 또 실패하면 출력의 마지막 20줄을 불편 보고에
붙입니다.

**`Disk quota exceeded`가 나오나요?** `du -sh ~/sgtl/*`가 무엇이 큰지 보여 줍니다. 내가 만들지 않은 것을 지우기
전에 멘토에게 물어보세요.

**`bin/sgtl doctor`가 WARN 줄을 보여 주나요?** [설치 안내](setup_ko.md) 6단계의 예상 경고 목록과 비교하세요. 새로
설치했을 때는 그 경고가 정상입니다. 목록에 없는 WARN과 모든 FAIL은 멘토에게 보여 주세요.

**`gh: command not found`가 나오나요?** JupyterLab 안의 터미널(File → New → Terminal)을 쓰세요. 이 터미널은 과정
프로그램을 찾습니다. `ssh`로 여는 터미널을 위해서는 `cd ~/sgtl/tutorial && bin/sgtl-install shell --apply`를 한 번
실행한 뒤 `source ~/.bashrc`를 실행하세요([설치 안내](setup_ko.md) 7단계).

## JupyterLab과 터널

**브라우저가 `127.0.0.1:<port>`에서 "사이트에 연결할 수 없음"이라고 하나요?** 터널이 닫혔거나 다른 포트를 씁니다.
터널 창을 열어 두세요. `ssh -L` 명령과 주소의 포트는 `sgtl-lab`이 출력한 번호여야 합니다.

**터널이 `bind: Address already in use`라고 하나요?** 노트북 PC의 무언가(흔히 예전 터널)가 그 포트를 씁니다. 예전
터널 창을 닫거나 다른 로컬 포트를 쓰세요: `ssh -N -L 28888:127.0.0.1:<port> <your_id>@<server>`, 그다음
`http://127.0.0.1:28888/lab`을 엽니다.

**`sgtl-lab`이 포트가 이미 쓰인다고 하나요?** 예전 JupyterLab이 아직 돌고 있거나 다른 사용자가 그 포트를 씁니다.
`bin/sgtl-lab --help`를 보세요.

**JupyterLab이 토큰을 묻나요?** 서버 터미널에서 `~/sgtl/envs/sgtl/bin/jupyter server list`를 실행합니다.
`token=` 뒤의 글자(빈칸 전까지)를 입력 칸에 복사하거나, 출력된 주소 전체를 엽니다([설치 안내](setup_ko.md) 9단계).

**커널 "SGTL (Python 3.12)"가 없나요?** `bin/sgtl doctor`를 실행하고, 커널이 없다고 하면
`bin/sgtl-install --apply`를 다시 실행합니다.

**"Kernel restarting"이 나오거나 커널이 죽나요?** 서버 터미널에서 `bin/sgtl doctor`를 실행합니다.
numpy/PyTorch/PyGMT 점검이 실패하면 수학 라이브러리가 맞지 않는 것입니다. 멘토와 함께 그 안내대로 다시
만드세요. 아니면 메모리 제한을 확인하고, 자료를 덜 읽고, 커널을 다시 시작하세요.

**모든 것이 느린가요?** `uptime`과 `free -g`를 확인하고([서버 사용 예절](server_manners.md)), 쓰지 않는 커널을
끄세요.

**PyGMT가 GMT 라이브러리나 버전 오류를 내나요?** SGTL 커널을 쓰고 있지 않습니다. 커널을 바꾸세요.
`bin/sgtl doctor`가 GMT 버전을 알려 줍니다.

**Helvetica가 없다는 경고가 나오나요?** 괜찮습니다. 그림은 비슷한 글꼴로 그려집니다.

**뒤 모듈에서 `NameError`가 나오나요?** 먼저 parameters 셀과 setup 셀을 실행하세요. 메시지에 이전 함수 이름이
나오면, 점검을 통과한 내 함수를 그 상수, 도우미와 함께 표시된 셀에 붙여 넣고 실행합니다.

**이전 모듈에서 만든 파일이 없나요?** [수업 안내](notebooks/README.md)에 그 파일을 만드는 수업이 적혀 있습니다. 그
과제를 끝내고 출력을 저장하세요. 다른 파일 이름을 골랐다면 다음 모듈의 parameters 셀에서 바꿉니다.

**코드는 실행되는데 그림이 안 나오나요?** 코드 셀에서 다음을 실행한 뒤 그림을 그리는 셀을 다시 실행합니다.

```python
%matplotlib inline
```

`fig.savefig(...)`는 그림 파일만 씁니다. 같은 셀에서 `plt.close(fig)` 전에 `plt.show()`를 쓰고, PyGMT 그림에는
`fig.show()`를 씁니다. 셀이 오류 없이 끝났는지도 확인하세요. 탐색 도구(explorer)의 조작 버튼은 실행 중인 커널이
필요합니다. GitHub의 노트북은 저장된 출력만 보여 줍니다.

<a id="checks"></a>

## 점검

**`NO PREDICTION`이 나오나요?** 과제의 예측 셀(`st.predict(...)`)을 먼저 실행하세요.

**`NOT STARTED`가 나오나요?** 함수가 아직 `NotImplementedError`를 일으킵니다.

**범주 `forbidden-import`로 FAIL이 나오나요?** 이 과제가 금지한 라이브러리를 함수에서 쓰고 있습니다. 방법을 직접
작성하세요.

**다른 범주로 FAIL이 나오나요?** 메시지를 읽으세요. 과제 설명의 예(손으로 확인할 수 있는 예)로 함수를
시험하세요. 그다음 다음 단계의 힌트를 보세요.

**제출할 때 선택된 핵심 과제가 없다고 하나요?** 내 작업 사본이 현재 릴리스나 모듈 번호와 맞지 않을 수 있습니다.
`bin/sgtl diff MXX`가 템플릿의 바뀐 점을 보여 줍니다. 작업을 현재 템플릿으로 옮기는 방법을 멘토에게 물어보세요.
점검 셀은 고치지 마세요.

**선택된 점검이 통과하지 못해 제출이 멈추나요?** 이번 실행의 기록과 점검 출력을 읽으세요. 예전 PASS는 이번 실행을
대신하지 못합니다. 과제를 고치고 노트북을 저장한 뒤 다시 제출하세요.

## Git

**pre-commit 훅이 커밋을 거부하나요?** 메시지를 읽으세요. 커밋에서 파일을 빼려면:
`git reset -q HEAD -- <file>`.

**`git push`가 거부되나요(non-fast-forward)?** GitHub에 내 사본에 없는 커밋이 있습니다(예: 병합된 풀 리퀘스트).
`git pull --no-rebase --no-edit`를 실행한 뒤 다시 푸시하세요. 충돌(conflict)이 보고되면 멈추고 멘토에게 물어보세요.
강제 푸시(force-push)는 절대 하지 마세요.

**`bin/update-from-upstream`이 충돌을 보고하나요?** 멈추고 멘토에게 물어보세요.

**`git commit`이 내가 누구인지 묻나요?** `user.name`과 `user.email`을 설정합니다([설치 안내](setup_ko.md) 7단계).
