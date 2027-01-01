package kube

_appName:  "tandoor"
_dbName:   "tandoor_recipes"
_hostName: "recipes.\(globals.domainName)"

app: (_appName): X={
	common: namespace: "apps"

	let appPort = 8080

	controller: (X.name): {
		x: networkPolicy: allowGateway: true

		type: "Deployment"

		container: app: {
			image: "ghcr.io/tandoorrecipes/recipes:2.6.4@sha256:8ab96a23f16b80531a82aee6b18d5afb5c6a9adaa09c46c7b832e92f85bb00b8"
			port: http: port: appPort

			resources: {
				requests: {
					cpu:    "25m"
					memory: "64Mi"
				}
				limits: memory: "1Gi"
			}

			env: {
				TANDOOR_PORT:               "\(appPort)"
				POSTGRES_HOST:              globals.postgresHostname
				POSTGRES_PORT:              "\(globals.postgresPort)"
				POSTGRES_DB:                _dbName
				DB_ENGINE:                  "django.db.backends.postgresql"
				ALLOWED_HOSTS:              _hostName
				SOCIAL_PROVIDERS:           "allauth.socialaccount.providers.openid_connect"
				HIDE_LOGIN_FORM:            "1"
				SOCIALACCOUNT_LOGIN_ON_GET: "1"
				SOCIALACCOUNT_AUTO_SIGNUP:  "1"
			}

			envFrom: [{
				secretRef: name: X.name
			}]

			envSecret: SOCIALACCOUNT_PROVIDERS: secret: "\(X.name)-oidc-secret"

			harden: true
			securityContext: {
				runAsUser:  1000
				runAsGroup: 1000
			}

			let probe = {
				httpGet: {
					path:   "/accounts/login/"
					port:   "http"
					scheme: "HTTP"
					httpHeaders: [{
						name:  "Host"
						value: _hostName
					}]
				}
				timeoutSeconds: 5
			}

			readinessProbe: probe
			livenessProbe:  probe
		}

		spec: strategy: type: "Recreate"

		volume: data: {
			persistentVolumeClaim: claimName: X.name
			mount: app: "/opt/recipes/staticfiles": subPath: "staticfiles"
			mount: app: "/opt/recipes/mediafiles": subPath:  "mediafiles"
		}

		x: pginit: dbName: _dbName
	}

	x: externalsecret: (X.name): SECRET_KEY:        "\(X.name)/secret_key"
	x: externalsecret: (X.name): POSTGRES_USER:     "\(X.name)/postgres_user"
	x: externalsecret: (X.name): POSTGRES_PASSWORD: "\(X.name)/postgres_password"

	object: namespaced: PersistentVolumeClaim: (X.name): spec: {
		resources: requests: storage: "5Gi"
		storageClassName: globals.storageClass
	}

	ingress: (X.name): {
		x: auth: "disabled"
		hostnames:   [_hostName]
		servicePort: appPort
	}
}
