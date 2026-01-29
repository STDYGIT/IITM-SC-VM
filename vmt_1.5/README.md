# VMT 1.5

## Problem Statement

Initialize a Git repository and perform a sequence of Git operations to demonstrate branching, merging, conflict resolution, and tagging.

Your task is to:

- Create a directory `repo` in your `~/se2001/vmt_1.5/` directory.
- Initialize a **new Git repository**
- Create a `hello.txt` file with content:  
  `Hello World`
- Commit it (any message).
- Create and switch to a branch named `feature/update-hello`
- Modify `hello.txt` to:  
  `Hello Awesome World`  
  and commit the change
- Switch back to `master`
- Modify `hello.txt` to:  
  `Hello Beautiful World`  
  and commit the change
- Merge `feature/update-hello` into `master`
  - This merge should create a conflict
  - Resolve the conflict so the final file contains:

    ```
    Hello Beautiful World
    Hello Awesome World
    ```

(Accept Both)

- Commit the merge resolution
- Create a Git tag `v1.0` at the merge commit

> The final state must reflect proper branching, merging, history, and tagging.

## Sample Input

No initial files are provided. You must create the directory `repo` and the file `hello.txt` in it.

Initial required content:

```
Hello World
```

Final required content after merge resolution:

```
Hello Beautiful World
Hello Awesome World
```

## Evaluation

The evaluation will be fully automated and will check that:

- A valid Git repository exists (`.git` directory present)
- The `master` branch exists and contains the final state
- The `feature/update-hello` branch exists
- `hello.txt` contains the expected final merged contents
- A **merge commit** exists (not fast-forward)
- Conflict was resolved correctly and manually
- The final commit is tagged `v1.0`

Disallowed shortcuts:

- Removing `.git` and re-initializing after edits
- Using squash merges or rebasing instead of merging
- Auto-generated or incorrect conflict resolution order

## Hint

During the merge conflict, Git will stop and require you to edit `hello.txt` manually — this is expected.  
Ensure the final result keeps **both lines** in the exact order specified above.

> Do not delete the `.git` directory. It is required for evaluation.

