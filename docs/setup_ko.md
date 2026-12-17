# 설치 안내: 노트북 PC에서 첫 주피터 노트북까지

**English:** [setup.md](setup.md) (영어로 된 같은 단계).

**목표:** 노트북 PC의 브라우저에서 JupyterLab을 열고 첫 주피터 노트북(M00)을 실행합니다.

**준비물:** 노트북 컴퓨터, 서버 계정(사용자 이름, 첫 비밀번호, 서버 주소), 2-3시간. 가능하면 첫날 1-9단계를 멘토와
함께 하세요.

- 단계를 순서대로 따라 합니다. 단계마다 화면을 **성공하면 이렇게 보입니다** 줄과 비교하세요.
- `<your_id>`에는 서버 사용자 이름을, `<server>`에는 서버 주소를 넣습니다. 꺾쇠괄호는 입력하지 않습니다.
- **터미널**은 명령을 입력하는 창입니다. 터미널을 두 개 씁니다. **노트북 터미널**은 노트북 PC에서 명령을
  실행합니다. **서버 터미널**은 서버에 접속한 뒤(2단계) 서버에서 명령을 실행합니다.

## 1. 노트북 PC에서 터미널 열기

- **Windows 10/11(권장):** Windows 키를 누르고 `PowerShell`을 입력해 **Windows PowerShell**을 엽니다. `ssh -V`를
  입력하고 Enter를 누릅니다.
- **macOS:** Cmd+Space를 누르고 `Terminal`(터미널)을 입력한 뒤 Enter를 누릅니다. `ssh -V`를 입력하고 Enter를
  누릅니다.

**성공하면 이렇게 보입니다:** `ssh -V`가 `OpenSSH_for_Windows_9.5` 같은 버전을 출력합니다. Windows가 "인식되지
않습니다"라고 하면 설정 → 시스템 → 선택적 기능 → 기능 추가 → **OpenSSH 클라이언트**를 설치하고 PowerShell을 다시
엽니다.

