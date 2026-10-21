DRAFT, not published, not reviewed by Tom, model output

# The Oracle and the Workers {#oracle-and-workers-v2}

This version: 22 October 2026
First version: 3 July 2026

Status: draft for Tom's read, not published. Refresh: none, dated edition. Companions: none.

**Abstract.** When you assume your best model is permanent, you build *for* it. When you've watched the best model get pulled out from under you, you start building for the *role* instead of the model. The new finding, the thing I actually want to write down, is an architecture. Not a prompt trick. A shape. It's a **stratified** system with two tiers: the ORACLE, a single agent where I deliberately place maximum intelligence, and worker subagents, many cheaper, faster agents doing specific, bounded work. So the design principle is: **spend frontier intelligence only on the things that genuinely require it, and push everything else down to the workers.** The key property: a worker should never need to be smart to be correct. The Oracle never trusts a worker's self-report. It gates on the evidence. In Anthropic's multi-agent research-system writeup, token usage reportedly explains ~80% of the performance variance, at a real cost (a multi-agent run can burn ~15× the tokens of a normal chat). That's the real lesson of losing a model I'd come to rely on: **don't build on the model. Build the slot, and provision intelligence into it.**

Disclosure (proposed wording, for Tom to keep or rewrite): I write with Claude. This piece was written with Claude, and this edition was restructured by Claude from my July text with my sentences kept. The thinking is mine and I answer for it.

## Executive Summary

*One or two sentences per section, in the July wording.*

1. Losing a model. Intelligence becomes a resource you provision into a slot, not a fixed property of your stack. The slot stays; the occupant is replaceable, scarce, and metered.
2. The finding. If I were to build a stratified mechanism, this is logically where the top model belongs: at the Oracle. Not spread thin across everything that needs doing. Concentrated.
3. The lineage. So the Oracle is just the latest name for the planner / conductor / orchestrator I keep re-deriving. The structure is robust precisely *because* I keep landing on it.
4. Who holds the tools, the distinction I most want to record. The stratification is no longer "brain vs. hands." It's "judgment that must not be cheap" vs. "labor that can be."
5. Why concentrate. The best model is the scarce resource. Most work doesn't need it.
6. The Oracle. Notice what's *not* on that list: doing the work. The Oracle thinks, decides, and checks.
7. The workers. If a worker needs frontier-level judgment to do its packet right, the packet was specified wrong.
8. The contract. Cheap labor is fine as long as expensive judgment validates it at the boundary.
9. Surviving a discontinued model. In this architecture, "the best model" is a *role*, not a foundation.
10. Corroboration. The Oracle/Worker shape I keep re-deriving *is* the orchestrator-workers pattern, named.
11. Skill distillation. Skill distillation pays the judgment cost **once** (authoring) and amortizes it across every cheap execution.
12. The student tier. **I bought the student tier.** That turns the economics inside-out.
13. Conclusion: the arc of the whole note, and the three threads it leaves open.

## 1 Losing a model

*Written ~1 to 2 weeks after Fable was discontinued.*

Claude decided not to give us that model anymore. And it's the first time in my personal experience where I got to hold a top-of-the-shelf model in my hands, build around it, get used to what it could do, and then have it taken away again.

That loss did something useful. It reframed how I think about all of this. When you assume your best model is permanent, you build *for* it. When you've watched the best model get pulled out from under you, you start building for the *role* instead of the model. Intelligence becomes a resource you provision into a slot, not a fixed property of your stack. The slot stays; the occupant is replaceable, scarce, and metered.

So everything below is written from that posture: not "how do I use Fable," but "where in the system do I want maximum intelligence to *sit*, knowing it's expensive and impermanent?"

## 2 The finding

We've been researching prompting in my notes for a while now, and the new finding (the thing I actually want to write down) is an architecture. Not a prompt trick. A shape.

It's a **stratified** system with two tiers:

- **The ORACLE**: a single agent where I deliberately place maximum intelligence. The scarcest, strongest, most expensive model available, given the smallest possible amount of actual labor.
- **Worker subagents**: many cheaper, faster agents doing specific, bounded work. They are where the labor lives.

