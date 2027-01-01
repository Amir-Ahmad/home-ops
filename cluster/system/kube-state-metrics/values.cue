package kube

_values: {
	prometheusScrape: false
	fullnameOverride: "kube-state-metrics"
	releaseLabel:     false
	metricLabelsAllowlist: [
		"deployments=[*]",
		"persistentvolumeclaims=[*]",
		"pods=[*]",
	]

	resources: {
		limits: memory: "500Mi"
		requests: {
			cpu:    "20m"
			memory: "50Mi"
		}
	}
}
