package kube

secrets: {
	app: _ @sops(secrets.sops.yaml)
}

app: "external-secrets": {
	common: namespace: "external-secrets"

	object: clusterscoped: ClusterSecretStore: "op-connect": spec: provider: onepassword: {
		connectHost: "http://op-connect.op-connect:8080"
		vaults: Connect: 1
		auth: secretRef: connectTokenSecretRef: {
			name:      "eso-provider"
			namespace: common.namespace
			key:       "OP_CONNECT_TOKEN"
		}
	}

	// This creates a ClusterRole that allows reading secrets. This is used as part of a k8s store to transform secrets.
	object: clusterscoped: ClusterRole: "k8s-store": rules: [{
		apiGroups: [""]
		resources: ["secrets"]
		verbs:     ["get", "list", "watch"]
	}]

	object: namespaced: Secret: "eso-provider": stringData: OP_CONNECT_TOKEN: secrets.app.op_connect_token
}