If I were to build a stratified mechanism, this is logically where the top model belongs: at the Oracle. Not spread thin across everything that needs doing. Concentrated.

## 3 This isn't new: I've been circling it for three years

Before I go further I should be honest that I didn't just invent this. I went back through my notes and the sub-agent idea has been in there, under different names, since the very beginning, predating the popular harnesses. The lineage is clear, and I'm taking **earlier-is-correct** as the heuristic: when the framings disagree, the original one holds the real insight.

- **The origin: aider (the predecessor paradigm).** Before Claude Code, before any of today's harnesses, aider already had this shape. Its `architect`/`editor` mode and `weak_model_name` config split a strong reasoning model from a cheap one. My notes name it directly: *"aider used the term 'weak model' and it is quite accurate."* That's the seed of everything below: stratified intelligence, years before it was fashionable.

- **November (local CLI agents): my first independent statement of it.** I arrived at "Planner / Worker" on my own, solving a dumb constraint (OpenWebUI couldn't stream into nvim). The November note already has the full stratification: *"Planner (Claude): heavy reasoning… expensive but high-quality. Worker: a 'weak model' that doesn't need full context and just executes."* This is the earliest, and by my own heuristic, the **canonical** version.

- **December (echo task delegation): formalized into a protocol.** The handoff became explicit: planner writes a complete *Execution Directive*, worker *"executes mechanically… must NOT interpret or improvise."* The interface (Backlog.md, git-backed) became the contract.

- **March (kmux): the orchestration layer.** A "conductor" agent spawning and monitoring child agents via ccd. Same stratification, now at the process level.

- **May (the 7 May consolidation): the mature statement.** *"At the core is an orchestrator agent that breaks down each task, selects tools, and writes in-depth instructions to subagents."* Plus the cost tier made explicit: Opus/Sonnet for reasoning, Haiku/local for background polling. *"We are architecting workforces, not workflows."*

So the Oracle is just the latest name for the planner / conductor / orchestrator I keep re-deriving. Fine. The structure is robust precisely *because* I keep landing on it.

## 4 The one thing that actually changed: who holds the tools

Here's the distinction I most want to record, because it's easy to miss and it's the real difference between the old paradigm and now.

**In the aider-era planner/worker model, the WORKER held the tool calls.** That was aider's mechanics. The planner reasoned and produced a plan or a diff; the *worker* (the "editor," the "weak model") was the one that actually emitted the edits: the SEARCH/REPLACE blocks, the unified-diff hunks, the file mutations. The act of touching the codebase lived at the *bottom* of the stack. And the worker had to be smart enough to format those edits correctly, which is exactly why aider obsessed over edit formats ("GPT is terrible at line numbers"). The intelligence was up top, but the *hands* were at the bottom, and the hands occasionally needed to be clever.

**Claude Code and the newer tools invert this.** The smart agent holds the tools and calls them *directly*: Read, Edit, Bash, Grep, the lot. In my notes the inversion is right there in one line: *"Claude Code has the Bash tool. So Claude Code can just run…"* The intelligence and the hands are now the **same** entity. Tool-calling moved *up* the stack, from the worker to the brain.

Which means sub-agents are now for something different. In aider, the worker existed *because it held the tools*. In Claude Code, sub-agents (the Task tool, spawned children) exist for **context isolation, parallelism, and summarization**: you spin one up to absorb a big noisy payload and hand back a compressed answer, or to work a bounded mission in its own context window. Not because it's the only thing allowed to touch files.

That reframes my Oracle/Worker design and I want to be precise about it:

- The Oracle is **not** a planner that hands diffs to a tool-wielding worker (aider). The Oracle wields tools itself when judgment is required.
- The workers are spawned for **isolation and scale** (to keep the Oracle's context clean and to fan out) and each worker, being a Claude-Code-class agent, holds *its own* tools for *its own* bounded packet.
- So tools exist at *both* tiers now. The stratification is no longer "brain vs. hands." It's "judgment that must not be cheap" vs. "labor that can be." The hands are everywhere; only the *judgment* is concentrated.

That's the upgrade over the three-year-old version of this idea. Aider stratified to put cheap hands at the bottom. I'm stratifying to put expensive judgment at the top, and letting every tier keep its hands.

## 5 Why concentrate, not spread

The instinct when you get a great model is to use it *everywhere*: run every step through it. Losing Fable taught me that's exactly backwards, for two reasons.

1. **The best model is the scarce resource.** It might be metered, rate-limited, or (as I now know firsthand) simply discontinued. You do not want your whole system's competence load-bearing on something that can vanish. You want the dependency surface as small as possible.
2. **Most work doesn't need it.** The overwhelming majority of what a session does is bounded, well-specified labor: read this, transform that, run the command, report the output. A strong-but-not-frontier model does that fine. Pouring genius into it is waste, and (consistent with what we already found in the Fable work) over-prescription and over-provisioning can actively *degrade* output, not just cost more.

So the design principle is: **spend frontier intelligence only on the things that genuinely require it, and push everything else down to the workers.**

## 6 What the Oracle is actually for

The Oracle does the work that *can't* be delegated cheaply, the work where being wrong is expensive and being merely competent isn't enough:

- **Decomposition**: turning a vague, large goal into bounded packets a worker can execute without judgment calls.
- **Judgment**: deciding *what* to do and *whether* it was done right. Routing. Prioritization. The "is this actually the problem" calls.
- **Synthesis**: taking the workers' outputs and integrating them into something coherent, catching the contradictions a single worker (blind to the others) can't see.
- **Verification of consequence**: the gate. The worker says it's done; the Oracle decides if "done" is true.

Notice what's *not* on that list: doing the work. The Oracle thinks, decides, and checks. It does not type out the boilerplate.

## 7 What the workers are for

Everything bounded. A worker gets a packet with the judgment already removed (the hard thinking was done upstream) and executes it. Read-only scouts that gather. Transformers that take a spec and produce the diff. Verifiers running in fresh context against a checklist.

The key property: a worker should never need to be smart to be correct. If a worker needs frontier-level judgment to do its packet right, the packet was specified wrong: that judgment belonged in the Oracle, and the decomposition leaked.

## 8 The contract between the tiers

This only works if the interface is clean:

- The Oracle hands **down** fully-specified packets, bounded enough that a cheaper model can't meaningfully go wrong.
- Workers hand **up** results plus *evidence*: not "I did it" but the commit hash, the command output, the artifact a check can be run against.
- The Oracle never trusts a worker's self-report. It gates on the evidence.

That last rule is the one that makes the whole stratification safe. Cheap labor is fine as long as expensive judgment validates it at the boundary.

## 9 Why this survives a model being discontinued

The thing I keep coming back to. In this architecture, "the best model" is a *role*, not a foundation. When Fable goes away (or when something better arrives) I swap the occupant of the Oracle slot and the structure is unchanged. The workers don't even need to know. The system's competence doesn't crater because it was never welded to one specific model; it was welded to a *shape* that any sufficiently strong model can fill.

That's the real lesson of losing a model I'd come to rely on: **don't build on the model. Build the slot, and provision intelligence into it.**

## 10 Corroboration: this is named Anthropic doctrine

I asked the model whether any of this matches Anthropic's own published guidance on agent teamwork. It does, closely enough that I want it on the record, because external corroboration of a self-derived idea is worth more than the idea alone.

- **Orchestrator-workers is a named pattern.** Anthropic's *Building Effective Agents* lays out a small vocabulary: prompt chaining, routing, parallelization (sectioning + voting), **orchestrator-workers** (a central LLM decomposes a task, delegates to workers, synthesizes), and evaluator-optimizer. The Oracle/Worker shape I keep re-deriving *is* the orchestrator-workers pattern, named. The governing rule of that whole document: **don't add agentic complexity you don't need**. Use the simplest thing that works, and only reach for multi-agent when the task demands it. The same doc draws the line I've been feeling out: *workflows* (predetermined code paths) vs. *agents* (the model directs its own process).

- **Token budget drives most of the gain.** In Anthropic's multi-agent research-system writeup, token usage reportedly explains ~80% of the performance variance. Multi-agent wins largely *because* it throws more total context at a problem through parallel windows, at a real cost (a multi-agent run can burn ~15× the tokens of a normal chat). So it only pays on high-value, parallelizable work. **This is the single most important constraint on my architecture, and it's exactly why cheap local compute changes the economics** (section 12). [MEASURED against the source on 22 October 2026: the writeup gives 80 percent of variance explained by token usage alone in its browsing evaluation, and about 15 times the tokens of a chat for multi-agent systems; Appendix A, row 4.]

- **The coupling boundary.** Orchestrator-workers shines on breadth-first, decomposable tasks and *fails* on tightly-coupled ones where subagents must continuously share evolving state, because **subagents can't see each other**. The Oracle can only delegate work that separates cleanly. Vague delegation → duplicated or divergent work, so the orchestrator's real job becomes *writing precise task descriptions* (objective, output format, allowed tools, boundaries). That is my "packet with the judgment already removed," validated.

- **Harness levers (Claude Code).** The mechanism behind all of it: each spawned subagent runs in **its own context window** with its own tools, and **only its final message returns**; that's the actual implementation of "context isolation." The `Task`/Agent spawn, the read-only `Explore` type, `run_in_background`, and the deterministic `Workflow` tool (code-controlled fan-out: `parallel`/`pipeline`) are the levers. The honest caveat from the model: the *published patterns* and the *observable harness mechanics* are solid, but any confident account of "what Anthropic did in post-training to make me delegate well" is introspection it can't actually verify.

## 11 Skill distillation: the teacher/student turn (Tom Tunguz / Pi)

The piece that closes the loop for me is **skill distillation**, from Tom Tunguz writing about the Pi agent. It reframes the Oracle's output: the Oracle doesn't just decompose *this task*; it authors *reusable procedures* that a cheaper model can execute forever after.

> Editor's note (Claude, 22 October 2026). The July text quoted the post at length here; this edition does not reproduce it (Appendix A, row 6). In substance, the post describes a personal agent built in three layers (a local library of workflow notes, one-job skill files written and evaluated by a frontier model, and a tool-calling loop), names the transfer of procedures from a frontier teacher model to a small local student model "skill distillation", and closes on the student being whichever model is cheapest at the time.

That last line is the whole thesis, and it rhymes with my Fable lesson exactly: *don't build on the model, build the slot.* Skill distillation is the same move applied to procedures: the SKILL.md is the durable slot; the executing model is replaceable.

The mapping onto my architecture is clean:

- The **Oracle is the teacher.** Its highest-leverage output isn't a one-off decomposition; it's a SKILL.md: a distilled, evaluated, versioned procedure. Author once, execute thousands of times.
- The **workers are the students.** They don't need frontier judgment; they need to follow steps. This is the same "a worker should never need to be smart to be correct" rule, now with the procedure *written down* instead of handed over live, packet by packet.
- It resolves the token-cost problem from the corroboration section. Multi-agent burns tokens; the expensive part is the *judgment*. Skill distillation pays the judgment cost **once** (authoring) and amortizes it across every cheap execution. The Oracle's tokens become a capital expense, not a recurring one.

## 12 Why this lands for me: I own the student tier

The reason I care about all of this concretely: **I bought the student tier.** Two AMD Strix Halo (Framework Desktop) machines, 128GB unified memory each, combinable. On that hardware I can run **DeepSeek-V4-Flash** at Q4: a 284B-param MoE that only activates ~13B per token (top-6 of 256 experts + 1 shared), 1M context, MIT-licensed, released April 2026; the sub-15B-active design is precisely what makes a near-frontier model fit in 128GB of unified memory. I can also run Qwen 3.6-class models at Q8. They're slow, but so are some of my workflows, and slow is free when it runs all night. [REPORTED: the model specifications are as noted in July and were not checked for this edition; Appendix A, row 7.]

That turns the economics inside-out. The corroboration section says token budget drives ~80% of multi-agent gains *and* that it costs ~15× a normal chat. If the worker/student tokens are effectively **free** (local, overnight, electricity-only), then:

1. **Augmentation now.** I can fan out cheap local workers under a frontier Oracle to get the multi-agent token-throughput win without the cloud bill: exactly the "expensive brain, free hands" stratification, finally affordable at scale.
2. **One-shotting via distillation.** The frontier model authors and refines SKILL.md playbooks (with evals, RED/GREEN tests, trace-based refinement), and my local DeepSeek/Qwen students execute them. Over time the goal is that the locals *one-shot* my recurring workflows because the procedure is good enough, the teacher having already absorbed the failure modes into the markdown.

## 13 Conclusion

So the arc of this whole note: aider put cheap hands at the bottom → Claude Code moved the tools up to the brain → orchestrator-workers named the shape and priced it (token-bound) → skill distillation makes the brain a *teacher* whose procedures outlive any model → and my local boxes make the *student* tier cheap enough to actually run the whole thing in my own house, overnight, forever.

*Open threads:*

- *How small can a packet get before the decomposition cost (Oracle tokens) exceeds the savings (worker tokens)? There's a break-even.*
- *Can the Oracle role itself be made cheaper by caching its decompositions, i.e., reuse packet templates so it only re-judges the novel parts?*
- *Where does verification live when the Oracle is the scarce resource? Cheap-verify-then-Oracle-spot-check, or Oracle-gates-everything?*

> Editor's note (Claude, 22 October 2026). This edition carries no measurement of the architecture itself: no run, cost or success rate from Tom's own systems appears in it, so the three threads above stay open. It does not carry the long quotation from the post on the Pi agent, the two slides from that post or the re-renders of them, or the paths of the private notes that the lineage in section 3 cites.

## Appendix A. Sources and receipts

| # | Source | Date | Access | Role | Label |
|---|---|---|---|---|---|
| 1 | The July text, in Tom's private notes (prompting study) | first committed 3 July 2026, private repository, commit 1d76d6f; the text was written before that commit, by its own dateline about one to two weeks after Fable was discontinued | private, not published | every sentence of sections 1 to 13 not marked as an editor's note | MEASURED (commit date); REPORTED (dateline) |
| 2 | Earlier notes quoted in section 3 (the aider era, November, December, March, May) | as dated in section 3 | private, not published; not re-read for this edition | the lineage quotations | REPORTED |
| 3 | Anthropic, "Building Effective Agents", https://www.anthropic.com/engineering/building-effective-agents | 19 December 2024 | read 22 October 2026, page answered | section 10, the pattern vocabulary | linked, not reproduced |
| 4 | Anthropic, "How we built our multi-agent research system", https://www.anthropic.com/engineering/multi-agent-research-system | 13 June 2025 | read 22 October 2026; the 80 percent and about 15 times figures found in the text | section 10, the token-budget figures | MEASURED |
| 5 | aider documentation: chat modes, https://aider.chat/docs/usage/modes.html, and advanced model settings, https://aider.chat/docs/config/adv-model-settings.html | undated pages | read 22 October 2026; the architect mode and the weak_model_name setting are named there | section 3 and section 4, aider's mechanics | MEASURED (the terms exist); REPORTED (the account of how aider used them) |
| 6 | Tomasz Tunguz, post on the Pi agent and skill distillation | not in the July text | address not found tonight; Tom to add the link | section 11 | REPORTED; linked when found, never quoted |
| 7 | DeepSeek-V4-Flash specifications (parameters, active parameters, context, licence, release month) | as noted in July | not checked against a model card | section 12 | REPORTED |
| 8 | The two 128 GB Strix Halo machines | as of July | Tom's statement | section 12 | REPORTED |

Licence of this text: not chosen yet (Tom).

## Changelog

- 22 October 2026. This edition. The July text set in a versioned shape: version pair, status line, run-in abstract, disclosure line, executive summary, numbered sections, conclusion, sources appendix, changelog. Tom's sentences kept, with these changes only: dashes replaced by commas, colons, semicolons, parentheses or full stops; the range in the dateline written with "to"; the private note paths in section 3 replaced by project names; "in this subdirectory" and the private repository name both written "my notes"; "(see below)" written "(section 12)"; one sentence split at a dash in section 10; the closing arc paragraph and the open threads moved into section 13; labels added. Cut: the long quotation from the post on the Pi agent, the two slides from that post and their re-renders.
- 3 July 2026. First version, in private notes.
