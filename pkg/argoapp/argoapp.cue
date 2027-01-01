package argoapp

import (
	"list"
	argo_v1alpha1 "argoproj.io/v1alpha1"
	"github.com/amir-ahmad/cue-k8s-modules/app/k8s"
	"k8s-server.internal/pkg/config"

)

#ArgoAppMap: out: [Name=string]: {
	name: Name
	env: KOGEN_PATH: *"./..." | string
} & #ArgoAppConfig

#ArgoAppConfig: {
	name:           string
	path:           string
	targetRevision: string | *"main"
	selfHeal:       bool | *true
	env: [string]: string
	cascadeDelete:   bool | *true
	syncWave?:       int
	serverSideApply: bool | *false

	// List of target clusters. "all" will apply to all clusters.
	clusters: "all" | [...or([for x, _ in config.Clusters {x}])]

	metadata: k8s.#Metadata

	// Pass through any property to spec
	spec: {...}
}

#ArgoApp: X={
	#config: {
		spec: #ArgoAppConfig
		// the current cluster
		cluster: string
	}

	// We should create the application when clusters is all or if the argoapp clusters matches the current cluster.
	let _shouldCreate = [
		if (X.#config.spec.clusters & string) != _|_ if X.#config.spec.clusters == "all" {true},
		if (X.#config.spec.clusters & [...]) != _|_ if list.Contains(X.#config.spec.clusters, X.#config.cluster) {true},
		false,
	][0]

	out: [
		if _shouldCreate {
			argo_v1alpha1.#Application & {
				metadata: X.#config.spec.metadata & {
					name:      X.#config.spec.name
					namespace: "argocd"

					if X.#config.spec.cascadeDelete == true {
						finalizers: ["resources-finalizer.argocd.argoproj.io"]
					}
					if X.#config.spec.syncWave != _|_ {
						annotations: "argocd.argoproj.io/sync-wave": "\(X.#config.spec.syncWave)"
					}
					if X.#config.spec.serverSideApply == true {
						annotations: "argocd.argoproj.io/compare-options": "ServerSideDiff=true"
					}
				}

				spec: {
					destination: server: "https://kubernetes.default.svc"
					project: "default"
					source: {
						path: X.#config.spec.path
						plugin: {
							env:  [for k, v in X.#config.spec.env {name: k, value: v}]
							name: "kogen"
						}
						repoURL:        "git@github.com:Amir-Ahmad/home-ops"
						targetRevision: X.#config.spec.targetRevision
					}
					syncPolicy: {
						if X.#config.spec.selfHeal == true {
							automated: {
								selfHeal: true
								prune:    true
							}
						}
						if X.#config.spec.serverSideApply == true {
							syncOptions: ["ServerSideApply=true"]
						}
					}
				} & X.#config.spec.spec
			}
		},
	]
}
