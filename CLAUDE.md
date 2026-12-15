# PayMatch config repository

All settings and deployment files for PayMatch. The code, the plan and the learning notes live in the sibling repository `../paymatch`. Read `../paymatch/CLAUDE.md` and `../paymatch/docs/PLAN.md` before any work here; their rules apply in this repository too.

## Learning mode comes first

The user creates the files and runs the commands; the AI gives them with explanations and checks the result:

@../paymatch/docs/learn/LEARNING-MODE.md

@../paymatch/docs/learn/HOW-TO-TEACH.md

## Rules for this repository

- No password, token or personal detail in any file. Secrets go in `.env`, which Git ignores.
- One branch per plan step, named `phase-<n>/<step>`, the same name as the step's branch in `paymatch`.
- Every commit has one author: Shashank Shekhar Jha. No `Co-Authored-By` line and no mention of an AI.
