package kube

import (
	internal_app "k8s-server.internal/pkg/app"
	pkg_app "github.com/amir-ahmad/cue-k8s-modules/app"
	"k8s-server.internal/pkg/config"
)

let clusterConfig = config.Clusters[globals.cluster] & secrets.globalConfig[globals.cluster]

app: (internal_app.#AppMap & {#config: cluster: clusterConfig}).out

_mockSops: *false | bool @tag(mockSops,type=bool)

secrets: {
	if !_mockSops {
		globalConfig: _ @sops("module://pkg/config/config.sops.yaml")
	}
	if _mockSops {
		globalConfig: {
			common: {
				email:     "admin@example.invalid"
				alexEmail: "alex@example.invalid"
			}
			for name, _ in config.Clusters {
				(name): {
					domainName: "\(name).example.invalid"
					domainDn:   "dc=\(name),dc=example,dc=invalid"
				}
			}
		}
	}
}

globals: {
	cluster: or([for x, _ in config.Clusters {x}]) @tag(cluster)
	// Make cluster properties available under globals
	clusterConfig

	// likewise for globals
	config.Common & secrets.globalConfig["common"]
}

kogen: [string]: {
	apiVersion: "kogen.internal/v1alpha1"
	kind:       "Objects" | *"Cog"
	spec:       {...}
}

for k, v in app {
	kogen: "\(k)-objects": {
		kind: "Objects"
		spec: objects: (pkg_app.#App & {config: v}).out
	}
}
