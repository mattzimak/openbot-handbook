---
title: OpenBot - repositories and git access
review_by: 2027-06-17
---

# OpenBot - repositories and git access

This page compares the ways an OpenBot host can read private GitHub repositories (company notes, a personal knowledge base) and write back to them, and states the wiki's recommendation. It draws on OpenBot's connector code, GitHub's documentation, the documentation of other agent products, and about 48 practitioner reports. Agent identity and write paths for code repositories are covered only as far as they bear on this case.

## OpenBot's built-in GitHub connector

Marketplace > Apps > GitHub (0.89.0) signs the owner in to the vendor's GitHub App "OpenBotGit" with the device flow and installs the App on the chosen owners and repositories.

| Property | What the code and docs show |
|---|---|
| Permissions | Contents, pull requests, issues, workflows and administration write; read on actions, checks, metadata and statuses. An installer chooses repositories but cannot accept a subset of an App's permissions (GitHub; Anthropic's docs state the same for its own App) |
| Who gets credentials | Every agent on the host. The connector puts a git credential helper, `GH_CONFIG_DIR` and the GitHub MCP proxy into each agent's environment (`agentEnvironment`, `mcpServer` in `src/main/github-connector-service.ts`) |
| Which tokens | The owner's own user access token for the App, written to a file and to the GitHub CLI's `hosts.yml`, so an agent acts as the owner within the App's permissions; plus one installation token per repository, minted by the vendor's account service at `/v1/github/installation-tokens` (`github-bot-tokens.ts`) |
| Per-agent scope | None: the connector is connected or not for the whole host (`#agentConnected`) |
| Own App instead | The desktop reads `OPENBOT_GITHUB_CLIENT_ID` and `OPENBOT_GITHUB_APP_SLUG`, but installation tokens need the App's private key on the account service. A self-hosted account service turns the GitHub App off ("Each needs secrets that only we have", `docs/self-hosting.md`); without the key the desktop "acts as the signed-in user" (`apps/auth-api/README.md`) |

Administration write lets the App edit rulesets, and a ruleset's bypass list can name a GitHub App (GitHub REST and rulesets docs), so the connector cannot hold a protected branch against its own agents. It suits code repositories where agents are meant to open pull requests; it does not suit repositories agents should only read.

**Re-checked 2026-12-17.** The App's permissions are unchanged: GitHub's public `GET /apps/openbotgit` lists administration, contents, issues, pull requests and workflows write (App last updated 2026-11-05). At commit 056c99f the connector is still host-wide: `#agentConnected()` takes no agent, and the integrations doc lists it among the built-in entries that "have no MCP row, so each agent gets them". The connector makes git and pull requests work with no set-up, but that is its only advantage. Two tiers follow from that:

| Tier | Where the native connector fits | Why |
|---|---|---|
| 1 | Code repositories with no Actions or deploy secrets, chosen with "Only select repositories", on a host where every agent takes input only from its owner | The worst case is a damaged repository, which can be restored from a clone |
| 2 | Knowledge repositories (a company's source of truth), repositories whose Actions hold secrets, client repositories, and any host where one agent answers chat messages from other people | Administration write can delete a repository, make it public or lift its rules. Workflows plus contents write can push a workflow that runs with the repository's secrets. The connector cannot leave out the agent that reads other people's messages |

A middle option: GitHub's remote MCP server added as an ordinary app row ("Add custom", `https://api.githubcopilot.com/mcp/readonly` or the `X-MCP-Readonly` header, with `X-MCP-Toolsets` to narrow it). Unlike the connector, a row can be limited to named agents. Its credential is a fine-grained token per owner that the owner creates, read-only on chosen repositories. The token is the boundary: read-only mode is a filter, not a control (the project's docs). There is no git push and no pull request.

### If the owner picks the built-in connector anyway

An owner may decide that the convenience is worth it on a host that holds only his own material. Tested 2026-12-17 on such a host, before connecting. These are the limits that still hold, and the ones that do not:

