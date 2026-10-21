DRAFT, not published, not reviewed by Tom, model output

# How I work: one day with agents {#how-i-work-one-day-with-agents}

This version: 22 October 2026
First version: 22 October 2026

Status: draft, written overnight from the day's records and not yet edited by me; refresh: none, dated edition.

**Abstract.** On 21 October 2026 I spent the day with a financial economist and former reinsurance CTO, setting up his machine and his project so that he can work with agents from a chat, while my own machine ran the reading and the writing around it. This page reports that day as method. My machine recorded 19 workflow runs between 06:52 and 22:47 Paris time: 206 agents, 27,470,022 tokens, 5,142 tool calls and 397.4 run minutes, overlapping (MEASURED). Seven runs carried one critique pass, twelve carried none, and none carried a refute panel or a vote. Work moved in three shapes: workflows of parallel readers and one synthesis, handoffs written as the whole first message of a session on another machine, and GitHub as the clock. Paper was the record. Two runs were killed, one lane declined its brief, the print daemon failed four times, and small leaks escaped two lanes. Section 6, the principal section, gives the numbers; section 7 gives what went wrong.

**Disclosure.** A Claude model drafted this page overnight from my run records, scripts, handoffs and the day's session record; I have not yet edited it, and I answer only for what remains after I do. Times are Paris time (CEST). Claims carry a label: MEASURED (read from a record or a file), REPORTED (a day file says so, no second receipt), INFERRED (judgement).

## 1 The desk

This section says what the page is and how it is laid out.

