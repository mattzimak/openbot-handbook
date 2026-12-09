# OpenBot handbook - rebuild the README from data/ and refresh the wiki copy.
#
#   make enrich   refresh stars, license, last push and link status
#   make check    check every link, write data/_dead.md
#   make build    render README.md from data/ + config/ + templates/
#   make lint     fail on dead links, thin descriptions, duplicates, tracking params
#   make all      enrich -> check -> build -> lint  (the full refresh)
#   make wiki     copy the public wiki pages into wiki/ (needs the workspace)
#   make publish  all, then commit and push if anything changed
#
# There is no Notion sync for this handbook yet: data/links.csv is maintained by
# hand from the wiki's sources page. When a Notion page exists, add a `sync`
# target that calls scripts/awesome-sync.py, as the Grok Bot handbook does.

WORKSPACE := /Users/winta/code/claude-workspace
REPO      := $(shell cd $(shell dirname $(firstword $(MAKEFILE_LIST))) && pwd)

.PHONY: all enrich check build lint wiki publish

all: enrich check build lint

enrich:
	python3 tools/enrich.py

check:
	python3 tools/check_links.py

build:
	python3 tools/build.py

lint:
	python3 tools/lint.py

wiki:
	cd $(WORKSPACE) && python3 scripts/solution-wiki-publish.py openbot

publish: all
	@git -C $(REPO) diff --quiet && git -C $(REPO) diff --cached --quiet \
	  && echo "nothing to publish" \
	  || (git -C $(REPO) add -A \
	      && git -C $(REPO) commit -m "refresh: links and README" \
	      && git -C $(REPO) push)
