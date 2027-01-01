package kube

app: debriddownloader: X={
	common: namespace: "media"

	let appPort = 8777

	controller: (X.name): {
		x: networkPolicy: allowGateway: true

		type: "Deployment"

		container: app: {
			image: "ghcr.io/casavargas/debriddownloader:1.10.0"
			port: http: port: appPort

			harden: true
			securityContext: {
				runAsUser:              65534
				runAsGroup:             65534
				readOnlyRootFilesystem: true
			}

			resources: {
				requests: {
					cpu:    "25m"
					memory: "128Mi"
				}
				limits: memory: "1Gi"
			}

			let probe = {
				httpGet:        {path: "/health", port: "http"}
				timeoutSeconds: 5
			}

			startupProbe:   probe & {periodSeconds: 5, failureThreshold: 24}
			readinessProbe: probe
			livenessProbe:  probe & {periodSeconds: 30}
		}

		spec: strategy: type: "Recreate"
		pod: spec: {
			// Service links set DEBRIDDOWNLOADER_PORT to a URL, not a port number.
			enableServiceLinks: false
			securityContext: fsGroup: 65534
		}

		// First boot generates server.auth_token in /config/secrets.json.
		volume: config: {
			persistentVolumeClaim: claimName: "\(X.name)-config"
			mount: app: "/config": {}
		}
		volume: tmp: {
			emptyDir: {}
			mount: app: "/tmp": {}
		}
		volume: downloads: {
			hostPath: {
				path: globals.downloadsPath
				type: "Directory"
			}
			mount: app: "/downloads": {}
		}
	}

	object: namespaced: PersistentVolumeClaim: "\(X.name)-config": spec: {
		resources: requests: storage: "1Gi"
		storageClassName: globals.storageClass
	}

	ingress: (X.name): {
		x: auth: "kanidm"
		hostnames:   ["dbd.\(globals.domainName)"]
		servicePort: appPort
	}
}
