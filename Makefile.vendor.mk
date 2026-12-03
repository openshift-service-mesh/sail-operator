VERSION = 3.5.1
OPERATOR_NAME = servicemeshoperator3
CHANNELS = "stable,stable-3.5"
DEFAULT_CHANNEL=stable
HELM_VALUES_FILE = ossm/values.yaml
VERSIONS_YAML_FILE ?= versions.ossm.yaml
USE_IMAGE_DIGESTS = false
PATCH_HELM_VALUES = false
IMAGE ?= registry.redhat.io/openshift-service-mesh/istio-rhel9-operator@sha256:f7780d3c2595a020c90306205376cf962fbdac4f2de198966b8d7c4f89e6a40a

.PHONY: build-fips
build-fips: ## Build sail-operator binary for FIPS mode.
	GOARCH="$(TARGET_ARCH)" CGO_ENABLED=1 LDFLAGS="$(LD_FLAGS) -tags strictfipsruntime" common/scripts/gobuild.sh $(REPO_ROOT)/out/$(TARGET_OS)_$(TARGET_ARCH)/sail-operator cmd/main.go
