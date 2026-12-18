VERSION = 3.1.16
OPERATOR_NAME = servicemeshoperator3
CHANNELS = "stable,stable-3.1"
DEFAULT_CHANNEL=stable
HELM_VALUES_FILE = ossm/values.yaml
VERSIONS_YAML_FILE ?= versions.ossm.yaml
USE_IMAGE_DIGESTS = false
PATCH_HELM_VALUES = false
IMAGE ?= registry.redhat.io/openshift-service-mesh/istio-rhel9-operator@sha256:78f4e02dc2492e0a0e31cd1b8f591d64bef8a7a155dad6ccf2875ad5bd2cb5e5

.PHONY: build-fips
build-fips: ## Build sail-operator binary for FIPS mode.
	GOARCH="$(TARGET_ARCH)" CGO_ENABLED=1 LDFLAGS="$(LD_FLAGS) -tags strictfipsruntime" common/scripts/gobuild.sh $(REPO_ROOT)/out/$(TARGET_OS)_$(TARGET_ARCH)/sail-operator cmd/main.go
