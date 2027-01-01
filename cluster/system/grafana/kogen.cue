package kube

kogen: grafana: spec: {
	helm: [{
		releaseName: "grafana"
		repository:  "oci://ghcr.io/grafana-community/helm-charts/grafana"
		chartName:   "grafana"
		namespace:   "monitoring"
		version:     "15.5.4"
		values:      _values
	}]

	kustomize: namespace: "monitoring"
}
