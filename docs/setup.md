# Setup: from your laptop to the first notebook

**한국어:** [설치 안내](setup_ko.md) (the same steps in Korean).

**Goal:** JupyterLab in your laptop's browser, with the first notebook (M00) running.

**You need:** a laptop, your server account (user name, first password, server address) and 2-3 hours. If you
can, do steps 1-9 together with your mentor on day 1.

- Do the steps in order. After each step, compare your screen with the **Success looks like** line.
- Replace `<your_id>` with your server user name and `<server>` with the server address. Do not type the angle
  brackets.
- A **terminal** is a window where you type commands. You use two of them. The **laptop terminal** runs commands on
  your laptop. The **server terminal** runs commands on the server after you log in (step 2).

## 1. Open a terminal on your laptop

- **Windows 10/11 (recommended):** press the Windows key, type `PowerShell` and open **Windows PowerShell**. Type
  `ssh -V` and press Enter.
- **macOS:** press Cmd+Space, type `Terminal` and press Enter. Type `ssh -V` and press Enter.

**Success looks like:** `ssh -V` prints a version, such as `OpenSSH_for_Windows_9.5`. If Windows says "not
recognized", open Settings → System → Optional features → Add a feature → **OpenSSH Client**. Then reopen
PowerShell.

Other Windows programs (Xshell, PuTTY) also work: see the [appendix](#appendix-xshell-or-putty).

## 2. Log in to the server

In the laptop terminal:

```bash
ssh <your_id>@<server>
```

- The first time, ssh asks `Are you sure you want to continue connecting (yes/no)?`. Type `yes` only after your
  mentor has checked the **fingerprint** (the code on the screen that identifies the server).
- Type your password and press Enter. **Nothing appears while you type.** That is normal.

**Success looks like:** the prompt starts with your user name and ends with `$`, for example `<your_id>@...$`. This
window is now your **server terminal**. `exit` logs you out.

## 3. Change your password

```bash
passwd
```

Type the current password once, then the new one twice. Use a long password that you use nowhere else. Never write a
password in a file, a notebook, a commit or an AI chat.

**Success looks like:** a line that says the password was updated, for example
`passwd: all authentication tokens updated successfully.`

## 4. Create a GitHub account with two-factor authentication

1. On your laptop, sign up at <https://github.com> (skip this if you have an account).
2. Turn on **two-factor authentication (2FA)**: a second check at login, with a code from your phone. Click your
   profile picture → Settings → Password and authentication → Enable two-factor authentication. Use an
   authenticator app on your phone.
3. GitHub shows **recovery codes**. Keep them on paper or in a password manager, not on the server.
4. Tell your mentor your GitHub user name.

**Success looks like:** Settings → Password and authentication shows two-factor authentication as enabled.

## 5. Get the tutorial

First check that your home folder has room. The course needs about 25 GB:

```bash
df -h ~
```

If the `Avail` column shows less than 25G, the course must live on a bigger disk. Ask your mentor which one (on some
lab servers it is `/DATA2`). Then do **one** of the two cases below, **before** the clone.

**Case A: there is no `~/sgtl` yet** (new start). Make the folder on the big disk and link it:

```bash
mkdir -p /DATA2/$USER/sgtl && ln -s /DATA2/$USER/sgtl ~/sgtl
```

**Case B: `~/sgtl` already exists** (for example after a failed install). Move it to the big disk, link it back, and
skip the clone below (you already have the tutorial):

```bash
cd ~ && mkdir -p /DATA2/$USER && mv ~/sgtl /DATA2/$USER/ && ln -s /DATA2/$USER/sgtl ~/sgtl && cd ~/sgtl/tutorial
```

**Success looks like:** `ls -ld ~/sgtl` shows an arrow: `~/sgtl -> /DATA2/<you>/sgtl`. Everything else stays the
same. Some commands, such as `pwd` in a JupyterLab terminal, print the real path `/DATA2/<you>/sgtl/...`: it is the
same folder as `~/sgtl/...`.

Then, in the server terminal:

```bash
git clone https://github.com/seismoseo/SGTL-earthquake-source-tutorial.git ~/sgtl/tutorial
cd ~/sgtl/tutorial
ls
```

`~` is your home folder. Everything for the course lives under `~/sgtl/`.

**Success looks like:** `ls` lists `README.md`, `bin`, `docs` and more.

## 6. Install the course software

```bash
bin/sgtl-install            # dry run: prints every step with [dry-run] and changes nothing
bin/sgtl-install --apply    # installs; this often takes 10-30 minutes
```

Most course commands are a **dry run** until you add `--apply`: they only print what they would do.

**Success looks like:** the dry run ends with `Dry run finished. Nothing was changed.`, and the real run ends with
`Finished: env.`

Now check the installation:

```bash
bin/sgtl doctor
```

Each line starts with **PASS**, **WARN** (warning) or **FAIL**.

**Success looks like:** the last line is `0 FAIL, 4 WARN. Ready.` (or `5 WARN`). On a new install, these warnings
are expected. Later steps and modules remove them.

```text
WARN  Thread limits in this shell: NUMEXPR_NUM_THREADS not set to 1-4 (notebooks set them in st.init; for scripts, export them = 1)
WARN  Data folder: ~/sgtl/data missing (run: sgtl-install data)
WARN  SeisBench PhaseNet weights: not found in ~/sgtl/seisbench/models/v3/phasenet (run: bin/sgtl-install seisbench --apply; needed in M21)
WARN  Git hooks: off (run: git config core.hooksPath .githooks)
WARN  Plot font: Helvetica not found; using ...
```

The last one appears only on a server without the Helvetica font. Do **not** run the commands in brackets now:
modules M00, M03 and M21 do that. Show a FAIL, or any other WARN, to your mentor
([troubleshooting](troubleshooting.md)).

## 7. Connect the server to your GitHub account

`gh`, the GitHub command-line program, comes with the course software. The first line, run once, lets every new
server terminal find it (and the course's recent `git`); the second applies it to this terminal now:

```bash
cd ~/sgtl/tutorial && bin/sgtl-install shell --apply
source ~/.bashrc
gh auth login
```

Answer the questions with the arrow keys and Enter: **GitHub.com** → **HTTPS** → authenticate Git with your GitHub
credentials: **Yes** → **Login with a web browser**. It prints a one-time code. Press Enter. If it says it could not
open a browser, that is normal on a server. On your laptop, open <https://github.com/login/device>, type the code
and approve.

**Success looks like:** `gh auth status` prints `Logged in to github.com account` and your GitHub user name.

Then give git your name and GitHub's private **no-reply address**, so your real email stays private. Find it on
GitHub: Settings → Emails → turn on "Keep my email addresses private". It looks like
`12345678+name@users.noreply.github.com`.

```bash
git config --global user.name "Your Name"
git config --global user.email "<your exact no-reply address from GitHub Settings>"
```

**Success looks like:** `git config --global user.email` prints your no-reply address. You make your private copy
of the tutorial later, in module M00.

## 8. Start JupyterLab on the server

```bash
bin/sgtl-lab start            # dry run: shows what it would start
bin/sgtl-lab start --apply    # starts JupyterLab
```

JupyterLab runs inside **tmux**, a program that keeps it running after you log out.

**Success looks like:** `JupyterLab is running in the tmux session "sgtl-lab" on 127.0.0.1:<port>`. Write down
the **port**, a number such as 21234. Below it, `sgtl-lab` prints the tunnel command and how to find the token.

## 9. Open the tunnel and the browser

An **SSH tunnel** lets the browser on your laptop reach JupyterLab on the server. Open a **new** laptop terminal
(keep the server terminal open) and run, with your port:

```bash
ssh -N -L <port>:127.0.0.1:<port> <your_id>@<server>
```

**Success looks like:** after your password, nothing more appears. That is correct: the tunnel is open while this
window is open.

Now get the **token**, the password of your JupyterLab. In the server terminal:

```bash
~/sgtl/envs/sgtl/bin/jupyter server list
```

It prints a line like `http://127.0.0.1:<port>/?token=<long code> :: <folder>`. Copy the address from `http` to the
end of the token (not the space and `::`). Paste it into your laptop's browser. Never share this address or paste
it into an issue or an AI chat.

**Success looks like:** JupyterLab opens. The file browser on the left lists `README.md`, `bin`, `docs` and more.

## 10. Open your first notebook

In JupyterLab, open a terminal: **File → New → Terminal**. This terminal already finds the course programs; you do
not need the `export` line here.

```bash
cd ~/sgtl/tutorial
bin/sgtl new M00
```

**Success looks like:** two lines that start with `created`: your copy `work/M00_start_here/M00_start_here.ipynb`
and your AI log `work/ai_log/M00.md`.

In the file browser, open `work/M00_start_here/M00_start_here.ipynb`. The **kernel** is the program that runs your
cells. Its name at the top right must be **SGTL (Python 3.12)** (if not: Kernel → Change Kernel). Click the first
code cell, "Parameters", and press Shift+Enter. Then run the setup cell, `import sgtl_tutorial as st`.

**Success looks like:** the setup cell prints a short report that starts with `SGTL tutorial · module M00`. It
contains `Threads: 1 per library` and `Memory cap: 16 GB (soft limit)`. `Data folder: ~/sgtl/data (not created
yet)` is normal. A note or a pink box that says `Helvetica not found` is normal too. Now read on in the notebook.

Never install packages into the course software (`pip install`). If something is missing, ask your mentor.

## Every day: start working

This is the one start sequence of the course.

1. **Tunnel:** in a laptop terminal, run the tunnel command of step 9. Keep the window open.
2. **Browser:** open `http://127.0.0.1:<port>/lab`. If it asks for a token, do the token part of step 9.
3. **If the page does not open:** log in (step 2) and run `cd ~/sgtl/tutorial`, then `bin/sgtl-lab status`. If
   JupyterLab is not running, run `bin/sgtl-lab start --apply`.
4. **Work:** use the JupyterLab terminal (File → New → Terminal) for course commands. A new module starts with
   `bin/sgtl new MXX`, for example `bin/sgtl new M01`.
5. **Stop:** at each **Stop point** in the notebook, save (Ctrl+S). Once you have your private copy (M00 Part 5),
   also commit ([Git workflow](git_workflow.md)).

Next: [how the course works](how_this_tutorial_works.md) and [sharing the server](server_manners.md). The
[SeisComP GUI workshop](seiscomp_gui.md) in weeks 2-3 needs one more setting, explained on its page.

## Appendix: Xshell or PuTTY

Use these only if you cannot use PowerShell.

**Log in (step 2).**

- Xshell: File → New → Host = `<server>`, Port 22 → Connect.
- PuTTY: Host Name = `<your_id>@<server>`, Port 22, Connection type SSH → Open.

**Tunnel (step 9).**

- Xshell: session Properties → Connection → SSH → Tunneling → Add. Type Local (Outgoing), source host `localhost`,
  listen port `<port>`, destination host `127.0.0.1`, destination port `<port>`. Click OK and reconnect.
- PuTTY: before Open, go to Connection → SSH → Tunnels. Source port `<port>`, destination `127.0.0.1:<port>`,
  choose Local, click Add. Then Session → Open.

The login window now also holds the tunnel. Keep it open while you work.
