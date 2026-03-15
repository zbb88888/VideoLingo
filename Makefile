.DEFAULT_GOAL := help

.PHONY: help build docker-clean docker-start restart

IMAGE ?= videolingo:latest
DOCKERFILE ?= Dockerfile
CONTEXT ?= .
CONTAINER ?= videolingo
PORT ?= 8501

help:
	@echo "Usage: make <target> [VAR=value]"
	@echo ""
	@echo "Targets:"
	@echo "  help          Show this usage"
	@echo "  build         Build Docker image"
	@echo "  docker-clean  Stop and remove container"
	@echo "  docker-start  Start container in background"
	@echo "  restart       Run docker-clean then docker-start"
	@echo ""
	@echo "Variables (override with VAR=value):"
	@echo "  IMAGE=$(IMAGE)"
	@echo "  DOCKERFILE=$(DOCKERFILE)"
	@echo "  CONTEXT=$(CONTEXT)"
	@echo "  CONTAINER=$(CONTAINER)"
	@echo "  PORT=$(PORT)"

build:
	docker build -t $(IMAGE) -f $(DOCKERFILE) $(CONTEXT)

docker-clean:
	-docker stop $(CONTAINER)
	-docker rm $(CONTAINER)

docker-start:
	docker run -d --name $(CONTAINER) --gpus all -p $(PORT):8501 $(IMAGE)

restart: docker-clean docker-start
