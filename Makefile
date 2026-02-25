.PHONY: add commit push lint clear-pycache clear-ruff clear-pytest clear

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