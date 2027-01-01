package kube

import "encoding/json"

app: suwayomi: X={
	common: namespace: "apps"

	let appPort = 8080

	controller: (X.name): {
		x: networkPolicy: allowGateway: true

		type: "Deployment"

		container: app: {
			image: "ghcr.io/suwayomi/suwayomi-server:v2.4.2539"
			port: http: port: appPort

			resources: {
				requests: {
					cpu:    "25m"
					memory: "1Gi"
				}
				limits: memory: "2Gi"
			}

			env: {
				DOWNLOAD_AS_CBZ:  "true"
				EXTENSION_STORES: json.Marshal(["https://raw.githubusercontent.com/keiyoushi/extensions/repo/index.pb"])
				BACKUP_INTERVAL:  "0"
				BIND_PORT:        "\(appPort)"
				AUTH_MODE:        "none"
			}

			harden: true
			securityContext: {
				runAsUser:  1000
				runAsGroup: 1000
			}

			let probe = {
				httpGet: {
					path:   "/manifest.json"
					port:   "http"
					scheme: "HTTP"
				}
			}

			readinessProbe: probe
			livenessProbe:  probe
		}

		pod: spec: securityContext: fsGroup: 65534

		spec: strategy: type: "Recreate"

		volume: config: {
			persistentVolumeClaim: claimName: X.name
			mount: app: "/home/suwayomi/.local/share/Tachidesk": {}
		}
		volume: downloads: {
			persistentVolumeClaim: claimName: "\(X.name)-downloads"
			mount: app: "/home/suwayomi/.local/share/Tachidesk/downloads": {}
		}
	}

	object: namespaced: PersistentVolumeClaim: (X.name): spec: {
		resources: requests: storage: "1Gi"
		storageClassName: globals.storageClass
	}

	object: namespaced: PersistentVolumeClaim: "\(X.name)-downloads": spec: {
		resources: requests: storage: "50Gi"
		storageClassName: globals.storageClass
	}

	ingress: (X.name): {
		x: auth: "kanidm"
		hostnames:   ["\(X.name).\(globals.domainName)"]
		servicePort: appPort
	}
}
