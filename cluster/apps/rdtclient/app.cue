package kube

app: rdtclient: X={
	common: namespace: "media"

	let appPort = 6500
	let shortName = "rdt"
	let _host = "\(shortName).\(globals.domainName)"

	controller: (X.name): {
		x: networkPolicy: {
			allowGateway: true
			allowFrom: {
				prowlarr: ["http"]
				radarr:   ["http"]
				sonarr:   ["http"]
				scryer:   ["http"]
			}
		}

		type: "Deployment"

		container: app: {
			// linuxserver-style (s6-overlay) image: starts as root, drops to PUID/PGID.
			// todo(security): Switch to my own image and set harden: true
			image: "ghcr.io/rogerfar/rdtclient:2.0.150"
			port: http: port: appPort

			env: {
				PUID: "65534"
				PGID: "65534"
			}

			resources: {
				requests: {
					cpu:    "100m"
					memory: "250Mi"
				}
				limits: memory: "1Gi"
			}

			let probe = {
				tcpSocket: port: appPort
			}

			readinessProbe: probe
			livenessProbe:  probe
		}

		spec: strategy: type: "Recreate"

		volume: config: {
			persistentVolumeClaim: claimName: "\(X.name)-config"
			mount: app: "/data/db": {}
		}
		// Same mount path as sabnzbd/sonarr/radarr so paths line up for the *arrs.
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
		hostnames:   [_host]
		servicePort: appPort
	}
}
