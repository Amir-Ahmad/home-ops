package kube

app: (_appName): object: namespaced: VMAlert: victoria: spec: {
	image: tag:      "v1.159.0"
	datasource: url: _vmsingle_url
	evaluationInterval: "30s"
	externalLabels: cluster: globals.cluster
	extraArgs: {
		"remoteWrite.disablePathAppend": "true"
		"external.url":                  "https://vmalert.\(globals.domainName)"
	}
	notifiers: [{
		url: _vmalertmanager_url
	}]
	remoteRead: url:  _vmsingle_url
	remoteWrite: url: "\(_vmsingle_url)/api/v1/write"
	selectAllByDefault: true

	resources: {
		limits: memory: "500Mi"
		requests: {
			cpu:    "20m"
			memory: "25Mi"
		}
	}
}
