# Morphium: a Domicile shell without a framework {#morphium}

2026-12-23

Morphium is the shell I am starting to build for [Domicile](https://github.com/cprussin/domicile). This page says what it is and how I plan to build it. I wrote it for Domicile's maintainer and for anyone writing a shell.

Nothing here has run on a desk yet. It is a design, and the questions I still have to test are listed at the end.

## What it is

A Domicile shell is a JavaScript module whose `Shell` export is a function. Domicile calls it with an element to draw in and a `domicile` object. The [guide](https://github.com/cprussin/domicile/blob/main/docs/WRITING-A-SHELL.md) says the contract is framework-agnostic, and [`examples/shells/vanilla`](https://github.com/cprussin/domicile/tree/main/examples/shells/vanilla) is a whole shell in one file that imports nothing.

Morphium builds on that contract. It does not use React, and it is not a fork of Manganese. Three small libraries do the work:

- [Idiomorph](https://github.com/bigskysoftware/idiomorph) is the foundation. Every surface reaches the screen through it. New HTML goes in, and it changes the existing elements in place where it can instead of replacing them, so focus and scroll position survive. I use it as published, not a fork.
- [Cordis](https://github.com/cordiverse/cordis) holds the behaviour. Every command, key and surface is a plugin. A plugin registers what it adds through `ctx.effect()`, and Cordis undoes all of it when the plugin unloads, so a surface can be swapped while the shell runs.
- [Yjs](https://github.com/yjs/yjs) holds the layout as a document that the laptop and a server both keep, and that an agent can read.

State lives in Yjs, lifetime in Cordis, and pixels go through Idiomorph and CSS.

## Why

My current shell is React on a copy of Manganese. By 12 December it had added about 41,000 lines, counting tests and generated files. I cannot keep that in step with upstream.

I also want surfaces that can be written as plain HTML, by me or by a model, and that appear on the desk while they are still being written. Half-finished HTML can be shown. A half-finished component tree cannot.

## How a surface gets on screen

Each surface has three parts, and each part has a different writer.

| Part | What it is | Who writes it |
|---|---|---|
| Skeleton | A static HTML file with named empty regions | Me, in the repository |
| Content | HTML for one region | Me, a file on disk, or a model while it is still writing |
| Behaviour | Commands | Cordis plugins |

**Skeleton.** Domicile draws no frame until `Shell` returns. So `Shell` mounts every skeleton before it returns, and the first frame is the whole desk with empty regions. CSS draws a placeholder in each empty region at its final size, so nothing jumps when the content arrives.

**Content.** A piece of content names its region and carries HTML for it. Morphium checks it against a list of allowed tags and attributes, then morphs it into the region. A stream is morphed as it grows, at most every 150 ms, so the region fills in place. A stream that has not reached a region leaves that region's placeholder alone.

**Behaviour.** Content carries no script. Domicile already refuses inline scripts and `on…` attributes on the shell page, so markup cannot run anything. An element names a command instead:

```html
<button data-command="workspace 2">2</button>
```

One delegated listener turns that into a command, and a plugin answers it.

Here is the core as a sketch. I have not run it. `allowed` is the checker and `run` looks the command up in the table.

```js
import { Idiomorph } from "./idiomorph.esm.js";
import { skeletons } from "./skeletons.js";

export const Shell = (root, domicile) => {
  const windows = document.createElement("div"); // <app> and <webview>
  const page = document.createElement("div"); // surfaces
  root.append(windows, page);

  page.innerHTML = skeletons; // the first frame

  const fill = (region, html) => {
    const target = page.querySelector(`[data-region="${CSS.escape(region)}"]`);
    if (target && allowed(html)) {
      Idiomorph.morph(target, html, {
        morphStyle: "innerHTML",
        ignoreActiveValue: true,
      });
    }
  };

  page.addEventListener("click", (event) => {
    const command = event.target.closest("[data-command]")?.dataset.command;
    if (command) run(command);
  });
};
```

## Why Idiomorph

I looked at morphdom and the libraries around it first. Idiomorph fits a desktop better, for four reasons.

- **It matches by the ids inside an element.** It builds a set of the ids found under each element and matches elements whose sets overlap. A wrapper with no id of its own is still recognised by what it holds, so its subtree is kept and changed in place instead of being rebuilt.
- **It leaves the focused field alone.** `ignoreActiveValue` keeps what I am typing in a launcher while content streams in around it, and focus is restored after a morph by default.
- **A change can be refused.** `beforeNodeAdded`, `beforeNodeMorphed` and `beforeNodeRemoved` each stop a change by returning `false`. Morphium uses them as a second fence behind the checker.
- **It copies no event listeners.** That suits the rule that content carries no behaviour. One delegated listener on the container does the work.

These are stock options and callbacks, so there is no reason to fork it.

## Windows stay out of the morph

Each window is an `<app>` element, and each browser window is a `<webview window>`. The browser-window guide says a window shows in one view at a time, and that the view drawing it should never be remounted.

So Morphium keeps every window element in one flat layer that Idiomorph never sees. An element is created once when its window opens and removed when the window closes. CSS on that layer places it. Surfaces live in a sibling container, and that container is the only thing that gets morphed. The checker refuses `<app>` and `<webview>` in content, and the morph refuses them again in `beforeNodeAdded`.

## Motion

Everything here is plain CSS or a Domicile feature.

- **Content arriving.** An inserted element animates in with `@starting-style` and a transition on opacity and transform only, so it runs on the compositor.
- **A surface changing.** A swap between two states of a surface wraps the morph in a view transition, so a named element that moved travels from its old place to its new one.
- **Windows.** They move by CSS transitions on the window layer. A browser window that is animating but need not stay live gets `frozen`, as the guide suggests.
- **Glass.** `blur()` or a registered `domicile-shader()` in `backdrop-filter`.

## Commands and keys

Plugins register commands in one table. Morphium describes that table to Domicile with `shell.commands` and answers with `shell.answer`, so `domicile send-shell` and `domicile list-shell-commands` work as they do for any shell. Keys go through the same table.

`get-workspaces`, `get-tree` and `set-tree` belong to Manganese, so Morphium has to answer them itself. I plan to keep the same names, so scripts written for Manganese have a chance of working.

## Layout

The layout is one Yjs document. Yjs tracks the layout only, never what a page shows.

- **A workspace is a layout of addresses.** Each leaf names what it shows: a terminal that lives on a server, or a URL. The address is the identity, so the same layout means the same thing on another machine.
- **The shell page owns it.** It writes every change I make. A copy lives in IndexedDB under a prefixed name, because every shell shares the `domicile://shell` origin. So the layout survives `domicile load-shell` and works offline.
- **A server keeps a second copy.** The terminals I work in live on that server, so the layout has to match what the server has. When the laptop reconnects, Morphium reads the real desk, writes the difference into the document as one update, and Yjs exchanges what each side is missing.
- **An agent can read the desk as a document.** Whether it may also write is not decided. Two writers are the reason to use a merging document and not a simple copy.

## Promoting a surface

A surface that proves itself is promoted to a Cordis plugin: its skeleton and its commands in one folder in the repository. From then on it is revised, not rebuilt.

## Build order

1. A headless desk that loads a Morphium build, as one script. Everything is tested there and never on the desk I work on.
2. The kernel, in 100 to 200 lines: mount the skeletons, keep the window layer, answer commands, watch a folder, and show an error instead of a blank screen.
3. One surface from end to end: the left sidebar.
4. The command table and the key table.
5. The layout document and the step that reconciles it with the real desk.
6. The checker, with reasons a model can act on when it refuses something.
7. The other surfaces: launcher, terminal list, browser chrome, notifications, clipboard, volume and brightness, lock screen.

The watched folder in step 2 uses Domicile's file access. When a file named after a region changes, its contents are morphed into that region. That lets me write a surface from a terminal before any model is involved.

It is plain TypeScript. `domicile` builds an entry file itself, so I need no build setup of my own.

## What I don't know yet

1. What an `<app>` and a `<webview>` do when they are moved with `moveBefore`. Morphium should never do that, but Idiomorph uses `moveBefore`, and I want to know what a mistake would cost.
2. How live windows behave while a view transition runs on the shell page.
3. Whether Cordis loads under the page's script rule, which refuses `eval` and `new Function`. Cordis 4 is still a release candidate.
4. Whether the shell page can hold a WebSocket to another machine.
5. What Idiomorph does with HTML that stops in the middle of a tag.

I will add the results to this page.

## Status

One commit and this page. The repository is private for now.
