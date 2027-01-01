package kube

kogen: "victoria-metrics-operator": spec: helm: [{
	releaseName: "vmoperator"
	repository:  "oci://ghcr.io/victoriametrics/helm-charts/victoria-metrics-operator"
	chartName:   "victoria-metrics-operator"
	namespace:   "monitoring"
	version:     "0.69.0"
	values:      _values
}]
