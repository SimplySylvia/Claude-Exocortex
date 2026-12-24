<div align="center">

<img src=".claude-plugin/icon.png" alt="Exocortex icon" width="96">

# Exocortex

**Claude Code plugins for building, understanding and improving software with AI. Add this marketplace once, then
install the ones you want.**

<p>
  <a href="https://code.claude.com/docs/en/plugins/install"><img src="https://img.shields.io/badge/Claude_Code-marketplace-D97757?logo=claude&logoColor=white" alt="Claude Code marketplace"></a>
  <a href="https://github.com/SimplySylvia/Claude-Exocortex/actions/workflows/ci.yml"><img src="https://github.com/SimplySylvia/Claude-Exocortex/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue" alt="License: MIT"></a>
</p>

[Quick start](#quick-start) · [Quorum](#quorum) · [Engram](#engram) · [Whorl](#whorl) ·
[Which one do I want?](#which-one-do-i-want) · [Updating](#updating) · [Maintaining](#maintaining-the-marketplace)

</div>

<table>
  <tr>
    <td align="center" valign="top" width="33%">
      <a href="https://github.com/SimplySylvia/Claude-Quorum"><img src="https://raw.githubusercontent.com/SimplySylvia/Claude-Quorum/main/.claude-plugin/icon.png" alt="Quorum icon" width="96"></a>
      <h3><a href="https://github.com/SimplySylvia/Claude-Quorum">Quorum</a></h3>
      <p><b>Build with proof.</b><br>Takes a task from spec to pull request, checked at every stage by separate agents that have to agree.</p>
      <p><code>quorum@exocortex</code><br><sub>Released</sub></p>
      <p><a href="https://github.com/SimplySylvia/Claude-Quorum">View on GitHub</a></p>
    </td>
    <td align="center" valign="top" width="33%">
      <a href="https://github.com/SimplySylvia/Claude-Application-Explainer"><img src="https://raw.githubusercontent.com/SimplySylvia/Claude-Application-Explainer/main/.claude-plugin/icon.png" alt="Engram icon" width="96"></a>
      <h3><a href="https://github.com/SimplySylvia/Claude-Application-Explainer">Engram</a></h3>
      <p><b>Understand what you have.</b><br>Builds a guide to an application in one HTML file, checks its claims against the code, and keeps them true as it changes.</p>
      <p><code>engram@exocortex</code><br><sub>Released</sub></p>
      <p><a href="https://github.com/SimplySylvia/Claude-Application-Explainer">View on GitHub</a></p>
    </td>
    <td align="center" valign="top" width="33%">
      <a href="https://github.com/SimplySylvia/Claude-Whorl"><img src="https://raw.githubusercontent.com/SimplySylvia/Claude-Whorl/main/.claude-plugin/icon.png" alt="Whorl icon" width="96"></a>
      <h3><a href="https://github.com/SimplySylvia/Claude-Whorl">Whorl</a></h3>
      <p><b>See how it fits together.</b><br>Draws your codebase as a map, from the whole system down to a line of code.</p>
      <p><code>whorl@exocortex</code><br><sub>In development</sub></p>
      <p><a href="https://github.com/SimplySylvia/Claude-Whorl">View on GitHub</a></p>
    </td>
  </tr>
</table>

An AI coding agent is fast, and it can be confidently wrong in ways that are hard to see from the chat. These plugins
check its claims against the code instead of asking you to take its word.

Each plugin lives in its own repository and works without the others. This repository holds only the list of them.

## Quick start

You need [Claude Code](https://code.claude.com/docs) with plugin support. Add the marketplace once:

```
/plugin marketplace add SimplySylvia/Claude-Exocortex
```

Then install what you want:

```
/plugin install quorum@exocortex
/plugin install engram@exocortex
/plugin install whorl@exocortex
```

From a shell, the same commands start with `claude plugin` in place of `/plugin`.

## Quorum

**Repository: [SimplySylvia/Claude-Quorum](https://github.com/SimplySylvia/Claude-Quorum)**

Quorum checks Claude Code's work at every stage. The spec and the plan are reviewed before any code exists, a blind
user tries the build, fresh-context reviewers check the code and a voter drops weak findings, and hooks block "done"
until the checks pass.

<p align="center">
  <a href="https://github.com/SimplySylvia/Claude-Quorum"><img src="https://raw.githubusercontent.com/SimplySylvia/Claude-Quorum/main/assets/dashboard-review.png" alt="Claude Code with the Quorum dashboard docked on the right, showing a task in review" width="820"></a>
</p>

- **Needs** `bash`, `git` and `jq`.
- **Start with** `/quorum:init-pipeline` once in your repo, then `/quorum:run <what to build>`.
- **Read more** in the [guides](https://github.com/SimplySylvia/Claude-Quorum#guides) to every command.

## Engram

**Repository: [SimplySylvia/Claude-Application-Explainer](https://github.com/SimplySylvia/Claude-Application-Explainer)**

Engram turns an application repo into a searchable Product & Engineering Guide in a single HTML file:
product overview, features, architecture diagrams, tech stack, local development, testing and a glossary. It can also
write a smaller guide to one technology and how the app uses it. Review agents fact-check every section, and anything
that can't be verified is left out. After a commit, a script marks the statements it may have broken, and new wording
goes in once you approve it.

Engram was called Application Explainer until 2.0. If you installed it from here under that name, updating the
marketplace moves you over.

<p align="center">
  <a href="https://github.com/SimplySylvia/Claude-Application-Explainer"><img src="https://raw.githubusercontent.com/SimplySylvia/Claude-Application-Explainer/main/docs/images/guide-engineering.png" alt="Engineering page of a generated guide, showing an architecture diagram" width="820"></a>
</p>

- **Needs** Python 3.9 or later, and Google Chrome or Chromium for the final checks.
- **Start with** a request such as "Build an onboarding guide for this repo for new engineers", or
  `/topic-explainer <technology>`.
- **See one** in the [live demo](https://simplysylvia.github.io/Claude-Application-Explainer/demo/).

## Whorl

**Repository: [SimplySylvia/Claude-Whorl](https://github.com/SimplySylvia/Claude-Whorl)**

Whorl draws your codebase as a map, so you can see how it works. Open a box to go from the system to a request, a
function and then the code. Fixed rules mark problems on the map, with the lines behind each one. It never changes
your code.

<p align="center">
  <a href="https://github.com/SimplySylvia/Claude-Whorl"><img src="https://raw.githubusercontent.com/SimplySylvia/Claude-Whorl/main/assets/map-system.png" alt="Design mockup of Whorl's whole-system view: a sample shop's services, queue and databases as boxes joined by wires, with problems outlined in red or amber" width="820"></a>
</p>

- **Status: in development.** It can't map your code yet, and the picture is a design mockup. `/whorl:open` opens the
  map of a sample shop to try.
- **Read more** in the [status and plan](https://github.com/SimplySylvia/Claude-Whorl#status).

## Which one do I want?

| You have | Install |
|---|---|
| A feature or a bug fix you want done properly, with proof | `quorum` |
| A branch or pull request to review | `quorum` |
| An effort too big for one task | `quorum` |
| A new teammate who needs to learn the app | `engram` |
| A technology in your stack nobody has written up | `engram` |
| A codebase that's hard to picture as a whole | `whorl`, once it can map your code |

## Updating

Claude Code doesn't update these plugins by itself unless you turn that on: open `/plugin`, go to **Marketplaces**,
choose `exocortex` and enable auto-update. To update one by hand, run this in a shell:

```
claude plugin update quorum@exocortex
```

You get a new copy only when a plugin's version number goes up.

### Already installed one from its own repository?

Each plugin's repository is also a marketplace of its own, so you may have `quorum@quorum`,
`engram@application-explainer` or `whorl@whorl`. Those keep working and get the same releases. To move
one here, uninstall it first. With both copies on, only one copy's hooks run. For Quorum, in a shell:

```
claude plugin uninstall quorum@quorum
claude plugin install quorum@exocortex
```

Any options you set for the old copy need setting again, because Claude Code stores them under the full
`plugin@marketplace` name.

## Maintaining the marketplace

[marketplace.json](.claude-plugin/marketplace.json) is the list. Each entry points at a plugin's repository and follows
its default branch, so a plugin's release needs no change here.

- **Add a plugin.** Add an entry whose `name` matches the one in the plugin's own `plugin.json`. Before someone
  installs it, Claude Code can show only what the entry says, so fill in the description, links and license here too.
  Then add the plugin to this page.
- **Rename or remove a plugin.** Change the entry, and add the old name to a top-level
  [`renames`](https://code.claude.com/docs/en/plugins/host-marketplace#rename-or-remove-a-plugin) map so existing
  installs move with it. Never delete a line from that map.
- **Check it.** CI runs both of these on every pull request and every Monday, since a change in a plugin's repository
  can break its install:

  ```
  claude plugin validate --strict .
  assets/src/check-installs.sh
  ```

The logos and screenshots on this page load from each plugin's repository, so they stay current. The marketplace's own
icon is [assets/src/icon.svg](assets/src/icon.svg), rendered to `.claude-plugin/icon.png`.

## The name

An exocortex is an external layer of thinking you wire into your own: memory, attention and judgement that live
outside your head but work as part of it. These plugins don't replace the engineer. They extend what one engineer can
hold, check and trust while working with AI.

## Issues

Report a bug in a plugin, or suggest a change to it, in that plugin's repository:
[Quorum](https://github.com/SimplySylvia/Claude-Quorum/issues),
[Engram](https://github.com/SimplySylvia/Claude-Application-Explainer/issues) or
[Whorl](https://github.com/SimplySylvia/Claude-Whorl/issues). Open an issue here for the marketplace itself, such as a
plugin that won't install from `@exocortex`.

## License

[MIT](LICENSE) for this marketplace. Each plugin carries its own license in its repository.
