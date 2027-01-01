package kube

app: prowlarr: X={
	common: namespace: "media"

	let appPort = 8080
	let _envPrefix = "PROWLARR"
	let _dbPrefix = [
		if globals.cluster == "s0" {
			"prowlarr_amir"
		},
		"prowlarr",
	][0]

	controller: (X.name): {
		x: networkPolicy: {
			allowGateway: true
			allowFrom: {
				radarr: ["http"]
				sonarr: ["http"]
				if globals.cluster == "h0" {
					scryer: ["http"]
				}
			}
		}

		type: "Deployment"

		container: app: {
			image: "ghcr.io/home-operations/prowlarr:3.2.1.5871"
			port: http: port: appPort

			harden: true
			securityContext: {
				runAsUser:  65534
				runAsGroup: 65534
			}

			env: {
				"\(_envPrefix)__SERVER__PORT":     "\(appPort)"
				"\(_envPrefix)__AUTH__METHOD":     "External"
				"\(_envPrefix)__LOG__LEVEL":       "info"
				"\(_envPrefix)__POSTGRES__HOST":   globals.postgresHostname
				"\(_envPrefix)__POSTGRES__PORT":   "\(globals.postgresPort)"
				"\(_envPrefix)__POSTGRES__MAINDB": "\(_dbPrefix)_main"
				"\(_envPrefix)__POSTGRES__LOGDB":  "\(_dbPrefix)_log"
			}

			envFrom: [{
				secretRef: name: X.name
			}]

			resources: {
				limits: memory: "500Mi"
				requests: {
					cpu:    "25m"
					memory: "250Mi"
				}
			}

			let probe = {
				httpGet: {
					path:   "/ping"
					port:   "http"
					scheme: "HTTP"
				}
			}

			readinessProbe: probe
			livenessProbe:  probe
		}

		spec: strategy: type: "Recreate"

		volume: config: {
			emptyDir: {}
			mount: app: "/config": {}
		}

		x: pginit: dbName: "\(_dbPrefix)_main \(_dbPrefix)_log"
	}

	x: externalsecret: (X.name): "\(_envPrefix)__POSTGRES__USER":     "prowlarr/postgres_user"
	x: externalsecret: (X.name): "\(_envPrefix)__POSTGRES__PASSWORD": "prowlarr/postgres_password"
	x: externalsecret: (X.name): "\(_envPrefix)__AUTH__APIKEY":       "prowlarr/api_key"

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
