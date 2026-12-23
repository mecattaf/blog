# Morphium

Draft for the maintainer of Domicile, 23 December 2026.

Morphium is a shell for [Domicile](https://github.com/cprussin/domicile). A model writes each piece of the interface as HTML, and the shell morphs that HTML into the page. A piece that proves itself is promoted to a plugin: a file in the shell's repository, edited from then on and never generated again. The person using it starts from an empty desk and builds the whole shell, one surface at a time.

Nothing runs yet. I am sending this before writing code because every choice below is still cheap to change, and you know the engine these choices have to live on.

How to read it:

- Each claim links to the file, pull request or page it comes from, so a model can follow any of them in depth. Repository links are pinned to the commit I read. Domicile links are at `bb1ebaed` (23 December 2026).
- Everything was read from source and docs. Nothing was run on a desk.
- The questions are collected in "Where I would like your pushback". If you answer only three, make them 2, 8 and 12.

The two things I most want are your view of Idiomorph, and your view of the most Chromium-native way to do what Turbo and Datastar do with it.

## The parts

| Part | What it does in Morphium | Weight |
|---|---|---|
| [Domicile](https://github.com/cprussin/domicile) | Windows, input, the engine, the shell contract | Everything underneath |
| [Idiomorph](https://github.com/bigskysoftware/idiomorph) | Turns new HTML into the smallest change to the live page | The foundation |
| [Cordis](https://github.com/cordiverse/cordis) | Holds behaviour as plugins that can be removed cleanly | The other half |
| [Yjs](https://github.com/yjs/yjs) | Remembers the layout across reloads and disconnects | Small |
| [Tailscale](https://tailscale.com/kb/1312/serve) | The only wire between the laptop and the server | Plumbing |
| [Open Artifacts](https://github.com/openartifactsai/open-artifacts) | A document or a sheet beside a conversation | One kind of window |

No framework renders the page. Your docs call the contract framework-agnostic ([WRITING-A-SHELL.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/WRITING-A-SHELL.md)), and the [vanilla](https://github.com/cprussin/domicile/tree/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/examples/shells/vanilla), [minimal](https://github.com/cprussin/domicile/tree/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/examples/shells/minimal), [dioxus](https://github.com/cprussin/domicile/tree/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/examples/shells/dioxus) and [effects](https://github.com/cprussin/domicile/tree/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/examples/shells/effects) examples show it holds.

## Starting from nothing

This is how it should feel to a person who starts with nothing and ends with a whole shell.

1. **An empty desk.** Domicile starts Morphium and there is almost nothing on screen. A terminal still opens on its usual key, so the desk is usable from the first second.
2. **The first request.** The person asks for a surface in one sentence. For example: a sidebar that lists the open windows by workspace. The request goes to a model on a server they own.
3. **The outline is there at once.** The surface's outline is on screen before the model has written anything: named regions, each a placeholder at its final size. Nothing waits for the model, and nothing jumps when content arrives. Domicile draws no frame until `Shell` returns, so the very first frame can already hold every outline.
4. **Content arrives while it is written.** The regions fill in as the model writes, item by item. The HTML carries no script. Its buttons only name commands that the shell already knows.
5. **A change happens in place.** The person says what to change: tighter rows, group by workspace, keep the highlight. The same surface changes where it stands. Whatever did not change is the same element as before, so a field keeps its text and its caret, and a window keeps drawing.
6. **Keep, then promote.** A version the person likes is kept, and opens next time with no model call. A surface used every day is promoted: its markup, styles and behaviour become a plugin file in the repository, with its commands and its cleanup. From then on it is edited like any other code.
7. **The next surface.** A launcher, a terminal list, notifications, a lock screen. Each is built from the parts and commands of the ones before it, so it arrives faster and looks related.
8. **A document beside a conversation.** The person asks an agent for a sheet. It opens as a window next to the chat. A comment on a range of cells goes back to the agent that made the sheet.
9. **Leaving and coming back.** The lid closes, the shell reloads, or the server drops. Local windows carry on. On return the layout is restored and terminals reattach by address.
10. **The shell is theirs.** Every surface on screen is a promoted plugin. Using the desk needs no model. The model is only for changing it.

## Why each part is there

### Idiomorph: the foundation

The model writes HTML as text. It cannot see the live nodes. Something has to map that text onto the page that is already there and change as little as possible. That is a morph, and [Idiomorph](https://github.com/bigskysoftware/idiomorph/blob/e695500bcf86f6cdc31220eb6bbbe8fba7d9a1dc/README.md) is the one I chose.

Why this one:

- **It matches by id sets.** An element matches when the ids found beneath it overlap with the new content's. A region stays the same node even when the model reorders or rewraps it ([CONCEPT.md](https://github.com/bigskysoftware/idiomorph/blob/e695500bcf86f6cdc31220eb6bbbe8fba7d9a1dc/CONCEPT.md)).
- **It moves matched nodes with `moveBefore`** when the browser has it, which keeps focus, frames and other live state ([source](https://github.com/bigskysoftware/idiomorph/blob/e695500bcf86f6cdc31220eb6bbbe8fba7d9a1dc/src/idiomorph.js)).
- **It has the hooks for a fence.** `beforeNodeMorphed`, `beforeNodeRemoved` and `beforeAttributeUpdated` refuse a change by returning false.
- **It is small.** 10.6 kB minified and 3.8 kB gzipped at [0.8.0](https://github.com/bigskysoftware/idiomorph/releases/tag/v0.8.0), no dependencies, 0BSD, an ES module.

How I plan to use it: unchanged, not forked, behind a small wrapper that one Cordis plugin owns. One morph per finished revision of one surface. Never on windows.

What I already know is weak, from the source and the issues:

- **A silent fallback.** Its `moveBefore` wrapper calls `insertBefore` when `moveBefore` is missing or throws, and says nothing. On your engine that turns a kept `<webview>` into a reconnected one.
- **Scroll and focus.** Scroll position is not handled ([#26](https://github.com/bigskysoftware/idiomorph/issues/26), open). Focus is restored only for an `<input>` or `<textarea>` that has an id.
- **Animations.** Moving a node to another parent restarts its CSS animations, even with `moveBefore`. A comment in the source says so, and [#166](https://github.com/bigskysoftware/idiomorph/issues/166) measured it. The fix for same-parent reorders is on `main` only.
- **Cost.** Each call parses the whole string and builds id sets for both trees. Skipping unchanged subtrees is still a draft ([#144](https://github.com/bigskysoftware/idiomorph/issues/144), [PR #162](https://github.com/bigskysoftware/idiomorph/pull/162)). [PERFORMANCE.md](https://github.com/bigskysoftware/idiomorph/blob/e695500bcf86f6cdc31220eb6bbbe8fba7d9a1dc/PERFORMANCE.md) and [#143](https://github.com/bigskysoftware/idiomorph/issues/143) cover the rest.
- **It does not stream.** Each call removes old nodes that are missing from the new content. Morphing a half-written revision into a live surface would remove the part the model has not reached yet, and with it the state those nodes held. So a morph is the step that commits a revision. It is not the step that shows HTML while it is written.
- **Releases are rare.** 0.8.0 is from 5 September 2026, and later fixes sit unreleased on `main` ([CHANGELOG.md](https://github.com/bigskysoftware/idiomorph/blob/e695500bcf86f6cdc31220eb6bbbe8fba7d9a1dc/CHANGELOG.md), [ROADMAP.md](https://github.com/bigskysoftware/idiomorph/blob/e695500bcf86f6cdc31220eb6bbbe8fba7d9a1dc/ROADMAP.md)).

### In the wild: Turbo and Datastar

Idiomorph's README names two users under "Usage in the wild". I checked both against their own code.

- **Turbo still imports it.** [morphing.js](https://github.com/hotwired/turbo/blob/13fc0db0d017d7313ed0cb4729ce9729c2686cef/src/core/morphing.js) is a thin wrapper over `Idiomorph.morph`. An element marked `data-turbo-permanent` is left alone, and each morph can be cancelled through an event. Turbo uses it for [page refreshes](https://turbo.hotwired.dev/handbook/page_refreshes), for frames, and for [stream actions](https://github.com/hotwired/turbo/blob/13fc0db0d017d7313ed0cb4729ce9729c2686cef/src/core/streams/stream_actions.js) that ask for a morph. Release 8.0.23 pins `~0.7.4`, and [main](https://github.com/hotwired/turbo/blob/5fef20d57f1e09dc41c5083f5604fe7bb6a5dea6/package.json) pins `~0.8.0`.
- **Datastar no longer imports it.** At 1.0.5 its client carries its own TypeScript morph inside the handler for patch events ([patchElements.ts](https://github.com/starfederation/datastar/blob/fb03989a5fbb5584d15198e1a4bac151a848ef08/library/src/plugins/watchers/patchElements.ts)). The design is the same: id sets, a pantry, `moveBefore`. The server sends [`datastar-patch-elements`](https://data-star.dev/reference/sse_events) events over server-sent events. Each event carries complete elements that name their target by id, a mode (`outer`, `inner`, `replace`, `prepend`, `append`, `before`, `after`, `remove`) and an optional view transition. State travels beside the HTML as `datastar-patch-signals`. The format every server must produce is in the [SDK decision record](https://github.com/starfederation/datastar/blob/fb03989a5fbb5584d15198e1a4bac151a848ef08/sdk/ADR.md).
- **htmx 4 has absorbed the algorithm too**, as its `innerMorph` and `outerMorph` swaps ([guide](https://github.com/bigskysoftware/htmx/blob/b3ad39a947fe6ee48dd5e9958959e24964dac430/www/src/content/docs/morphing-swaps-guide.md)).

So two of the three best-known users now carry their own copy, and only Turbo depends on the library. I read that as: the algorithm is proven, and the package is optional.

The two shapes differ, and Morphium has to pick one:

- **Turbo's shape.** Render the whole page again, morph everything, keep the permanent elements.
- **Datastar's shape.** A long-lived stream of small events. Each one is a complete element addressed by id.

Morphium's surfaces are written one at a time, so Datastar's shape is closer: one surface per event, addressed by its id, with the layout travelling beside it. From Turbo I would take two things. The first is the permanent fence, for windows. The second is the refresh, as the way back after the shell reloads: render every kept surface from its saved source and morph once.

### Cordis: behaviour and lifetime

Generated HTML carries no script, and your shell page would refuse it anyway. So behaviour needs a home with a clear lifetime. That is [Cordis](https://github.com/cordiverse/cordis/blob/8dece7f6eaa8ee464ac62a2982476056f635cecf/README.md).

- A plugin is a function that is given a context.
- Everything a plugin adds goes through [`ctx.effect()`](https://github.com/cordiverse/cordis/blob/8dece7f6eaa8ee464ac62a2982476056f635cecf/docs/guide/essentials/effects.md) and is undone when the plugin is disposed.
- A plugin names the services it needs with `inject` and waits until they exist.
- Each `ctx.use()` returns a [fiber](https://github.com/cordiverse/cordis/blob/8dece7f6eaa8ee464ac62a2982476056f635cecf/docs/guide/advanced/fiber.md), one running instance that can be disposed.

The [paper](https://arxiv.org/abs/2608.25512) behind it states the guarantee I want: removing a component reverts everything it did.

In Morphium there is one Cordis context in the shell page. Each surface, command and key binding is a plugin. Removing a surface removes its region, its listeners, its key grabs and the commands it answers. A click in generated HTML reaches behaviour through one delegated listener that reads a command name from the element.

Promotion means the behaviour becomes a module file under the shell root, loaded with `import()` and `ctx.use()`. Your page refuses `blob:` and `data:` scripts and code built from strings ([SHELL-PACKAGING.md, Scripts](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/SHELL-PACKAGING.md#scripts)), so a file is the only way a promoted surface can run. The platform enforces the split I wanted anyway: generated things are markup, kept things are files.

What I already know is weak:

- **It is not stable.** The current release is [4.0.0-rc.16](https://github.com/cordiverse/cordis/releases/tag/v4.0.0-rc.16) (20 December 2026). The README says the API may change without notice, and this release renames events and moves built-in hosts to symbol keys. I would pin one version.
- **Only the core fits your script rule.** I searched the core package and found no `eval` and no `new Function`. The declarative loader beside it builds a `new Function` around `eval` when it loads ([expression.ts](https://github.com/cordiverse/cordis/blob/8dece7f6eaa8ee464ac62a2982476056f635cecf/packages/spec/src/expression.ts#L7-L11)), and its [hot reload](https://github.com/cordiverse/cordis/blob/8dece7f6eaa8ee464ac62a2982476056f635cecf/packages/hmr/README.md) needs Node internals. So plugins are wired in code, and `domicile dev` covers reload during development. Nobody has run Cordis in a shell page.
- **It reverts. It does not confine.** A plugin can reach everything the page can. Your compartments plan ([#3588](https://github.com/cprussin/domicile/issues/3588)) is the relevant work.

Where it comes from: Cordis grew out of [Koishi](https://github.com/koishijs/koishi). DeepSeek Harness vendors it ([manifest](https://github.com/deepseek-ai/deepseek-harness/blob/e018ed8b99eca2bef24dcd5299146e4e9ab002c4/vendor/README.md#L9-L20)), hosts the [primer](https://deepseek-harness.github.io/deepseek-harness/reference/cordis-primer) that Cordis's README links, and has a [creator mode](https://github.com/deepseek-ai/deepseek-harness/blob/e018ed8b99eca2bef24dcd5299146e4e9ab002c4/docs/user/develop/practice/dynamic-cordis.md) in which a model writes persistent plugins from a prompt. That is the closest public thing to promotion.

### Yjs: the layout's memory

This is a small part. [Yjs](https://github.com/yjs/yjs) holds the layout and nothing else: which leaves exist, where they sit, and what each one points at. A leaf is an address that means the same thing on any machine: a terminal session on the server, a URL, an app. Yjs does not hold what a window shows.

The laptop owns the layout and writes every change. The server keeps a copy. After a reload or a disconnect, the shell reads the real desk from Domicile, writes the difference into the document as one update, and the two copies exchange what each is missing. In the page it lives in IndexedDB ([y-indexeddb](https://github.com/yjs/y-indexeddb)) under a prefixed name, because all shells share one origin ([WRITING-A-SHELL.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/WRITING-A-SHELL.md#L83-L86)). The server copy would sync over [y-websocket](https://github.com/yjs/y-websocket).

The reason it exists is in your [KNOWN-GAPS.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/KNOWN-GAPS.md): hot-swapping a shell reloads the page, so a shell loses state kept in its page. A shell that changes itself all day reloads often.

What I am unsure of:

- **Agents can already read the desk.** [`domicile mcp`](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/CLI.md#L765-L876) lets an agent list windows and act on them, over HTTP too. So Yjs is not needed for that. Its job is memory, and a copy on the server.
- **One writer may not need it.** If only the laptop writes, a versioned file with compare-and-set would do. A merging document earns its place only if a second writer, such as an agent on the server, is allowed.
- **Yjs has no move.** The layout would be stored flat, by address, and not as a tree. [Loro](https://github.com/loro-dev/loro) has a movable tree. [Automerge](https://github.com/automerge/automerge) is the other obvious alternative.

### Tailscale: the wire

The laptop is thin. It runs the shell and the local windows. A server holds the terminals, the agents, the files and the model. The tailnet is the only wire between them. It also supplies identity, so no service needs its own login ([grants](https://tailscale.com/kb/1324/grants)).

The Rex terminal works this way and is my model for it: the server owns the sessions, and a client can vanish and reattach ([remote access](https://www.superlogical.com/rex/docs/linux/remote-access), [session restore](https://www.superlogical.com/rex/docs/features/session-restore)).

For a shell page this means three connections. None is tested.

1. A streamed `fetch` from `domicile://shell` to the server, carrying a surface as the model writes it.
2. A `wss://` socket to the server, for the layout copy.
3. A `<webview>` on an HTTPS address on the tailnet, in a persistent partition ([Partitions](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/SHELL-BROWSER-WINDOWS.md#L224-L240)), for pages the server serves.

Terminals do not go through the shell page. They keep their own route over the tailnet.

What I expect to meet:

- **Secure addresses only.** The page's policy limits scripts only, but the page is cross-origin isolated ([DOMICILE-SCHEME.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/architecture/DOMICILE-SCHEME.md)), so I expect plain `http://` and `ws://` to be refused as mixed content. Tailscale gives each machine an HTTPS name ([Serve](https://tailscale.com/kb/1312/serve), [MagicDNS](https://tailscale.com/kb/1081/magicdns), [HTTPS certificates](https://tailscale.com/kb/1153/enabling-https)).
- **Named origins.** [#3627](https://github.com/cprussin/domicile/issues/3627) and the draft [#3669](https://github.com/cprussin/domicile/pull/3669) would limit the page to origins named in `package.json`, with no wildcard ([proposed text](https://github.com/cprussin/domicile/blob/a6cd46ecdb95668ef0bcdafaf70b850712e38afc/docs/SHELL-PACKAGING.md#network)). A tailnet name is different for every user and is known only after install.

### Open Artifacts: documents beside a conversation

When a person asks an agent for a document, a sheet or a deck, Morphium should not draw it. [Open Artifacts](https://github.com/openartifactsai/open-artifacts/blob/713688f9ee82f34afb161a27a5f6dcbd1d090537/README.md) already does this. An agent writes a plain folder of files. A daemon serves a real editor for it. The person edits and comments. "Send to agent" returns the comments to the session that owns the artifact, and a command on the agent's side blocks until that happens.

In Morphium:

- The artifact opens as a window beside the conversation.
- A comment on a region goes back to the right agent thread, by Open Artifacts' own rules ([wake routing](https://github.com/openartifactsai/open-artifacts/blob/713688f9ee82f34afb161a27a5f6dcbd1d090537/docs/integrating/wake.md#L28-L74)). It does not go to whichever chat has focus.
- It is private by default. The library lives on the server and is reached over the tailnet, through its HTTPS listener or one forwarded port ([settings](https://github.com/openartifactsai/open-artifacts/blob/713688f9ee82f34afb161a27a5f6dcbd1d090537/docs/settings.md#L754-L839)). Publishing is a separate, deliberate step.

There are three ways to show it, and I have not chosen:

- A frame inside the shell page. The [embedding guide](https://github.com/openartifactsai/open-artifacts/blob/713688f9ee82f34afb161a27a5f6dcbd1d090537/docs/integrating/embedding.md) allows a host page on a custom scheme. The [integration overview](https://github.com/openartifactsai/open-artifacts/blob/713688f9ee82f34afb161a27a5f6dcbd1d090537/docs/integrating.md) lists the levels.
- A `<webview>` on the editor's address. The guide has a [checklist](https://github.com/openartifactsai/open-artifacts/blob/713688f9ee82f34afb161a27a5f6dcbd1d090537/docs/integrating/embedding.md#L341-L355) for web views.
- Its desktop app, which is [Electron](https://github.com/openartifactsai/open-artifacts/blob/713688f9ee82f34afb161a27a5f6dcbd1d090537/apps/desktop/package.json), through `domicile open --electron`.

The same loop should later serve generated surfaces: point at a region, comment, and the comment reaches the agent that wrote it.

## What Morphium leans on in Domicile

### The contract

- **A shell is a module.** Its `Shell` export is called with the empty body and the `domicile` object ([WRITING-A-SHELL.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/WRITING-A-SHELL.md)).
- **No frame until `Shell` returns** ([DOMICILE-SCHEME.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/architecture/DOMICILE-SCHEME.md)). The first frame can hold every placeholder.
- **Script runs only from the shell's own files.** Inline script, `on…` attributes, `javascript:` addresses, `eval` and `new Function` are refused. Styles are not limited ([SHELL-PACKAGING.md, Scripts](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/SHELL-PACKAGING.md#scripts)). The whole design rests on this: generated HTML is inert on your page by the platform's rule, and not only by my checker.
- **One page for the desk** ([ONE-PAGE-FOR-THE-DESK.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/architecture/ONE-PAGE-FOR-THE-DESK.md)). There is one document to morph, not one per monitor.
- **Shell commands.** A shell lists commands and answers them, and `domicile send-shell` calls them from outside ([CLI.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/CLI.md)). A click and an agent's call can be the same command.

### Windows stay out of the morph

- An `<app>` keeps its window when it is removed or moved ([html_app_element.cc](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/platform/core/engine/src/third_party/blink/renderer/core/html/domicile/html_app_element.cc#L211-L219)).
- A `<webview>` drops its page when it is removed, unless the removal is part of a `moveBefore` ([html_web_view_element.cc](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/platform/core/engine/src/third_party/blink/renderer/core/html/domicile/html_web_view_element.cc#L295-L305)). That exception arrived with [#3543](https://github.com/cprussin/domicile/pull/3543), merged on 23 December 2026 ([changeset](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/.changeset/a-webview-that-loses-its-page-fails-cleanly.md)). [ELEMENTS.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/platform/sdk/core/docs/ELEMENTS.md#L99-L101) describes the other case: a view moved with `insertBefore` connects again, and a `src` view loads again.
- A `<webview>`'s `window`, `profile`, `partition` and `private` are read once, when it connects ([source](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/platform/core/engine/src/third_party/blink/renderer/core/html/domicile/html_web_view_element.cc)). A window shows in one view at a time, and the view drawing it must never be remounted ([SHELL-BROWSER-WINDOWS.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/SHELL-BROWSER-WINDOWS.md)).

So Morphium keeps every `<app>` and `<webview>` in a flat layer that no morph touches, and places them over the slots that surfaces leave for them. It also fences those tags in the morph callbacks, in case one ever ends up inside a surface.

### Motion

- **Compositor properties only.** Your [animated-properties check](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/tools/testing/animated-properties/README.md) reads the sources in your repository. It cannot see CSS that a model writes at run time, so Morphium has to hold generated CSS to the same list itself ([MOTION.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/architecture/MOTION.md)).
- **Shader effects** work in `filter` and `backdrop-filter`, on windows and on view-transition pseudo-elements ([SHELL-SHADER-EFFECTS.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/SHELL-SHADER-EFFECTS.md)).
- **View transitions over live windows already ship.** Manganese's theme switch runs a same-document view transition on a page with live `<app>` elements ([theme-core.ts](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/platform/sdk/component-library/src/ThemeSwitch/theme-core.ts), [SHELL-DESKTOP-EVENTS.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/SHELL-DESKTOP-EVENTS.md)).

### Your Electron work, as I read it

I see two phases in your pull requests.

- **Until 7 September 2026, the shell ran inside Electron.** [#14](https://github.com/cprussin/domicile/pull/14) replaced the CEF spike. [#17](https://github.com/cprussin/domicile/pull/17) corrected the compositing plan. [#181](https://github.com/cprussin/domicile/pull/181) proposed backing `<app>` with a `cc::SurfaceLayer`, which is why a window takes CSS like any other element. [#204](https://github.com/cprussin/domicile/pull/204), [#211](https://github.com/cprussin/domicile/pull/211) and [#215](https://github.com/cprussin/domicile/pull/215) removed Electron. The reasoning is in [ENGINE-FORK.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/architecture/ENGINE-FORK.md) and the numbers are in [ENGINE-FORK-MEASUREMENTS.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/architecture/ENGINE-FORK-MEASUREMENTS.md).
- **Since 13 November 2026, installed Electron apps run on Domicile's engine** and not on the Electron they bundle. [#2091](https://github.com/cprussin/domicile/pull/2091) is the plan. [#2200](https://github.com/cprussin/domicile/pull/2200) plans Node in the page, and [#2201](https://github.com/cprussin/domicile/pull/2201) builds Electron's Node into the engine. [#3112](https://github.com/cprussin/domicile/pull/3112) makes the benchmark fair. [#3257](https://github.com/cprussin/domicile/pull/3257) takes apps only once a shell's page is up. [#3374](https://github.com/cprussin/domicile/pull/3374) refuses an app the engine cannot run. The design is [ELECTRON-APPS.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/architecture/ELECTRON-APPS.md), it shipped in 1.3.0 ([release notes](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/RELEASE-NOTES.md)), and [#3547](https://github.com/cprussin/domicile/issues/3547) tracks the popular apps.

What I take from it: one Chromium runs the whole desk, meaning the shell, the browser and the Electron apps. Morphium is the same bet made inside the page. There is no second runtime there either, and the platform's own features come before any library.

It also gives Morphium something concrete. An Electron app's views are listed to the shell, which may lay them out its own way ([SHELL-BROWSER-WINDOWS.md, Views](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/SHELL-BROWSER-WINDOWS.md#views)). A chat app's view could sit beside a document surface as two elements in one page.

## Doing the same, the Chromium way

Your engine is pinned to Chromium 162.0.8230.0 ([CHROMIUM_VERSION](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/platform/core/engine/CHROMIUM_VERSION), [#3403](https://github.com/cprussin/domicile/pull/3403)) and follows trunk closely. A shell on it can lean on features that most web pages cannot assume yet.

I found no native morph in Chromium. If one is coming, I would rather wait for it than ship a library. Until then, this is the path I would take.

1. **Stream into a draft, natively.** `fetch` the model's output and pipe it into a draft element with `streamHTML()`, which parses as the text arrives and takes a sanitizer. `<template for>` with `<?marker>` and `<?start>` placeholders lets one stream fill named regions out of order, with placeholder content shown until then ([declarative partial updates](https://developer.chrome.com/docs/web-platform/declarative-partial-updates)). This replaces a script loop that parses the growing string again every fraction of a second.
2. **Sanitize with the platform.** The [Sanitizer API](https://developer.mozilla.org/en-US/docs/Web/API/HTML_Sanitizer_API) takes the place of a hand-written allow-list. The page's script rule stays as the backstop.
3. **Commit once, with Idiomorph.** When a revision is complete, morph the draft's nodes into the live surface. One call, with nodes and not a string, so nothing is parsed twice.
4. **Animate the commit inside one surface.** An [element-scoped view transition](https://developer.chrome.com/blog/element-scoped-view-transitions) captures only that surface. The windows and the rest of the desk stay live. New nodes enter through [`@starting-style`](https://developer.chrome.com/blog/entry-exit-animations), and a surface that grows animates with [`interpolate-size`](https://developer.chrome.com/docs/css-ui/animate-to-height-auto).
5. **Fence.** The callbacks refuse `<app>`, `<webview>` and anything marked as kept, and refuse changes to attributes the shell sets at run time, such as `frozen`.
6. **Isolate each surface.** [`contain`](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Properties/contain) and [`content-visibility`](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Properties/content-visibility) keep one surface's layout from costing the others. [`@scope`](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/At-rules/@scope) keeps a model's CSS inside its surface.
7. **Behaviour without script in the markup.** [Invoker commands](https://developer.mozilla.org/en-US/docs/Web/API/Invoker_Commands_API), [popover](https://developer.mozilla.org/en-US/docs/Web/API/Popover_API) and [anchor positioning](https://developer.chrome.com/docs/css-ui/anchor-positioning-api) cover buttons, menus and placement with attributes and CSS.
8. **Yield.** [`scheduler.yield()`](https://developer.mozilla.org/en-US/docs/Web/API/Scheduler/yield) between surfaces, so one long morph does not hold up input.

| Feature | Chrome | What it replaces |
|---|---|---|
| [`Element.moveBefore()`](https://developer.chrome.com/blog/movebefore-api) | 133 | Remove and insert, which loses state |
| [Same-document view transitions](https://developer.chrome.com/docs/web-platform/view-transitions) | 111 | Hand-written animation around a change |
| [Element-scoped view transitions](https://developer.chrome.com/blog/element-scoped-view-transitions) | 147, experimental | Whole-page transitions that capture every window |
| [`view-transition-name: match-element`](https://developer.chrome.com/blog/view-transitions-in-2025) | 137 | A unique name per element, made by hand |
| [Sanitizer API](https://developer.mozilla.org/en-US/docs/Web/API/HTML_Sanitizer_API), `setHTML()` | 146 | A hand-written allow-list for model HTML |
| [`setHTMLUnsafe()`, `parseHTMLUnsafe()`](https://developer.mozilla.org/en-US/docs/Web/API/Document/parseHTMLUnsafe_static) | 124 | `DOMParser`, which does not attach declarative shadow roots |
| [`streamHTML()` and its family](https://developer.chrome.com/docs/web-platform/declarative-partial-updates) | 157, experimental | Parsing the whole string again on every tick |
| [`<template for>`](https://developer.chrome.com/docs/web-platform/declarative-partial-updates) | 150, experimental | A shell-made protocol for named regions |
| [`Response.textStream()`](https://developer.chrome.com/docs/web-platform/declarative-partial-updates) | 151, experimental | Wiring a text decoder by hand |
| [`@starting-style`](https://developer.chrome.com/blog/entry-exit-animations) | 117 | Waiting a frame before adding an enter class |
| [`interpolate-size`](https://developer.chrome.com/docs/css-ui/animate-to-height-auto) | 129, experimental | Measuring heights to animate to `auto` |
| [`@scope`](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/At-rules/@scope) | 118 | Prefixing every selector a model writes |
| [Invoker commands](https://developer.mozilla.org/en-US/docs/Web/API/Invoker_Commands_API) | 135 | A delegated click listener for simple cases |
| [Popover](https://developer.mozilla.org/en-US/docs/Web/API/Popover_API) | 114 | Stacking and outside-click code for menus |
| [Scoped custom element registries](https://developer.chrome.com/blog/scoped-registries) | 146 | Tag-name clashes between promoted surfaces |
| [`scheduler.yield()`](https://developer.mozilla.org/en-US/docs/Web/API/Scheduler/yield) | 129 | `setTimeout(0)` between chunks of work |

The versions come from MDN's [browser-compat-data](https://github.com/mdn/browser-compat-data) 8.1.14 (17 December 2026). "Experimental" is its own mark. All are at or below your pin, but I have not checked what your build turns on. Chrome's own article says the streaming methods were behind a flag from 148.

A sketch of the two halves. It has not run.

```js
import { Idiomorph } from "./idiomorph.esm.js";

// Elements a morph must never touch.
const kept = (node) =>
  node instanceof Element && node.matches("app, webview, [data-keep]");
const fence = {
  beforeNodeMorphed: (from) => !kept(from),
  beforeNodeRemoved: (node) => !kept(node),
};

export const Shell = (root, domicile) => {
  const windows = document.createElement("div"); // every <app> and <webview>, flat
  const surfaces = document.createElement("div"); // everything a model writes
  const drafts = document.createElement("div"); // revisions still arriving
  drafts.hidden = true;
  root.append(windows, surfaces, drafts);
  surfaces.innerHTML = outlines; // every placeholder, in the first frame
};

// One revision of one surface: stream into a draft, then commit once.
const revise = async (surface, draft, response) => {
  await response.textStream().pipeTo(draft.streamHTML());
  const commit = () =>
    Idiomorph.morph(surface, draft.childNodes, {
      morphStyle: "innerHTML",
      callbacks: fence,
    });
  await surface.startViewTransition(commit).finished;
};
```

What I expect you might say:

- **Why morph at all?** With stable ids, a keyed renderer keeps nodes by construction. A morph is a heuristic. My answer is that the input is text from a model that cannot see the nodes. But that only works if ids stay stable, and the shell has to enforce it.
- **The platform already patches named regions.** With `<template for>`, a morph may be needed only for revisions, or not at all.
- **Cost on a desk.** [KNOWN-GAPS.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/KNOWN-GAPS.md) says a chrome repaint damages the whole output. Many small changes may cost more here than in a tab.
- **Silent degradation.** A fallback to `insertBefore` reloads a `<webview src>` with no error.
- **Library risk.** The fixes a shell needs are on `main` only, and two of the three large users have left the package.

## Where I would like your pushback

**Idiomorph and the engine**

1. Is a framework-free shell that morphs model-written HTML into the shell page something you want Domicile to support? What in the engine do you expect it to fight?
2. What is your view of Idiomorph itself? Should Morphium import it, carry a port cut down to what a Chromium-only shell needs, as Datastar and htmx now do, or use something else: [Morphlex](https://github.com/yippee-fun/morphlex), a keyed renderer, or nothing?
3. Is "a `<webview>` keeps its page through `moveBefore`" now part of the contract a shell may rely on, and which release carries it? What should a plain remove and insert of the same `<webview>` do?
4. Should a shell ever move a window element, or always keep a flat window layer and move windows by CSS only?
5. Chrome restarts CSS animations when `moveBefore` changes the parent. Does the same hold for compositor animations and shader arguments on `<app>` and `<webview>`?
6. What does one small change to the shell page cost today, given whole-output damage? Should a shell batch its changes to one per frame?
7. Does input to `<app>` and `<webview>` wait on the shell's main thread? What is the longest task you would accept from a shell?

**The Chromium way**

8. Which platform features would you rather a shell use than a library? In particular, are the streaming insertion methods, `<template for>` and element-scoped view transitions on in your build, or behind a flag? May a shell depend on a flag?
9. Does an element-scoped view transition behave next to live `<app>` and `<webview>` elements? Where does input go while it runs?
10. Is "MDN's Chrome version is at or below the pin" a safe rule for shell authors, or does the fork turn features off? Is there any promise across pin rolls?
11. Is there engine help you would add for streaming HTML into the shell page? Do you know of a native morph on its way?

**Trust and the network**

12. Is this split acceptable to you: generated content is script-free HTML in the trusted page, and behaviour is a promoted file? Or should a surface live in a sandboxed frame or an app module until it is promoted? Would a fixed catalog of components, as in [A2UI](https://github.com/google/A2UI), be the safer design?
13. How does a shell whose surfaces change at run time fit the permissions plan ([#3642](https://github.com/cprussin/domicile/issues/3642)), version pinning and provenance? Would compartments ([#3588](https://github.com/cprussin/domicile/issues/3588)) cover plugins loaded by a host such as Cordis?
14. Under [#3627](https://github.com/cprussin/domicile/issues/3627), where does a shell name the user's own server, when that name differs for every user? Or should the shell page never talk to another machine, and leave that to `<webview>` pages or to processes the shell starts?
15. Is `domicile://shell` a secure context, and do Chromium's local-network checks apply to a tailnet address?

**The parts**

16. Cordis: would you carry a pre-1.0 plugin framework, or write a small registry with the same undo-on-unload rule?
17. Layout: should a shell expose its layout through `domicile mcp` and not through a document of its own? Is IndexedDB under the shared origin the right durable home, or a file?
18. Open Artifacts: a frame in the shell page, a `<webview>`, or its Electron app?
19. Electron views: is laying out an app's view away from its window, beside a shell surface, a use you support? Do apps' own layout assumptions break?
20. Motion: would you expose the animated-properties rule at run time, for example as a console warning on the shell page, so generated CSS can be held to it?
21. First impression: is an empty desk a fair start for a public shell, or should it ship working defaults that the user replaces surface by surface?

## More reference points

These are not linked above.

**Domicile**

- [HOW-IT-WORKS.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/HOW-IT-WORKS.md)
- [engine README](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/platform/core/engine/README.md), on why the fork is a patch series
- [ENGINE-FORK-CHROMIUM-NOTES.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/architecture/ENGINE-FORK-CHROMIUM-NOTES.md)
- [BUILD-MACHINE.md, Moving the pin](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/platform/core/engine/docs/BUILD-MACHINE.md#moving-the-pin)
- [RUNTIME-SANDBOX.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/architecture/RUNTIME-SANDBOX.md)
- [RUNNING-A-DESKTOP.md](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/docs/RUNNING-A-DESKTOP.md), for engine flags
- [Patch 0361](https://github.com/cprussin/domicile/blob/bb1ebaed2f53151d8d81eda2d7c0568d049fed04/platform/core/engine/patches/0361-domicile-a-webview-moved-as-its-guest-takes-focus-le.patch), focus when a `<webview>` moves
- [#3637](https://github.com/cprussin/domicile/issues/3637), web page access one site at a time

**Morphing**

- [Turbo's page renderer for morphing](https://github.com/hotwired/turbo/blob/13fc0db0d017d7313ed0cb4729ce9729c2686cef/src/core/drive/morphing_page_renderer.js)
- [Datastar's wire format as a test case](https://github.com/starfederation/datastar/tree/fb03989a5fbb5584d15198e1a4bac151a848ef08/sdk/test/get-cases/patchElementsWithAllOptions)
- [Idiomorph #132](https://github.com/bigskysoftware/idiomorph/issues/132), input values during a morph, filed by Datastar's author
- [morphdom](https://github.com/patrick-steele-idem/morphdom), the ancestor
- [Phoenix LiveView's patcher](https://github.com/phoenixframework/phoenix_live_view/blob/27cc8be10e7ae89732f61fc6ce948bf9a2be68b1/assets/js/phoenix_live_view/dom_patch.ts)
- [Alpine's morph plugin](https://github.com/alpinejs/alpine/blob/5e024b4aa33a39cbbc3cafbf5d52cf2e3be2d040/packages/morph/src/morph.js)
- [nanomorph](https://github.com/choojs/nanomorph) and [diffHTML](https://github.com/tbranyen/diffhtml)

**The platform**

- [`moveBefore` in the DOM standard](https://dom.spec.whatwg.org/#dom-parentnode-movebefore) and on [MDN](https://developer.mozilla.org/en-US/docs/Web/API/Element/moveBefore)
- [`streamHTML` in the HTML standard](https://html.spec.whatwg.org/multipage/dynamic-markup-insertion.html#dom-element-streamhtml)
- [CSS View Transitions Level 2](https://drafts.csswg.org/css-view-transitions-2/)
- [Trusted Types](https://developer.mozilla.org/en-US/docs/Web/API/Trusted_Types_API)

**Cordis and Yjs**

- [The paper's repository](https://github.com/cordiverse/paper)
- [Cordis core manifest](https://github.com/cordiverse/cordis/blob/8dece7f6eaa8ee464ac62a2982476056f635cecf/packages/core/package.json)
- [DeepSeek Harness's page-side plugin runner](https://github.com/deepseek-ai/deepseek-harness/blob/e018ed8b99eca2bef24dcd5299146e4e9ab002c4/packages/extensions/cordis-client-runner/README.md)
- [Y.UndoManager](https://docs.yjs.dev/api/undo-manager), one undo step per request
- [Hocuspocus](https://github.com/ueberdosis/hocuspocus), a Yjs server

**Tailscale and Open Artifacts**

- [Tailscale SSH](https://tailscale.com/kb/1193/tailscale-ssh) and [tsnet](https://tailscale.com/kb/1244/tsnet)
- [Open Artifacts storage per type](https://github.com/openartifactsai/open-artifacts/blob/713688f9ee82f34afb161a27a5f6dcbd1d090537/docs/artifact-types.md#L89-L143)

**Interfaces that appear while a model writes**

- [A2UI](https://github.com/google/A2UI): the model streams data against a fixed catalog of components, not HTML.
- [OpenUI](https://github.com/thesysdev/openui): a compact language rendered into framework components as it streams.
- [MCP Apps](https://github.com/modelcontextprotocol/ext-apps/blob/28501ce9f6db6f3adf170915ebdbb2dac6915da3/specification/2026-01-26/apps.mdx): HTML with script in a sandboxed frame, with a notification for partial input.
- [pi-generative-ui](https://github.com/Michaelliv/pi-generative-ui/blob/d1abf2cb38fbf54c4b91d06677c700193d495887/README.md): partial HTML from a tool call, patched into its own window with morphdom.

I found no public project that morphs script-free HTML into a trusted page and keeps behaviour in promoted plugins. If you know one, I would like to read it.
