package kube

kogen: "cert-manager": spec: helm: [{
	releaseName:     "cert-manager"
	repository:      "oci://quay.io/jetstack/charts/cert-manager"
	chartName:       "cert-manager"
	namespace:       "cert-manager"
	createNamespace: true
	version:         "v1.22.0"
	values:          _values
}]
