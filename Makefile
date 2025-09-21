SHELL_PATH=/bin/bash
SHELL=$(if $(wildcard $(SHELL_PATH)),/bin/bash)

run:
	@echo "start to run the application"
	@go run ./apis/services/sales/main.go | go run ./apis/tooling/logfmt/main.go 
	@ech "stop the application ........"


# ==============================================================================
# Define dependencies

GOLANG          := golang:1.22
ALPINE          := alpine:3.19
KIND            := kindest/node:v1.29.2
POSTGRES        := postgres:16.2
GRAFANA         := grafana/grafana:10.4.0
PROMETHEUS      := prom/prometheus:v2.51.0
TEMPO           := grafana/tempo:2.4.0
LOKI            := grafana/loki:2.9.0
PROMTAIL        := grafana/promtail:2.9.0

KIND_CLUSTER    := looksaw-starter-cluster
NAMESPACE       := sales-system
SALES_APP       := sales
AUTH_APP        := auth
BASE_IMAGE_NAME := localhost/looksaw
VERSION         := 0.0.1
SALES_IMAGE     := $(BASE_IMAGE_NAME)/$(SALES_APP):$(VERSION)
METRICS_IMAGE   := $(BASE_IMAGE_NAME)/metrics:$(VERSION)
AUTH_IMAGE      := $(BASE_IMAGE_NAME)/$(AUTH_APP):$(VERSION)

# VERSION       := "0.0.1-$(shell git rev-parse --short HEAD)"

# ==============================================================================
#================
dev_up:
	kind create cluster \
		--image $(KIND) \
		--name $(KIND_CLUSTER) \
		--config zarf/k8s/dev/kind-config.yaml 
	kubectl wait --timeout=120s --namespace=local-path-storage --for=condition=Available deployment/local-path-provisioner
#================

#=================
dev_down:
	kind delete cluster --name $(KIND_CLUSTER)
#=================

#===============
dev_status_all:
	kubectl get nodes -o wide
	kubectl get svc -o wide
	kubectl get pods -o wide --watch --all-namespaces

#=====================================
dev_status:
	watch -n 2 kubectl get pods -o wide --all-namespaces
#===============

deps-reset:
	git checkout -- go.mod 
	go mod tidy
	go mod vendor
tidy:
	go mod tidy 
	go mod vendor