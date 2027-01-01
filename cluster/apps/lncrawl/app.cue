package kube

_appName:  "lncrawl"
_dbName:   "lncrawl"
_hostName: "\(_appName).\(globals.domainName)"

app: (_appName): X={
	common: namespace: "apps"

	let appPort = 8080

	controller: (X.name): {
		x: networkPolicy: allowGateway: true

		type: "Deployment"

		container: app: {
			image: "ghcr.io/lncrawl/lightnovel-crawler:4.14.0@sha256:7ef56dce9521847798d68f4d73eb3e899a5dd2e18ce6ae60ced6a5485babc53b"
			port: http: port: appPort

			args: ["-ll", "server", "-p", "\(appPort)"]

			env: LNCRAWL_DATA_PATH: "/data"

			envSecret: DATABASE_URL: secret: X.name

			resources: {
				requests: {
					cpu:    "50m"
					memory: "512Mi"
				}
				limits: memory: "2Gi"
			}

			let probe = {
				httpGet: {
					path:   "/api/ping"
					port:   "http"
					scheme: "HTTP"
				}
				timeoutSeconds: 5
			}

			readinessProbe: probe
			livenessProbe:  probe
		}

		spec: strategy: type: "Recreate"

		volume: data: {
			persistentVolumeClaim: claimName: X.name
			mount: app: "/data": {}
		}

		x: pginit: dbName: _dbName
	}

	x: externalsecret: (X.name): DATABASE_URL: "\(X.name)/database_url"

	object: namespaced: PersistentVolumeClaim: (X.name): spec: {
		resources: requests: storage: "5Gi"
		storageClassName: globals.storageClass
	}

	ingress: (X.name): {
		x: auth: "kanidm"
		hostnames:   [_hostName]
		servicePort: appPort
	}
}
