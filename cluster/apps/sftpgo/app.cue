package kube

_appName:         "sftpgo"
_hostName:        "sftp.\(globals.domainName)"
_adminHostName:   "sftp-admin.\(globals.domainName)"
_adminClientName: "sftpgo-admin"

_artifactsPath: "/data/artifacts"

app: (_appName): X={
	common: namespace: "apps"

	let _httpPort = 8080
	let _telemetryPort = 8081
	let _httpAdminPort = 8082
	let _sftpPort = 8222

	let artifactsPVC = "\(X.name)-artifacts"
	controller: [_]: volume: artifacts: {
		persistentVolumeClaim: claimName: artifactsPVC
		mount: app: (_artifactsPath): {}
	}

	controller: (X.name): {
		type: "Deployment"

		container: app: {
			image: "ghcr.io/drakkan/sftpgo:v2.8.0-alpine-slim@sha256:1c3cb9b154bcd3fbd34d5b8447860b875e322069f9c168a4037a84435e7ee74e"
			port: http: port:         _httpPort
			port: "http-admin": port: _httpAdminPort
			port: sftp: port:         _sftpPort

			env: {
				SFTPGO_TELEMETRY__BIND_ADDRESS:                    "0.0.0.0"
				SFTPGO_TELEMETRY__BIND_PORT:                       "\(_telemetryPort)"
				SFTPGO_DATA_PROVIDER__DRIVER:                      "sqlite"
				SFTPGO_DATA_PROVIDER__CREATE_DEFAULT_ADMIN:        "true"
				SFTPGO_DEFAULT_ADMIN_USERNAME:                     "amir"
				SFTPGO_SFTPD__KEYBOARD_INTERACTIVE_AUTHENTICATION: "false"
				SFTPGO_SFTPD__PASSWORD_AUTHENTICATION:             "false"
				SFTPGO_SFTPD__BINDINGS__0__ADDRESS:                "0.0.0.0"
				SFTPGO_SFTPD__BINDINGS__0__PORT:                   "\(_sftpPort)"

				// Binding 0 is for web client
				// Note: Users must still be created manually with a dummy password.
				// https://github.com/drakkan/sftpgo/discussions/1072
				SFTPGO_HTTPD__BINDINGS__0__ENABLE_WEB_ADMIN:        "false"
				SFTPGO_HTTPD__BINDINGS__0__ADDRESS:                 "0.0.0.0"
				SFTPGO_HTTPD__BINDINGS__0__PORT:                    "\(_httpPort)"
				SFTPGO_HTTPD__BINDINGS__0__OIDC__CLIENT_ID:         X.name
				SFTPGO_HTTPD__BINDINGS__0__OIDC__CONFIG_URL:        "https://idm.\(globals.domainName)/oauth2/openid/\(X.name)"
				SFTPGO_HTTPD__BINDINGS__0__OIDC__REDIRECT_BASE_URL: "https://\(_hostName)"
				SFTPGO_HTTPD__BINDINGS__0__OIDC__SCOPES:            "openid,profile,email"
				SFTPGO_HTTPD__BINDINGS__0__OIDC__USERNAME_FIELD:    "preferred_username"
				SFTPGO_HTTPD__BINDINGS__0__OIDC__ROLE_FIELD:        "sftpgo_role"
				SFTPGO_HTTPD__BINDINGS__0__ENABLED_LOGIN_METHODS:   "3"

				// Binding 1 is for the admin interface
				SFTPGO_HTTPD__BINDINGS__1__ENABLE_WEB_CLIENT:       "false"
				SFTPGO_HTTPD__BINDINGS__1__ADDRESS:                 "0.0.0.0"
				SFTPGO_HTTPD__BINDINGS__1__PORT:                    "\(_httpAdminPort)"
				SFTPGO_HTTPD__BINDINGS__1__OIDC__CLIENT_ID:         _adminClientName
				SFTPGO_HTTPD__BINDINGS__1__OIDC__CONFIG_URL:        "https://idm.\(globals.domainName)/oauth2/openid/\(_adminClientName)"
				SFTPGO_HTTPD__BINDINGS__1__OIDC__REDIRECT_BASE_URL: "https://\(_adminHostName)"
				SFTPGO_HTTPD__BINDINGS__1__OIDC__SCOPES:            "openid,profile,email"
				SFTPGO_HTTPD__BINDINGS__1__OIDC__USERNAME_FIELD:    "preferred_username"
				SFTPGO_HTTPD__BINDINGS__1__OIDC__ROLE_FIELD:        "sftpgo_role"
				SFTPGO_HTTPD__BINDINGS__1__ENABLED_LOGIN_METHODS:   "3"
			}

			envSecret: SFTPGO_HTTPD__BINDINGS__0__OIDC__CLIENT_SECRET: {
				secret:    "\(X.name)-kanidm-oauth2-credentials"
				secretKey: "CLIENT_SECRET"
			}
			envSecret: SFTPGO_HTTPD__BINDINGS__1__OIDC__CLIENT_SECRET: {
				secret:    "\(_adminClientName)-kanidm-oauth2-credentials"
				secretKey: "CLIENT_SECRET"
			}

			// This is the initial admin password that will be overridden by OIDC after first login
			envSecret: SFTPGO_DEFAULT_ADMIN_PASSWORD: secret: X.name

			resources: requests: {
				cpu:    "25m"
				memory: "25Mi"
			}

			harden: true
			// Set to the uid/gid of the nfs share.
			securityContext: {
				runAsUser:  1000
				runAsGroup: 1000
			}

			let probe = {
				httpGet: {
					path: "/healthz"
					port: 8081
				}
			}

			readinessProbe: probe
			livenessProbe:  probe
		}

		// Add the container to 65534 group, needed for /data/downloads.
		pod: spec: securityContext: supplementalGroups: [65534]

		spec: strategy: type: "Recreate"

		volume: config: {
			persistentVolumeClaim: claimName: X.name
			mount: app: "/var/lib/sftpgo": {}
		}
		volume: media: {
			nfs: {
				server: "192.0.2.81"
				path:   "/"
			}
			mount: app: "/data/media": {}
		}
		volume: downloads: {
			hostPath: {
				path: globals.downloadsPath
				type: "Directory"
			}
			mount: app: "/data/downloads": {}
		}
	}

	x: externalsecret: (X.name): SFTPGO_DEFAULT_ADMIN_PASSWORD: "sftpgo/default_admin_password"

	object: namespaced: PersistentVolumeClaim: (X.name): spec: {
		resources: requests: storage: "1Gi"
		storageClassName: globals.storageClass
	}

	object: namespaced: PersistentVolumeClaim: (artifactsPVC): spec: {
		resources: requests: storage: "10Gi"
		storageClassName: globals.storageClass
	}

	ingress: (X.name): {
		x: auth: "disabled"
		hostnames:   [_hostName]
		servicePort: _httpPort
	}

	ingress: "sftp-admin": {
		x: auth: "disabled"
		hostnames:   [_adminHostName]
		servicePort: _httpAdminPort
	}

	ingress: sftp: {
		x: auth: "disabled"
		type:        "TCPRoute"
		serviceName: _appName
		servicePort: _sftpPort
		spec: parentRefs: [{
			name:        "eg"
			namespace:   "envoy-gateway"
			kind:        "Gateway"
			sectionName: "sftp"
		}]
	}

}
