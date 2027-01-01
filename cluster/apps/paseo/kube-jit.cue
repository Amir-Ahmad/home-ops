package kube

import "encoding/yaml"

app: paseo: X={
	let requester = "kube-jit-requester"
	let mountDir = "/etc/kube-jit"
	let approvals = {
		view: mode: "Auto"
		edit: {
			mode:           "Manual"
			allowedMinutes: [2]
			approvalGatewayRef: name: "telegram"
		}
	}
	object: namespaced: ServiceAccount: (requester): automountServiceAccountToken: false
	for role, approvalConfig in approvals {
		object: clusterscoped: JITAccessPolicy: "\(X.name)-\(role)": spec: {
			subjects:                [{namespace: X.common.namespace, name: requester}]
			executionServiceAccount: {namespace: "kube-jit", name: "kube-jit-\(role)"}
			approval:                approvalConfig
		}
	}

	object: namespaced: ConfigMap: "kube-jit": data: config: yaml.Marshal({
		apiVersion: "v1"
		kind:       "Config"
		clusters: [{name: globals.cluster, cluster: {
			server:            "https://kube-jit.kube-jit.svc"
			"tls-server-name": "kube-jit.\(globals.domainName)"
		}}]
		users:             [{name: requester, user: tokenFile: "\(mountDir)/token"}]
		contexts:          [{name: globals.cluster, context: {cluster: globals.cluster, user: requester, namespace: X.common.namespace}}]
		"current-context": globals.cluster
	})

	controller: (X.name): {
		pod: spec: serviceAccountName: requester
		container: app: env: KUBECONFIG: "\(mountDir)/config"
		volume: "kube-jit": {
			projected: sources: [
				{configMap: name: "kube-jit"},
				{serviceAccountToken: {audience: "k8s-jit-proxy", expirationSeconds: 3600, path: "token"}},
			]
			mount: app: (mountDir): readOnly: true
		}
	}
}
