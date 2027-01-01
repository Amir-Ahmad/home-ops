package kube

let gatewayNamespaces = ["apps", "argocd", "auth", "monitoring", "media"]

for ns in gatewayNamespaces if globals.cluster == "s0" {
	app: (_appName): object: namespaced: SecurityPolicy: "authelia-\(ns)": metadata: {
		name:      "authelia"
		namespace: ns
	}
}

app: (_appName): object: namespaced: SecurityPolicy: [string]: spec: {
	// source: https://www.authelia.com/integration/kubernetes/envoy/gateway/
	targetSelectors: [{
		kind: "HTTPRoute"
		matchLabels: "auth-type": "authelia"
	}]
	extAuth: {
		headersToExtAuth: [
			"accept",
			"cookie",
			"authorization",
			"header-authorization",
			"x-forwarded-proto",
		]
		failOpen: false
		http: {
			backendRefs: [{
				name:      "authelia"
				namespace: "auth"
				port:      80
			}]
			path: "/api/authz/ext-authz/"
			headersToBackend: [
				"Remote-User",
				"Remote-Groups",
				"Remote-Name",
				"Remote-Email",
			]
		}
	}
}

// ReferenceGrant allows SecurityPolicies to reference authelia in auth namespace
if globals.cluster == "s0" {
	app: (_appName): object: namespaced: ReferenceGrant: "allow-sp-ref": {
		metadata: namespace: "auth"
		spec: {
			from: [
				for ns in gatewayNamespaces {
					group:     "gateway.envoyproxy.io"
					kind:      "SecurityPolicy"
					namespace: ns
				},
			]
			to: [{
				group: ""
				kind:  "Service"
				name:  "authelia"
			}]
		}
	}
}
