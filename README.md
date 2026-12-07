<div align="center">

<img src=".claude-plugin/icon.png" alt="Exocortex icon" width="96">

# Exocortex

**A Claude Code plugin marketplace for building, understanding and improving software with AI. Add it once, then
install the tools you want. Each one checks its claims against your code instead of asking you to take its word.**

<p>
  <a href="https://code.claude.com/docs/en/plugins-reference"><img src="https://img.shields.io/badge/Claude_Code-marketplace-D97757?logo=claude&logoColor=white" alt="Claude Code marketplace"></a>
  <a href="#plugins"><img src="https://img.shields.io/badge/plugins-3-22e6d2" alt="3 plugins"></a>
  <a href=".claude-plugin/marketplace.json"><img src="https://img.shields.io/badge/install-%40exocortex-ff3d9a" alt="Install id: @exocortex"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue" alt="License: MIT"></a>
</p>

[The suite](#the-suite) · [Why](#why) · [Quick start](#quick-start) · [Quorum](#quorum) ·
[Application Explainer](#application-explainer) · [Whorl](#whorl) · [Which one do I want?](#which-one-do-i-want) ·
[Updating](#updating)

</div>

## The suite

<table>
  <tr>
    <td align="center" valign="top" width="33%">
      <a href="#quorum"><img src="assets/plugins/quorum.png" alt="Quorum icon" width="96"></a>
      <h3>Quorum</h3>
      <p><b>Build with proof.</b><br>Takes a task from spec to pull request, checked at every stage by separate agents that have to agree.</p>
      <p><code>quorum@exocortex</code><br><sub>Released</sub></p>
    </td>
    <td align="center" valign="top" width="33%">
      <a href="#application-explainer"><img src="assets/plugins/application-explainer.png" alt="Application Explainer icon" width="96"></a>
      <h3>Application Explainer</h3>
      <p><b>Understand what you have.</b><br>Builds a self-contained HTML guide to an application, with every claim checked against the code.</p>
      <p><code>application-explainer@exocortex</code><br><sub>Released</sub></p>
    </td>
    <td align="center" valign="top" width="33%">
      <a href="#whorl"><img src="assets/plugins/whorl.png" alt="Whorl icon" width="96"></a>
      <h3>Whorl</h3>
      <p><b>See where the logic goes wrong.</b><br>Maps an app's logic loops as a zoomable map and flags bad logic with deterministic rules.</p>
      <p><code>whorl@exocortex</code><br><sub>Pre-release</sub></p>
    </td>
  </tr>
</table>

## Why

An AI coding agent is fast, and it is confidently wrong in ways that are hard to see from the chat. The plugins here
share one stance on that: the agent's claims get checked against the code, by something other than the agent that
made them.

- **Build with proof.** [Quorum](#quorum) won't let a task call itself done until separate reviewers agree and the
  repo's checks pass.
- **Understand what you have.** [Application Explainer](#application-explainer) writes a guide to your app in which
  every claim cites the code.
- **See where the logic goes wrong.** [Whorl](#whorl) maps an app's logic loops and flags bad logic with rules that
  give the same answer every time.

Each plugin lives in its own repository and works on its own. This marketplace is the one place to find them, so you
add a single source instead of one per tool.

## Quick start

You need [Claude Code](https://code.claude.com/docs) with plugin support. Add the marketplace once:

```
/plugin marketplace add SimplySylvia/Claude-Exocortex
```

Then install what you want:

```
/plugin install quorum@exocortex
/plugin install application-explainer@exocortex
/plugin install whorl@exocortex
```

From a shell, the same commands start with `claude plugin` in place of `/plugin`.

<a id="quorum"></a>

## <img src="assets/plugins/quorum.png" alt="" width="32" align="top"> Quorum

Quorum checks Claude Code's work at every stage. The spec and the plan are reviewed before any code exists, a blind
user tries the build, fresh-context reviewers check the code and a voter drops weak findings, and hooks block "done"
until the checks pass.

<p align="center">
  <a href="https://github.com/SimplySylvia/Claude-Quorum"><img src="https://raw.githubusercontent.com/SimplySylvia/Claude-Quorum/main/assets/dashboard-review.png" alt="Claude Code with the Quorum dashboard docked on the right, showing a task in review" width="820"></a>
</p>

- **Use it when** you want a change built, reviewed and proven, not just written.
- **Needs** `bash`, `git` and `jq`.
- **Start with** `/quorum:init-pipeline` once in your repo, then `/quorum:run <what to build>`.
- **Repository:** [SimplySylvia/Claude-Quorum](https://github.com/SimplySylvia/Claude-Quorum), with
  [guides](https://github.com/SimplySylvia/Claude-Quorum#guides) to every command.

<a id="application-explainer"></a>

## <img src="assets/plugins/application-explainer.png" alt="" width="32" align="top"> Application Explainer

Application Explainer turns an application repo into a searchable Product & Engineering Guide in a single HTML file:
product overview, features, architecture diagrams, tech stack, local development, testing and a glossary. It can also
write a smaller guide to one technology and how the app uses it. Review agents fact-check every section, and anything
that can't be verified is left out.

<p align="center">
  <a href="https://github.com/SimplySylvia/Claude-Application-Explainer"><img src="https://raw.githubusercontent.com/SimplySylvia/Claude-Application-Explainer/main/docs/images/guide-engineering.png" alt="Engineering page of a generated guide, showing an architecture diagram" width="820"></a>
</p>

- **Use it when** someone new needs to understand an app, or the knowledge only lives in people's heads.
- **Needs** Python 3.9 or later.
- **Start with** a request such as "Build an onboarding guide for this repo for new engineers", or
  `/topic-explainer <technology>`.
- **Repository:** [SimplySylvia/Claude-Application-Explainer](https://github.com/SimplySylvia/Claude-Application-Explainer),
  with a [live demo](https://simplysylvia.github.io/Claude-Application-Explainer/demo/).

<a id="whorl"></a>

## <img src="assets/plugins/whorl.png" alt="" width="32" align="top"> Whorl

Whorl maps an app's logic loops as a zoomable map with four layers (System, Flow, Function, Loop) and flags bad
logic, such as a retry with no cap, with deterministic rules. Scripts own the facts and agents own the words: every
finding has a path through the code and a mark on the line that causes it.

- **Status: pre-release.** The plugin installs, but nothing runs yet. It is being built in the open, and its first
  release comes when version 1 is complete. Installing now is for the curious.
- **Repository:** [SimplySylvia/Claude-Whorl](https://github.com/SimplySylvia/Claude-Whorl), where
  [PRD.md](https://github.com/SimplySylvia/Claude-Whorl/blob/main/PRD.md) has the plan.

## Which one do I want?

| You have | Install |
|---|---|
| A feature or a bug fix you want done properly, with proof | `quorum` |
| A branch or pull request to review | `quorum` |
| An effort too big for one task | `quorum` |
| A new teammate who needs to learn the app | `application-explainer` |
| A technology in your stack nobody has written up | `application-explainer` |
| A suspicion that a loop, retry or state machine is wrong | `whorl`, once it is released |

They are independent, so install one or all three.

## Updating

Claude Code does not update plugins from a third-party marketplace on its own unless you turn that on. To update by
hand:

```
/plugin marketplace update exocortex
```

To have it happen automatically, open `/plugin`, go to Marketplaces, and enable auto-update for `exocortex`.

A plugin only changes for you when its author publishes a new version, so updating between releases changes nothing.

### Already installed one of these from its own repo?

Quorum and Application Explainer each also ship as their own single-plugin marketplace (`quorum@quorum`,
`application-explainer@application-explainer`). Those installs keep working and get the same releases, so there is
no need to switch. If you do want everything under `@exocortex`, remove the old install in `/plugin` first, so you
don't end up with the same plugin installed twice.

## The name

An exocortex is an external layer of thinking you wire into your own: memory, attention and judgement that live
outside your head but work as part of it. That is the aim of these tools. They don't replace the engineer. They
extend what one engineer can hold, check and trust while working with AI.

## Issues and contributing

Each plugin is developed in its own repository, linked above. Report a bug or suggest a change there. Open an issue
here only for the marketplace itself: a plugin that won't install from `@exocortex`, or a wrong entry in
[marketplace.json](.claude-plugin/marketplace.json).

The icon's source is [assets/src/icon.svg](assets/src/icon.svg); `.claude-plugin/icon.png` is its 512 px render.
The plugin logos in [assets/plugins/](assets/plugins/) are copies of each plugin's own `.claude-plugin/icon.png`.

## License

[MIT](LICENSE) for this marketplace. Each plugin carries its own license in its repository.
