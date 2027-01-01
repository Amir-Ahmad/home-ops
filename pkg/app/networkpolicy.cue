package app

// Omit x.networkPolicy for no policy; {} isolates ingress with no allow rules.
#NetworkPolicyConfig: {
	allowGateway:    bool | *false
	allowMonitoring: bool | *false
	// Same-namespace controller name -> non-empty list of TCP pod ports.
	allowFrom: [string]: [#Port, ...#Port]
	#Port: (int & >=1 & <=65535) | (string & !="")
}

#IngressPolicy: {
	#config: #NetworkPolicyConfig
	out: {
		policyTypes: ["Ingress"]
		ingress: [
			if #config.allowGateway {
				from: [{
					namespaceSelector: matchLabels: "kubernetes.io/metadata.name":         "envoy-gateway"
					podSelector: matchLabels: "gateway.envoyproxy.io/owning-gateway-name": "eg"
				}]
				ports: [{protocol: "TCP", port: "http"}]
			},
			if #config.allowMonitoring {
				from: [{
					namespaceSelector: matchLabels: "kubernetes.io/metadata.name": "monitoring"
					podSelector: matchLabels: "app.kubernetes.io/name":            "vmagent"
				}]
				ports: [{protocol: "TCP", port: "metrics"}]
			},
			for source, allowed in #config.allowFrom {
				from:  [{podSelector: matchLabels: "app.kubernetes.io/component": source}]
				ports: [for p in allowed {protocol: "TCP", port: p}]
			},
		]
	}
}
