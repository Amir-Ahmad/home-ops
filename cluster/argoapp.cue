package argoapp

import (
	pkg_argoapp "k8s-server.internal/pkg/argoapp"
	"k8s-server.internal/pkg/config"
)

argoapp: (pkg_argoapp.#ArgoAppMap).out

argoapp: [string]: {
	env: TAG:     "cluster=\(globals.cluster)"
	env: PACKAGE: "kube"

	// Kogen loads the app tree, inherited CUE files and shared module inputs.
	if globals.cluster == "h0" {
		metadata: annotations: "argocd.argoproj.io/manifest-generate-paths": ".;../*.cue;../../*.cue;/cluster/*.cue;/pkg;/cue.mod"
	}
}

globals: {
	cluster: or([for x, _ in config.Clusters {x}]) @tag(cluster)
}

kogen: [string]: {
	apiVersion: "kogen.internal/v1alpha1"
	kind:       "Objects"
	spec:       {...}
}

for k, v in argoapp {
	kogen: (k): spec: objects: (pkg_argoapp.#ArgoApp & {
		#config: {
			spec:    v
			cluster: globals.cluster
		}
	}).out
}