In 2025 I wrote that the right posture for agentic coding is to act as a curator rather than a producer: "We're preparing DJ sets, not composing symphonies." ([Hello World](https://mecattaf.dev/)). Last year that was a metaphor. On 21 October it was close to a plain description of my job. Most of what I did was not writing documents or typing configuration. I wrote briefs, read what came back, and decided what went forward; on his project, he decided what merged. The picture I keep is an editor's desk: readers go out in parallel, each with one beat, and one editor writes the piece from their notes.

I also wrote, in the [Enoki post-mortem](https://mecattaf.dev/enoki-postmortem/), that building that company "has made me very close to the concept of workflows." This page is what that closeness looks like fifteen months later. The request that produced it, as I typed it to an assistant on the night of 21 October:

> i must rite about my workflows and fully show that tothe workld

(my message, 21 October 2026, as typed)

Section 2 describes a workflow. Section 3 gives the rule that keeps verification light and the measured reason for it. Section 4 covers handoffs and the seats on a machine I do not own. Section 5 covers GitHub as the clock and paper as the record. Section 6, the principal section, gives the numbers of the day. Section 7 lists what went wrong and what each failure taught. Section 8 says what a reader can reproduce with public tools, and section 9 says what the method does not carry.

## 2 Workflows: many readers, one editor

This section describes the shape every workflow of the day shared.

A workflow is a short script run by [Claude Code](https://docs.claude.com/en/docs/claude-code/overview). It fans out many read-only reader agents in parallel, one lane each; every reader writes its own Markdown file and returns a small fixed schema; then one to three synthesis agents read those files in full and write named documents to a word target. All 16 scripts I wrote or commissioned that day follow the same skeleton (MEASURED):

```
meta      name, description, phases
COMMON    the goal in the owner's own words; the hard rules;
          the labels MEASURED / REPORTED / INFERRED;
          "return structured output only"
LANES     one { key, brief } per reader
Read      all lanes in parallel, one agent each, strong model, own file each
log       "reads: 17/17; missing: none"
Write     one to three agents, each told "YOU WRITE <path>, about N words"
Critique  optional, one agent, edits in place, says what it did not act on
log       what was left unverified
```

Three choices in that skeleton do most of the work.

First, the common preamble carries the goal in the owner's own words, verbatim. Every reader sees the same sentence, not a summary of it, so a lane cannot drift toward what an earlier agent thought I meant.

Second, the reader count goes to coverage. Lane counts in the day's scripts ran from 3 to 19 (MEASURED). Readers ran on Opus; synthesis, planning and editing ran on Fable (MEASURED in the run records, with one run whose nine readers were Fable and one morning run with a Sonnet researcher).

Third, the script logs what came back and what did not. A count of returns that names the missing lanes is cheaper than any verifier and catches the failure that matters most at this scale, a lane that silently produced nothing. Five scripts end with a line that states what was left unverified, for example "nothing ran on the Mac; one critique pass" (MEASURED).

Two variants appeared. Builder pipelines run stages in sequence, each stage's report passed as text into the next, then one critique and fix stage (4 scripts, MEASURED). The writer pipeline that ended the day on paper used one planner to write an outline and a question set, ten readers to answer it, two writers in parallel, one editor to merge them into one voice, and one finisher to print (MEASURED).

## 3 The light verification rule, and why

This section states the rule and the measurement behind it.

The rule is a short text file in my dotfiles that every seat reads. It was committed on 20 October 2026, the day before (MEASURED). Its reason is written into it: "Tom stopped critique waves by hand six times, and 77 refuter runs overnight refuted nothing, while the waves cost most of each run." The 77 runs were an earlier night's; the rule records them as a measurement, not as a feeling.

What it asks, in its own words: one verifier per finding or none; "At most one critique-and-revise pass, never iterated."; "Spend the agent budget on coverage (finders, readers, sweeps) and on synthesis, not on re-checking."; and still log what was left unverified, so that a light pass is never read as a checked one. It also carries the condition under which it dies: "Retire this rule if a verify pass ever removes a finding that mattered."

The day kept to it. Seven runs carried exactly one critique stage, twelve carried none, and no run had a refute panel or a vote (MEASURED in scripts and records). One critique found work: on the deploy build it returned "fix-first, 6 findings", and the fix stage after it ran (MEASURED). The morning read-up says it in so many words: "no verification stage; readers' summaries go to synthesis unverified."

The one exception is instructive. The second seat on the other person's machine ran a loop of extra lenses until dry, capped at five rounds, stopped at the cap "not dry", with 494 findings in 59 clusters (REPORTED). The rule is a file on my machine. It reached that seat only as sentences inside a handoff, not as a file the seat reads on every run (INFERRED). A rule travels only as far as the text that carries it.

## 4 Handoffs, and seats on a machine I do not own

This section covers how work crossed from my machine to his.

A handoff is a Markdown file that is the entire first message of a fresh session on another machine. It is written to run unattended and to leave files a human reads later. That day a workflow on my machine wrote five, from my brief, for the second Claude Code seat on his Mac: a triage that writes a situation file and a plain-language note for the owner; a build in six bodies of work, with "One workflow, one branch and one PR per body", each stopping until the owner says go; a walkthrough with one agent and no workflow, the owner and me at the table; an operations reference; and a paper of 30 rulings the owner fills in by hand (MEASURED, the handoff folder).

The unattended version chains the first four. Its first word is the keyword that starts a workflow. It tells the session "Nobody will answer you for the next hours", allows "one light critique pass at most per stage, never verify loops", forbids merging, because the owner merges, and asks for a report file "early and ... updated after every stage" (MEASURED). The folder's README admits what it did not test: the seat's login, the paste limit of the chat box, and whether the keyword fires from that chat at all (MEASURED). It also ships a one-line fallback for a chat box that truncates: read this file and follow it.

The machine underneath was set up in the morning with the owner present (REPORTED, session record). He switched on remote login himself; I matched the host key fingerprint on his screen against my keyscan; he clicked the package manager installer himself; GitHub login went by device code. Consent for passwordless sudo is recorded in my words as "for now", with a written path to remove it. From there the Mac is declared in a private dotfiles repository with [nix-darwin](https://github.com/nix-darwin/nix-darwin): nine generations in one day, each one a commit and an activation (REPORTED). One generation brought a [herdr](https://github.com/herdrdev/herdr) server and its web interface as background agents, reachable only inside our private network through [Tailscale Serve](https://tailscale.com/kb/1312/serve); another brought the two Claude seats, routed by project folder, each with its rules and five skills.

Steering happens from a chat. My Claude opens a workspace on his Mac over SSH, names it after its job, and pastes a handoff. A pane is read only as it is visible, never scrolled, and his seats are never prompted without his yes (REPORTED, the plan's standing constraint). On his side the whole interface is the chat in a browser.

## 5 GitHub as the clock, paper as the record

This section covers how decisions were timed and how outputs were kept.

Every change to his project went through a branch, a pull request and CI, and the merge was his act (REPORTED). That makes GitHub the clock of the day: a change exists when its pull request opens, it is ready when CI is green, and it is decided when the owner merges. The full build went in as one pull request of 135 files, with all 7 CI jobs green on the first run (MEASURED, run log: "The 15-minute watch was not needed"). In the afternoon he merged his first pull request himself, a change to a menu, from a Chromebook (REPORTED). Alerts stay out of the model's hands: a failed run or a changed source opens a GitHub issue through the `gh` command line, with no model in the alert path, and a weekly check opens an issue when the live site drifts from the repository (REPORTED).

Paper is the record. Long outputs go into a print daemon on my machine that renders Markdown, checks the length, prints double-sided during working hours and writes a receipt from the printer. The day's long documents were meant to be read on paper. Section 7 says how that went on this particular day.

## 6 The numbers of the day

This section gives the day's measured cost, by part of the day.

The run records on my machine give agent count, duration, tokens and tool calls for each workflow run; Table 1 groups them by part of the day (MEASURED, metadata only; no transcript or agent output was opened to make it).

| Part of the day | Runs started | Agents | Run minutes | Tokens | Tool calls |
|---|---|---|---|---|---|
| Morning, 06:52 through 10:39 | 8 | 68 | 164.1 | 7,742,193 | 1,481 |
| Afternoon, 13:34 through 15:09 | 5 | 32 | 70.5 | 3,967,614 | 733 |
| Evening, 20:56 through 22:46 | 6 | 106 | 162.8 | 15,760,215 | 2,928 |
| Day | 19 | 206 | 397.4 | 27,470,022 | 5,142 |

Table 1 counts runs by start time; run minutes overlap, so they exceed the wall clock. One afternoon build run of 7 agents has no duration, tokens or tool calls in its record, so the afternoon figures are a lower bound, not a measurement of that run. Source: the 19 run records, read on the night of 21 October 2026.

Four readings follow from the table.

First, the evening carried 57 percent of the day's tokens against 32 percent of its runs. The evening runs were reading runs, 10 to 24 agents each, while the morning runs were mostly small builder pipelines of 2 to 6 agents (MEASURED).

Second, the largest single run was a 24-agent reading pass at 4,136,670 tokens, and the longest was the writer pipeline at 61.8 minutes, the run that ended in a printed ten-page document (MEASURED).

Third, two runs were killed. A morning scoping run was stopped at 44.6 minutes after its second wave; a late run was stopped almost at once and relaunched with a better frame (MEASURED status). Its record shows 0.2 minutes against 825,695 tokens already spent, and I have not reconciled the two figures.

Fourth, the numbers on the other machine are not in this table. His second seat, given one handoff, ran five workflows with 43 agents, finished in 1 hour 44 minutes of session time, and opened a draft pull request (REPORTED).

Two more runs started after the last record and are not counted: the relaunch, declared at 22 agents, and the overnight writing run that drafted this page, declared at 27. With both, the day planned 255 agents on my machine (INFERRED, by addition from the scripts).

These are measures of effort, not of quality. Nothing in Table 1 says whether any document was good.

## 7 What went wrong, and what it taught

This section lists seven failures in the order of what they cost, each with its lesson.

1. A lane declined its brief. In a 19-lane capture of the Mac, run with the owner's consent, eighteen lanes wrote their folders; the lane asked to record the machine's privilege posture declined, and the index agent then declined to consolidate, both on consent grounds (MEASURED, the capture index). The agent was right to pause and wrong on the facts: consent for the day was on record, but the record was in my session, not in its brief. I wrote the index myself. The lesson is operational: the consent record travels inside every brief that touches another person's machine, and any lane that writes outside its own folder says so in its first line.

2. The print daemon failed four times. For a Markdown job the daemon receives the rendered PDF as a file path, a string, while one line of its code expects a dictionary, so the submit step throws after a successful render (REPORTED, my follow-ups list). Four jobs failed, at 11:57, 13:25, 21:40 and 22:58, the last one the printed ten-page document of section 6 (MEASURED, the failed jobs folder). The workaround was to print the rendered PDF directly with `lp`, double-sided (REPORTED: a 12-page paper printed that way at 11:59). The fix is named and not yet applied. The service is left in its failed state on purpose, as the machine's failure marker, because my runtime rules say "Do not suppress unexpected coredumps or service failures."

3. Containment leaked at the edges. The standing case is older: in September 2026 a test sourced a cleanup command and deleted the live session sockets of my desktop (REPORTED, my runtime rules). Since then any test that sources a shell fragment or cleans runtime directories runs under a wrapper that gives it a private runtime tree and its own process namespaces, and the rules say plainly what the wrapper is not: "runtime isolation, not a full filesystem sandbox." The day added four small cases (REPORTED). On his machine, one reader's search of the whole disk may have walked file names under his documents before it timed out, with no contents read, and the run reported this itself. The capture left two empty files in a temporary folder through bad redirects, left in place because the rules forbade deleting. A token he had pasted into a temporary file was securely removed once his keychain held it. On my machine, a search for a port number matched the digits of an unrelated process id and killed someone else's process; the operations handoff now says to read the exact process id and kill that one only. The lesson is the one from item 1, at file level: a lane says, first, everything it writes outside its folder.

4. Permissions drifted. An environment variable on his machine switched on an automatic permission mode that rewrote the shared settings within minutes of each apply, and his seat handed a merge back twice (REPORTED). The settings writer in his dotfiles now restates the permissions and removes that variable on every apply; that took four of the nine generations.

5. Seats ran out of budget. My second seat stood at 98 percent of its weekly allowance in the morning, and a session expiry killed 10 agents (REPORTED). The overnight plan now checks both seats in its first hour and stops one seat's lanes at a fixed time.

6. The harness guard fired 14 times. Readers that described settings files returned text that looked like instructions to change permissions; the harness neutralised it and the runs went on (MEASURED, run logs). Nothing was lost, and the guard did its job.

7. Smaller frictions (REPORTED): a device login stuck twice on a forced terminal before a non-interactive attempt worked; Tailscale Serve refused to start from SSH and had to run from his desktop session; a local model service stopped after an activation because a clean exit is not restarted by its policy; someone other than my Claude typed into a live pane; a laptop could not reach the Mac until its VPN was turned off.

Items 1, 3 and the exception in section 3 are one failure seen three times: an agent acts only on what its brief carries. My context is not its context.

## 8 What you can reproduce

This section separates what a reader can run with public tools from what is mine.

With public tools:

1. A workflow as a script, in the skeleton of section 2: one preamble with the goal in the owner's words and the hard rules, a lanes array, parallel readers that each write a file and return a small schema (lane, file, summary, facts, quotes, what was not done), a log line that counts returns and names the missing, one to three synthesis agents with named outputs and word targets, and a closing log of what was not verified. Claude Code runs it.
2. The light verification rule as a text file the agents read, with its reason and its retirement condition written into it.
3. A handoff as the whole first message: preconditions, a stop point that waits for a human word, "never merge", a report file written early and after every stage, and a one-line fallback for a chat box that truncates.
4. Remote seats: [nix-darwin](https://github.com/nix-darwin/nix-darwin) for the machine, a [herdr](https://github.com/herdrdev/herdr) server and its web interface behind [Tailscale Serve](https://tailscale.com/kb/1312/serve), two Claude seats routed by folder, and steering by reading the visible pane only.
5. GitHub as the clock: branch, pull request, CI, the owner merges; failures open an issue from the run through `gh`, with no model in the alert path.
6. Labels on every claim, MEASURED, REPORTED, INFERRED, and a banner on every draft.

Mine, in my dotfiles, not packaged for anyone else: the print daemon, the runtime isolation wrapper, the project command line I keep my commitments in, and the launcher that routes a folder to a seat.

## 9 What the method does not carry

This section restates the method, re-counts the day, and says what lies outside it.

The method is this: many readers, one editor, light verification, handoffs that carry everything the next session needs, GitHub as the clock and paper as the record. On 21 October it ran 19 workflows and 206 agents on my machine, and five workflows and 43 agents on his (REPORTED); one critique pass where a run had one, none elsewhere; one declined lane, four failed print jobs, small leaks at the edges and a permissions drift that took four generations to pin down.

Five things stay outside it. It does not carry judgment about what to ask; every brief on the day was mine, and the late run I killed was relaunched because I gave it a better frame, not because an agent asked for one. It does not carry consent; consent travels only if the brief carries it. It does not verify; findings went to synthesis unchecked by design, and the rule says what would retire it, which has not happened yet. It does not measure quality; Table 1 counts effort. And no one outside my desk has rerun any of it.

What you can take from this page is the shape and the failures, not a result.

Curate the briefs; the agents do the rest, and only the rest.

T

## Appendix A. Sources

All sources are private records on my machine, not published; this page reports from them and does not reproduce them.

| Source | Date | Read | Role |
|---|---|---|---|
| 19 workflow run records, metadata fields only | 21 October 2026, 06:52 through 22:47 | night of 21 October 2026 | Table 1, the killed runs, the guard count |
| 16 workflow scripts, meta, phases and lane arrays only | 21 October 2026 | night of 21 October 2026 | section 2, critique counts in section 3 |
| The light verification rule file, my dotfiles, committed on a branch of the public repository | 20 October 2026 | night of 21 October 2026 | section 3 quotations |
| My runtime rules file, my dotfiles | last changed 16 September 2026 | night of 21 October 2026 | section 7 items 2 and 3 |
| The handoff folder and its README, including the unattended handoff | 21 October 2026 | night of 21 October 2026 | section 4 |
| The day's timestamped session record | 21 October 2026 | night of 21 October 2026 | sections 4, 5 and 7, every REPORTED item |
| The capture index of the Mac | 21 October 2026 | night of 21 October 2026, three passages only | section 7 item 1 |
| The print daemon's failed jobs folder and the follow-ups list | 21 October 2026 | night of 21 October 2026 | section 7 item 2 |

Public pages linked: [Hello World](https://mecattaf.dev/) and the [Enoki post-mortem](https://mecattaf.dev/enoki-postmortem/) on this site; [Claude Code](https://docs.claude.com/en/docs/claude-code/overview); [nix-darwin](https://github.com/nix-darwin/nix-darwin); [herdr](https://github.com/herdrdev/herdr), Apache 2.0; [Tailscale Serve](https://tailscale.com/kb/1312/serve).

## Changelog

- 22 October 2026: first version, drafted overnight by a model from the sources in Appendix A; not yet read or edited by me.
