.PHONY: add commit push lint clear-pycache clear-ruff clear-pytest clear docker-build docker-run

IMAGE = retail_chat_agent_mcp:latest

docker-build:
	docker build -t $(IMAGE) .

docker-run: docker-build
	docker run --rm -p $${PORT:-8010}:8010 $(IMAGE)

add:
	git add .

commit: add
	git commit -m "$(msg)"

push: commit
	git push

lint:
	@python3 -m ruff format .
	@python3 -m ruff check .

clear-pycache:
	@find . -type d -name '__pycache__' -exec rm -rf {} +

clear-ruff: clear-pycache
	@find . -type d -name '.ruff_cache' -exec rm -rf {} +

clear-pytest: clear-ruff
	@find . -type d -name '.pytest_cache' -exec rm -rf {} +

clear: clear-pytest
	@clear