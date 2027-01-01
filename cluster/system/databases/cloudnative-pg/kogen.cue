package kube

import "encoding/yaml"

kogen: (_appName): spec: {
	helm: [{
		releaseName: "cloudnative-pg"
		repository:  "oci://ghcr.io/cloudnative-pg/charts/cloudnative-pg"
		chartName:   "cloudnative-pg"
		namespace:   "cnpg-system"
		version:     "0.30.0"
		values:      _values
		includeCRDs: true
	}]

	resource: ["https://github.com/cloudnative-pg/plugin-barman-cloud/releases/download/v0.9.0/manifest.yaml"]

	// Set ServerSideApply annotation on CRDs.
	kustomize: patches: [{
		target: kind: "CustomResourceDefinition"
		patch: yaml.Marshal([{
			op:    "add"
			path:  "/metadata/annotations/argocd.argoproj.io~1sync-options"
			value: "ServerSideApply=true"
		}])
	}, {
		target: {
			kind: "ConfigMap"
			name: "cnpg-grafana-dashboard"
		}
		patch: yaml.Marshal([{
			op:    "add"
			path:  "/metadata/annotations/argocd.argoproj.io~1sync-options"
			value: "ServerSideApply=true"
		}])
	}]
}
