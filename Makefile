.EXPORT_ALL_VARIABLES:

TAG = 1.0.0

all: lint build

build:
	docker compose build

changelog:
	gitchangelog > CHANGELOG.md

lint:
	docker run --rm -i hadolint/hadolint < Dockerfile
	isort -v .
	flake8

tag:
	@echo ${TAG}
