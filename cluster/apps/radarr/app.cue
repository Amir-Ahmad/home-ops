package kube

app: radarr: X={
	common: namespace: "media"

	let appPort = 8080
	let _envPrefix = "RADARR"
	let _dbPrefix = "radarr"

	controller: (X.name): {
		x: networkPolicy: {
			allowGateway: true
			allowFrom: {
				prowlarr:  ["http"]
				recyclarr: ["http"]
				scryer:    ["http"]
			}
		}

		type: "Deployment"

		container: app: {
			image: "ghcr.io/home-operations/radarr:7.1.2.11103"
			port: http: port: appPort

			env: {
				// Trust forwarded headers from Envoy in the Cilium pod CIDR.
				"\(_envPrefix)__SERVER__TRUSTEDNETWORKS": "10.0.0.0/16"

				"\(_envPrefix)__SERVER__PORT":     "\(appPort)"
				"\(_envPrefix)__AUTH__METHOD":     "External"
				"\(_envPrefix)__POSTGRES__HOST":   globals.postgresHostname
				"\(_envPrefix)__POSTGRES__PORT":   "\(globals.postgresPort)"
				"\(_envPrefix)__POSTGRES__MAINDB": "\(_dbPrefix)_main"
				"\(_envPrefix)__POSTGRES__LOGDB":  "\(_dbPrefix)_log"
			}

			envFrom: [{
				secretRef: name: X.name
			}]

			resources: {
				limits: memory: "4Gi"
				requests: {
					cpu:    "50m"
					memory: "2Gi"
				}
			}

			harden: true
			securityContext: {
				runAsUser:  65534
				runAsGroup: 65534
			}

			let probe = {
				httpGet: {
					path:   "/ping"
					port:   "http"
					scheme: "HTTP"
				}
			}

			// Allow time for the v7 media info migration before liveness checks.
			startupProbe:   probe & {periodSeconds: 10, failureThreshold: 60}
			readinessProbe: probe
			livenessProbe:  probe
		}

		spec: strategy: type: "Recreate"

		volume: config: {
			persistentVolumeClaim: claimName: "\(X.name)-config"
			mount: app: "/config": {}
		}
		volume: downloads: {
			hostPath: {
				path: globals.downloadsPath
				type: "Directory"
			}
			mount: app: "/downloads": {}
		}
		volume: movies: {
			nfs: {
				server: "192.0.2.81"
				path:   "/movies"
			}
			mount: app: "/media/movies": {}
		}

		x: pginit: dbName: "\(_dbPrefix)_main \(_dbPrefix)_log"
	}

	object: namespaced: PersistentVolumeClaim: "\(X.name)-config": spec: {
		resources: requests: storage: "3Gi"
		storageClassName: globals.storageClass
	}

	x: externalsecret: (X.name): "\(_envPrefix)__POSTGRES__USER":     "\(X.name)/postgres_user"
	x: externalsecret: (X.name): "\(_envPrefix)__POSTGRES__PASSWORD": "\(X.name)/postgres_password"
	x: externalsecret: (X.name): "\(_envPrefix)__AUTH__APIKEY":       "\(X.name)/api_key"

	ingress: (X.name): {
		x: auth: "kanidm"
		hostnames:   ["\(X.name).\(globals.domainName)"]
		servicePort: appPort
	}

	ingress: "\(X.name)-token": {
		x: auth: "header"
		hostnames:   ["\(X.name)-token.\(globals.domainName)"]
		servicePort: appPort
	}
}
