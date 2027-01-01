package kube

app: (_appName): object: namespaced: VMSingle: victoria: spec: {
	image: tag: "v1.159.0"

	extraArgs: "vmalert.proxyURL": _vmalert_url

	replicaCount: 1

	// Data retention period in months
	retentionPeriod: "2"

	storage: {}

	volumes: [{
		hostPath: {
			path: "\(globals.appsPath)/victoria"
			type: "DirectoryOrCreate"
		}
		name: "data"
	}]

	storageDataPath: "/data"

	resources: {
		limits: memory: "1500Mi"
		requests: {
			cpu:    "150m"
			memory: "500Mi"
		}
	}
}
