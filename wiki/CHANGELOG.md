---
title: OpenBot - changelog
review_by: 2027-06-09
---

# OpenBot - changelog

One line per change, newest on top.

- 2026-12-09 - Setup runbook (private page): read-only checks of the pilot host recorded, the admin's home closed to other users before the agent user is created (a new Standard user is in group staff and could read a 750 home), the sudo block cut to creating the agent user with a closed home and setup-only SSH access, and the automatic-login choice restated (macOS signs in one user by itself).
- 2026-12-09 - The wiki now covers Synthetify OpenBot (openbot.run) only: the CopilotKit product-facts page is removed, CopilotKit appears once as a separate project on Which OpenBot, and the side-by-side table compares OpenBot, Grok Bot and OpenMausBot. Reddit findings added where each subject lives: other alternatives users compare (MausBot, Hermes, OpenClaw, Rakazo, LibreChat), costs users report and the absence of any Azure report (models and subscriptions), browser work from an owner-controlled address and disk upkeep (best practices rules 26 and 27), licence views and maintainer responsiveness (product facts), access-level reactions and data-path concerns (security). Sources: 13 YouTube videos and 57 Reddit threads used; the CopilotKit videos and threads set aside.
- 2026-12-09 - Model endpoint: one Azure OpenAI resource per bot product (here OpenBot, separate from Grok Bot) so each has its own key, usage meter and bill and can be revoked alone; the base URL is the `.openai.azure.com/openai/v1` path, because the newest Azure model refuses function tools on chat completions.
- 2026-12-09 - Hosts and routes: the Mac app runs in a signed-in user session and the multi-tenant Host package is Apple Silicon only (product facts, best practices rule 5); a route row for unattended agents and the note that Codex on an Azure key and Codex on a ChatGPT login are different cases (models and subscriptions). Private setup page: the owner's pilot decisions (an always-on Intel Mac mini host, a Claude and Azure hybrid decided by a two-week test, no seat at first).
- 2026-12-09 - Wiki created. Built from the code of both products (Synthetify OpenBot at 0.87.0, CopilotKit OpenBot at 1.2.13), their release notes, issue trackers and vendor pages; a live Azure OpenAI test; 20 YouTube videos checked against their captions; Instagram, X, Hacker News, Product Hunt, reviews and 66 Reddit threads. Pages: which OpenBot, product facts for each, models and subscriptions (Azure, Claude plans and API credits, Codex, Grok), OpenBot and Grok Bot, best practices with an adapted-or-rejected table, use cases, security and governance, sources, and a private setup page reviewed against the architecture rules.
