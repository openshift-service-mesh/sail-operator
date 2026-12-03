VERSION = 3.4.5
OPERATOR_NAME = servicemeshoperator3
CHANNELS = "stable,stable-3.4"
DEFAULT_CHANNEL=stable
HELM_VALUES_FILE = ossm/values.yaml
VERSIONS_YAML_FILE ?= versions.ossm.yaml
USE_IMAGE_DIGESTS = false
GENERATE_RELATED_IMAGES = false
PATCH_HELM_VALUES = false
IMAGE ?= registry.redhat.io/openshift-service-mesh/istio-rhel9-operator@sha256:ced6306fb3cd7f858c39ccf00fcecc00cd1fde00610d6175f1bb3bd4a392568b

.PHONY: build-fips
build-fips: ## Build sail-operator binary for FIPS mode.
	GOARCH="$(TARGET_ARCH)" CGO_ENABLED=1 LDFLAGS="$(LD_FLAGS) -tags strictfipsruntime" common/scripts/gobuild.sh $(REPO_ROOT)/out/$(TARGET_OS)_$(TARGET_ARCH)/sail-operator cmd/main.go
