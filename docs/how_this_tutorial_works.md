# How this tutorial works

**한국어:** [how_this_tutorial_works_ko.md](how_this_tutorial_works_ko.md)

Read this page after M00. It explains the parts of every notebook, the five steps of a task, and how to submit.

## A module

The course is a chain of **modules**, M00 to M60. Each module is one Jupyter notebook. `bin/sgtl new MXX` copies a
module once into `work/MXX_slug/`; work only in that copy. The originals in `docs/notebooks/` belong to the tutorial,
and updates replace them. The [lesson guide](notebooks/README.md) gives the order and what to prepare.

A notebook starts with a header: the time it takes, the modules to finish first and the new words. Run two cells
first:

- **Parameters** is the only place for values you may change.
- **Setup** runs `S = st.init("MXX")`. It limits threads and memory, so that you share the server fairly.

## Parts and sittings

A module has several **Parts**. Each Part is about one **sitting**: 60-90 minutes of work at your desk, with at most
one core task. A Part starts with a **Goal** line and a Korean line (**한국어**): what you will make, and why.

Inside a Part, look for these lines:

- A short line above each demo cell says what to do with it: just run it and look, or read it closely because a
  task reuses its code.
- **What to see** (**여기서 볼 것**) below a demo cell: what to look at, and what a correct figure or number looks like.
- **Sample picture** (**예시 그림**) below some demo cells: the figure that this cell's own code drew when the course
  was built, saved by a script. Run the cell and compare; fonts and colors may differ. Only cells that use given data
  have one, never a task.
- **Watch out** (**주의**): a trap that costs people time.
- **Stop point** (**멈춤 지점**): the end of a sitting. Save (Ctrl+S) and commit.

A module ends with a **What you learned** table and two or three self-test questions. The self-test is not graded.

## A task in five steps

Every task, `MXX-Tn`, has the same five steps, in this order. Some tasks have one more cell between them, for example
a demo whose numbers the Explain question uses. This example is shortened from M05.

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

1. **Read** the task text and the **docstring**, the text in triple quotes under `def`. It lists the inputs, the
   outputs and their units. The Korean task line says the same as the English.
2. **Predict.** Write your answer to the `Before you code` question inside the quotes of `st.predict`. Run the cell.
   A wrong guess is fine: you learn from the gap. The check runs only after a prediction is saved.
3. **Code.** Put your code under `# YOUR CODE HERE`, in place of the `raise` line. Follow the `# Step` comments.
   Keep the name, the arguments and the docstring. Never use the course package (`st`, `sgtl_tutorial`) inside a
   task function, or a library the task lists as not allowed: the check refuses it.
4. **Check.** Run the `st.check` cell; never edit it. It tests your function on cases with known answers. It prints
   PASS, or FAIL with the reason.
5. **Explain.** Answer the one Explain question in 1-3 sentences of your own, with numbers your notebook printed.

**Hints.** `st.hint("MXX-Tn", 1)` gives a concrete next step at any time. Level 2 opens after one failed check,
level 3 after two. Hints never count against you. `st.reroll("MXX-Tn")` draws new practice data.

A PASS means your function agrees with the reference on these cases. It does not prove that you understand the
method: your Explain answers and the weekly oral check test that.

## Working alone

- **Time.** The stated hours are for a fluent English reader. Taking 1.5 times as long is normal.
- **Stuck?** After 30 minutes on one problem, run hint 1. Still stuck: ask your mentor.
- **Korean is fine.** You may write your predictions and Explain answers in Korean.
- **Translation is allowed.** You may translate course text with an AI tool. The [glossary](glossary.md) is the
  reference for terms ([AI policy](ai_policy.md)).

## Tiers and gates

A task is **core** (required), **stretch** (deeper, after core) or **research** (open questions; some have no
check). Explorers and other cells marked *optional* are never required.

A **gate** is a review at the end of a week. You pass it when the core checks of that week pass, your AI log is
complete and your mentor's rubric is met. The gates, the rubric and the oral check are in the
[curriculum](curriculum.md#gates). Other check messages are in [troubleshooting](troubleshooting.md#checks).

## Kernel restarts, Run All and optional cells

A restart (Kernel → Restart Kernel) clears all variables. Then run the parameters and setup cells, and your finished
cells in order. **Kernel → Restart Kernel and Run All Cells** also runs the optional cells, so use it only when those
are ready too. Notebooks share no variables. When a module asks for an earlier function, paste your own checked
function into the marked cell, with its imports, constants and helpers, and run it.

## The AI log

AI may explain errors, formulas and concepts, and translate course text. It may not write your task functions,
predictions or Explain answers ([AI policy](ai_policy.md)). Log every use in `work/ai_log/MXX.md`. Your
predictions, checks, hints and rerolls are logged in `work/.sgtl/progress.jsonl`; `st.progress()` shows them as a
table. Your mentor reads both.

## Save and submit

Save with Ctrl+S (Cmd+S on a Mac) and commit at every stop point ([Git workflow](git_workflow.md)). When all core
checks pass and your Explain answers and AI log are written, run in a server terminal:

```bash
bin/sgtl submit M04            # dry run: checks your copy and prints the plan; nothing runs
bin/sgtl submit M04 --apply    # runs core work, records it and opens a pull request for your mentor
bin/sgtl submit M04 --include-optional    # also select stretch/research work; add --apply after reading the plan
```

`--apply` runs a copy of your notebook from the top with **papermill**, a program that runs a notebook without a
browser. It uses one core and stops after 120 minutes (`--timeout MIN` changes that). Unfinished optional tasks do
not stop a core submission. Every selected check must PASS in this run; an old PASS does not count. Your notebook is
not changed.

The executed copy, a run log and `submission.json` go to `work/submissions/M04/<UTC time>/`. `submission.json` holds
**SHA-256 fingerprints** of the files: codes that change when one byte of a file changes. These files are committed
on a new branch `submit/M04-<UTC time>` of your private copy. A **pull request** then asks your mentor for a review.
If a cell fails, a check fails or time runs out, nothing is committed: read the run log, fix the notebook and submit
again.

`bin/sgtl submit` pushes only to your private GitHub copy, never to the public course repository. It needs
`gh auth status` to show you logged in ([private copy](git_workflow.md)).
