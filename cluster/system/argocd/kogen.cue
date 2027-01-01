package kube

import "encoding/yaml"

// [kind]: [metadata.name]: mergePatch
_patch: [string]: [string]: {
	metadata: name: "noop"
	kind: "noop"
}

// The ApplicationSet CRD exceeds the client-side apply annotation limit.
_patch: CustomResourceDefinition: ".*": metadata: annotations: "argocd.argoproj.io/sync-options": "ServerSideApply=true"

kogen: argocd: spec: {
	resource: ["https://raw.githubusercontent.com/argoproj/argo-cd/v3.6.7/manifests/install.yaml"]

	kustomize: patches: [
		for k, v in _patch for n, p in v {
			target: {
				kind: k
				name: n
			}
			patch: yaml.Marshal(p)
		},
	]

	kustomize: namespace: "argocd"
}
