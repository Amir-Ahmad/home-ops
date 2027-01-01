package kube

app: namespaces: object: clusterscoped: {
	Namespace: argocd: metadata: labels: "gateway-enabled": "true"
	Namespace: auth: metadata: labels: "gateway-enabled":   "true"
	Namespace: "kube-system": {}
	Namespace: monitoring: metadata: labels: "gateway-enabled": "true"
	Namespace: databases: {}
	Namespace: apps: metadata: labels: "gateway-enabled":  "true"
	Namespace: media: metadata: labels: "gateway-enabled": "true"
	Namespace: paseo: metadata: labels: "gateway-enabled": "true"
}