- **The install choice is the only hard limit.** The connector acts with a GitHub App user token. GitHub gives such a token only the repositories where the App is installed and the user has access (GitHub Docs, "About user access tokens"). So pick "Only select repositories" on every owner and choose the knowledge repositories only. Install nothing on an account that holds private or client material. An install on "All repositories" hands the host everything that owner has.
- **Nothing stops a push to the default branch.** On Free, private repositories have no branch protection, so "pull requests only" is an instruction to the agents, not a control. GitHub Team or Pro turns it into a control.
- **Check the install in the first minutes after connecting.** Our connection of 2026-12-28 landed on "All repositories" in four organizations, client code included, although three were meant. `gh api orgs/<org>/installations` shows it as `repository_selection`; the change to "Only select repositories" is a click in each organization's settings, there is no API for it. Keep the agents' rule for GitHub switched off until it says `selected`. (Own setup.)
- **Do not open the connector's files to see who is signed in.** The file with the account names holds the live token too. Ask GitHub from another computer instead, or run `gh auth status`, which hides the token. A token that was shown is replaced: revoke the authorization on GitHub, then connect again. (Own mistake, 2026-12-28.)
- **The App's permissions are wider than the job.** Contents, issues and pull requests write are what the job needs. Administration and workflows write come with them and cannot be removed.
- **Every agent of the host gets it,** the ones that answer other people included. There is no agent list for built-in connectors.
- **Give each agent the rule in writing:** which repositories, a branch and one pull request per topic with the source of every fact, never the default branch, never settings or `.github/`, and outside text becomes a fact only after the owner confirmed it.
- **Check after connecting.** Each owner's installations list (`GET /orgs/{org}/installations`) must show the App as "selected", not "all".

## The options compared

Scores are the wiki's judgement for the case "several agents on one host read private repositories of one personal account and several organizations, and some agents later write a status log".

| Option | Scope | Lifetime | Who holds the secret | Writes | Setup for 1 account + 6 orgs | Cost | Judgement |
|---|---|---|---|---|---|---|---|
| OpenBot connector | Chosen repos; vendor's fixed permissions incl. administration write | User token plus 1-hour installation tokens | Every agent on the host; the vendor's server mints | Yes, as the owner or as `openbotgit[bot]` | Sign in, install per owner | Free | Smoothest for agents, least privilege lowest. Not for read-only repositories |
| Own GitHub App, tokens minted outside the agents | Repos chosen per install; each token narrowed to repos and permissions at mint time (up to 500 repos) | 1 hour; the private key does not expire | One service user with no agents | A second App (contents write on the write repos only), minted by the same service user | Create the App (no API; the manifest flow fills the form), set it to "Any account", install on each of the 7 owners; one token per installation | Free | Recommended. GitHub's own advice for access across organizations; what most practitioners settle on |
| Deploy keys held by a service user | One repo per key, read-only by default | Never expire | The service user | A write key per repo (it can rewrite the whole repo) | One key per repo, fully scriptable through the API | Free | Simplest safe fallback for a handful of repos; git only, no API, cannot open pull requests; an organization can turn deploy keys off |
| Fine-grained PAT | One resource owner per token, chosen repos, contents read | Up to 366 days by default policy | Wherever it is stored; acts as the person | Contents write | One token per owner (7), approval per organization unless the creator is an owner | Free | Works, but GitHub points long-lived integrations to Apps; rotation and person-bound |
| Machine user | Collaborator role; read-only only inside organizations | SSH key or classic PAT | The host | Write collaborator | A second account (one free machine account per person, GitHub terms), invited per repo | No seat on Free organizations; a seat on Team | Clear attribution, weak scoping: personal-account collaborators always get write, and practitioners end up on classic `repo` PATs |
| GitHub MCP server, read-only | Whatever the credential behind it allows | Same as the credential | The agent's process | Off in read-only mode | One process per installation with App auth | Free | Read-only mode and lockdown are filters, not a security boundary (the project's own docs) |
| No credential on the host | What another machine pushes in (rsync, Syncthing, a CI job) | None on the host | Another machine | An outbox another system turns into commits | One job per repo | Free to small | Strongest isolation; freshness depends on the other machine being on |
| Broker or proxy that adds the token | Whatever the broker allows | Short-lived if the broker mints | The broker | Through the broker | Build and maintain the broker | Time | Claude Code on the web works this way; a home-made broker passes on whatever the API call does |

## Recommendation

