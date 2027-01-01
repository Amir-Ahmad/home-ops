package kube

import "encoding/yaml"

app: "cloudflare-tunnel": X={
	common: namespace: "auth"

	controller: (X.name): {
		type: "Deployment"

		container: app: {
			image: "docker.io/cloudflare/cloudflared:2026.12.2"

			port: http: port: 8080

			args: ["tunnel", "run"]

			resources: requests: {
				memory: "25Mi"
				cpu:    "10m"
			}

			env: {
				NO_AUTOUPDATE:             "true"
				TUNNEL_EDGE_IP_VERSION:    "4"
				TUNNEL_METRICS:            "0.0.0.0:8080"
				TUNNEL_POST_QUANTUM:       "true"
				TUNNEL_TRANSPORT_PROTOCOL: "quic"
			}

			envSecret: TUNNEL_TOKEN: secret: X.name

			securityContext: {
				runAsNonRoot: true
				runAsUser:    65534
				runAsGroup:   65534
			}

			let probe = {
				httpGet: {
					path:   "/ready"
					port:   "http"
					scheme: "HTTP"
				}
			}

			readinessProbe: probe
			livenessProbe:  probe
		}

		volume: config: {
			configMap: name: X.name
			mount: app: "/etc/cloudflared/config.yaml": subPath: "config.yaml"
		}
	}

	configmap: (X.name): {
		rollControllers: [X.name]
		data: "config.yaml": yaml.Marshal(_tunnelConfig)
	}

	x: externalsecret: (X.name): TUNNEL_TOKEN: "cloudflare-api/tunnel_token"
}

_tunnelConfig: ingress: [{
	hostname: "*.\(globals.domainName)"
	service:  "https://envoy.envoy-gateway.svc.cluster.local:443"
	originRequest: {
		http2Origin:      true
		originServerName: globals.domainName
	}
}, {
	service: "http_status:404"
}]
