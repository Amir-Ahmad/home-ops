package kube

app: (_appName): object: namespaced: VMAgent: victoria: spec: {
	image: tag: "v1.159.0"

	extraArgs: "promscrape.streamParse": "true"

	remoteWrite: [{
		url: "\(_vmsingle_url)/api/v1/write"
	}]
	scrapeInterval:     "30s"
	selectAllByDefault: true

	replicaCount: 1

	resources: {
		limits: memory: "500Mi"
		requests: {
			cpu:    "20m"
			memory: "100Mi"
		}
	}
}
