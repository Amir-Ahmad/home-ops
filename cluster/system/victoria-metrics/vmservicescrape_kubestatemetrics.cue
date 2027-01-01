package kube

app: (_appName): object: namespaced: VMServiceScrape: "kube-state-metrics": spec: {
	endpoints: [{
		honorLabels: true
		metricRelabelConfigs: [{
			action: "labeldrop"
			regex:  "(uid|container_id|image_id)"
		}]
		port: "http"
	}]
	jobLabel: "app.kubernetes.io/name"
	selector: matchLabels: {
		"app.kubernetes.io/instance": "kube-state-metrics"
		"app.kubernetes.io/name":     "kube-state-metrics"
	}
}
