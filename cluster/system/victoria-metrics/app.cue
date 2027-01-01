package kube

import vm_v1beta1 "operator.victoriametrics.com/v1beta1"

_appName:   "victoria-metrics"
_namespace: "monitoring"

// Internal URLs for inter-service communication
_vmsingle_url:       "http://vmsingle-victoria.\(_namespace):8429"
_vmalert_url:        "http://vmalert-victoria.\(_namespace):8080"
_vmalertmanager_url: "http://vmalertmanager-victoria-0.vmalertmanager-victoria.\(_namespace):9093"

app: "victoria-metrics": {
	common: namespace: _namespace

	object: namespaced: {
		VMAgent: [string]:         vm_v1beta1.#VMAgent
		VMAlert: [string]:         vm_v1beta1.#VMAlert
		VMAlertmanager: [string]:  vm_v1beta1.#VMAlertmanager
		VMNodeScrape: [string]:    vm_v1beta1.#VMNodeScrape
		VMRule: [string]:          vm_v1beta1.#VMRule
		VMServiceScrape: [string]: vm_v1beta1.#VMServiceScrape
		VMSingle: [string]:        vm_v1beta1.#VMSingle
	}
}
