package kube

import "strings"

_defaultCertSecretName: strings.Replace(globals.domainName, ".", "-", -1) + "-tls"

_tcpPort: [string]: int
if globals.cluster == "h0" {
	_tcpPort: sftp: 8222
}

app: (_appName): object: namespaced: Gateway: eg: spec: {
	gatewayClassName: "eg"
	listeners: [
		{
			name:     "https"
			port:     443
			protocol: "HTTPS"
			allowedRoutes: namespaces: {
				from: "Selector"
				selector: matchLabels: "gateway-enabled": "true"
			}
			tls: {
				mode: "Terminate"
				certificateRefs: [{
					name: _defaultCertSecretName
				}]
			}
		},
		for k, v in _tcpPort {
			name:     k
			port:     v
			protocol: "TCP"
			allowedRoutes: {
				kinds: [{
					kind: "TCPRoute"
				}]
				namespaces: from: "All"
			}
		},
	]
}

app: (_appName): object: namespaced: ClientTrafficPolicy: eg: spec: {
	targetSelectors: [{
		group: "gateway.networking.k8s.io"
		kind:  "Gateway"
	}]
	// disable requestReceivedTimeout
	timeout: http: requestReceivedTimeout: "0s"
	connection: {
		bufferLimit:             "4Mi"
		maxAcceptPerSocketEvent: 0
	}
}

app: (_appName): object: namespaced: BackendTrafficPolicy: eg: spec: {
	targetSelectors: [{
		group: "gateway.networking.k8s.io"
		kind:  "Gateway"
	}]
	connection: bufferLimit: "8Mi"
}

app: (_appName): object: clusterscoped: GatewayClass: eg: spec: {
	controllerName: "gateway.envoyproxy.io/gatewayclass-controller"
	parametersRef: {
		group:     "gateway.envoyproxy.io"
		kind:      "EnvoyProxy"
		name:      "custom-proxy-config"
		namespace: _appName
	}
}

app: (_appName): object: namespaced: EnvoyProxy: "custom-proxy-config": spec: provider: {
	type: "Kubernetes"
	kubernetes: envoyDaemonSet: {
		container: resources: requests: {
			cpu:    "100m"
			memory: "250Mi"
		}
		patch: value: spec: template: spec: containers: [{
			name: "envoy"
			ports: [{
				containerPort: 10443
				hostPort:      443
				name:          "https"
				protocol:      "TCP"
			}, for k, v in _tcpPort {
				containerPort: v
				hostPort:      v
				name:          "tcp-\(k)"
				protocol:      "TCP"
			}]
			securityContext: capabilities: {
				add:  ["NET_BIND_SERVICE"]
				drop: ["ALL"]
			}
		}]
	}
}
