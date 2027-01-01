package kube

import "strings"

app: sonarr: X={
	common: namespace: "media"

	let appPort = 8080

	let _envPrefix = "SONARR"
	let dbPrefix = "sonarr"
	let tokenHost = "\(X.name)-token.\(globals.domainName)"
	let allowedHosts = [
		X.name,
		"\(X.name).media",
		"\(X.name).media.svc",
		"\(X.name).media.svc.cluster",
		"\(X.name).media.svc.cluster.local",
		"\(X.name).\(globals.domainName)",
		tokenHost,
	]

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
			image: "ghcr.io/home-operations/sonarr:5.0.0.3190"
			port: http: port: appPort

			env: {
				"\(_envPrefix)__SERVER__ALLOWEDHOSTS": strings.Join(allowedHosts, ",")
				// Envoy runs in the Cilium pod CIDR. Sonarr no longer trusts private networks by default.
				"\(_envPrefix)__SERVER__TRUSTEDNETWORKS": "10.0.0.0/16"

				"\(_envPrefix)__SERVER__PORT":     "\(appPort)"
				"\(_envPrefix)__AUTH__METHOD":     "External"
				"\(_envPrefix)__AUTH__REQUIRED":   "DisabledForLocalAddresses"
				"\(_envPrefix)__LOG__LEVEL":       "info"
				"\(_envPrefix)__POSTGRES__HOST":   globals.postgresHostname
				"\(_envPrefix)__POSTGRES__PORT":   "\(globals.postgresPort)"
				"\(_envPrefix)__POSTGRES__MAINDB": "\(dbPrefix)_main"
				"\(_envPrefix)__POSTGRES__LOGDB":  "\(dbPrefix)_log"
			}

			envFrom: [{
				secretRef: name: X.name
			}]

			resources: {
				limits: memory: "4Gi"
				requests: {
					cpu:    "50m"
					memory: "600Mi"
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
					// Kubelet otherwise sends the pod IP as Host.
					httpHeaders: [{name: "Host", value: X.name}]
				}
			}

			readinessProbe: probe
			livenessProbe: probe & {
				timeoutSeconds:   5
				failureThreshold: 12
			}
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
		volume: tv: {
			nfs: {
				server: "192.0.2.81"
				path:   "/tv"
			}
			mount: app: "/media/tv": {}
		}
		volume: anime: {
			nfs: {
				server: "192.0.2.81"
				path:   "/anime"
			}
			mount: app: "/media/anime": {}
		}

		x: pginit: dbName: "\(dbPrefix)_main \(dbPrefix)_log"
	}

	object: namespaced: PersistentVolumeClaim: "\(X.name)-config": spec: {
		resources: requests: storage: "3Gi"
		storageClassName: globals.storageClass
	}

	x: externalsecret: (X.name): "\(_envPrefix)__POSTGRES__USER":     "sonarr/postgres_user"
	x: externalsecret: (X.name): "\(_envPrefix)__POSTGRES__PASSWORD": "sonarr/postgres_password"
	x: externalsecret: (X.name): "\(_envPrefix)__AUTH__APIKEY":       "sonarr/api_key"

	ingress: (X.name): {
		x: auth: "kanidm"
		servicePort: appPort
		// Interactive season searches can take over a minute across indexers.
		ruleSpec: timeouts: request: "180s"
	}

	ingress: "\(X.name)-token": {
		x: auth: "header"
		hostnames:   [tokenHost]
		servicePort: appPort
	}
}