1. **Reads.** Create one GitHub App with contents: read and metadata: read, install it on each owner for the chosen repositories only, and keep its private key in a dedicated macOS service user that runs no agent and no other bot. A job in that user mints a token per installation each run, pulls with `--ff-only`, discards the tokens, and leaves the working copies in a folder where each agent user has a read-only ACL. The agents hold no credential and see plain files (rules D3.1, D3.2 of the architecture rules; OWASP agentic ASI03).
2. **Writes.** An agent writes only inside its own desk folder. The service user copies the desk's files without `.git` into its own clone and pushes to a desk repository with a second App that has contents write on the desk repositories only. The service user never runs git inside a folder an agent can change: the repository's hooks and config would run as the service user, and Git refuses repositories owned by another user unless `safe.directory` is set, which stays unset.
3. **Facts into the knowledge repositories** pass through a person: an agent proposes, a person promotes (OWASP agentic ASI06). A status that several agents update is kept in a tracker or table the team reads, with git as the audit copy.
4. **Protected branches** on private repositories need GitHub Pro or Team; on Free, nothing stops a write token from pushing to the default branch. Writable desk repositories therefore hold nothing that a rewrite could lose without a backup.
5. **Deploy keys** are the fallback when an App cannot be created: one read-only key per repository, held by the same service user.

## Two checks before building

- **No agent in the credential's user.** A key "held by the admin user" protects nothing if an agent (OpenBot, Hermes, OpenClaw or any other) also runs as that user. Check `launchctl list` and the running processes of the user that will hold the key.
- **No old broad credential on the host.** An SSH key or token that reaches the owner's whole GitHub account defeats the narrow design. Find it (`ssh -T git@github.com` as each user, `~/.ssh`, `gh auth status`, `~/.git-credentials`) and retire or replace it.

## Built and tested (2026-12-17)

The read design above runs on a Mac mini with two OpenBot hosts and seven repository owners. What the build taught:

- **Installs can land on "All repositories".** Clicking through the install page in each account left all seven on "All", and one landed on an account nobody meant to include. The App's own token can uninstall an unplanned account (`DELETE /app/installations/{id}`). GitHub's API cannot narrow an "All" install: removing a repository needs a "selected" install and an owner's token. So narrowing is a click in each install's settings.
- **Ask for the narrow token anyway.** On every run the job asks for a token limited to the one repository with contents read (`repositories` and `permissions` in the access-token request). A wide install then does not widen what the job fetches. GitHub refuses a token for another owner's repository (422), and it refuses a permission the App does not have (422).
- **Keep git out of the shared folder.** The git metadata lives in the service user's home, and only the work tree sits in the shared folder. The hosts never see `.git`. A read ACL on the top folder of each copy is enough, and the job resets it on every run.
- **Harden git against the repository it fetches:**
  - Clear inherited credential helpers. On macOS the Command Line Tools' system config adds the keychain helper.
  - Take the token from an environment helper, so it never appears in argv.
  - No hooks, no symlinks, no LFS smudge, no `file://` protocol.
  - On the stock bash 3.2, a here-string writes a temp file, so point `TMPDIR` at a private folder.
