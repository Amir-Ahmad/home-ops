package kube

import "encoding/yaml"

kogen: (_appName): spec: {
	helm: [{
		releaseName: "kaniop"
		repository:  "oci://ghcr.io/pando85/helm-charts/kaniop"
		chartName:   "kaniop"
		namespace:   _appName
		version:     "0.27.1"
		values:      {}
		includeCRDs: true
	}]

	// Set ServerSideApply annotation on the big CRDs which can't be applied otherwise.
	kustomize: patches: [{
		target: {
			kind: "CustomResourceDefinition"
			name: "kanidms.kaniop.rs"
		}
		patch: yaml.Marshal([{
			op:    "add"
			path:  "/metadata/annotations/argocd.argoproj.io~1sync-options"
			value: "ServerSideApply=true"
		}])
	}]

	// Apply consistent namespace to helm resources.
	kustomize: namespace: _appName
}
