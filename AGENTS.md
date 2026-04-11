# Repository Guidelines

## Purpose
This repository is for weekly DSC 190 Learning Theory homework. The work is proof-first, lecture-grounded, and teaching-oriented. Every assignment should leave behind both a learning artifact and a polished submission artifact.

## Repository Structure
Organize each homework in `hw1/`, `hw2/`, and so on. Within each folder, keep theory and implementation separate but adjacent:
- `hw_{x}.pdf` -> the ground-truth assignment for that week; always read this first
- `workbook.tex` -> detailed annotated tutorial PDF
- `solutions.tex` -> polished theory solutions PDF
- `implementation.ipynb` -> code, graphs, and usage notes
- `figures/` -> plots used by the notebook or TeX
- `references/` -> extracted lecture citations, theorem labels, or prompt notes

Compile TeX to PDF with MiKTeX. Prefer a clean academic style with theorem environments and colored annotation boxes for intuition, warnings, and slide references.

Treat `hw_{x}.pdf` as the authoritative problem statement. Do not infer question scope from draft notes if the weekly assignment PDF is available. Each homework PDF may contain multiple parts, including a theory part and an implementation part, and both must be decomposed explicitly before writing solutions.

## Multi-Agent Workflow
Split each homework into focused stages:

1. Decomposition agent: break the assignment into questions, subclaims, prerequisites, implementation tasks, and any strictly manual sections.
2. Lecture-linking agent: map each question to the relevant slides, definitions, lemmas, and proof patterns.
3. Teaching agent: draft `workbook.tex` as a step-by-step annotated walkthrough. This PDF should explain ideas carefully, fill in missing lecture steps, and act as a tutorial for later manual review by the user.
4. Proof agent: after the user confirms learning from the workbook, write `solutions.tex` with elegant, concise, submission-quality solutions.
5. Implementation agent: after decomposition, complete `implementation.ipynb` for the assignment's implementation section. The notebook should contain all required code, outputs, graphs, and concise execution instructions, and it should stay consistent with the theoretical analysis when the two parts are related.

Before any of these stages begin, read `hw_{x}.pdf`, identify every part of the homework, and record the decomposition in the local notes for that week.

When decomposing the assignment, explicitly identify any portion that should remain manual for the user. Common examples are reflection-heavy sections such as `AI report`, personal process reports, or prompts that require first-person verification of what the user did. These should be flagged as manual even if AI can propose structure.

After decomposition, create an explicit coverage checklist that maps every numbered prompt item to a destination artifact and section. Do not finalize a homework until every prompt item has one of these statuses:
- fully answered in generated content,
- intentionally reserved as manual input,
- not applicable, with a written reason.

This check must be done question-by-question for implementation sections as well as theory sections. Do not collapse multiple experimental questions into one generic discussion if the prompt asks them separately.

Any prompt that asks for personal reflection, first-person process, self-reporting, or AI usage must default to a manual-input section in the final `.tex`, even if it appears inside Part B, Part C, or another technical section rather than a standalone report part.

## Deliverables
For theoretical sections, the final source of truth is LaTeX, not Markdown. Produce:
- `workbook.pdf`, compiled from `workbook.tex`
- `solutions.pdf`, compiled from `solutions.tex`
- `implementation.ipynb`, with outputs and required plots

The workbook PDF is a tutorial artifact and is not part of the final submission bundle. The submission-facing artifacts should be consolidated into one final deliverable PDF, typically by combining the polished theory PDF with any implementation report or notebook-export PDF.

If the assignment contains a manual-only section, `solutions.tex` should still include that section in the correct final location, but it must be left as a clearly marked manual-input block instead of being auto-completed. The generated `.tex` should be otherwise complete, so the only remaining user task is to replace that reserved block with their own writing.

Each homework folder should also contain a one-line completion command for the final submission build after the user fills in the manual block. In practice, provide a small script such as `finalize_submission.ps1` and ensure the command to run it is a single line from the repository root.

Before calling a submission artifact complete, rebuild the LaTeX sources and inspect the resulting output for missing sections, unresolved references such as `??`, figure-number placeholders, or other signs that the compiled PDF does not faithfully reflect the source.

The final verification step must compare the numbered prompts in `hw_{x}.pdf` against the compiled submission PDF itself, not only against the source files. Extract the submission PDF text, check that every numbered prompt is represented in order, and confirm that any manual-only prompts remain clearly marked for user completion.

## Python Environment
All Python work for this repository must run inside a repository-local virtual environment at `.venv/`. Create the environment before running notebooks or scripts, and install all required dependencies into that environment instead of relying on system Python. At minimum, this includes the packages needed to execute homework notebooks and generate required figures. If additional dependencies are introduced for a specific homework, record them in the repository so the environment can be recreated reliably.

## Quality Standard
Define notation before use. Distinguish intuition from proof. Close logical gaps explicitly. Cite lecture sources when a theorem, lemma, or template is reused. Before finalizing, verify that proofs are complete, annotations are accurate, graphs are labeled, and implementation assumptions agree with the written analysis.

## Commit Guidelines
Use small, traceable commits such as `hw3 decompose q2`, `hw3 workbook annotations`, or `hw3 notebook plots`. Keep commits aligned with homework stages rather than broad repository changes.
