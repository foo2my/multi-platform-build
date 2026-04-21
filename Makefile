# Параметри образу
REGISTRY := quay.io/demo-namespace
IMAGE_NAME := product-test
VERSION := v1.0.0
IMAGE_TAG := $(REGISTRY)/$(IMAGE_NAME):$(VERSION)

# Визначення платформи хоста
OS := $(shell uname -s | tr '[:upper:]' '[:lower:]')
ARCH := $(shell uname -m)

# Корекція назв архітектур для Go/Docker
ifeq ($(ARCH),x86_64)
    ARCH := amd64
endif
ifeq ($(ARCH),aarch64)
    ARCH := arm64
endif

.PHONY: linux arm macos windows image clean

# Збірка під конкретні платформи
linux:
	docker build --build-arg TARGETOS=linux --build-arg TARGETARCH=amd64 -t $(IMAGE_TAG)-linux-amd64 .

arm:
	docker build --build-arg TARGETOS=linux --build-arg TARGETARCH=arm64 -t $(IMAGE_TAG)-linux-arm64 .

macos:
	docker build --build-arg TARGETOS=darwin --build-arg TARGETARCH=arm64 -t $(IMAGE_TAG)-macos-arm64 .

windows:
	docker build --build-arg TARGETOS=windows --build-arg TARGETARCH=amd64 -t $(IMAGE_TAG)-windows-amd64 .

# Білд для поточної платформи хоста
image:
	docker build --build-arg TARGETOS=$(OS) --build-arg TARGETARCH=$(ARCH) -t $(IMAGE_TAG) .

# Очищення середовища
clean:
	@echo "Видалення образу $(IMAGE_TAG)..."
	docker rmi $(IMAGE_TAG) || true
