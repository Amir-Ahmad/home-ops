package bootstrap

import (
	pkg_argoapp "k8s-server.internal/pkg/argoapp"
	"k8s-server.internal/pkg/config"
)

argoapp: (pkg_argoapp.#ArgoAppMap).out

argoapp: [string]: clusters: "all"

kogen: [string]: {
	apiVersion: "kogen.internal/v1alpha1"
	kind:       "Objects"
	spec:       {...}
}

for k, v in argoapp {
	kogen: (k): spec: objects: (pkg_argoapp.#ArgoApp & {#config: spec: v}).out
}

cluster: string | or([for x, _ in config.Clusters {x}]) @tag(cluster)
