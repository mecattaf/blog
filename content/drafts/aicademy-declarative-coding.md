DRAFT, not published, not reviewed by Tom, model output

# Declarative coding, the aicademy notes {#aicademy-declarative-coding}

Notes of June 2025, assembled 2026-10-22

::: {.note}
Editor's note (assistant, 2026-10-22). These notes were written in the summer of 2025 for aicademy.so, a documentation site about coding with AI agents that the [Hello World](#hello-world) post announced on 2025-07-02. The site never shipped. It got as far as a splash page and three empty section stubs; of the eleven chapters planned in mid June 2025, none was written. The domain does not resolve today (MEASURED, 2026-10-22).

Dates: the chapter plan is headed "Mid june"; the notes say "in 2025"; the newest dated link in the reading list is from 2025-06-22. So the notes are from June 2025 or a little after (INFERRED). No version history older than March 2026 survives for these files (MEASURED).

How this page is built: one short piece that was already in considered prose, lightly edited (capitals only); then the working notes quoted exactly as typed, typos kept; then the chapter plan as it stood. Pasted tables, pasted model output and other people's posts from the same folder are left out.
:::

## Declarative coding

June 2025

The paradigm behind my approach to coding is Declarative coding. See "thinking like a distribution" (ublue/bluebuild). This has really shaped how I view building software.

You start with a recipe/map/specification, then rely on cloud services/workflows to implement the recipe in a containerized environment.

I have the same philosophy as bluebuild versus Nix: no need to "control the universe". The spec is in english. Treat codebases as scaffold, not the cathedral. Parametric design > 1 equation, all shapes.

We stand in the middleground (same as how bluebuild is between nixos full declarative; and stable LTS releases). Reduce amount of variability and frequency of change. With LLMs we move away from full-declarative because we may not have the same outcomes (probabilistic/stochastic). For example: Why reinvent shadcn components every time? See how Vercel handles it.

## What the notes were for

From my notes, June 2025, as typed:

> this is where i attempt to capture maximal context about the way that i write code in a way that is assisted by ai agents.
> there are several components to this document, which will be released as a markdown documentation for technical people to be able to understand how i code using ai in 2025.

> this is in the context of preparing a unified cli tool that runs locally that i can run on my 30+ existing github repositories such that they can now be maintained by ai moving forward: specifically the claude code github action

## Who reads the documentation

From my notes, June 2025, as typed:

> there is a key distinction to be explained here and that is: who is the audience of the documentation

> distinction between documentation and wiki; for the project, it’s about who the audience is: LLM or human?
> All managed from a CLAUDE.md file.

> for the claude gh action we use CLAUDE.md directly
> however we take this paradigm further by leveraging the built-in github wiki.

## Drift, and measuring again

From my notes, June 2025, as typed:

> the idea is that over time there may be a drift between some design decisions and the actual implementation. it is therefore important to constantly scan for these. a prompt i was previously successful with:

```
please thoroughly evaluate evetrything you see. let me know what was not clear from the documentatin.
i need one markdown artifact each where you highlight:
1) gaps in the docs
2) inconsistencies, and incongruities
3) direct contradictions in the approach
```

> using deepwiki or equivalents to analyze the codebase periodically and track decision drift. this allows us to remain documentation-first. "measure twice, cut once" now becomes measure once, cut, measure again, and cut again.
> the motions are repo to wiki <-> docs to code

> frequently prune and maintain documentation drift: documentation as single source of truth

## Mechanical versus creative

From my notes, June 2025, as typed:

> mechanical vs creative: try to keep as many things mechanical as possible

> Convergent coding philosophy revolves around Schema-driven configuration, meaning that we keep a single-source of truth and
> keep utilities that convert the json files to functional web apps.
> (Philosophy: Minimize work that can be part of LLM and rely on as many Mechanical automations as we can.)

> as a rule, commit messages always references an issue. this is automatically done with claude code github action.

> keeping this consistently and having these releases bump versions automatically removes a lot of the high level management

## One issue, one task

From my notes, June 2025, as typed:

> To-do lists should never appear on a markdown file in the repo. For incremental, specific changes that are not implemented yet, we use Gh Issues.
> Code changes get moved around in PR/Branches (automatically done by Claude Code Gh Action).
> The paradigm goes from 1 chat > 1 goal to 1 issue > 1 task achieved

> with the claude ai assistant in github: we consider the atomic development approach: one issue -> one PR approach
> context window limitations create natural boundaries so large codebases quickly exceed context limits

> key tip for ai coding revolves around creating subagents with just the right amount of context.
> [...]
> this is why specific subtasks go into github issues, but we make sure that the right amount of context and instructions are supplied

## The plan, mid June 2025

The chapter list for the site, as planned. None of these chapters was written.

| # | Chapter |
|---|---|
| 0 | introduction |
| 1 | foundation |
| 2 | environment setup |
| 3 | project initialization |
| 4 | issue-driven development |
| 5 | commit workflow |
| 6 | pull request workflow |
| 7 | release automation |
| 8 | ai workflows |
| 9 | advanced patterns |
| 10 | solo agile |
| 99 | references |

Also on the sitemap, as typed: "claude gh action explainer", "gh oldschool automations", "repo files (wiki, claude.md is all you need)", "documentation as code back and forth", "advanced: nvim setup".

## What I was reading

From my notes, June 2025: "some references to reach through. this is other people's experience with agentic coding":

- [Programming with agents](https://crawshaw.io/blog/programming-with-agents), crawshaw.io
- [Programming with LLMs](https://crawshaw.io/blog/programming-with-llms), crawshaw.io
- [Using LLMs for code](https://simonwillison.net/2025/Mar/11/using-llms-for-code/), simonwillison.net
- [How I use AI](https://nicholas.carlini.com/writing/2024/how-i-use-ai.html), nicholas.carlini.com
- [AI-assisted coding](https://blog.nilenso.com/blog/2025/05/29/ai-assisted-coding/), blog.nilenso.com
- [AI-assisted software engineering in the large](https://ai.intellectronica.net/ai-assisted-software-engineering-in-the-large), ai.intellectronica.net
- [ruler](https://ai.intellectronica.net/ruler), ai.intellectronica.net

## After

::: {.note}
Editor's note (assistant, 2026-10-22). The site never shipped, and the two aicademy.so links on the live Hello World page now point to a domain that does not resolve (MEASURED, 2026-10-22). Fixing them is Tom's decision.

In March 2026 these notes were revisited and remapped to agent skills; that line was closed in July 2026 without building a skill (REPORTED, Tom's skill lineage notes). The chapters on the editor setup and on GitHub Actions plumbing are the parts that aged (REPORTED, same notes). The ideas that carry into 2026 are the audience question (the model or the human), mechanical before creative, one issue for one task, and scanning for drift (INFERRED). They are the prehistory of the workflow write-up and of the executive coaching offer drafted on the same branch.
:::
