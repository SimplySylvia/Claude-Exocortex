# Exocortex

A Claude Code plugin marketplace: tools for building, understanding and improving software with AI.

## Plugins

| Plugin | What it does | Status |
| --- | --- | --- |
| [quorum](https://github.com/SimplySylvia/Claude-Quorum) | Checks Claude Code's work at every stage, with separate agents that have to agree. | Released |
| [application-explainer](https://github.com/SimplySylvia/Claude-Application-Explainer) | Builds self-contained HTML guides to an application, verified against its code. | Released |
| [whorl](https://github.com/SimplySylvia/Claude-Whorl) | Maps an app's logic loops as a zoomable map and flags bad logic with deterministic rules. | Pre-release: nothing runs yet |

## Install

Add the marketplace once, then install any plugin from it:

```
/plugin marketplace add SimplySylvia/Claude-Exocortex
/plugin install quorum@exocortex
/plugin install application-explainer@exocortex
/plugin install whorl@exocortex
```

## Update

```
/plugin marketplace update exocortex
```

Each plugin lives in its own repository, linked above; report issues there.

## License

MIT. Each plugin carries its own license.
