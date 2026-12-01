# Day defaults to today's day-of-month (handy during December).
DAY  ?= $(shell date +%-d)
ID   := $(shell printf '%02d' $(DAY))
PART ?=

MOD  := lib/AOC/Day/D$(ID).rakumod
TEST := t/day$(ID).rakutest
INP  := inputs/$(ID).txt

.DEFAULT_GOAL := help
.PHONY: help install test test-day run new clean

help: ## Show this help
	@grep -E '^[a-z-]+:.*##' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  %-10s %s\n", $$1, $$2}'
	@echo ""
	@echo "Variables: DAY=<n> (default: today), PART=<1|2> (run only)"

install: ## Install dependencies and test tooling
	zef install --/test App::Prove6 Test::Output
	zef install --/test --deps-only .

test: ## Run every test
	prove6 -l t/

test-day: ## Run one day's tests verbosely (make test-day DAY=3)
	prove6 -lv $(TEST)

run: ## Run a day against its real input (make run DAY=3 [PART=1])
	raku -I lib bin/aoc.raku $(DAY) $(if $(PART),--part=$(PART))

new: ## Scaffold a day: module, test, empty input (make new DAY=3)
	@test ! -e $(MOD) || { echo "$(MOD) already exists"; exit 1; }
	@mkdir -p lib/AOC/Day t inputs
	@sed 's/NN/$(ID)/g' templates/Day.rakumod > $(MOD)
	@sed 's/NN/$(ID)/g' templates/day.rakutest > $(TEST)
	@touch $(INP)
	@echo "Created $(MOD), $(TEST), $(INP)"
	@echo "Paste your puzzle input into $(INP) and the example into $(TEST)"

clean: ## Remove precompilation caches
	find . -name '.precomp' -type d -prune -exec rm -rf {} +