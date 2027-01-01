package kube

_appName:   "cloudnative-pg"
_namespace: "cnpg-system"

app: (_appName): {
	common: namespace: _namespace

	object: clusterscoped: Namespace: (_namespace): {}
}
