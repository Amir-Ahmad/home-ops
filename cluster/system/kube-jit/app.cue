package kube

_namespace: "kube-jit"
_roles:     ["view", "edit"]

app: "kube-jit": {
	common: namespace: _namespace
	object: namespaced: Certificate: "kube-jit-tls": spec: {
		secretName: "kube-jit-tls"
		dnsNames:   ["kube-jit.\(globals.domainName)"]
		issuerRef:  {kind: "ClusterIssuer", name: "letsencrypt-production"}
	}

	for role in _roles {
		let account = "kube-jit-\(role)"
		object: namespaced: ServiceAccount: (account): automountServiceAccountToken: false
		object: clusterscoped: ClusterRoleBinding: (account): {
			roleRef: {
				apiGroup: "rbac.authorization.k8s.io"
				kind:     "ClusterRole"
				name:     role
			}
			subjects: [{kind: "ServiceAccount", namespace: _namespace, name: account}]
		}
	}

	object: namespaced: Role: "kube-jit-execution": rules: [{
		apiGroups:     [""]
		resources:     ["serviceaccounts"]
		resourceNames: [for role in _roles {"kube-jit-\(role)"}]
		verbs:         ["get", "impersonate"]
	}]
	object: namespaced: RoleBinding: "kube-jit-execution": {
		roleRef:  {apiGroup: "rbac.authorization.k8s.io", kind: "Role", name: "kube-jit-execution"}
		subjects: [{kind: "ServiceAccount", namespace: _namespace, name: "kube-jit"}]
	}

	x: externalsecret: telegram: token: "telegram/kube_jit_bot_token"

	// In a private chat, the chat ID is the approver's user ID.
	let telegramUserID = 123456789
	object: namespaced: JITApprovalGateway: telegram: spec: telegram: {
		botTokenSecretRef: {name: "telegram", key: "token"}
		chatID:            telegramUserID
		approverIDs:       [telegramUserID]
	}
}
