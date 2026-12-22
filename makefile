include api/.env

DB_URL := postgresql://$(DB_USER):$(DB_PASSWORD)@$(DB_HOST):$(DB_PORT)/$(DB_DATABASE)
DUMP_DIR := database/dumps
DATE := $(shell date +%Y-%m-%d_%H%M%S)
OPTS := --clean --if-exists --no-owner --no-privileges

.PHONY: db-quiz db-dump db-restore

db-quiz:
	@mkdir -p database
	@pg_dump $(OPTS) -f database/quiz.sql "$(DB_URL)"

db-dump:
	@mkdir -p $(DUMP_DIR)
	@pg_dump $(OPTS) -f $(DUMP_DIR)/$(DATE).sql "$(DB_URL)"

db-restore:
	@test -n "$(file)" || { echo "Usage: make db-restore file=chemin/du/dump.sql"; exit 1; }
	@psql "$(DB_URL)" -v ON_ERROR_STOP=1 --single-transaction -f "$(file)"