package kube

import "strings"

_appName: "sabnzbd"

app: (_appName): X={
	common: namespace: "media"

	let appPort = 8080
	let shortName = "sab"
	let _host = "\(shortName).\(globals.domainName)"
	let _tokenHost = "\(shortName)-token.\(globals.domainName)"
	let whitelist = [
		"\(X.name)",
		"\(X.name).media",
		"\(X.name).media.svc",
		"\(X.name).media.svc.cluster",
		"\(X.name).media.svc.cluster.local",
		_host,
		_tokenHost,
	]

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
			image: "ghcr.io/home-operations/sabnzbd:5.2.0"

			port: http: port: appPort

			env: {
				SABNZBD__PORT:                   "\(appPort)"
				SABNZBD__HOST_WHITELIST_ENTRIES: strings.Join(whitelist, ",")

				// SABnzbd 5.2 checks forwarded clients. Envoy runs in the Cilium pod CIDR.
				SABNZBD__VERIFY_XFF_HEADER: "1"
				SABNZBD__XFF_TRUSTED_HOSTS: "10.0.0.0/16"
			}

			harden: true
			securityContext: {
				runAsUser:  65534
				runAsGroup: 65534
			}

			envFrom: [{
				secretRef: name: X.name
			}]

			resources: {
				requests: {
					cpu:    "25m"
					memory: "250Mi"
				}
				limits: memory: "2000Mi"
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
			mount: app: "/config": {}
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

	x: externalsecret: (X.name): SABNZBD__API_KEY: "\(X.name)/api_key"
	x: externalsecret: (X.name): SABNZBD__NZB_KEY: "\(X.name)/nzb_key"

	ingress: (X.name): {
		x: auth: "kanidm"
		hostnames:   [_host]
		servicePort: appPort
	}

	ingress: "\(X.name)-token": {
		x: auth: "header"
		hostnames:   [_tokenHost]
		servicePort: appPort
	}
}
