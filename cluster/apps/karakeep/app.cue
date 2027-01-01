package kube

_appName:  "karakeep"
_hostName: "\(_appName).\(globals.domainName)"

app: (_appName): X={
	common: namespace: "apps"

	let appPort = 3000
	let meiliPort = 7700
	let chromePort = 9222

	controller: (X.name): {
		x: networkPolicy: allowGateway: true

		type: "Deployment"

		container: app: {
			image: "ghcr.io/karakeep-app/karakeep:0.30.0"
			// todo(security): Switch to my own image and set harden: true
			port: http: port: appPort

			env: {
				BROWSER_WEB_URL:               "http://\(X.name)-chrome:\(chromePort)"
				CRAWLER_DOWNLOAD_BANNER_IMAGE: "true"
				CRAWLER_ENABLE_ADBLOCKER:      "true"
				CRAWLER_STORE_SCREENSHOT:      "true"
				DATA_DIR:                      "/data"
				DISABLE_PASSWORD_AUTH:         "true"
				NEXTAUTH_URL:                  "https://\(_hostName)"
				DISABLE_NEW_RELEASE_CHECK:     "true"
				MEILI_ADDR:                    "http://\(X.name)-meilisearch:\(meiliPort)"
				OAUTH_WELLKNOWN_URL:           "https://idm.\(globals.domainName)/oauth2/openid/\(X.name)/.well-known/openid-configuration"
				OAUTH_CLIENT_ID:               X.name
				OAUTH_PROVIDER_NAME:           "kanidm"
			}

			envSecret: NEXTAUTH_SECRET: secret:  X.name
			envSecret: MEILI_MASTER_KEY: secret: X.name
			envSecret: OAUTH_CLIENT_SECRET: {
				secret:    "\(X.name)-kanidm-oauth2-credentials"
				secretKey: "CLIENT_SECRET"
			}

			resources: requests: {
				cpu:    "20m"
				memory: "250Mi"
			}

			securityContext: {
				runAsUser:  65534
				runAsGroup: 65534
			}

			let probe = {
				httpGet: {
					path:   "/api/health"
					port:   "http"
					scheme: "HTTP"
				}
			}

			readinessProbe: probe
			livenessProbe:  probe
		}

		spec: strategy: type: "Recreate"

		volume: data: {
			persistentVolumeClaim: claimName: X.name
			mount: app: "/data": {}
		}
	}

	controller: "\(X.name)-chrome": {
		x: networkPolicy: allowFrom: (X.name): [chromePort]

		type: "Deployment"

		container: app: {
			image: "gcr.io/zenika-hub/alpine-chrome:124@sha256:1a0046448e0bb6c275c88f86e01faf0de62b02ec8572901256ada0a8c08be23f"
			port: http: port: chromePort

			command: ["chromium-browser"]

			args: [
				"--headless",
				"--no-sandbox",
				"--disable-gpu",
				"--disable-dev-shm-usage",
				"--remote-debugging-address=0.0.0.0",
				"--remote-debugging-port=\(chromePort)",
				"--hide-scrollbars",
			]

			resources: {
				requests: {
					cpu:    "10m"
					memory: "50Mi"
				}
				limits: memory: "2Gi"
			}

			let probe = {
				httpGet: {
					path:   "/"
					port:   "http"
					scheme: "HTTP"
				}
			}

			readinessProbe: probe
			livenessProbe:  probe

			harden: true
			securityContext: {
				runAsUser:  1000
				runAsGroup: 1000
			}
		}
	}

	controller: "\(X.name)-meilisearch": {
		x: networkPolicy: allowFrom: (X.name): [meiliPort]

		type: "Deployment"

		spec: strategy: type: "Recreate"

		container: app: {
			image: "docker.io/getmeili/meilisearch:v1.31.0"
			port: http: port: meiliPort

			args: [
				"/bin/meilisearch",
				"--experimental-dumpless-upgrade",
			]

			env: MEILI_NO_ANALYTICS: "true"

			envSecret: MEILI_MASTER_KEY: secret: X.name

			resources: {
				requests: {
					cpu:    "10m"
					memory: "50Mi"
				}
				limits: memory: "4Gi"
			}
		}

		volume: data: {
			persistentVolumeClaim: claimName: "\(X.name)-meilisearch"
			mount: app: "/meili_data": {}
		}
	}

	object: namespaced: PersistentVolumeClaim: (X.name): spec: {
		resources: requests: storage: "2Gi"
		storageClassName: globals.storageClass
	}

	object: namespaced: PersistentVolumeClaim: "\(X.name)-meilisearch": spec: {
		resources: requests: storage: "2Gi"
		storageClassName: globals.storageClass
	}

	x: externalsecret: (X.name): NEXTAUTH_SECRET:  "\(X.name)/nextauth_secret"
	x: externalsecret: (X.name): MEILI_MASTER_KEY: "\(X.name)/meili_master_key"

	ingress: (X.name): {
		x: auth: "disabled"
		hostnames:   [_hostName]
		servicePort: appPort
	}
}
