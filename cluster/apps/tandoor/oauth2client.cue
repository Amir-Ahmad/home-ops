package kube

import "encoding/json"

app: X=(_appName): object: namespaced: KanidmOAuth2Client: (_appName): spec: {
	displayname: X.name
	origin:      "https://\(_hostName)"
	redirectUrl: [
		"https://\(_hostName)/accounts/oidc/kanidm/login/callback/",
	]
	scopeMap: [{
		group:  "ha"
		scopes: ["openid", "profile", "email", "groups_name"]
	}]
	strictRedirectUrl: true
}

// These resources are needed to generate oidc config for tandoor, which needs to be an environment variable.
// The externalsecret reads the client secret from the kaniop generated secret, and outputs the OIDC config accordingly.
app: X=(_appName): {
	object: namespaced: SecretStore: "\(X.name)-k8s": spec: provider: kubernetes: {
		remoteNamespace: X.common.namespace
		auth: serviceAccount: name: "\(X.name)-k8s-store"
		server: {
			url: "https://kubernetes.default.svc.cluster.local"
			caProvider: {
				type: "ConfigMap"
				name: "kube-root-ca.crt"
				key:  "ca.crt"
			}
		}
	}
	object: namespaced: ServiceAccount: "\(X.name)-k8s-store": {}

	object: namespaced: RoleBinding: "\(X.name)-k8s-store": {
		metadata: name: "\(X.name)-k8s-store"
		subjects: [{
			kind:      "ServiceAccount"
			name:      "\(X.name)-k8s-store"
			namespace: X.common.namespace
		}]
		roleRef: {
			kind:     "ClusterRole"
			name:     "k8s-store"
			apiGroup: "rbac.authorization.k8s.io"
		}
	}

	let oidcConfig = {
		openid_connect: {
			OAUTH_PKCE_ENABLED: true
			APPS: [{
				provider_id: "kanidm"
				name:        "kanidm"
				client_id:   X.name
				secret:      "{{ .CLIENT_SECRET }}"
				settings: server_url: "https://idm.\(globals.domainName)/oauth2/openid/\(X.name)/.well-known/openid-configuration"
			}]
		}
	}

	object: namespaced: ExternalSecret: "\(X.name)-oidc-secret": spec: {
		secretStoreRef: {
			name: "\(X.name)-k8s"
			kind: "SecretStore"
		}
		dataFrom: [{extract: key: "\(_appName)-kanidm-oauth2-credentials"}]

		target: {
			name: "\(X.name)-oidc-secret"
			template: data: SOCIALACCOUNT_PROVIDERS: json.Marshal(oidcConfig)
		}
	}
}
