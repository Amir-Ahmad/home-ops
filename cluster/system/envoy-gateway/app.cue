package kube

import (
	gateway_v1beta1 "gateway.networking.k8s.io/v1beta1"
	envoy_v1alpha1 "gateway.envoyproxy.io/v1alpha1"
)

_appName: "envoy-gateway"

app: (_appName): {
	common: namespace: _appName

	// This service is used to address Envoy proxy with a consistent address,
	// i.e. envoy.envoy-gateway.svc.cluster.local
	object: namespaced: Service: envoy: spec: {
		selector: {
			"gateway.envoyproxy.io/owning-gateway-name":      "eg"
			"gateway.envoyproxy.io/owning-gateway-namespace": _appName
		}
		ports: [{
			name:       "https"
			port:       443
			targetPort: 10443
		}]
	}

	object: namespaced: EnvoyProxy: [string]:           envoy_v1alpha1.#EnvoyProxy
	object: namespaced: SecurityPolicy: [string]:       envoy_v1alpha1.#SecurityPolicy
	object: namespaced: ReferenceGrant: [string]:       gateway_v1beta1.#ReferenceGrant
	object: namespaced: ClientTrafficPolicy: [string]:  envoy_v1alpha1.#ClientTrafficPolicy
	object: namespaced: BackendTrafficPolicy: [string]: envoy_v1alpha1.#BackendTrafficPolicy
}
