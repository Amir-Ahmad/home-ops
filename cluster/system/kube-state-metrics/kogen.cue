package kube

kogen: "kube-state-metrics": spec: helm: [{
	releaseName: "kube-state-metrics"
	repository:  "oci://ghcr.io/prometheus-community/charts/kube-state-metrics"
	chartName:   "kube-state-metrics"
	namespace:   "monitoring"
	version:     "9.2.0"
	values:      _values
}]
