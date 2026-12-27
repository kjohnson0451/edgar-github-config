.PHONY: hooks

hooks:
	pipx install --force pre-commit
	pre-commit install --install-hooks
