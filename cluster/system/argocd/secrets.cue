package kube

app: argocd: X={
	if globals.cluster == "h0" {
		// Preserve the signing key and other fields managed by Argo CD.
		object: namespaced: ExternalSecret: "argocd-secret": spec: {
			target: creationPolicy: "Merge"
			data: [{
				secretKey: "webhook.gitlab.secret"
				remoteRef: {
					key:      X.name
					property: "gitlab_webhook_secret"
				}
			}]
		}
	}

	// We want to sync sshPrivateKey from ExternalSecrets. The other fields can be defined in the repo.
	object: namespaced: ExternalSecret: "repo-creds": spec: {
		target: creationPolicy: "Merge"

		data: [{
			secretKey: "sshPrivateKey"
			remoteRef: {
				key:              X.name
				property:         "ssh_private_key"
				decodingStrategy: "Base64"
			}
		}]
	}

	object: namespaced: Secret: "repo-creds": {
		metadata: labels: "argocd.argoproj.io/secret-type": "repository"
		stringData: {
			type: "git"
			url:  "git@github.com:Amir-Ahmad/home-ops"
		}
	}

	x: externalsecret: "argocd-additional-secrets": "age.agekey": "\(X.name)/age_key"

	object: namespaced: ExternalSecret: "argocd-additional-secrets": metadata: labels: "app.kubernetes.io/part-of": "argocd"

	// A k8s SecretStore/ServiceAccount/Rolebinding is needed to allow ESO to read kanidm's oauth2client secret in the namespace.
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

	object: namespaced: ExternalSecret: "argocd-oidc-secret": {
		metadata: labels: "app.kubernetes.io/part-of": "argocd"

		spec: {
			secretStoreRef: {
				name: "\(X.name)-k8s"
				kind: "SecretStore"
			}
			data: [{
				remoteRef: {
					key:      "argocd-kanidm-oauth2-credentials"
					property: "CLIENT_SECRET"
				}
				secretKey: "oidc.kanidm.clientSecret"
			}]
		}
	}
}
