package kube

kogen: coredns: spec: helm: [{
	releaseName: "coredns"
	repository:  "oci://ghcr.io/coredns/charts/coredns"
	chartName:   "coredns"
	namespace:   "kube-system"
	version:     "1.50.10"
	values:      _values
}]
