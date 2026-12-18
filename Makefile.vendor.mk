VERSION = 3.2.13
OPERATOR_NAME = servicemeshoperator3
CHANNELS = "stable,stable-3.2"
DEFAULT_CHANNEL=stable
HELM_VALUES_FILE = ossm/values.yaml
VERSIONS_YAML_FILE ?= versions.ossm.yaml
USE_IMAGE_DIGESTS = false
PATCH_HELM_VALUES = false
IMAGE ?= registry.redhat.io/openshift-service-mesh/istio-rhel9-operator@sha256:9b83189096d584246866619d2bc045a5e0e709573523b3102f6b97b9bad08be7

.PHONY: build-fips
build-fips: ## Build sail-operator binary for FIPS mode.
	GOARCH="$(TARGET_ARCH)" CGO_ENABLED=1 LDFLAGS="$(LD_FLAGS) -tags strictfipsruntime" common/scripts/gobuild.sh $(REPO_ROOT)/out/$(TARGET_OS)_$(TARGET_ARCH)/sail-operator cmd/main.go
