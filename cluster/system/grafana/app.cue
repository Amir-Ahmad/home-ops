package kube

import "encoding/json"

app: grafana: X={
	common: namespace: "monitoring"

	configmap: "grafana-dashboards": {
		metadata: labels: grafana_dashboard: "1"
		data: {
			if globals.cluster == "s0" {
				"resource-dashboard.json": json.Marshal(_resource_usage_dashboard)
			}
			"kubernetes-cluster-dashboard.json": json.Marshal(_kubernetes_cluster_dashboard)
		}
	}

	x: externalsecret: (X.name): ADMIN_USER: "grafana/username"
	x: externalsecret: (X.name): ADMIN_PASS: "grafana/password"

	ingress: (X.name): {
		x: auth: "disabled"
		hostnames:   [_grafanaHost]
		serviceName: "grafana"
		servicePort: 80
	}
}
