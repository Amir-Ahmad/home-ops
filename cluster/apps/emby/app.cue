package kube

app: emby: X={
	common: namespace: "media"

	let appPort = 8096

	controller: (X.name): {
		x: networkPolicy: {
			allowGateway: true
			allowFrom: {
				radarr: ["http"]
				sonarr: ["http"]
				scryer: ["http"]
			}
		}

		type: "Deployment"

		container: app: {
			image: "ghcr.io/home-operations/emby:4.10.3.0"
			port: http: port: appPort

			resources: {
				requests: {
					cpu:    "250m"
					memory: "1Gi"
				}
				// I don't want it to OOM while watching stuff :)
				limits: memory: "4Gi"
			}

			harden: true
			securityContext: {
				runAsUser:  65534
				runAsGroup: 65534
			}

			let probe = {
				httpGet: {
					path:   "/web/index.html"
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
			mount: app: "/config": {}
		}
		volume: media: {
			nfs: {
				server: "192.0.2.81"
				path:   "/"
			}
			mount: app: "/media": readOnly: true
		}
		volume: transcodes: {
			emptyDir: {}
			mount: app: "/transcodes": {}
		}

	}

	object: namespaced: PersistentVolumeClaim: (X.name): spec: {
		resources: requests: storage: "5Gi"
		storageClassName: globals.storageClass
	}

	ingress: (X.name): {
		x: auth: "disabled"
		hostnames:   ["\(X.name).\(globals.domainName)"]
		servicePort: appPort
	}
}
