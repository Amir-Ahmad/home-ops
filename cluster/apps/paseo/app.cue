package kube

app: paseo: X={
	common: namespace: "paseo"

	let appPort = 6767
	let host = "\(X.name).\(globals.domainName)"

	x: externalsecret: "paseo-gitlab": token: "gitlab-service-account/token"
	x: externalsecret: "paseo-github": token: "github-agent-token/password"
	x: externalsecret: (X.name): password:    "paseo/password"

	let r2 = "cloudflare-agents-r2-credentials"
	x: externalsecret: (r2): {
		AWS_ENDPOINT_URL_S3:   "\(r2)/s3_endpoint"
		AWS_ACCESS_KEY_ID:     "\(r2)/access_key_id"
		AWS_SECRET_ACCESS_KEY: "\(r2)/secret_access_key"
		S3_BUCKET:             "\(r2)/bucket"
	}

	let sftpgo = "sftpgo-agents"
	x: externalsecret: (sftpgo): {
		SFTPGO_USERNAME: "\(sftpgo)/username"
		SFTPGO_PASSWORD: "\(sftpgo)/password"
	}

	let devSigning = "android-dev-keystore"
	let devSigningPath = "/run/secrets/\(devSigning)"
	x: externalsecret: (devSigning): "debug.keystore": "\(devSigning)/debug.keystore"

	controller: (X.name): {
		x: networkPolicy: allowGateway: true

		type: "Deployment"
		spec: strategy: type: "Recreate"
		pod: spec: {
			automountServiceAccountToken: false
			securityContext: fsGroup: 1000
		}

		volume: (devSigning): {
			secret: {
				secretName:  devSigning
				defaultMode: 0o440
			}
			mount: app: (devSigningPath): readOnly: true
		}

		container: app: {
			image: "ghcr.io/amir-ahmad/paseo:0.23.2-r1"
			port: http: port: appPort
			harden: true
			securityContext: {
				runAsUser:  1000
				runAsGroup: 1000
			}
			env: {
				PASEO_HOSTNAMES:     host
				PASEO_CORS_ORIGINS:  "https://\(host)"
				PASEO_RELAY_ENABLED: "false"
				// Trust Envoy's forwarded HTTPS scheme for the web UI's wss:// connection.
				// Envoy uses Cilium's default pod pool; ingress is restricted below.
				PASEO_TRUSTED_PROXIES: "loopback,10.0.0.0/16"

				// Let Pi and Git helpers start in new checkouts without trusting repo config.
				MISE_SHIMS_UNTRUSTED_CONFIG: "skip"

				// s5cmd reads its endpoint from S3_ENDPOINT_URL.
				S3_ENDPOINT_URL: "$(AWS_ENDPOINT_URL_S3)"

				SFTPGO_URL: "https://sftp.\(globals.domainName)"

				ANDROID_DEV_KEYSTORE: "\(devSigningPath)/debug.keystore"

				GIT_CONFIG_COUNT:   "4"
				GIT_CONFIG_KEY_0:   "credential.https://github.com.helper"
				GIT_CONFIG_VALUE_0: "!glab auth git-credential"
				GIT_CONFIG_KEY_1:   "credential.https://github.com.helper"
				GIT_CONFIG_VALUE_1: "!gh auth git-credential"
				GIT_CONFIG_KEY_2:   "user.name"
				GIT_CONFIG_VALUE_2: "Agent"
				GIT_CONFIG_KEY_3:   "user.email"
				GIT_CONFIG_VALUE_3: "agent@example.invalid"
			}
			envFrom: [
				{secretRef: name: r2},
				{secretRef: name: sftpgo},
			]
			envSecret: PASEO_PASSWORD: {
				secret:    X.name
				secretKey: "password"
			}
			envSecret: GITLAB_TOKEN: {
				secret:    "paseo-gitlab"
				secretKey: "token"
			}
			envSecret: GITHUB_TOKEN: {
				secret:    "paseo-github"
				secretKey: "token"
			}
			resources: requests: {
				cpu:    "100m"
				memory: "512Mi"
			}
			readinessProbe: httpGet: {
				path: "/api/health"
				port: "http"
			}
		}
	}

	for name, vol in {
		home:      {path: "/home/paseo", size: "2Gi"}
		workspace: {path: "/workspace", size: "50Gi"}
	} {
		controller: (X.name): volume: (name): {
			persistentVolumeClaim: claimName: "paseo-\(name)"
			mount: app: (vol.path): {}
		}
		object: namespaced: PersistentVolumeClaim: "paseo-\(name)": spec: {
			resources: requests: storage: vol.size
			storageClassName: globals.storageClass
		}
	}

	ingress: (X.name): {
		x: auth: "disabled" // Paseo authenticates browser and native clients.
		hostnames:   [host]
		servicePort: appPort
	}
}