다른 Windows 프로그램(Xshell, PuTTY)도 쓸 수 있습니다. [부록](#appendix-xshell-or-putty)을 보세요.

## 2. 서버에 접속하기

노트북 터미널에서 입력합니다.

```bash
ssh <your_id>@<server>
```

- 처음 접속하면 `Are you sure you want to continue connecting (yes/no)?`라고 묻습니다. 멘토가 **지문(fingerprint)**,
  즉 서버를 확인하는 화면의 코드를 확인해 준 뒤에만 `yes`를 입력하세요.
- 비밀번호를 입력하고 Enter를 누릅니다. **입력하는 동안 화면에 아무것도 나타나지 않습니다.** 정상입니다.

**성공하면 이렇게 보입니다:** 프롬프트가 내 사용자 이름으로 시작하고 `$`로 끝납니다(예: `<your_id>@...$`). 이 창이
이제 **서버 터미널**입니다. `exit`를 입력하면 접속이 끝납니다.

## 3. 비밀번호 바꾸기

```bash
passwd
```

현재 비밀번호를 한 번, 새 비밀번호를 두 번 입력합니다. 다른 곳에서 쓰지 않는 긴 비밀번호를 쓰세요. 비밀번호는 파일,
주피터 노트북, 커밋, AI 대화창 어디에도 적지 마세요.

**성공하면 이렇게 보입니다:** 비밀번호가 바뀌었다는 줄이 나옵니다. 예:
`passwd: all authentication tokens updated successfully.`

## 4. GitHub 계정 만들고 2단계 인증 켜기

1. 노트북 PC에서 <https://github.com>에 가입합니다(계정이 있으면 건너뜁니다).
2. **2단계 인증(2FA)**을 켭니다. 로그인할 때 휴대폰의 코드로 한 번 더 확인하는 기능입니다. 프로필 사진 → Settings →
   Password and authentication → Enable two-factor authentication을 누릅니다. 휴대폰 인증 앱을 쓰세요.
3. GitHub가 **복구 코드(recovery codes)**를 보여 줍니다. 종이나 비밀번호 관리 앱에 보관하고, 서버에는 두지 마세요.
4. GitHub 사용자 이름을 멘토에게 알려 줍니다.

**성공하면 이렇게 보입니다:** Settings → Password and authentication에 2단계 인증이 켜져 있다고 나옵니다.

## 5. 튜토리얼 내려받기

먼저 홈 폴더에 공간이 있는지 확인합니다. 과정에는 약 25 GB가 필요합니다.

```bash
df -h ~
```

`Avail` 열이 25G보다 작으면 과정 파일을 더 큰 디스크에 두어야 합니다. 어느 디스크를 쓸지 멘토에게 물어보세요(일부 연구실
서버에서는 `/DATA2`입니다). 그다음 clone **전에** 아래 두 경우 중 **하나만** 합니다.

**경우 A: `~/sgtl` 이 아직 없을 때** (새로 시작). 큰 디스크에 폴더를 만들고 링크합니다.

```bash
mkdir -p /DATA2/$USER/sgtl && ln -s /DATA2/$USER/sgtl ~/sgtl
```

**경우 B: `~/sgtl` 이 이미 있을 때** (예: 설치가 실패한 뒤). 큰 디스크로 옮기고 다시 링크합니다. 이미 튜토리얼이 있으므로
아래 clone은 건너뜁니다.

```bash
cd ~ && mkdir -p /DATA2/$USER && mv ~/sgtl /DATA2/$USER/ && ln -s /DATA2/$USER/sgtl ~/sgtl && cd ~/sgtl/tutorial
```

**성공하면 이렇게 보입니다:** `ls -ld ~/sgtl` 에 화살표가 보입니다: `~/sgtl -> /DATA2/<사용자명>/sgtl`. 나머지는 모두 같습니다.
JupyterLab 터미널의 `pwd` 같은 일부 명령은 실제 경로 `/DATA2/<사용자명>/sgtl/...` 을 보여 주는데, `~/sgtl/...` 과 같은 폴더입니다.

그다음 서버 터미널에서 입력합니다.

```bash
git clone https://github.com/seismoseo/SGTL-earthquake-source-tutorial.git ~/sgtl/tutorial
cd ~/sgtl/tutorial
ls
```

`~`는 홈 폴더입니다. 과정의 모든 파일은 `~/sgtl/` 아래에 있습니다.

**성공하면 이렇게 보입니다:** `ls`가 `README.md`, `bin`, `docs` 등을 보여 줍니다.

## 6. 과정 소프트웨어 설치하기

```bash
bin/sgtl-install            # 드라이 런: 모든 단계를 [dry-run] 표시와 함께 보여 주기만 하고 아무것도 바꾸지 않음
bin/sgtl-install --apply    # 실제로 설치함. 보통 10-30분 걸립니다
```

대부분의 과정 명령은 `--apply`를 붙이기 전까지 **드라이 런(dry run)**입니다. 할 일을 출력하기만 합니다.

**성공하면 이렇게 보입니다:** 드라이 런은 `Dry run finished. Nothing was changed.`로, 실제 설치는 `Finished: env.`로
끝납니다.

이제 설치를 점검합니다.

```bash
bin/sgtl doctor
```

줄마다 **PASS**, **WARN**(경고), **FAIL** 중 하나로 시작합니다.

**성공하면 이렇게 보입니다:** 마지막 줄이 `0 FAIL, 4 WARN. Ready.`(또는 `5 WARN`)입니다. 새로 설치하면 아래 경고가
나오는 것이 정상입니다. 뒤의 단계와 모듈에서 없어집니다.

```text
WARN  Thread limits in this shell: NUMEXPR_NUM_THREADS not set to 1-4 (notebooks set them in st.init; for scripts, export them = 1)
WARN  Data folder: ~/sgtl/data missing (run: sgtl-install data)
WARN  SeisBench PhaseNet weights: not found in ~/sgtl/seisbench/models/v3/phasenet (run: bin/sgtl-install seisbench --apply; needed in M21)
WARN  Git hooks: off (run: git config core.hooksPath .githooks)
WARN  Plot font: Helvetica not found; using ...
```

마지막 경고는 Helvetica 글꼴이 없는 서버에서만 나옵니다. 괄호 안의 명령은 지금 실행하지 **마세요**. M00, M03,
M21 모듈에서 합니다. FAIL이나 이 목록에 없는 WARN이 나오면 멘토에게 보여 주세요([문제 해결](troubleshooting_ko.md)).

## 7. 서버를 GitHub 계정과 연결하기

GitHub 명령줄 프로그램 `gh`는 과정 소프트웨어에 들어 있습니다. 첫 줄은 한 번만 실행하면, 이후 여는 모든 서버
터미널이 `gh`(와 과정의 최신 `git`)를 찾게 해 줍니다. 둘째 줄은 지금 이 터미널에 바로 적용합니다.

```bash
cd ~/sgtl/tutorial && bin/sgtl-install shell --apply
source ~/.bashrc
gh auth login
```

화살표 키와 Enter로 답합니다. **GitHub.com** → **HTTPS** → GitHub 자격 증명으로 Git 인증: **Yes** → **Login with
a web browser**. 일회용 코드가 출력되면 Enter를 누릅니다. 브라우저를 열 수 없다고 나와도 서버에서는 정상입니다.
노트북 PC에서 <https://github.com/login/device>를 열고 코드를 입력해 승인합니다.

**성공하면 이렇게 보입니다:** `gh auth status`가 `Logged in to github.com account`와 내 GitHub 사용자 이름을
출력합니다.

그다음 git에 내 이름과 GitHub의 비공개 **no-reply 주소**를 알려 줍니다. 실제 이메일이 공개되지 않게 하기
위해서입니다. GitHub의 Settings → Emails에서 "Keep my email addresses private"를 켜면 이 주소가 보입니다.
`12345678+name@users.noreply.github.com`과 비슷한 모양입니다.

```bash
git config --global user.name "Your Name"
git config --global user.email "<GitHub Settings에 표시된 정확한 no-reply 주소>"
```

**성공하면 이렇게 보입니다:** `git config --global user.email`이 내 no-reply 주소를 출력합니다. 튜토리얼의 비공개
사본은 나중에 M00 모듈에서 만듭니다.

## 8. 서버에서 JupyterLab 시작하기

```bash
bin/sgtl-lab start            # 드라이 런: 무엇을 시작할지 보여 줌
bin/sgtl-lab start --apply    # JupyterLab을 시작함
```

JupyterLab은 **tmux** 안에서 실행됩니다. tmux는 로그아웃한 뒤에도 프로그램이 계속 돌게 해 줍니다.

**성공하면 이렇게 보입니다:** `JupyterLab is running in the tmux session "sgtl-lab" on 127.0.0.1:<port>`. 21234 같은
**포트** 번호를 적어 두세요. 그 아래에 `sgtl-lab`이 터널 명령과 토큰을 찾는 방법을 출력합니다.

## 9. 터널과 브라우저 열기

**SSH 터널**은 노트북 PC의 브라우저가 서버의 JupyterLab에 접속하게 해 줍니다. 노트북 터미널을 **새로** 열고(서버
터미널은 그대로 둡니다) 내 포트 번호로 다음을 실행합니다.

```bash
ssh -N -L <port>:127.0.0.1:<port> <your_id>@<server>
```

**성공하면 이렇게 보입니다:** 비밀번호를 입력한 뒤 아무것도 더 나오지 않습니다. 정상입니다. 이 창이 열려 있는 동안
터널이 열려 있습니다.

이제 JupyterLab의 비밀번호인 **토큰(token)**을 찾습니다. 서버 터미널에서 입력합니다.

```bash
~/sgtl/envs/sgtl/bin/jupyter server list
```

`http://127.0.0.1:<port>/?token=<긴 코드> :: <폴더>` 같은 줄이 나옵니다. `http`부터 토큰 끝까지 복사합니다(뒤의 빈칸과
`::`는 빼고). 노트북 PC의 브라우저에 붙여 넣습니다. 이 주소는 남에게 주거나 이슈, AI 대화창에 붙여 넣지 마세요.

**성공하면 이렇게 보입니다:** JupyterLab이 열립니다. 왼쪽 파일 탐색기에 `README.md`, `bin`, `docs` 등이 보입니다.

## 10. 첫 주피터 노트북 열기

JupyterLab에서 터미널을 엽니다: **File → New → Terminal**. 이 터미널은 과정 프로그램을 이미 찾을 수 있으므로
`export` 줄이 필요 없습니다.

```bash
cd ~/sgtl/tutorial
bin/sgtl new M00
```

**성공하면 이렇게 보입니다:** `created`로 시작하는 두 줄이 나옵니다. 내 사본 `work/M00_start_here/M00_start_here.ipynb`와
AI 기록 `work/ai_log/M00.md`입니다.

파일 탐색기에서 `work/M00_start_here/M00_start_here.ipynb`를 엽니다. **커널**은 셀을 실행하는 프로그램입니다.
오른쪽 위의 커널 이름이 **SGTL (Python 3.12)**이어야 합니다(아니면 Kernel → Change Kernel). 첫 코드 셀
"Parameters"를 누르고 Shift+Enter를 누릅니다. 그다음 setup 셀(`import sgtl_tutorial as st`)을 실행합니다.

**성공하면 이렇게 보입니다:** setup 셀이 `SGTL tutorial · module M00`으로 시작하는 짧은 보고를 출력합니다.
`Threads: 1 per library`와 `Memory cap: 16 GB (soft limit)`가 들어 있습니다. `Data folder: ~/sgtl/data (not
created yet)`는 정상입니다. `Helvetica not found`라는 안내나 분홍색 상자도 정상입니다. 이제 노트북을 읽어 나갑니다.

과정 소프트웨어에 패키지를 설치하지 마세요(`pip install` 금지). 필요한 것이 없으면 멘토에게 물어보세요.

<a id="every-day-start-working"></a>

## 매일 작업 시작하기

과정의 시작 순서는 이것 하나입니다.

1. **터널:** 노트북 터미널에서 9단계의 터널 명령을 실행합니다. 창을 열어 둡니다.
2. **브라우저:** `http://127.0.0.1:<port>/lab`을 엽니다. 토큰을 물으면 9단계의 토큰 부분을 따라 합니다.
3. **페이지가 열리지 않으면:** 서버에 접속하고(2단계) `cd ~/sgtl/tutorial`, 그다음 `bin/sgtl-lab status`를
   실행합니다. JupyterLab이 실행 중이 아니면 `bin/sgtl-lab start --apply`를 실행합니다.
4. **작업:** 과정 명령은 JupyterLab 터미널(File → New → Terminal)에서 입력합니다. 새 모듈은 `bin/sgtl new MXX`로
   시작합니다(예: `bin/sgtl new M01`).
5. **멈춤:** 노트북의 **멈춤 지점(Stop point)**마다 저장(Ctrl+S)합니다. 비공개 사본 저장소가 생긴 뒤(M00 5부)부터는
   커밋도 합니다([Git 작업 방식](git_workflow.md)).

다음 읽을거리: [진행 방식](how_this_tutorial_works_ko.md), [서버 사용 예절](server_manners.md). 2-3주차의
[SeisComP GUI 실습](seiscomp_gui.md)에는 설정이 하나 더 필요하며, 그 문서에 설명되어 있습니다.

<a id="appendix-xshell-or-putty"></a>

## 부록: Xshell 또는 PuTTY

PowerShell을 쓸 수 없을 때만 쓰세요.

**접속(2단계).**

- Xshell: 파일 → 새로 만들기 → 호스트 = `<server>`, 포트 22 → 연결.
- PuTTY: Host Name = `<your_id>@<server>`, Port 22, Connection type SSH → Open.

**터널(9단계).**

- Xshell: 세션 속성 → 연결 → SSH → 터널링 → 추가. 유형 Local(Outgoing), 소스 호스트 `localhost`, 수신 포트
  `<port>`, 대상 호스트 `127.0.0.1`, 대상 포트 `<port>`. 확인을 누르고 다시 연결합니다.
- PuTTY: Open을 누르기 전에 Connection → SSH → Tunnels로 갑니다. Source port `<port>`, Destination
  `127.0.0.1:<port>`, Local을 고르고 Add를 누릅니다. 그다음 Session → Open.

이제 접속 창이 터널도 함께 엽니다. 작업하는 동안 열어 두세요.
