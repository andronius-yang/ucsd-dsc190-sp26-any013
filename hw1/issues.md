# HW1 Execution Log

## Status
- Rebuilt HW1 against the ground-truth assignment PDF `hw_1.pdf`.
- The theory deliverables now target all of Part B, not just one inferred subproblem.
- The implementation deliverables now target the actual Perceptron experiment task from Part C.

## Issues Encountered
1. The initial HW1 draft was based on `theory.md` because the assignment PDF had not yet been used. This has now been corrected.
2. MiKTeX binaries are installed but not on `PATH`, so PDF extraction and compilation use absolute paths.
3. PowerShell login shells load a broken `oh-my-posh` profile entry, so commands are run with `-NoProfile` or `login=false`.
4. The repository-local Python environment required an explicit `.venv` repair because `ensurepip` initially failed under sandbox restrictions on the user temp directory.

## Current Deliverables
- `workbook.tex` / `workbook.pdf`: annotated tutorial for Part B and implementation planning for Part C
- `solutions.tex` / `solutions.pdf`: submission-facing writeup for Parts A, B, and D
- `implementation.ipynb`: Perceptron experiments for Part C
- `implementation_report.tex` / `implementation_report.pdf`: plots and discussion for Part C
- `hw1_submission_bundle.pdf`: merged submission-facing PDF

## Remaining Feedback
- Review the rebuilt Part B exposition for style and desired proof detail.
- Confirm whether you want the AI usage report kept inside the main theory PDF or split into its own standalone PDF.
