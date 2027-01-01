package kube

import (
	"encoding/yaml"
)

kogen: "external-secrets": spec: {
	helm: [{
		releaseName:     "external-secrets"
		repository:      "oci://ghcr.io/external-secrets/charts/external-secrets"
		chartName:       "external-secrets"
		namespace:       "external-secrets"
		createNamespace: true
		version:         "3.0.0"
		values:          _values
	}]

	// Set ServerSideApply annotation on the big CRDs which can't be applied otherwise.
	kustomize: patches: [{
		target: {
			kind: "CustomResourceDefinition"
			name: "clustersecretstores.external-secrets.io|secretstores.external-secrets.io"
		}
		patch: yaml.Marshal([{
			op:    "add"
			path:  "/metadata/annotations/argocd.argoproj.io~1sync-options"
			value: "ServerSideApply=true"
		}])
	}]
}
