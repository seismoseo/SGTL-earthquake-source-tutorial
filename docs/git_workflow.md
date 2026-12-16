# Git workflow

**git** records snapshots (**commits**) of your files, so you can see and undo changes. A **repository** is a folder
that git tracks. A **branch** is a named line of commits. **Upstream** is the public tutorial your copy came from.
Practice first with the Software Carpentry lesson "Version Control with Git"
(<https://swcarpentry.github.io/git-novice/>).

## You work on main

You commit on one branch, `main`, from M00 to the end. Each module also gets its own branch for the review, but
`bin/sgtl submit` makes it for you ([below](#submit-a-module-by-pull-request)). Do not make or switch branches by
hand: switching hides the files of your other modules, and tutorial updates run only on `main`.

## Who owns what

| Path | Owner | What it means for you |
|---|---|---|
| `work/` (notebooks, `ai_log/`, `.sgtl/progress.jsonl`) | you | Edit and commit freely. |
| `project/` | you | Your research project. |
| everything else | the tutorial (upstream) | Read it, never edit it. Updates replace it. |

A **pre-commit hook** is a check that runs before every commit. It stops a commit that changes tutorial files, adds a
file larger than 2 MB or adds a waveform file (`.sac`, `.mseed`, ...). GitHub runs the same checks on every push. If
your mentor asks you to change a tutorial file, they will tell you how.

## Make your private copy (once, in M00)

Your own **private** GitHub repository keeps the tutorial's history, so you can save your work, get updates and send
modules for review. Do not use GitHub's Fork button: a fork of a public repository cannot be private.

```bash
cd ~/sgtl/tutorial
bin/make-private-copy            # dry run: read what it will do
bin/make-private-copy --apply    # creates the private repository in your GitHub account
git remote -v                    # origin = your private copy, upstream = the public tutorial
```

`--apply` also invites your mentor as a collaborator; the mentor must accept the e-mail before seeing your work. If
it says the invitation failed, add your mentor by hand: your private repository on GitHub → Settings →
Collaborators → Add people. Keep the repository private, during the course and after it.

## At every stop point

Each notebook marks the end of a sitting with a **Stop point**. There, save (Ctrl+S) and run, in the top folder of
your copy (change `M04` to your module):

```bash
git status                                   # what changed?
git add work/M04_earthquake_catalogs/ work/ai_log/M04.md work/.sgtl/
git commit -m "M04: select_sequence passes; Explain T2 written"
git push
```

**Success looks like:** `git status` after the push says `Your branch is up to date with 'origin/main'`.

The last path holds the prediction, check and run records your mentor needs. Check `git diff --cached --stat` before
you commit: no waveform files and no credentials. Write a message that says what you did. If a notebook grows near
2 MB, clear large outputs (Edit → Clear Outputs of a cell) before you commit.

## Submit a module by pull request

A **pull request** (PR) is a GitHub page that asks someone to review commits.

1. **The module's branch.** Stay on `main`; there is nothing to make by hand. `bin/sgtl submit` makes the module's
   branch in step 3. If an older note tells you to run `git switch -c`, skip it.
2. Commit and push your work on `main` ([above](#at-every-stop-point)).
3. Run `bin/sgtl submit M04` (dry run), then `bin/sgtl submit M04 --apply`
   ([save and submit](how_this_tutorial_works.md#save-and-submit)). Add `--include-optional` for stretch and
   research work. It commits its record on a **new** branch `submit/M04-<UTC time>` and opens a PR for your mentor.
   You stay on `main` and can start the next module at once.
4. Read the comments on the PR. To revise, change your notebook on `main`, commit, push and submit again. This makes
   a new record and a new PR; link the earlier PR in the new one.
5. Your mentor approves the PR and closes it. **Do not merge it:** your work is already on `main`, and the record
   stays on its `submit/...` branch. A merge would make your next `git pull` or `git push` fail.

`git status` lists the new files in `work/submissions/` as untracked. That is fine: the submission branch holds
them. Do not add them on `main`.

## Get tutorial updates

When your mentor announces a new release (see `CHANGELOG.md`):

```bash
git status                           # commit your work first; the update needs a clean tree
bin/update-from-upstream             # dry run: shows what will change
bin/update-from-upstream --apply     # merges the new release; work/ and project/ are not touched
```

If it reports a conflict, stop and ask your mentor. If the changelog says so, run `bin/sgtl-install --apply` again.

## Never

- `git push --force`, or rewriting commits you already pushed;
- committing data, passwords, tokens, your JupyterLab address or files larger than 2 MB;
- editing tutorial files outside `work/` and `project/`;
- merging a `submit/...` pull request into `main`;
- making your private copy public. At the end of the course your copy goes to the lab, still private.
