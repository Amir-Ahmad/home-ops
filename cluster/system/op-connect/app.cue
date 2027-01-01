package kube

_connectVersion: "1.8.5"

secrets: {
	opCreds: string @sops(1password-credentials.sops.json,type=text)
}

app: "op-connect": X={
	common: namespace: X.name

	controller: (X.name): {
		type: "Deployment"
		spec: replicas: 1
		spec: strategy: type: "Recreate"

		// 1password connect requires two containers, and much of the config is the same
		container: [string]: {
			env: OP_SESSION: "/home/opuser/.config/1password-credentials.json"
			livenessProbe: {
				httpGet: {
					path: "/heartbeat"
					port: "http"
				}
				initialDelaySeconds: 3
				periodSeconds:       3
			}

			readinessProbe: {
				httpGet: {
					path: "/health"
					port: "http"
				}
				initialDelaySeconds: 5
				periodSeconds:       5
			}

			resources: {
				limits: memory: "128Mi"
				requests: {
					cpu:    "10m"
					memory: "10Mi"
				}
			}

			volumeMount: "/home/opuser/.op/data": name: "shared-data"

			volumeMount: "/home/opuser/.config": {
				name:     "secrets"
				readOnly: true
			}
		}

		container: "connect-api": {
			image: "1password/connect-api:\(_connectVersion)"
			port: http: port: 8080
		}

		container: "connect-sync": {
			image: "1password/connect-sync:\(_connectVersion)"
			port: http: {
				port:   8081
				expose: false
			}
			env: OP_HTTP_PORT: "8081"
		}

		initContainer: "sqlite-permissions": {
			image: "alpine:3.12"
			command: [
				"/bin/sh",
				"-c",
			]
			args: ["mkdir -p /home/opuser/.op/data && chown -R 999 /home/opuser && chmod -R 700 /home/opuser && chmod -f -R 600 /home/opuser/.op/config || :"]
			volumeMount: "/home/opuser/.op/data": name: "shared-data"
		}

		volume: secrets: secret: secretName: X.name
		volume: "shared-data": emptyDir: {}
	}

	object: namespaced: NetworkPolicy: (X.name): spec: {
		podSelector: matchLabels: "app.kubernetes.io/name": X.name
		policyTypes: ["Ingress"]
		ingress: [{
			from: [{
				namespaceSelector: matchLabels: "kubernetes.io/metadata.name": "external-secrets"
				podSelector: matchLabels: "app.kubernetes.io/name":            "external-secrets"
			}]
			ports: [{protocol: "TCP", port: 8080}]
		}]
	}

	object: namespaced: Secret: (X.name): stringData: "1password-credentials.json": secrets.opCreds
	object: clusterscoped: Namespace: (X.name): {}
}