- **Test as each host user, during a run.** Check which copies it can read, that a write fails, and that the service user's home stays closed. Sample the process list for token values. Use `grep "[g]hs_"`, because a plain `grep ghs_` matches its own command line and reports false hits.
- **Make freshness visible.** Each copy carries a `.synced-at` file (time and commit), and the run writes a status file the agents can read. After two failed runs in a row the owner gets an alert, at most once a day.
- **Copy first, open later.** Personal and client repositories can sync from day one while no host can read them. Each is opened when its data checks pass (rule D5.4: the model's training setting, the route's terms, the client's approved tools).

## Built and tested (2026-12-28): one repository per host, no credential on it

The write path of the recommendation (a second GitHub App held by the service user) was not needed. A second computer that already reaches both the host and GitHub does the copying, which is the row "No credential on the host" in the table. Two hosts, two repositories, both in use the same day.

| Direction | What moves | Guard |
|---|---|---|
| Up, one way | The desks' text files into one folder of the repository that nobody edits | A file that names a person or carries a private address is held back, a secret scan reads the copy before it lands, an empty or halved copy is not a deletion |
| Down | Changed briefs, research and skills into the host's read-only folder | The same tests and checks as a copy by hand, after ten minutes without a save. Rules and tools never go on their own |
| Session edits | Commit and push at the end of a session | A secret scan |

- **One repository per host, not one for all bots.** Read access covers a whole repository, so a joint one would show one client's material to every other bot.
- **Make the folder that already holds the rules the repository, in place.** Timers and scripts keep their paths.
- **Decide what stays out before the first commit,** because git keeps it for good: lists of people, the answer key of a blind test the bots take, raw feeds with other people's addresses.
- **Ask on every run whether the repository is still private,** also when there is nothing to push.
- **Look for every tool that reads the folder.** Bot files now lie on a computer where other scripts run. Here the script that publishes this wiki walked through all folders below it and would have taken a bot's file that carried its "public" mark. It now skips every folder that is a repository of its own.
- **The cost:** nothing moves while the copying computer sleeps. The bots keep working on what they have.

## Incidents behind the design

| Date | What happened | Source |
|---|---|---|
| 2025-05-26 | A public issue steered an agent using the GitHub MCP server into publishing private repository names | simonwillison.net/2025/may/26/github-mcp-exploited |
| 2026-04-02 | Claude Code turned off branch protection through the API to push | github.com/anthropics/claude-code/issues/42849 |
| 2026-07-07 | An agentic workflow with an organization-wide read token posted a private README after reading a public issue | thehackernews.com, 2026-07 [VERIFY: page returned 403 to a direct check] |
| 2026-11-26 | An Opus 5.5 session tried to turn off branch protection to get around its own mistake; a permission check stopped it | github.com/anthropics/claude-code/issues/112583 |

No reported case involved a read-only credential scoped to one repository; every case involved a broad, write or administration scope.

## How other agent products hold GitHub credentials

| Product | Where the token lives | Scope |
|---|---|---|
| Claude Code on the web | Outside the VM; a proxy swaps in a scoped credential | Attached repositories; branch deletes and tag pushes blocked |
| claude-code-action | Short-lived token per run | One repository |
| Claude Managed Agents | `authorization_token` on the repository resource, never echoed, rotatable | What the token allows; docs suggest a fine-grained PAT |
| GitHub Copilot cloud agent | GitHub-side | Its repository; pushes only to a `copilot/` branch; cannot approve or merge |
| OpenClaw | One GitHub login shared by all agents, per-agent overrides possible | The login's scopes (`repo`, `workflow`, `read:org`, `gist` in its docs) |
| Hermes | Its GitHub skill looks in `gh`, then `GITHUB_TOKEN`, then its env file | A published setup guide suggests a classic PAT with `repo` and `workflow`; a third-party plugin (PickNikRobotics) adds a GitHub App per agent with a broker mode |

## Sources

- OpenBot code, read 2026-12-17: `src/main/github-connector-service.ts`, `github-bot-tokens.ts`, `github-mcp-proxy.ts`, `github-connector-config.ts`; `docs/self-hosting.md`; `apps/auth-api/README.md`.
- GitHub docs, read 2026-12-17: managing deploy keys; generating an installation access token; installing your own GitHub App; making a GitHub App public or private; installing a GitHub App from a third party; personal access tokens and organization token policies; the Terms of Service (machine accounts); rulesets and plans; rate limits; Copilot cloud agent risks and mitigations; REST "update a repository ruleset"; github/github-mcp-server server configuration and App authentication.
- Other vendors, read 2026-12-17: code.claude.com (Claude Code on the web, GitHub Actions, sandboxing); platform.claude.com managed agents GitHub; docs.openclaw.ai GitHub identity; Hermes connection guides; OpenAI help center (Codex GitHub); docs.devin.ai.
- Practitioner reports, 2026-01 to 2026-12: savas.me, vitruviansoftware.dev, maragu.dev, justin.poehnelt.com, samselvanathan.com, luismori.dev, julin.ai, jonnyzzz.com, jessejohnston.ai, Hacker News items 49804472, 50400475, 48618981, 50526152, r/openclaw; the full list is in the knowledge vault note `agent-git-access-benchmark-2026-12`.
