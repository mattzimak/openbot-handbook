---
title: OpenBot - use cases
review_by: 2027-03-09
---

# OpenBot - use cases

This page lists the work people have actually run on OpenBot, what held and what broke, and which kinds of work it fits. It is the evidence behind the use cases the wiki recommends; the choice between OpenBot and Grok Bot is on [OpenBot and Grok Bot](openbot-vs-grok-bot.md).

## Where OpenBot has an edge

OpenBot is chosen over a hosted bot team when the work needs one of four things:

| Need | Why OpenBot fits | Example below |
|---|---|---|
| A specific model per step | Each agent runs its own engine and model, so a Claude agent can plan and a Codex agent can act in one conversation | Video-edit handoff, coding team |
| The owner's own plans or endpoints | Runs on plans and API keys the owner already has, with backup models | Research desk on a cloud endpoint |
| Data that stays on a chosen machine | Chats and files stay on the host; with a local model, prompts do too | Local-model triage |
| Heavy work on a strong machine | The host can be a workstation with the files and the memory | Video editing on the editing machine |

Work that needs a computer that is always on with no upkeep, a polished voice, or a person who will never look after a server fits a hosted product better.

## Cases with evidence

### Grok Bot replacement on plans already paid for

- **What ran.** The most-voted Reddit thread on the move (150 points, 95 comments): a user replaced Grok Bot with OpenBot on a yearly Gemini Pro plan, about USD 86 a year and "20% the cost of Grok", with the server on a Mac mini at home and the apps on a laptop, Android and iPhone ([r/GrokBot 1y514vi](https://www.reddit.com/r/GrokBot/comments/1y514vi/)). Others run it on Claude and ChatGPT plans of USD 20 each ([r/OpenBot_ 1yfdg01](https://www.reddit.com/r/OpenBot_/comments/1yfdg01/)) or price three such plans plus a licence and a server at about USD 80 a month against USD 100 for Grok Bot ([r/GrokBot 1ya7tv3](https://www.reddit.com/r/GrokBot/comments/1ya7tv3/)). Former Grok Bot and Hermes users run it locally as a personal assistant across desktop and phone ([r/OpenBot_ 1xs20aq](https://www.reddit.com/r/OpenBot_/comments/1xs20aq/), [r/OpenBot_ 1y8ijrl](https://www.reddit.com/r/OpenBot_/comments/1y8ijrl/)).
- **What broke.** Few native connectors (no Gmail, everything through Composio), no finance connectors, and several users on one host share bots and chats ([r/GrokBot 1y514vi](https://www.reddit.com/r/GrokBot/comments/1y514vi/)); agents on different servers cannot message each other ([r/OpenBot_ 1xsxcbm](https://www.reddit.com/r/OpenBot_/comments/1xsxcbm/)); the phone app loaded slowly and the Google connector was still waiting for review in November ([r/GrokBot 1xqrax1](https://www.reddit.com/r/GrokBot/comments/1xqrax1/)); connections to a self-hosted server dropped for some users ([r/SelfHosting 1xpwnes](https://www.reddit.com/r/SelfHosting/comments/1xpwnes/), [r/GrokBot 1xcr8na](https://www.reddit.com/r/GrokBot/comments/1xcr8na/)), and the Mac app timed out adding a remote VPS on 0.81.3 until a later fix ([r/OpenBot_ 1yacik9](https://www.reddit.com/r/OpenBot_/comments/1yacik9/)).
- **Verdict in the thread.** With a computer that is always on, yes; on a laptop, stay on Grok Bot.

### Coding team

- **What ran.** A product-owner agent, a DevOps agent and a QA agent opening pull requests, managed from the phone (@vinifermo, Instagram, 2026-11-09). A Claude agent handing work to a Codex agent (@logitlabs, Instagram, 2026-11-27). Codex writing and a Grok agent reviewing: the reviewer caught a missed sentence and also made a wrong suggestion (shaggyrs6 review). A StreamDeck plugin built with OpenBot and published under MIT as AlexUPV/openbot-deck ([r/OpenBot_ 1ybcjaz](https://www.reddit.com/r/OpenBot_/comments/1ybcjaz/)). OpenBot as the build agent, with another product (Muse) for daily life ([r/OpenBot_ 1yfdg01](https://www.reddit.com/r/OpenBot_/comments/1yfdg01/)).
- **Why it fits.** The agents are the coding tools themselves (Claude Code, Codex), with the owner's setup; a hosted bot has to hand coding to another product.
- **What to watch.** Each coding agent works in its own clone and ends in a pull request a person merges ([Best practices](best-practices.md#roster-and-handoffs), rule 22). A reviewer agent's suggestions are checked like a person's. Agents on one model pool ran coding and tests one after another rather than in parallel ([r/OpenBot_ 1yco23p](https://www.reddit.com/r/OpenBot_/comments/1yco23p/)).

### Research desk with sourced handoff

- **What ran.** A researcher agent on Claude wrote a facts file with a source on every line and handed it to a script-writer agent on GPT; a hidden check against the GitHub API scored 18 of 18 ([Agent Mode Hq, 2:36](https://www.youtube.com/watch?v=AV9n8iuHiF4&t=156s)). A two-agent team on free models: a researcher found six tools with official links and listed what it could not verify, and a writer received the brief within a minute ([Metics Media, 12:33](https://www.youtube.com/watch?v=8vo9fHFuTJs&t=753s)).
- **Why it fits.** The research model and the writing model can differ, and research on a strong model is cheap when it runs on a plan or an owner's endpoint.
- **What to watch.** The output is checked against its sources and read back from the file, not from the chat.

### Video-edit handoff

- **What ran.** Claude marks the cuts, a person corrects the list in the channel, and Codex makes the cuts, on the editing workstation that holds the footage; in their earlier setup of separate terminals, agents sometimes did the same task twice ([Superbash, 5:27](https://www.youtube.com/watch?v=Am2TCXvivJA&t=327s)).
- **Why it fits.** The shared channel puts the correction between two agents, and the host has the files and the RAM that a hosted bot computer lacks ([7:24](https://www.youtube.com/watch?v=Am2TCXvivJA&t=444s)).

### Local-model triage

- **What ran.** Retake detection on Qwen3.5 9B in LM Studio on one RTX 3060: the first cut list in about 26 seconds, the right takes found, but the CSV broken by a range in one field and a stray comma ([Superbash, 9:27](https://www.youtube.com/watch?v=CiQvUHmWKbk&t=567s)).
- **Why it fits.** Nothing leaves the machine and nothing is billed.
- **What to watch.** Small jobs with a clear finish line, output checked by a program, unsure items sent up to a paid model ([10:31](https://www.youtube.com/watch?v=CiQvUHmWKbk&t=631s)).

### Inbox and bug triage with approval

- **What ran.** Synthetify's own loop: a bug report by e-mail becomes a GitHub issue and an approved reply (@OpenBot_ on X, 2026-11-10 and 2026-11-20).
- **What to watch.** The send step waits for a person; the agent reads a dedicated mailbox, not the owner's main inbox. Users who started this way grant read and draft first and keep send for later, because cheap models miss scam mails and calendar clashes ([r/AI_Agents 1wwxf5g](https://www.reddit.com/r/AI_Agents/comments/1wwxf5g/)). There is no native Gmail connector; mail goes through Composio or IMAP (r/GrokBot 1y514vi).

### Scheduled research and monitoring

- **What ran.** A daily 07:00 brief on a VPS with the laptop shut ([Metics Media, 16:37](https://www.youtube.com/watch?v=8vo9fHFuTJs&t=997s)). Competitor monitoring that makes a Canva post and sends a WhatsApp summary at 08:00 (@darlanevandro, Instagram). An Upwork scrape every few hours with logins from the Vault, feeding a pipeline dashboard ([Serop, 3:56](https://www.youtube.com/watch?v=DRmg-fow8co&t=236s)); in the same video a morning brief failed with no reason ([9:14](https://www.youtube.com/watch?v=DRmg-fow8co&t=554s)).
- **What to watch.** Routines are best effort: each run writes a dated record and an outside alarm checks for it ([Best practices](best-practices.md#routines-and-reliability), rule 23). Scraping a site behind its login may break its terms. A recurring content job logged "complete" although its quality check had failed ([r/OpenBot_ 1xtez5d](https://www.reddit.com/r/OpenBot_/comments/1xtez5d/)).

### Browser work on sites with defences

- **What broke.** On Claude Haiku, GLM and DeepSeek the agent refused booking CAPTCHAs that Grok Bot solved ([r/GrokBot 1xcr8na](https://www.reddit.com/r/GrokBot/comments/1xcr8na/)); a hotel site blocked a VPS-hosted agent even through a residential proxy ([r/OpenBot_ 1xt0sgy](https://www.reddit.com/r/OpenBot_/comments/1xt0sgy/)); with a local Gemma model it could not edit an XLSX file or read handwritten PDFs ([r/OpenBot_ 1yckr2a](https://www.reddit.com/r/OpenBot_/comments/1yckr2a/)); a simple task moving data from one website to another hung while it used up the plan ([r/openclaw 1xnnbsf](https://www.reddit.com/r/openclaw/comments/1xnnbsf/)). A user running Meta and TikTok ads through the browser agent asked about ban risk ([r/OpenBot_ 1yf2gua](https://www.reddit.com/r/OpenBot_/comments/1yf2gua/)); a Grok Bot user's cloud computer had already lost a Facebook account ([r/GrokBot 1y39nct](https://www.reddit.com/r/GrokBot/comments/1y39nct/)).
- **Verdict.** Browser work on consumer sites is weaker than on Grok Bot and needs a human step for CAPTCHAs and logins; files and APIs beat clicking. Ad accounts and social profiles stay with a person ([Best practices](best-practices.md#browser-work), rule 27).

### Personal errands

- **What ran.** A CV tailored to each job listing and a Black Friday price check (@openbot.run, Instagram, vendor posts); a deals website built from a one-paragraph brief ([Jon Mac, 7:29](https://www.youtube.com/watch?v=a-rVP3m5SDc&t=449s)). Images through the Codex provider and local voice models ([r/OpenBot_ 1y8ijrl](https://www.reddit.com/r/OpenBot_/comments/1y8ijrl/)).

### Family or several people on one machine

- **What ran.** The maintainer's setup for a family: one account and one container per person on one Linux machine, with a named volume and the seccomp profile ([r/OpenBot_ 1yb6002](https://www.reddit.com/r/OpenBot_/comments/1yb6002/)). Remote access is a separate setup.
- **What broke.** Several users signed in to one host share its bots and chats (r/GrokBot 1y514vi). A six-person business that needed one shared tool left consumer ChatGPT and Claude plans aside, because they cannot back a shared tool, and chose LibreChat on a private Azure virtual machine ([r/AI_Agents 1xuqnj3](https://www.reddit.com/r/AI_Agents/comments/1xuqnj3/)).

### Whole-company setups

- **What ran.** "PerfOS" with five departments and 20 agents (@jakub.derda, Instagram, 2026-12-04, not sponsored); 16 "AI employees" in a one-person company (@gustcodeit, Instagram, 2026-11-23); 11 bots from one prompt ([Flyke, 11:02](https://www.youtube.com/watch?v=2fj8c3wDp1w&t=662s)).
- **What broke.** Plan quotas ran out, the Mac ran hot, the server was paid separately, and the owner reviewed every output. Large teams also raise the app's memory and CPU use (bitdoze review).
- **Verdict.** Not a starting point; a team grows one agent at a time against measures ([Best practices](best-practices.md#roster-and-handoffs), rule 19).

## Use cases the wiki recommends

In order of how well they fit, for a business that already pays for Claude or ChatGPT plans or has a cloud model endpoint:

1. **Research desk.** One researcher and one writer, sourced claims in a file, a person reviews before anything is published. Low risk, read-only, easy to measure.
2. **Coding team under review.** Implementer and reviewer agents on different models, each in its own clone, ending in pull requests.
3. **Media and data work on the machine that holds the files.** Video cut lists, transcripts, file sorting, first passes on a local model.
4. **Drafting desk for mail and posts.** Drafts only, sent by a person, from a dedicated mailbox.
5. **Monitoring with an external alarm.** Price, competitor or listing watches that write a dated record; the schedule that matters lives in an automation tool.

Not recommended on OpenBot: anything that pays, signs or submits on its own; personal data of people outside the business before processor terms and an erasure path exist; a client's work on the owner's own plan login; and work that must run when nobody keeps a machine on.
