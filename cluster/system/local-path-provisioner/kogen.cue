package kube

_appName: "local-path-provisioner"

kogen: (_appName): {
	spec: helm: [{
		releaseName: _appName
		repository:  "oci://ghcr.io/rancher/local-path-provisioner/charts/local-path-provisioner"
		chartName:   _appName
		namespace:   "kube-system"
		version:     "0.0.39"
		values:      _values
	}]

	spec: kustomize: namespace: "kube-system"
}
