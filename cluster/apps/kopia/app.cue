package kube

app: kopia: X={
	common: namespace: "apps"

	let appPort = 8080

	controller: (X.name): {
		// The passwordless UI relies on Kanidm at the gateway.
		x: networkPolicy: allowGateway: true

		type: "Deployment"

		container: app: {
			image: "ghcr.io/home-operations/kopia:0.22.3"
			port: http: port: appPort

			args: ["--without-password"]

			env: {
				KOPIA_WEB_ENABLED:     "true"
				KOPIA_WEB_PORT:        "\(appPort)"
				KOPIA_CACHE_DIRECTORY: "/cache"
				KOPIA_CONFIG_PATH:     "/repository.config"
			}

			envSecret: KOPIA_PASSWORD: secret: "backups"

			resources: {
				requests: {
					cpu:    "25m"
					memory: "25Mi"
				}
				limits: memory: "1Gi"
			}

			harden: true
			securityContext: {
				runAsUser:  65534
				runAsGroup: 65534
			}

			let probe = {
				httpGet: {
					path:   "/"
					port:   "http"
					scheme: "HTTP"
				}
				initialDelaySeconds: 30
			}

			readinessProbe: probe
			livenessProbe:  probe
		}

		spec: strategy: type: "Recreate"

		volume: cache: {
			persistentVolumeClaim: claimName: "kopia-cache"
			mount: app: "/cache": {}
		}

		volume: repository: {
			secret: secretName: "backups-kopia-repo"
			mount: app: "/repository.config": subPath: "repository.config"
		}
	}

	ingress: (X.name): {
		x: auth: "kanidm"
		hostnames:   ["\(X.name).\(globals.domainName)"]
		servicePort: appPort
	}
}
