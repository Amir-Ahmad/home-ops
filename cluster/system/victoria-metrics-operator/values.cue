package kube

_values: {
	createCRD:    true
	replicaCount: 1
	rbac: pspEnabled: false

	resources: {
		limits: memory: "250Mi"
		requests: {
			cpu:    "20m"
			memory: "50Mi"
		}
	}
	admissionWebhooks: certManager: enabled: true
}
