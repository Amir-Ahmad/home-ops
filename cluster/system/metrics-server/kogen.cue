package kube

kogen: "metrics-server": {
	spec: helm: [{
		releaseName: "metrics-server"
		repository:  "https://kubernetes-sigs.github.io/metrics-server/"
		chartName:   "metrics-server"
		namespace:   "kube-system"
		version:     "3.14.0"
		values: {
			image: tag: "v0.9.2"
			args: ["--kubelet-insecure-tls"]
		}
	}]

	spec: kustomize: namespace: "kube-system"
}
