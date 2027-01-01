package kube

import "encoding/yaml"

_version: [
	if globals.cluster == "h0" {
		"v1.10.1"
	},
	"v1.10.1",
][0]

kogen: (_appName): spec: {
	helm: [{
		releaseName:     _appName
		repository:      "oci://docker.io/envoyproxy/gateway-helm"
		chartName:       "envoy-gateway"
		namespace:       _appName
		createNamespace: true
		includeCRDs:     true
		version:         _version
		values: deployment: envoyGateway: resources: {
			requests: {
				cpu:    "10m"
				memory: "100Mi"
			}
			limits: memory: "250Mi"
		}
	}]

	// Set ServerSideApply annotation on CRDs as they're big.
	kustomize: patches: [{
		target: kind: "CustomResourceDefinition"
		patch: yaml.Marshal([{
			op:    "add"
			path:  "/metadata/annotations/argocd.argoproj.io~1sync-options"
			value: "ServerSideApply=true"
		}])
	}]
}
