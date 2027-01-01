package kube

// Supplement the built-in roles only for JIT execution accounts.
app: "kube-jit": {
	let read = ["get", "list", "watch"]
	for role in _roles {
		let account = "kube-jit-\(role)"
		let extra = "\(account)-crds"
		let roleVerbs = {view: read, edit: ["*"]}[role]
		object: clusterscoped: ClusterRole: (extra): rules: [{
			apiGroups: [
				"argoproj.io",
				"gateway.networking.k8s.io",
				"gateway.envoyproxy.io",
				"postgresql.cnpg.io",
				"barmancloud.cnpg.io",
				// VictoriaMetrics already aggregates into view.
				if role == "edit" {"operator.victoriametrics.com"},
			]
			resources: ["*"]
			verbs:     roleVerbs
		}, {
			apiGroups: ["cert-manager.io"]
			resources: ["clusterissuers"]
			verbs:     roleVerbs
		}, {
			apiGroups: ["apiextensions.k8s.io"]
			resources: ["customresourcedefinitions"]
			verbs:     read
		}, {
			apiGroups: [""]
			resources: ["persistentvolumes"]
			verbs:     read
		}, {
			apiGroups: ["rbac.authorization.k8s.io"]
			resources: ["roles", "rolebindings", "clusterroles", "clusterrolebindings"]
			verbs:     read
		}, {
			apiGroups: ["scheduling.k8s.io"]
			resources: ["priorityclasses"]
			verbs:     read
		}, {
			apiGroups: ["storage.k8s.io"]
			resources: ["storageclasses", "volumeattachments"]
			verbs:     read
		}, {
			// Keep identity, cluster infrastructure and JIT resources read-only for both accounts.
			apiGroups: [
				"kaniop.rs",
				"cilium.io",
				"k3s.cattle.io",
				"helm.cattle.io",
				"kube-jit.amir-ahmad.github.io",
			]
			resources: ["*"]
			verbs:     read
		}]
		object: clusterscoped: ClusterRoleBinding: (extra): {
			roleRef:  {apiGroup: "rbac.authorization.k8s.io", kind: "ClusterRole", name: extra}
			subjects: [{kind: "ServiceAccount", namespace: _namespace, name: account}]
		}
	}
}
