@extern(embed)

package kube

_appName:   "yamtrack"
_namespace: "apps"
_hostName:  "\(_appName).\(globals.domainName)"

app: (_appName): X={
	common: namespace: _namespace

	let _appPort = 8001
	let _nginxPort = 8000
	let _appImage = "ghcr.io/fuzzygrim/yamtrack:0.27.0"

	// Set some common settings for all app containers.
	controller: [string]: container: app: {
		image: _appImage

		env: {
			DB_HOST:   globals.postgresHostname
			DB_PORT:   "\(globals.postgresPort)"
			DB_NAME:   _appName
			REDIS_URL: "redis://yamtrack-valkey.\(_namespace):6379"
			URLS:      "https://\(_hostName)"
		}

		envFrom: [{
			secretRef: name: _appName
		}]

		resources: requests: {
			cpu:    string | *"10m"
			memory: string | *"25Mi"
		}

		harden: true
		securityContext: {
			runAsUser:  65532
			runAsGroup: 65532
		}
	}

	controller: (X.name): {
		x: networkPolicy: allowGateway: true

		type: "Deployment"

		container: app: {
			// Bypass upstream's root entrypoint. I run migrations via argocd hooks.
			command: [
				"gunicorn",
				"--config", "python:config.gunicorn",
				"--bind", "0.0.0.0:\(_appPort)",
				"--control-socket", "/tmp/gunicorn.ctl",
				"config.wsgi:application",
			]

			port: "http-gunicorn": {
				port:   _appPort
				expose: false
			}

			env: {
				GUNICORN_CMD_ARGS:     "--workers 1 --threads 4"
				SOCIAL_PROVIDERS:      "allauth.socialaccount.providers.openid_connect"
				SOCIALACCOUNT_ONLY:    "True"
				REDIRECT_LOGIN_TO_SSO: "True"
			}

			resources: {
				requests: {
					cpu:    "150m"
					memory: "300Mi"
				}
				limits: memory: "600Mi"
			}

			envSecret: SOCIALACCOUNT_PROVIDERS: secret: "\(X.name)-oidc-secret"

			// /health/ waits for a Celery broadcast and checks shared dependencies. Too heavy.
			let probe = {
				tcpSocket: port: _appPort
				timeoutSeconds: 5
			}

			readinessProbe: probe
			livenessProbe:  probe
		}

		container: nginx: {
			// Serve static assets
			image:   _appImage
			command: ["nginx", "-e", "stderr", "-g", "daemon off;"]
			port: http: port: _nginxPort

			volumeMount: "/etc/nginx/nginx.conf": {
				name:    "nginx-config"
				subPath: "nginx.conf"
			}

			harden: true
			securityContext: {
				runAsUser:  101
				runAsGroup: 101
			}

			let probe = {
				httpGet: {
					path:   "/livez"
					port:   "http"
					scheme: "HTTP"
				}
				timeoutSeconds: 5
			}

			readinessProbe: probe
			livenessProbe:  probe
		}

		spec: strategy: type: "Recreate"

		volume: "nginx-config": configMap: name: X.name

		x: pginit: dbName: X.name
	}

	object: namespaced: PersistentVolumeClaim: "yamtrack-valkey": spec: {
		resources: requests: storage: "1Gi"
		storageClassName: globals.storageClass
	}

	x: externalsecret: (X.name): DB_USER:       "\(X.name)/postgres_user"
	x: externalsecret: (X.name): DB_PASSWORD:   "\(X.name)/postgres_password"
	x: externalsecret: (X.name): SECRET:        "\(X.name)/secret_key"
	x: externalsecret: (X.name): TMDB_API:      "tmdb/api_key"
	x: externalsecret: (X.name): HARDCOVER_API: "hardcover/api_token"

	// This secret is needed by the presync job and thus needs to be created beforehand.
	object: namespaced: ExternalSecret: (X.name): metadata: annotations: "argocd.argoproj.io/hook": "PreSync"

	ingress: (X.name): {
		x: auth: "disabled"
		hostnames:   [_hostName]
		servicePort: _nginxPort
	}

	configmap: (X.name): data: {
		"nginx.conf": _ @embed(file=nginx.conf,type=text)
	}
}
