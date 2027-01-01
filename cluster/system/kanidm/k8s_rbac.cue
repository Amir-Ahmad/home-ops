package kube

app: (_appName): object: clusterscoped: ClusterRoleBinding: "kanidm-superadmins": {
	roleRef: {
		apiGroup: "rbac.authorization.k8s.io"
		kind:     "ClusterRole"
		name:     "cluster-admin"
	}
	subjects: [{
		kind:     "Group"
		name:     "superadmins"
		apiGroup: "rbac.authorization.k8s.io"
	}]
}
