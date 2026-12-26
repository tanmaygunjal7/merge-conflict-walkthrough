# Merge Conflict Resolution Walkthrough

A small, reproducible demo of creating, reading, and resolving a Git merge conflict. Built as Day 5 of a 12-day Git projects streak.

## Why conflicts happen

Git can merge changes automatically when two branches touch different parts of a file. A conflict happens when both branches change the same lines in different ways, and Git cannot decide which version you want.

## Run the demo

```bash
bash demo.sh
```

The script creates a throwaway repository in a temporary folder, makes two branches that edit the same line, and attempts the merge so you can see a real conflict. It does not touch this repository.

## Reading a conflict

Git marks the disputed section like this:

```text
<<<<<<< HEAD
the version on your current branch
=======
the version from the branch you are merging
>>>>>>> feature
```

## Resolving it

1. Edit the file and keep the final version you actually want. You may combine both sides.
2. Delete every conflict marker (`<<<<<<<`, `=======`, `>>>>>>>`).
3. Run the project's tests or checks.
4. Stage the resolved file: `git add <file>`
5. Finish the merge: `git commit`

Useful commands while resolving:

- `git status` shows which files are still conflicted.
- `git diff` shows what is not yet staged.
- `git merge --abort` cancels the merge and returns to the state before it started.

## Mistakes to avoid

- Committing the conflict markers by accident.
- Picking one side without reading the other.
- Resolving the text but never running the tests afterwards.
