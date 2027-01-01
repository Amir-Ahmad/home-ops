package kube

kogen: "node-exporter": spec: helm: [{
	releaseName: "prometheus-node-exporter"
	repository:  "oci://ghcr.io/prometheus-community/charts/prometheus-node-exporter"
	chartName:   "prometheus-node-exporter"
	namespace:   "monitoring"
	version:     "6.0.1"
	values:      _values
}]
