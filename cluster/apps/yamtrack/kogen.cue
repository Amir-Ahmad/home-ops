package kube

kogen: (_appName): spec: {
	helm: [{
		releaseName: "yamtrack-valkey"
		// https://github.com/valkey-io/valkey-helm
		repository: "oci://ghcr.io/valkey-io/valkey-helm/valkey"
		namespace:  _namespace
		version:    "0.9.2"
		values: {
			deploymentStrategy: "Recreate"
			image: {
				registry:   "ghcr.io"
				repository: "valkey-io/valkey"
				tag:        "9.0.1"
			}
			dataStorage: {
				enabled:                   true
				persistentVolumeClaimName: "yamtrack-valkey"
			}
			resources: {
				requests: {
					cpu:    "10m"
					memory: "50Mi"
				}
				limits: memory: "150Mi"
			}
		}
	}]

	kustomize: namespace: _namespace
}
