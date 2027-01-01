package kube

app: (_appName): object: namespaced: VMServiceScrape: "node-exporter": spec: {
	endpoints: [{
		metricRelabelConfigs: [{
			action: "drop"
			regex:  "/var/lib/kubelet/pods.+"
			source_labels: [
				"mountpoint",
			]
		}]
		port: "metrics"
	}]
	jobLabel: "jobLabel"
	selector: matchLabels: "app.kubernetes.io/name": "prometheus-node-exporter"
}
