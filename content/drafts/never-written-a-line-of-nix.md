DRAFT, not published, not reviewed by Tom, model output

# Tech literacy in 2026: I maintain, I have never written a line of Nix {#never-written-a-line-of-nix}

Thomas Mecattaf

This version: 22 October 2026
First version: 22 October 2026
Status: draft, not reviewed by Tom; not for any surface before his per-post yes, and not for a pushed branch before he rules on D11 (see the drafter's note).
Refresh: none, dated edition.

<!-- Drafter's note, not for the page. Lane A3c of the overnight run of 21 to 22 October 2026, BLOG-14 post 4. Three voices, kept apart on purpose: (1) the header above and the abstract below take the generic shape of a versioned report (version pair, status, run-in abstract, disclosure, numbered sections, a conclusion that ends on scope, a sources appendix, a changelog); no wording of the counterpart's is copied and he is not named. (2) Sections 1 through 7 are the drafter's proposed prose in the register of Tom's two published posts; every sentence there is the model's unless it is inside quotation marks, and every fact in it traces to a note in Appendix B, to Tom's published Enoki post, or to a count on the public dotfiles repository. (3) Appendix B is Tom's own typing, verbatim, typos kept, cuts marked [...]. Gaps the notes do not fill are marked [Tom: ...]; nothing was invented to fill them. D11 FLAG: Appendix B and the quotations in the body are text from ~/notes. The overnight plan's D11 default is that no ~/notes text leaves this machine except the two public posts and the style sheets, while D8 defaults to pushing this branch. Until Tom rules, this file should stay out of any pushed commit. Cuts made from the January 2025 note per the publication map: two Columbia instructors' names, one vulgarity, and everything outside the Linux sections (domains, business plans, the talks list, the coach). -->

**Abstract.** This page narrates one path from Kali Linux on a Nokia N900 to three NixOS machines declared in one public repository, and asks what technical literacy means when the person who maintains that repository reports that he has never written a line of its language. The path is told from the author's notes of January 2025 through August 2026, which Appendix B quotes as typed. The repository, github.com/mecattaf/dotfiles, holds 1,747 commits from 4 May 2024 through 21 October 2026; 1,152 of them fall on or after 20 June 2026, the day its Nix flake skeleton was committed, and 780 of those 1,152, or 67.7 percent, carry a co-author trailer naming a Claude model (MEASURED on the local checkout, 22 October 2026). The trailer count is a floor on the share of commits a model co-wrote, not a measure of who wrote the other 372, so the claim in the title remains the author's report (REPORTED). What literacy means now is stated as the open question and left for the author's own answer.

**Disclosure.** A language model drafted this page overnight from the author's notes and from the public repository. The notes in Appendix B are his, as he typed them; the sentences of sections 1 through 7 that sit outside quotation marks are the model's proposal until he rewrites or approves them. [Tom: replace this with your own disclosure sentence, to be reused unchanged on every page.]

## 1 The page I wrote first

In January 2025 I wrote a sitemap for this website. Its first topic was "how i run my tech", and its first section was my lineage on Linux: a list of bullets meant to become a post. The post was never written; this site still carries two posts.

Eighteen months later I found the list again and wrote under it: "coming back here 18 months since writing that initial page. the impulse to do that was the correct one." In August 2026 I gave the post a title, "tech literacy in 2026", and a thesis: the "full journey to linux narrated, positioning nixos as the final form of that". The aside I put in brackets is the reason the post exists: "(i maintain; never written a line of nix ever)".

This page is that post. Sections 2 through 4 follow the lineage in the order my notes give it; section 5 is NixOS; section 6 is the question the title asks; section 7 says what the page does not show.

## 2 From a phone to a tiling window manager

The lineage starts with a phone. I used Kali Linux on a Nokia N900 to run penetration tests on wifi networks, and I rooted my Android phones with custom ROMs. [Tom: the phone lineage, which the January note planned to list.]

I came back to code through data science at Columbia, in introductory Python classes, with Ubuntu in a dual boot or a virtual machine. I stayed on Windows because it ran Rekordbox, until it killed my Dell XPS 13 2-in-1.

My first job, as a venture analyst at Charge Ventures from 2019 to 2021, was not a coding job on paper. It came with a CentOS server on a DigitalOcean droplet, where weekly bash scripts on a cronjob pulled the whole Crunchbase dataset and cleaned it with Python and Postgres. My note calls it a "one-man ETL setup". The same cheap machine hosted the first Stats for Startups web server for over five years. In that job I also met an early GPT 2 model through a private beta in 2019, and my note records that I was "underwhelmed by it".

Since Windows had killed my devices, I vowed to move to Linux fully. As a Covid passion project I went down the tiling window manager rabbit hole, starting with i3 on Regolith Linux. I came back to Vim, learned "REAL git", and learned to read the manual; my note says it "felt like building legos". By the end of that stretch I judged that I knew enough Linux to be a "senior devops engineer level sysadmin" (REPORTED: my own estimate, written in January 2025).

## 3 Dotfiles, then a builder

My January note opens the next section with a sentence I still agree with: "Dotfiles are meant to be hidden in the OS. this has changed a lot for me in the past few years." In August 2026 I placed the start of that obsession, with dotfiles and with the Wayland tools, in my Kumospace days, and then Enoki.

Enoki is the company I wrote about in my [postmortem](#enoki-postmortem), which names what it did to this habit in a sentence I published in July 2025: "Building this company made me so close to DevOps and Linux and the Wayland display environment that I still run Linux."

The public dotfiles repository starts on 4 May 2024, and commit messages mention chezmoi from 7 May 2024 (MEASURED). By January 2025 my plan was to go from "Zen", a Bluebuild based system, to an Enoki OS, and to rename my COPR repository to Enoki. By July 2026 I had moved to "a new fedora builder called `harness` that was another iteration over "zen"". [Tom: what Zen and harness each did, when each started, and what made you leave them.]

## 4 Automating the wrong thing

One note from August 2026 recalls an idea from before Nix: "recall my hashicorp terfaform/opentofu idea. this is pre-nix, but it was focused on automating the wrong thing. deployment is one-time and easy, but bulding is the hard part." [Tom: what the Terraform and OpenTofu idea was, and when you had it.]

## 5 NixOS, and the line I have not written

The repository's first Nix commit, a flake skeleton for four hosts, is dated 20 June 2026 (MEASURED). On 2 July I wrote that I was "currently in the process (as of july 2 2026) of moving to nixOS, which is fully deterministic, after years of fedora + copr + chezmoi-managed dotfiles." By 23 August my note reads: "now i run a nixos fleet". Today the repository's README describes one flake that configures three NixOS hosts with Home Manager (MEASURED).

That flake is 139 Nix files and 20,416 lines at commit 032cc87d of 21 October 2026 (MEASURED). I maintain all of it, and I have never written a line of it (REPORTED). Of the 1,152 commits since the flake skeleton, 780 carry a trailer naming a Claude model as co-author (MEASURED). The other 372 carry no trailer, and a missing trailer does not say who wrote a commit, so the count supports the claim without proving it.

[Tom: what "i maintain" means on an ordinary day: who proposes a change, how you read it, what makes you merge it or refuse it, and what you do when a rebuild fails.]

## 6 Literacy

The thesis in my August note is that with NixOS "you don't have to handle the complexity anymore". The same week I wrote down where the journey had taken me: "i went full circle from "i can't do it" to "i might build tools for devs" to "i AM a dev"." The note goes on to ask whether "the same journey exists for me in the realm of sales".

[Tom: what tech literacy means in 2026, in your words. The 14 October desk proposed "reading and ruling on a declarative system that agents write"; that sentence is an agent's, not yours, and is not used here.]

## 7 What this page does not show

This page follows one path from a Nokia N900 to three NixOS hosts declared in 139 files and 20,416 lines, and counts 780 of 1,152 commits since 20 June 2026 that name a model as co-author. It does not show who wrote the 372 commits without a trailer, so the title stays a report rather than a measurement. It does not date Zen or harness, which my notes name without dates, and it does not say what the fleet runs. The literacy question of section 6 is open until I answer it in my own words.

[Tom: a closing line in your words, and the signature T.]

## Appendix A. Sources

1. The January 2025 sitemap for this website, in the author's private notes. Written January 2025 (REPORTED by the author's July 2026 note; the repository's history begins at a 3 July 2026 migration commit). Quoted in Appendix B, Linux sections only.
2. The author's update to that sitemap, private notes, dated in its text "as of july 2 2026". Quoted in full in Appendix B.
3. A chat the author typed on 23 August 2026, date given in its first line, private notes. One paragraph quoted in Appendix B.
4. A chat continuing it, 24 August 2026 (REPORTED: date given by the 14 October desk), private notes. Two lines quoted in Appendix B.
5. "Postmortem of a Venture-Backed Startup", this site, published 3 July 2025. One sentence quoted in section 3.
6. github.com/mecattaf/dotfiles, public. Counts read on the local checkout at commit 032cc87d (21 October 2026), accessed 22 October 2026: commit count with `git rev-list --count`, trailers by searching commit messages for "Co-Authored-By: Claude", Nix files and lines with `git ls-files '*.nix'`, first commits and first chezmoi mention from `git log`. The local checkout may differ from the remote by unpushed commits.

## Appendix B. Notes, as typed

These are my notes, exactly as I typed them, with typos, lowercase and missing apostrophes kept. Cuts are marked [...]. Each is dated.

**January 2025**, from the sitemap for this website (date REPORTED by the July 2026 note):

> List of topics to showcase:
> - Tech stack ie. "how i run my tech" + rename my COPR to Enoki
>
> ### 1) "Zen" to Enoki OS: Bluebuild based system (and show lineage)
> - Used Kali linux on the nokia n900 for doing penetration testing on wifi networks
> - Would root my android devices with custom ROMs (and list the phone lineage)
> - Rediscovered coding with Data Science at Columbia ([...] intro to python for data science classes); dual booted ubuntu or used it on virtual machine
> - stuck with windows because it has rekordbox but eventually stopped because it killed my dell xps 13 2-in-1
> - at my first job, i was given a CentOS server on a digitalocean droplet and we had automated weekly scripts in bash + cronjob which pulled the entire crunchbase dataset and do some data cleaning with python and postgres (one-man ETL setup)
> - on this cheap cloud computer we also hosted the first statsforstartups webserver which held for over 5 years
> - although on paper my first job as a venture analyst at charge ventures (2019-2021) i got to flex my coding skills by using a lot of ds/ml and ai tooling that were still in early days. this included interacting with an early GPT 2 model via private beta in 2019 and i remember feeling underwhelmed by it. this also includes early interaction with clay and baseten's product where the available models were tools like image styletransfer and BERT-based transformer text summarization
> - since windows killed my devices i vowed to transition to linux fully. as a covid passion project, i entered the tiling window manager rabbit hole starting with i3 on regolith linux: https://regolith-linux.org/ which is now past version 3: https://regolith-desktop.com/
> - i rediscovered vim and learned REAL git and generally reading the [...] manual (rtfm) (felt like building legos). at this point i learned enough about linux to be a senior devops engineer level sysadmin.
> - LINK TO ENOKI POSTMORTEM
>
> ### 2) "dots-zen" to Dotfiles
> Dotfiles are meant to be hidden in the OS. this has changed a lot for me in the past few years.

**2 July 2026**, the update written under that sitemap:

> coming back here 18 months since writing that initial page. the impulse to do that was the correct one. some things have changed, from a technical perspective specifically: i moved to a new fedora builder called `harness` that was another iteration over "zen".
> i am currently in the process (as of july 2 2026) of moving to nixOS, which is fully deterministic, after years of fedora + copr + chezmoi-managed dotfiles.
>
> i was not sure i would be able to find the original telling of my journey with linux (the readme.md written in jan 2025) but now that i did we are in a good place. this can be the foundation for some nice blog posts

**23 August 2026**, from a chat typed on a thin client:

> this is a good time to segue into my journey with linux: i started a few years ago, i became somewhat obsessed with "dotfiles" and the wayland tools. it started during my kumospace days, then enoki.. i got slowly better and better, with claude chat learning to code and learning what to delegate to ai to code. you can find a lot of those thoughts and circumambilation in the notes as well (in due time). now i run a nixos fleet, i build and deliver end to end fullfledged ai projects for companies, and i'm scoping massively ambitious projects. i m what you could say a "super linux sysadmin" at this point. i went full circle from "i can't do it" to "i might build tools for devs" to "i AM a dev". perhaps the same journey exists for me in the realm of sales - a conversation to be continued later.

**24 August 2026**, from the continuation of that chat (date REPORTED by the 14 October desk):

> "tech literacy in 2026": full journey to linux narrated, positioning nixos as the final form of that - you don't have to handle the complexity anymore (i maintain; never written a line of nix ever)

> recall my hashicorp terfaform/opentofu idea. this is pre-nix, but it was focused on automating the wrong thing. deployment is one-time and easy, but bulding is the hard part.

## Changelog

- 22 October 2026: first version, drafted overnight by a model from the notes in Appendix B and the public dotfiles repository; not reviewed by Tom.
