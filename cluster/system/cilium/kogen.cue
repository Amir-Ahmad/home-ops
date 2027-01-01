package kube

kogen: cilium: spec: helm: [{
	releaseName: "cilium"
	repository:  "oci://quay.io/cilium/charts/cilium"
	chartName:   "cilium"
	namespace:   "kube-system"
	version:     "1.20.6"
	values:      _values
}]
